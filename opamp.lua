-- Directives (Lua comments, read by the tools that build the program):
--   PC, LuaToExe / LuaToExeW:
--#icon "opamp.ico"
--#include "opamp.form"
--#include "opamp.lua"
-- ============================================================
-- OPAMP - the code of opamp.form, made with formedit.
-- 14 op-amp circuits: pick one in the side bar, type its components
-- (10k, 4k7, 100n, 2.2u...), and see at once:
--   - its schematic, with the values on the components (drawn by
--     the code, "schematic" custom control);
--   - its results (gain, thresholds, cut-off frequency, Q...);
--   - an oscilloscope (input / output, the rails, the thresholds) or,
--     for the filters, a Bode plot (gain and phase); the mouse over
--     the screen reads the values under the cursor;
--   - how it works, and design tips.
-- Ideal op-amp; the output saturates 1.5 V below the supply rails.
-- LANGUAGES (lib/i18n.lua): one file per language in the "langs" folder
-- (en.lua, fr.lua...). Every text has an id, English too (en.lua): the
-- texts of the form by the id of its controls and items (forms.opamp), the
-- texts of the code by their id (strings: translate("result.gain"),
-- "circuit.<id>.name / .short / .desc", "section.<id>", "param.<id>",
-- "warn.<id>"...), the notes by the id of each circuit. The combo lists
-- the folder: a new file is a new language.
-- V: circuit (1..14), p1..p5 (the texts of the parameters), l1..l5
-- (their labels), nParams (the page of the rows), vcc, store (the
-- texts of each circuit), res (the results), desc, paramMsg,
-- langIdx / langNames / langFiles (the combo of the languages).
-- ============================================================

local ui = ...
if type(ui) ~= "table" then
  local HERE = (arg and arg[0] or ""):match("^(.*[/\\])") or ""
  package.path = HERE .. "?.lua;" .. package.path
  ui = require("lib.skin")
  require("lib.skinform")
  ui.runForm("opamp", { config = "opamp", theme = "Midnight" })
  return
end

local F = {}
local mix, light, dark, WHITE, BLACK = ui.mix, ui.light, ui.dark, ui.WHITE, ui.BLACK
local PI = math.pi

local IN1 = { 255, 210, 60 }                     -- trace colours (also the terminals of the schematic)
local IN2 = { 236, 96, 210 }
local OUT = { 64, 220, 255 }
local PHASE = { 255, 150, 60 }
local N = 400                                    -- samples of a time trace

-- ------------------------------------------------------------
-- Languages: lib/i18n.lua (one file per language in "langs"). The texts
-- of the form are translated by the id of their controls (section
-- forms.opamp of the language file); translate() gives the texts built
-- by the code (results, warnings...).
-- ------------------------------------------------------------
local I18n = require("lib.skinform.i18n")
local lang                                       -- the languages, made when the form opens

local function translate(s, ...)
  if lang then return lang:translate(s, ...) end
  return I18n.translate({ cur = { strings = {} } }, s, ...)
end
-- ------------------------------------------------------------
-- Numbers with SI prefixes
-- ------------------------------------------------------------
local PREFIX = { p = 1e-12, n = 1e-9, u = 1e-6, m = 1e-3, [""] = 1, k = 1e3, K = 1e3, M = 1e6, G = 1e9 }

-- "10k", "4k7", "100nF", "2.2u", "1 kHz", "-0,5 V", "1meg" -> number (or nil).
local function parseSI(s)
  s = tostring(s or ""):gsub("%s", ""):gsub(",", "."):gsub("\u{B5}", "u"):gsub("\u{3BC}", "u")
  s = s:gsub("\u{3A9}$", ""):gsub("\u{2126}$", ""):gsub("[Oo][Hh][Mm][Ss]?$", ""):gsub("[Hh][Zz]$", "")
  s = s:gsub("[VvFf]$", ""):gsub("[Mm][Ee][Gg]$", "M")
  local sign, a, p, b = s:match("^([%-+]?)(%d*%.?%d*)([pnumkKMG]?)(%d*)$")
  if not a or a == "" or a == "." then return nil end
  if b ~= "" then
    if a:find("%.") or p == "" then return nil end
    a = a .. "." .. b                            -- 4k7 = 4.7k
  end
  local v = tonumber(a)
  if not v then return nil end
  v = v * PREFIX[p]
  return sign == "-" and -v or v
end

local SI = { { 1e9, "G" }, { 1e6, "M" }, { 1e3, "k" }, { 1, "" }, { 1e-3, "m" }, { 1e-6, "µ" }, { 1e-9, "n" },
             { 1e-12, "p" } }
local function g3(x)                             -- 3 significant digits
  local s = string.format("%.3g", x)
  if s:find("e") then s = string.format("%.0f", x) end
  return s
end
local function si(v, unit)                       -- 4700, "Ω" -> "4.7 kΩ"
  unit = unit or ""
  if v ~= v then return "—" end
  if v == math.huge or v == -math.huge then return "∞" end
  local a = math.abs(v)
  if a < 1e-15 then return "0 " .. unit end
  for _, p in ipairs(SI) do
    if a >= p[1] * 0.9995 then return g3(v / p[1]) .. " " .. p[2] .. unit end
  end
  return g3(v / 1e-12) .. " p" .. unit
end
local function dB(x) return 20 * math.log(math.max(math.abs(x), 1e-12), 10) end

-- ------------------------------------------------------------
-- Signals and simulation
-- ------------------------------------------------------------
local function sine(A, f) return function(t) return A * math.sin(2 * PI * f * t) end end
local function square(A, f) return function(t) return ((t * f) % 1 < 0.5) and A or -A end end
local function triangle(A, f)
  return function(t)
    local ph = (t * f) % 1
    return ph < 0.5 and (-A + 4 * A * ph) or (3 * A - 4 * A * ph)
  end
end
local function const(v) return function() return v end end

-- The limits of the output, relative to the reference of the signal
-- { low, high } (set by onFrame around each calc; nil: ±vsat).
local CLIP

-- Two periods of f. ins: { { name, colour, fn(t) } }; out(t, v, i): the
-- output before saturation (v: the input values). -> a time scope.
local function timeScope(f, ins, out, vsat, o)
  o = o or {}
  local T2 = 2 / f
  local lo, hi = CLIP and CLIP[1] or -vsat, CLIP and CLIP[2] or vsat
  local traces, clipLow, clipHigh, rawMin = {}, false, false, math.huge   -- (rawMin: before the limits)
  for k, inp in ipairs(ins) do traces[k] = { name = inp[1], color = inp[2], s = {} } end
  local tout = { name = "Vout", color = OUT, s = {} }
  for i = 1, N do
    local t = T2 * (i - 1) / (N - 1)
    local v = {}
    for k, inp in ipairs(ins) do v[k] = inp[3](t); traces[k].s[i] = v[k] end
    local y = out(t, v, i)
    if y < rawMin then rawMin = y end
    if y > hi + 1e-9 then y, clipHigh = hi, true elseif y < lo - 1e-9 then y, clipLow = lo, true end
    tout.s[i] = y
  end
  traces[#traces + 1] = tout
  local sw = o.switching
  return { kind = "time", T = T2, traces = traces, vsat = vsat, levels = o.levels, rawMin = not sw and rawMin or nil,
           clipped = (clipLow or clipHigh) and not sw, clipLow = clipLow and not sw, clipHigh = clipHigh and not sw }
end

-- Second order response at x = f / f0: D = 1 - x² + j x / Q.
local function cdiv(a, b, c, d)
  local m = c * c + d * d
  return (a * c + b * d) / m, (b * c - a * d) / m
end
local function bodeScope(f0, Q, num, ref)
  local pts = {}
  for i = 0, 299 do
    local f = f0 * 10 ^ (-2 + 4 * i / 299)
    local x = f / f0
    local nr, ni = num(x, Q)
    local re, im = cdiv(nr, ni, 1 - x * x, x / Q)
    pts[#pts + 1] = { f = f, db = dB(math.sqrt(re * re + im * im)), ph = math.deg(math.atan(im, re)) }
  end
  return { kind = "bode", f0 = f0, pts = pts, ref = ref }
end

local function gainLine(G) return g3(G) .. "  (" .. g3(dB(G)) .. " dB)" end

-- ------------------------------------------------------------
-- Drawing of the schematics (a 580 x 285 place, scaled to the control)
-- ------------------------------------------------------------
local S = { k = 1 }                              -- the current drawing: origin, scale, colours
local function X(x) return S.ox + x * S.k end
local function Y(y) return S.oy + y * S.k end
-- The bright point that runs along the traces (also lights the LED).
local function beam() return math.floor(ui.clock() * N / 2.5) % N + 1 end

local function wire(...)
  local p = { ... }
  for i = 1, #p - 2, 2 do ui.line(X(p[i]), Y(p[i + 1]), X(p[i + 2]), Y(p[i + 3]), S.wire, 2) end
end
local function dot(x, y) ui.circle(X(x), Y(y), 4, S.wire) end
-- A text; al: "l" (from x), "c" (centred, the default), "r" (up to x).
local function label(s, x, y, col, font, al)
  al = al or "c"
  ui.text(s, X(x), Y(y), col or S.text, font or ui.F.s, al ~= "l" and al or nil)
end
local function sideLabels(x, cy, name, val, dx, left)
  local lx, al = left and x - dx or x + dx, left and "r" or "l"
  if name ~= "" then label(name, lx, cy - 8, S.text, ui.F.b, al) end
  if val ~= "" then label(val, lx, cy + 9, S.val, ui.F.s, al) end
end

local function resH(x1, x2, y, name, val)
  local cx = (x1 + x2) / 2
  wire(x1, y, cx - 24, y)
  wire(cx + 24, y, x2, y)
  ui.box(X(cx - 24), Y(y - 8), X(cx + 24), Y(y + 8), S.bodyTop, S.bodyBot, S.edge, 3)
  if name ~= "" then label(name, cx, y - 18, S.text, ui.F.b) end
  if val ~= "" then label(val, cx, y + 19, S.val) end
end
local function resV(x, y1, y2, name, val, left)
  local cy = (y1 + y2) / 2
  wire(x, y1, x, cy - 22)
  wire(x, cy + 22, x, y2)
  ui.box(X(x - 8), Y(cy - 22), X(x + 8), Y(cy + 22), S.bodyTop, S.bodyBot, S.edge, 3)
  sideLabels(x, cy, name, val, 16, left)
end
local function capH(x1, x2, y, name, val)
  local cx = (x1 + x2) / 2
  wire(x1, y, cx - 5, y)
  wire(cx + 5, y, x2, y)
  ui.rect(X(cx - 7), Y(y - 15), X(cx - 3), Y(y + 15), S.cap)
  ui.rect(X(cx + 3), Y(y - 15), X(cx + 7), Y(y + 15), S.cap)
  if name ~= "" then label(name, cx, y - 26, S.text, ui.F.b) end
  if val ~= "" then label(val, cx, y + 27, S.val) end
end
local function capV(x, y1, y2, name, val, left)
  local cy = (y1 + y2) / 2
  wire(x, y1, x, cy - 5)
  wire(x, cy + 5, x, y2)
  ui.rect(X(x - 15), Y(cy - 7), X(x + 15), Y(cy - 3), S.cap)
  ui.rect(X(x - 15), Y(cy + 3), X(x + 15), Y(cy + 7), S.cap)
  sideLabels(x, cy, name, val, 22, left)
end
-- The reference of the signal: 0 V (symmetrical supply), or Vcc/2 with a
-- single supply. power: the true 0 V in both cases (divider, Zener, LED).
local function ground(x, y, power)
  if S.refName and not power then                -- (Vcc/2, or Vref with a DC coupling)
    S.refUsed = true
    wire(x, y, x, y + 8)
    ui.rect(X(x - 12), Y(y + 8), X(x + 12), Y(y + 10), S.val)
    label(S.refName, x, y + 20, S.val, ui.F.s)
    return
  end
  wire(x, y, x, y + 8)
  ui.rect(X(x - 12), Y(y + 8), X(x + 12), Y(y + 10), S.wire)
  ui.rect(X(x - 8), Y(y + 13), X(x + 8), Y(y + 15), S.wire)
  ui.rect(X(x - 4), Y(y + 18), X(x + 4), Y(y + 20), S.wire)
end
-- A connector. With a single supply, an AC signal goes through a
-- coupling capacitor (Cin / Cout), drawn after the wires (S.caps);
-- dc: a DC input or a logic output, connected directly.
local function term(x, y, name, col, right, dc)
  ui.circle(X(x), Y(y), 7, mix(col, S.bg, 0.6))
  ui.circle(X(x), Y(y), 5, col)
  ui.circle(X(x), Y(y), 2, S.bg)
  label(name, right and x + 13 or x - 11, y, col, ui.F.b, right and "l" or "r")
  if S.ac and not dc then S.caps[#S.caps + 1] = { right and x - 18 or x + 18, y, right and "Cout" or "Cin" } end
end
local function couplingCaps()
  for _, c in ipairs(S.caps) do
    local xc, y = c[1], c[2]
    ui.rect(X(xc - 5), Y(y - 3), X(xc + 5), Y(y + 3), S.bg)        -- (cuts the wire)
    ui.rect(X(xc - 5), Y(y - 10), X(xc - 2), Y(y + 10), S.cap)
    ui.rect(X(xc + 2), Y(y - 10), X(xc + 5), Y(y + 10), S.cap)
    local val = S.capValues and S.capValues[c[3]]
    label(c[3] .. (val and ("  " .. si(val, "F")) or ""), xc, y - 19, S.val, ui.F.s)
  end
end
-- The Vcc/2 generator (single supply): +Vcc — R — Vcc/2 — R — 0 V, the
-- decoupling capacitor, and the follower when it is buffered.
local function vccHalf(gx, gy, sup)
  local title = sup.dc and ("Vref = " .. si(sup.vref, "V")) or "Vcc/2"
  label(sup.buffered and translate("value.buffered", title) or title, gx + 64, gy - 22, S.val, ui.F.b)
  ui.line(X(gx), Y(gy - 8), X(gx), Y(gy + 8), S.wire, 2)
  label("+Vcc", gx - 4, gy, S.dim, ui.F.s, "r")
  resH(gx, gx + 64, gy, "", "")
  resH(gx + 64, gx + 128, gy, "", "")
  dot(gx + 64, gy)
  ground(gx + 128, gy, true)
  capV(gx + 64, gy, gy + 36, "", ""); ground(gx + 64, gy + 36, true)
  label("2 × " .. si(sup.rdiv, "Ω") .. ",  " .. si(sup.cdec, "F"), gx + 64, gy + 66, S.dim, ui.F.s)
  if sup.buffered then                            -- a small follower after the node
    local fx, fy = gx + 150, gy
    wire(gx + 64, gy, gx + 64, gy - 6); ui.line(X(gx + 64), Y(gy - 6), X(fx), Y(gy - 6), S.wire, 2)
    ui.poly({ X(fx), Y(fy - 18), X(fx), Y(fy + 6), X(fx + 24), Y(fy - 6) }, mix(S.accent, S.bg, 0.7))
    ui.line(X(fx), Y(fy - 18), X(fx), Y(fy + 6), S.accent, 2)
    ui.line(X(fx), Y(fy - 18), X(fx + 24), Y(fy - 6), S.accent, 2)
    ui.line(X(fx), Y(fy + 6), X(fx + 24), Y(fy - 6), S.accent, 2)
  end
end
local function vccRail(x, y)                     -- a branch connected to +Vcc
  ui.line(X(x - 12), Y(y), X(x + 12), Y(y), S.wire, 2)
  label("+Vcc", x, y - 10, S.dim, ui.F.s)
end
-- Diode centred on (x, cy), vertical; up: the cathode at the top.
local function diode(x, cy, up, col, zener)
  local a, b = up and 8 or -8, up and -8 or 8      -- a: the anode side (base), b: the cathode (tip)
  ui.poly({ X(x - 10), Y(cy + a), X(x + 10), Y(cy + a), X(x), Y(cy + b) }, col)
  ui.line(X(x - 10), Y(cy + b), X(x + 10), Y(cy + b), col, 2)
  if zener then
    local d = up and 4 or -4
    ui.line(X(x - 10), Y(cy + b), X(x - 14), Y(cy + b + d), col, 2)
    ui.line(X(x + 10), Y(cy + b), X(x + 14), Y(cy + b - d), col, 2)
  end
end
local function zenerV(x, y1, y2, name, val, up)   -- up: reverse biased from the top (a reference)
  local cy = (y1 + y2) / 2
  wire(x, y1, x, cy - 8); wire(x, cy + 8, x, y2)
  diode(x, cy, up, S.cap, true)
  sideLabels(x, cy, name, val, 20)
end
local function zenerPair(x, y1, y2, name, val)    -- two Zeners in series, opposite: ±(Vz + 0.7)
  local m = (y1 + y2) / 2
  wire(x, y1, x, m - 26); wire(x, m - 10, x, m + 10); wire(x, m + 26, x, y2)
  diode(x, m - 18, false, S.cap, true)
  diode(x, m + 18, true, S.cap, true)
  sideLabels(x, m, name, val, 20, true)
end
local function ledV(x, y1, y2, name, on)
  local cy = (y1 + y2) / 2
  local red = { 255, 64, 48 }
  local col = on and light(red, 0.15) or mix(red, S.bg, 0.6)
  if on then                                      -- the glow of a lit LED
    ui.circle(X(x), Y(cy), 24, mix(red, S.bg, 0.82))
    ui.circle(X(x), Y(cy), 15, mix(red, S.bg, 0.62))
  end
  wire(x, y1, x, cy - 8); wire(x, cy + 8, x, y2)
  diode(x, cy, false, col)
  for d = 0, 8, 8 do
    ui.line(X(x + 12), Y(cy - 4 + d), X(x + 22), Y(cy - 12 + d), col, 2)
    ui.line(X(x + 22), Y(cy - 12 + d), X(x + 17), Y(cy - 11 + d), col, 2)
  end
  label(name, x + 30, cy, on and light(red, 0.3) or S.text, ui.F.b, "l")
end

-- The op-amp: left side at AX (inputs at AY - 25 "−" and AY + 25 "+"),
-- output at (AX + 100, AY). A circuit can move AX (reset before each one).
local AX, AY = 260, 150
local function opamp()
  local ax, ay = AX, AY
  wire(ax + 50, ay - 25, ax + 50, ay - 44)
  wire(ax + 50, ay + 25, ax + 50, ay + 44)
  ui.poly({ X(ax), Y(ay - 50), X(ax), Y(ay + 50), X(ax + 100), Y(ay) }, mix(S.accent, S.bg, 0.72))
  ui.poly({ X(ax + 3), Y(ay - 45), X(ax + 3), Y(ay + 45), X(ax + 93), Y(ay) }, mix(S.accent, S.bg, 0.86))
  local e = S.accent
  ui.line(X(ax), Y(ay - 50), X(ax), Y(ay + 50), e, 2)
  ui.line(X(ax), Y(ay - 50), X(ax + 100), Y(ay), e, 2)
  ui.line(X(ax), Y(ay + 50), X(ax + 100), Y(ay), e, 2)
  label("−", ax + 13, ay - 25, WHITE, "Segoe UI, Bold 13")
  label("+", ax + 13, ay + 25, WHITE, "Segoe UI, Bold 12")
  label("+Vcc", ax + 56, ay - 46, S.dim, ui.F.s, "l")
  label(S.single and "0 V" or "−Vcc", ax + 56, ay + 46, S.dim, ui.F.s, "l")
end
local function output(fromX, logic)              -- logic: a comparator output (no Cout)
  wire(AX + 100, AY, AX + 200, AY)
  if fromX then dot(fromX, AY) end
  term(AX + 206, AY, "Vout", OUT, true, logic)
end

-- ------------------------------------------------------------
-- The circuits: section, short (side bar), name, desc, params
-- { label, default, unit }, calc(p, vsat, vcc) -> results, draw(p, res).
-- Every text is English, translated by translate() when shown.
-- ------------------------------------------------------------
local DEFS = {
  { section = "amplifiers", id = "inverting", rin = function(p) return p[1] end,
    params = { { "rin", "10k", "Ω" }, { "rf", "47k", "Ω" }, { "vinPeak", "1", "V" }, { "frequency", "1k", "Hz" } },
    calc = function(p, vsat, vcc, sup)
      local G = -p[2] / p[1]
      return { formula = "G = −Rf / Rin",
        lines = { { translate("result.gain"), gainLine(G), true }, { translate("result.voutPeak"), si(math.min(math.abs(G * p[3]), vsat), "V") },
                  { translate("result.phaseShift"), "180°" }, { translate("result.inputImpedance"), si(p[1], "Ω") } },
        scope = timeScope(p[4], { { "Vin", IN1, sup.sine(p[3], p[4]) } }, function(t, v) return G * v[1] end, vsat) }
    end,
    draw = function(p)
      term(40, 125, "Vin", IN1)
      resH(47, 200, 125, "Rin", si(p[1], "Ω"))
      wire(200, 125, AX, 125); dot(220, 125)
      wire(220, 125, 220, 60); resH(220, 400, 60, "Rf", si(p[2], "Ω")); wire(400, 60, 400, AY)
      wire(AX, 175, 232, 175, 232, 200); ground(232, 200)
      opamp(); output(400)
    end },

  { section = "amplifiers", id = "nonInverting",
    params = { { "r1", "10k", "Ω" }, { "rf", "22k", "Ω" }, { "vinPeak", "1", "V" }, { "frequency", "1k", "Hz" } },
    refErr = function(p, sup) return { { "R1", sup.z(p[4]) / p[1] } } end,
    calc = function(p, vsat, vcc, sup)
      local G = 1 + p[2] / (p[1] + sup.z(p[4]))       -- (the Vcc/2 source in series with R1)
      return { formula = "G = 1 + Rf / R1",
        lines = { { translate("result.gain"), gainLine(G), true }, { translate("result.voutPeak"), si(math.min(G * math.abs(p[3]), vsat), "V") },
                  { translate("result.phaseShift"), "0°" }, { translate("result.inputImpedance"), translate("value.veryHighInput") } },
        scope = timeScope(p[4], { { "Vin", IN1, sup.sine(p[3], p[4]) } }, function(t, v) return G * v[1] end, vsat) }
    end,
    draw = function(p)
      term(40, 175, "Vin", IN1); wire(47, 175, AX, 175)
      wire(AX, 125, 220, 125); dot(220, 125)
      resH(96, 220, 125, "R1", si(p[1], "Ω")); ground(96, 125)
      wire(220, 125, 220, 60); resH(220, 400, 60, "Rf", si(p[2], "Ω")); wire(400, 60, 400, AY)
      opamp(); output(400)
    end },

  { section = "amplifiers", id = "follower",
    params = { { "vinPeak", "2", "V" }, { "frequency", "1k", "Hz" } },
    calc = function(p, vsat, vcc, sup)
      return { formula = "Vout = Vin",
        lines = { { translate("result.gain"), "1  (0 dB)", true }, { translate("result.voutPeak"), si(math.min(math.abs(p[1]), vsat), "V") },
                  { translate("result.inputImpedance"), translate("value.veryHigh") }, { translate("result.outputImpedance"), "≈ 0 Ω" } },
        scope = timeScope(p[2], { { "Vin", IN1, sup.sine(p[1], p[2]) } }, function(t, v) return v[1] end, vsat) }
    end,
    draw = function(p)
      term(40, 175, "Vin", IN1); wire(47, 175, AX, 175)
      wire(AX, 125, 232, 125, 232, 60, 400, 60, 400, AY)
      opamp(); output(400)
    end },

  { section = "amplifiers", id = "differential", rin = function(p) return p[1] end,
    params = { { "r1", "10k", "Ω" }, { "r2", "33k", "Ω" }, { "v1Peak", "1", "V" }, { "v2Dc", "0.5", "V" } },
    refErr = function(p, sup) return { { "R2", sup.z(0) / p[2] } } end,
    calc = function(p, vsat, vcc, sup)
      local G = p[2] / p[1]
      local z0 = sup.z(0)
      local G2 = (1 + G) * (p[2] + z0) / (p[1] + p[2] + z0)   -- (gain of V2, with the Vcc/2 source)
      return { formula = "Vout = R2 / R1 · (V2 − V1)",
        lines = { { translate("result.diffGain"), gainLine(G), true },
                  { translate("result.voutRange"), si(math.max(-vsat, G2 * p[4] - G * p[3]), "V") .. " … " ..
                                     si(math.min(vsat, G2 * p[4] + G * p[3]), "V") },
                  { translate("result.commonMode"), translate("value.rejectedMatched") },
                  { translate("result.inputImpedance"), si(p[1], "Ω") .. " / " .. si(p[1] + p[2], "Ω") } },
        scope = timeScope(1000, { { "V1", IN1, sup.sine(p[3], 1000) }, { "V2", IN2, sup.const(p[4]) } },
                          function(t, v) return G2 * v[2] - G * v[1] end, vsat) }
    end,
    draw = function(p)
      term(40, 125, "V1", IN1); resH(47, 200, 125, "R1", si(p[1], "Ω")); wire(200, 125, AX, 125); dot(220, 125)
      wire(220, 125, 220, 60); resH(220, 400, 60, "R2", si(p[2], "Ω")); wire(400, 60, 400, AY)
      term(40, 175, "V2", IN2, false, true); resH(47, 180, 175, "R1", si(p[1], "Ω")); wire(180, 175, AX, 175); dot(204, 175)
      resV(204, 175, 252, "R2", si(p[2], "Ω"), true); ground(204, 252)
      opamp(); output(400)
    end },

  { section = "amplifiers", id = "summing", rin = function(p) return math.min(p[1], p[2]) end,
    params = { { "r1", "10k", "Ω" }, { "r2", "20k", "Ω" }, { "rf", "10k", "Ω" }, { "v1Peak", "1", "V" },
               { "v2Dc", "2", "V" } },
    calc = function(p, vsat, vcc, sup)
      local a, b = -p[3] / p[1], -p[3] / p[2]
      return { formula = "Vout = −Rf · (V1 / R1 + V2 / R2)",
        lines = { { translate("result.weightV1"), g3(a), true }, { translate("result.weightV2"), g3(b), true },
                  { translate("result.outputOffset"), si(b * p[5], "V") },
                  { translate("result.voutPeak"), si(math.min(math.abs(a * p[4]) + math.abs(b * p[5]), vsat), "V") } },
        scope = timeScope(1000, { { "V1", IN1, sup.sine(p[4], 1000) }, { "V2", IN2, sup.const(p[5]) } },
                          function(t, v) return a * v[1] + b * v[2] end, vsat) }
    end,
    draw = function(p)
      term(40, 95, "V1", IN1); resH(47, 190, 95, "R1", si(p[1], "Ω")); wire(190, 95, 215, 95)
      term(40, 155, "V2", IN2, false, true); resH(47, 190, 155, "R2", si(p[2], "Ω")); wire(190, 155, 215, 155)
      wire(215, 95, 215, 155); wire(215, 125, AX, 125); dot(215, 125); dot(215, 95)
      wire(215, 95, 215, 42); resH(215, 400, 42, "Rf", si(p[3], "Ω")); wire(400, 42, 400, AY)
      wire(AX, 175, 236, 175, 236, 205); ground(236, 205)
      opamp(); output(400)
    end },

  { section = "comparators", id = "comparatorLed", genPos = { 250, 240 },
    params = { { "r1Vcc", "10k", "Ω" }, { "r2Ground", "4.7k", "Ω" }, { "vinPeak", "8", "V" },
               { "frequency", "1", "Hz" }, { "rLed", "1k", "Ω" } },
    calc = function(p, vsat, vcc, sup)
      local refAbs, A = vcc * p[2] / (p[1] + p[2]), math.abs(p[3])
      local ref = refAbs - sup.vmid                  -- (relative to the reference of the signal)
      -- (DC: the part of the ramp 0 … A above the reference)
      local duty = sup.dc and (A > refAbs and (A - refAbs) / A or 0)
                   or (ref >= A and 0 or (ref <= -A and 1 or 0.5 - math.asin(ref / A) / PI))
      local never = (sup.dc and A <= refAbs) or (not sup.dc and A <= ref)
      local iled = (sup.vhigh - 2) / p[5]
      local r = { formula = "Vref = Vcc · R2 / (R1 + R2)",
        lines = { { translate("result.refDivider"), si(refAbs, "V"), true },
                  { translate("result.ledCurrent"), iled > 0 and si(iled, "A") or translate("value.off") },
                  { translate("result.ledOn"), translate("value.percentOfTime", g3(duty * 100)) },
                  { translate("result.dividerCurrent"), si(vcc / (p[1] + p[2]), "A") } },
        scope = timeScope(p[4], { { "Vin", IN1, sup.sine(p[3], p[4]) } },
                          function(t, v) return v[1] > ref and vsat or -vsat end, vsat,
                          { switching = true, levels = { { ref, "Vref" } } }) }
      if never then r.warn = translate("warn.vinNeverVref")
      elseif iled > 0.03 then r.warn = translate("warn.ledTooHigh")
      elseif iled < 0.001 then r.warn = translate("warn.ledTooLow") end
      return r
    end,
    draw = function(p, res)
      vccRail(130, 18); resV(130, 18, 125, "R1", si(p[1], "Ω")); dot(130, 125); wire(130, 125, AX, 125)
      resV(130, 125, 222, "R2", si(p[2], "Ω")); ground(130, 222, true)
      term(40, 262, "Vin", IN1); wire(47, 262, 215, 262, 215, 175, AX, 175)
      opamp(); output(420, true)
      local out = res.scope.traces[#res.scope.traces].s
      resV(420, AY, 210, "R LED", si(p[5], "Ω"))
      ledV(420, 210, 256, "LED", out[beam()] > (res.sup.vlow + res.sup.vhigh) / 2); ground(420, 256, true)
    end },

  { section = "comparators", id = "comparatorZener",
    genPos = { 250, 240 },
    params = { { "rzVcc", "2.2k", "Ω" }, { "vz", "5.1", "V" }, { "vinPeak", "8", "V" },
               { "frequency", "1k", "Hz" } },
    calc = function(p, vsat, vcc, sup)
      local vz, A = p[2], math.abs(p[3])
      local refAbs = math.min(vz, vcc)
      local ref = refAbs - sup.vmid                  -- (relative to the reference of the signal)
      local iz = math.max(0, (vcc - vz) / p[1])
      local duty = sup.dc and (A > refAbs and (A - refAbs) / A or 0)
                   or (ref >= A and 0 or (ref <= -A and 1 or 0.5 - math.asin(ref / A) / PI))
      local never = (sup.dc and A <= refAbs) or (not sup.dc and A <= ref)
      local r = { formula = "Vref = Vz    Iz = (Vcc − Vz) / Rz",
        lines = { { translate("result.refVz"), si(refAbs, "V"), true }, { translate("result.zenerCurrent"), si(iz, "A") },
                  { translate("result.zenerPower"), si(vz * iz, "W") },
                  { translate("result.outputHigh"), translate("value.percentOfTime", g3(duty * 100)) } },
        scope = timeScope(p[4], { { "Vin", IN1, sup.sine(p[3], p[4]) } },
                          function(t, v) return v[1] > ref and vsat or -vsat end, vsat,
                          { switching = true, levels = { { ref, "Vz" } } }) }
      if vcc <= vz then r.warn = translate("warn.vccBelowVz")
      elseif iz < 1e-3 then r.warn = translate("warn.zenerLowCurrent")
      elseif vz * iz > 0.4 then r.warn = translate("warn.zenerHighPower")
      elseif never then r.warn = translate("warn.vinNeverVz") end
      return r
    end,
    draw = function(p)
      vccRail(130, 18); resV(130, 18, 125, "Rz", si(p[1], "Ω")); dot(130, 125); wire(130, 125, AX, 125)
      zenerV(130, 125, 205, "DZ", si(p[2], "V"), true); ground(130, 205, true)
      term(40, 262, "Vin", IN1); wire(47, 262, 215, 262, 215, 175, AX, 175)
      opamp(); output(nil, true)
    end },

  { section = "comparators", id = "schmittZener",
    params = { { "r1Feedback", "47k", "Ω" }, { "r2Ground", "10k", "Ω" }, { "rOut", "1k", "Ω" },
               { "vz", "4.7", "V" }, { "vinPeak", "5", "V" } },
    genPos = { 60, 44 },
    refErr = function(p, sup) return { { "R2", sup.z(0) / p[2] } } end,
    calc = function(p, vsat, vcc, sup)
      local vo = math.min(vsat, p[4] + 0.7)
      local z0 = sup.z(0)
      local vt = vo * (p[2] + z0) / (p[1] + p[2] + z0)
      local iout = (vsat - vo) / p[3]
      local vin = sup.sine(p[5], 1000)
      local out = vo
      for i = 1, N do                              -- one period first: the state settles
        local v = vin((i - 1) / (N - 1) / 1000)
        if out > 0 and v > vt then out = -vo elseif out < 0 and v < -vt then out = vo end
      end
      local r = { formula = "Vo = ±(Vz + 0.7)    VT = ± Vo · R2 / (R1 + R2)",
        lines = { { translate("result.outputLevels"), "± " .. si(vo, "V"), true }, { translate("result.thresholds"), "± " .. si(vt, "V"), true },
                  { translate("result.hysteresis"), si(2 * vt, "V") }, { translate("result.currentRout"), si(iout, "A") } },
        scope = timeScope(1000, { { "Vin", IN1, vin } }, function(t, v)
          if out > 0 and v[1] > vt then out = -vo elseif out < 0 and v[1] < -vt then out = vo end
          return out
        end, vsat, { switching = true, levels = { { vt, "VT+" }, { -vt, "VT−" } } }) }
      if math.abs(p[5]) <= vt then r.warn = translate("warn.noSwitching")
      elseif vo >= vsat then r.warn = translate("warn.zenersUseless")
      elseif iout > 0.02 then r.warn = translate("warn.rOutTooSmall") end
      return r
    end,
    draw = function(p)
      term(40, 125, "Vin", IN1); wire(47, 125, AX, 125)
      wire(AX, 175, 228, 175); dot(228, 175)
      resH(100, 228, 175, "R2", si(p[2], "Ω")); ground(100, 175)
      wire(228, 175, 228, 258); resH(228, 500, 258, "R1", si(p[1], "Ω")); wire(500, 258, 500, AY)
      opamp()
      resH(AX + 100, 450, AY, "R out", si(p[3], "Ω"))
      wire(450, AY, 530, AY); dot(462, AY); dot(500, AY); term(536, AY, "Vout", OUT, true, true)
      zenerPair(462, AY, 232, "DZ1, DZ2", si(p[4], "V")); ground(462, 232)
    end },

  { section = "signal", id = "integrator", rin = function(p) return p[1] end,
    params = { { "r", "10k", "Ω" }, { "c", "10n", "F" }, { "vinSquare", "1", "V" }, { "frequency", "1k", "Hz" } },
    calc = function(p, vsat, vcc, sup)
      local rc, A, f = p[1] * p[2], p[3], p[4]
      if sup.dc then                               -- a constant level: the output is a ramp
        local slope = -(A - sup.vmid) / rc
        local lowRel, highRel = sup.vlow - sup.vmid, sup.vhigh - sup.vmid
        local tsat = slope < 0 and lowRel / slope or (slope > 0 and highRel / slope or math.huge)
        return { formula = "Vout = Vref − (Vin − Vref) · t / (R·C)",
          lines = { { "R·C", si(rc, "s"), true }, { translate("result.outputSlope"), si(slope, "V/s"), true },
                    { translate("result.timeToSaturation"), si(tsat, "s") },
                    { translate("result.unityGainFreq"), si(1 / (2 * PI * rc), "Hz") } },
          scope = timeScope(f, { { "Vin", IN1, sup.square(A, f) } }, function(t) return slope * t end, vsat) }
      end
      local vp = A / (4 * f * rc)
      local r = { formula = "Vout = −1 / (R·C) · ∫ Vin dt",
        lines = { { "R·C", si(rc, "s"), true }, { translate("result.voutPeakTriangle"), si(math.min(math.abs(vp), vsat), "V") },
                  { translate("result.unityGainFreq"), si(1 / (2 * PI * rc), "Hz") }, { translate("result.slope"), si(A / rc, "V/s") } },
        scope = timeScope(f, { { "Vin", IN1, sup.square(A, f) } }, function(t)
          local ph = (t * f) % 1
          return ph < 0.5 and (vp - 4 * vp * ph) or (-vp + 4 * vp * (ph - 0.5))
        end, vsat) }
      if math.abs(vp) > vsat then r.warn = translate("warn.saturatedRaise") end
      return r
    end,
    draw = function(p)
      term(40, 125, "Vin", IN1); resH(47, 200, 125, "R", si(p[1], "Ω")); wire(200, 125, AX, 125); dot(220, 125)
      wire(220, 125, 220, 60); capH(220, 400, 60, "C", si(p[2], "F")); wire(400, 60, 400, AY)
      wire(AX, 175, 232, 175, 232, 200); ground(232, 200)
      opamp(); output(400)
    end },

  { section = "signal", id = "differentiator",
    params = { { "r", "47k", "Ω" }, { "c", "10n", "F" }, { "vinTriangle", "1", "V" }, { "frequency", "1k", "Hz" } },
    calc = function(p, vsat, vcc, sup)
      local rc, A, f = p[1] * p[2], p[3], p[4]
      if sup.dc then                               -- a ramp 0 … A: the output is constant
        local slope = A * f / 2
        local out = -rc * slope
        return { formula = "Vout = Vref − R·C · dVin / dt",
          lines = { { "R·C", si(rc, "s"), true }, { translate("result.voutMinusVref"), si(out, "V"), true },
                    { translate("result.inputSlope"), si(slope, "V/s") },
                    { translate("result.unityGainFreq"), si(1 / (2 * PI * rc), "Hz") } },
          scope = timeScope(f, { { "Vin", IN1, sup.tri(A, f) } }, function() return out end, vsat) }
      end
      local vp = 4 * A * f * rc
      local r = { formula = "Vout = −R·C · dVin / dt",
        lines = { { "R·C", si(rc, "s"), true }, { translate("result.voutSquare"), "± " .. si(math.min(math.abs(vp), vsat), "V") },
                  { translate("result.unityGainFreq"), si(1 / (2 * PI * rc), "Hz") }, { translate("result.inputSlope"), si(4 * A * f, "V/s") } },
        scope = timeScope(f, { { "Vin", IN1, sup.tri(A, f) } }, function(t)
          return ((t * f) % 1 < 0.5) and -vp or vp
        end, vsat) }
      if math.abs(vp) > vsat then r.warn = translate("warn.saturatedLower") end
      return r
    end,
    draw = function(p)
      term(40, 125, "Vin", IN1); capH(47, 200, 125, "C", si(p[2], "F")); wire(200, 125, AX, 125); dot(220, 125)
      wire(220, 125, 220, 60); resH(220, 400, 60, "R", si(p[1], "Ω")); wire(400, 60, 400, AY)
      wire(AX, 175, 232, 175, 232, 200); ground(232, 200)
      opamp(); output(400)
    end },
}

-- Sallen-Key, equal components, gain K = 1 + Rb / Ra: Q = 1 / (3 − K).
local function sallenKey(hp)
  return {
    section = "filters", id = hp and "highPass" or "lowPass",
    params = { { "r", "10k", "Ω" }, { "c", "10n", "F" }, { "gainK", "1.586", "" } },
    genPos = { 40, 240 },
    refErr = function(p, sup)                    -- the shunt element goes to Vcc/2
      local f0 = 1 / (2 * PI * p[1] * p[2])
      if hp then return { { "R", sup.z(f0) / p[1] } } end
      return { { "C", sup.z(f0) * 2 * PI * f0 * p[2] } }   -- (z against the reactance of C)
    end,
    calc = function(p, vsat, vcc, sup)
      local f0, K = 1 / (2 * PI * p[1] * p[2]), p[3]
      local Q = K < 3 and 1 / (3 - K) or 1e6
      local r = { formula = "fc = 1 / (2π·R·C)    Q = 1 / (3 − K)",
        lines = { { translate("result.cutoffFreq"), si(f0, "Hz"), true }, { "Q", g3(Q), true },
                  { translate("result.passbandGain"), gainLine(K) },
                  { translate("result.gainResistors"), math.abs(K - 1) < 1e-9 and translate("value.followerNoRaRb") or
                                         translate("value.rbTimesRa", g3(K - 1)) } },
        scope = bodeScope(f0, Q, function(x) if hp then return -K * x * x, 0 end return K, 0 end, dB(K)) }
      if K < 1 then r.warn = translate("warn.kBelow1")
      elseif K >= 3 then r.warn = translate("warn.kAbove3") end
      if math.abs(K - 1.586) < 0.002 then r.lines[2][2] = g3(Q) .. "  (Butterworth)" end
      return r
    end,
    draw = function(p)
      AX = 330
      local R, C = si(p[1], "Ω"), si(p[2], "F")
      local series = hp and capH or resH
      local shunt = hp and resV or capV
      local sName, sVal = hp and "C" or "R", hp and C or R
      local hName, hVal = hp and "R" or "C", hp and R or C
      term(30, 175, "Vin", IN1)
      series(37, 155, 175, sName, sVal); dot(155, 175)
      series(155, 290, 175, sName, sVal); wire(290, 175, AX, 175); dot(290, 175)
      shunt(290, 175, 252, hName, hVal); ground(290, 252)
      -- feedback of the first node to the output
      if hp then resV(155, 40, 175, hName, hVal) else capV(155, 40, 175, hName, hVal) end
      wire(155, 40, 480, 40, 480, AY); dot(480, AY)
      -- gain network on the inverting input
      if math.abs(p[3] - 1) < 1e-9 then
        wire(AX, 125, 300, 125, 300, 85, 460, 85, 460, AY)
      else
        wire(AX, 125, 300, 125); dot(300, 125)
        wire(300, 125, 300, 85); resH(300, 460, 85, "Rb", si(math.max(0, p[3] - 1) * 1e4, "Ω")); wire(460, 85, 460, AY)
        resH(205, 300, 125, "Ra", "10 kΩ"); ground(205, 125)
      end
      dot(460, AY)
      opamp(); output()
    end }
end
DEFS[#DEFS + 1] = sallenKey(false)
DEFS[#DEFS + 1] = sallenKey(true)

DEFS[#DEFS + 1] = { section = "filters", id = "bandPass",
  params = { { "r1", "10k", "Ω" }, { "r2", "100k", "Ω" }, { "c", "10n", "F" } },
  genPos = { 40, 240 },
  calc = function(p, vsat, vcc, sup)
    local f0 = 1 / (2 * PI * p[3] * math.sqrt(p[1] * p[2]))
    local Q, G0 = 0.5 * math.sqrt(p[2] / p[1]), p[2] / (2 * p[1])
    return { formula = "f0 = 1 / (2π·C·√(R1·R2))    Q = ½·√(R2 / R1)",
      lines = { { translate("result.centreFreq"), si(f0, "Hz"), true }, { "Q", g3(Q), true },
                { translate("result.gainAtF0"), gainLine(-G0) }, { translate("result.bandwidth"), si(f0 / Q, "Hz") } },
      scope = bodeScope(f0, Q, function(x, q) return 0, -G0 * x / q end, dB(G0)) }
  end,
  draw = function(p)
    AX = 300
    local C = si(p[3], "F")
    term(30, 125, "Vin", IN1); resH(37, 160, 125, "R1", si(p[1], "Ω")); dot(170, 125)
    wire(160, 125, 170, 125); capH(170, 278, 125, "C", C); wire(278, 125, AX, 125); dot(286, 125)
    wire(286, 125, 286, 72); resH(286, 440, 72, "R2", si(p[2], "Ω")); wire(440, 72, 440, AY); dot(440, AY)
    wire(170, 125, 170, 28); capH(170, 470, 28, "", ""); wire(470, 28, 470, AY); dot(470, AY)
    label("C  " .. C, 360, 6, S.val, ui.F.s)
    wire(AX, 175, 276, 175, 276, 205); ground(276, 205)
    opamp(); output()
  end }

DEFS[#DEFS + 1] = { section = "filters", id = "bandStop",
  params = { { "r", "10k", "Ω" }, { "c", "100n", "F" } },
  genPos = { 360, 240 },
  refErr = function(p, sup) return { { "R/2", sup.z(1 / (2 * PI * p[1] * p[2])) / (p[1] / 2) } } end,
  calc = function(p, vsat, vcc, sup)
    local f0 = 1 / (2 * PI * p[1] * p[2])
    return { formula = "f0 = 1 / (2π·R·C)    Q = 0.25",
      lines = { { translate("result.notchFreq"), si(f0, "Hz"), true }, { "Q", translate("value.qPassiveTwinT") },
                { translate("result.rejectionAtF0"), translate("value.minusInfinity") }, { translate("result.bandwidth"), si(4 * f0, "Hz") } },
      scope = bodeScope(f0, 0.25, function(x) return 1 - x * x, 0 end, 0) }
  end,
  draw = function(p)
    AX = 300
    local R, C = si(p[1], "Ω"), si(p[2], "F")
    term(24, 150, "Vin", IN1); wire(31, 150, 50, 150); wire(50, 95, 50, 205); dot(50, 150)
    resH(50, 150, 95, "R", R); resH(150, 250, 95, "R", R); dot(150, 95)
    capV(150, 95, 140, "2C", si(2 * p[2], "F")); ground(150, 140)
    capH(50, 150, 205, "C", C); capH(150, 250, 205, "C", C); dot(150, 205)
    resV(150, 205, 248, "R/2", si(p[1] / 2, "Ω")); ground(150, 248)
    wire(250, 95, 250, 205); wire(250, 175, AX, 175); dot(250, 175)
    wire(AX, 125, 280, 125, 280, 56, 440, 56, 440, AY)
    opamp(); output(440)
  end }

-- ------------------------------------------------------------
-- The form in the current language (texts of its controls)
-- ------------------------------------------------------------
-- The items of the side bar (lib/formitems.lua): a section per group of
-- circuits, an item per circuit (its number in DEFS = its page).
local function sideItems()
  local t, sec = {}, nil
  for i, d in ipairs(DEFS) do
    if not sec or sec.key ~= d.section then
      sec = { name = translate("section." .. d.section), id = d.section, items = {}, key = d.section }
      t[#t + 1] = sec
    end
    sec.items[#sec.items + 1] = { name = translate("circuit." .. d.id .. ".short"), id = d.id }
  end
  for _, s in ipairs(t) do s.key = nil end
  return t
end

local CTL = {}                                   -- the controls of the form, by id
-- The texts of the form in the current language: by the id of the
-- controls (lib/i18n); the side bar is built from the circuits.
local function applyTexts(form)
  if not form then return end
  lang:translateForm(form)
  for _, c in ipairs(form.controls) do CTL[c.id] = c end
  if CTL.circuits then CTL.circuits.items = sideItems() end
  pcall(ui.setTitle, form.title)
end
-- ------------------------------------------------------------
-- Opening, each frame, actions
-- ------------------------------------------------------------
-- The "How it works" and "Design tips" pages: labels and read-only memos of
-- the form, filled from the language file. In the notes, a line is a
-- paragraph; "! ": a warning, shown in the orange label under the tips.
local function fillNotes(V, d, single, dc)
  local notes = lang:section("notes")
  local n = notes[d.id] or {}
  local name = translate("circuit." .. d.id .. ".name")
  V.howTitle = name .. "  —  " .. translate("ui.howItWorks")
  V.tipsTitle = name .. "  —  " .. translate("ui.designTips")
  V.howText = (n.how or ""):gsub("\n", "\n\n")
  local tips, warns = {}, {}
  local function add(text)
    for line in (text or ""):gmatch("[^\n]+") do
      if line:sub(1, 2) == "! " then warns[#warns + 1] = "⚠ " .. line:sub(3) else tips[#tips + 1] = line end
    end
  end
  add(n.tips)
  local sn = notes[dc and "singleDc" or "single"]
  if single and sn then                          -- what changes with a single supply
    tips[#tips + 1] = "—  " .. translate(dc and "ui.singleSupplyDc" or "ui.singleSupply") .. "  —"
    add(sn.tips)
  end
  V.tipsText = table.concat(tips, "\n\n")
  V.tipsWarn = table.concat(warns, "\n\n")                -- (a memo, under its orange title)
  V.tipsWarnTitle = #warns > 0 and translate("ui.warnings") or ""
end

local function loadCircuit(V, i)
  local d = DEFS[i]
  local st = V.store[i]
  for k = 1, 5 do
    local pdef = d.params[k]
    V["p" .. k] = pdef and st[k] or ""
    V["l" .. k] = pdef and (translate("param." .. pdef[1]) .. (pdef[3] ~= "" and ("  (" .. pdef[3] .. ")") or "")) or ""
  end
  V.nParams = #d.params
  V.desc = translate("circuit." .. d.id .. ".name") .. "  —  " .. translate("circuit." .. d.id .. ".desc")
  V.key = nil
end

local function setLanguage(V, i, nosave)
  if not lang:use(i, nosave) then return end
  V.langIdx, V.langCode = lang:index(), lang:code()
  applyTexts(V.form)
  if V.store then loadCircuit(V, V.circuit) end
end

function F.onOpen(V, args, w)
  V.form = w and w.form
  V.store = {}
  for i, d in ipairs(DEFS) do
    V.store[i] = {}
    for k, pdef in ipairs(d.params) do V.store[i][k] = pdef[2] end
  end
  V.circuit = V.circuit or 1
  V.vcc = V.vcc or "15"
  V.supplyMode = V.supplyMode or 1
  V.rdiv, V.cdec = V.rdiv or "10k", V.cdec or "100u"
  V.couplingMode, V.vref = V.couplingMode or 1, V.vref or "0"
  V.cin, V.cout = V.cin or "1u", V.cout or "10u"
  if V.r2r == nil then V.r2r = false end
  -- languages: the files of the langs folder, the last one chosen
  local dir = (V.form and V.form._dir) or (args and args.dir) or ""
  lang = I18n.new{ dir = dir .. "langs/", default = (args and args.lang) or "en", config = ui.config }
  V.langNames = lang:names()
  if #V.langNames == 0 then V.langNames = { "English" } end
  setLanguage(V, lang:index() or 1, true)
  -- themes: the list of lib/skin, the current one (saved in [theme] of ui.config)
  V.themeNames, V.themeIdx = ui.themeNames(), ui.theme.index
  loadCircuit(V, V.circuit)
end
function F.langChanged(V, c, idx) setLanguage(V, idx) end
function F.themeChanged(V, c, idx) ui.setTheme(idx); V.themeIdx = ui.theme.index end

function F.circuitChanged(V, c, new, old)
  if old and DEFS[old] then
    for k = 1, #DEFS[old].params do V.store[old][k] = V["p" .. k] end
  end
  loadCircuit(V, new)
end

function F.paramChanged(V) V.key = nil end

-- Each frame: the parameters read, the results computed again when
-- something changed.
-- The labels of the parameters (DC coupling: the AC inputs become ramps
-- or steps, from 0 V).
local DC_LABEL = { vinPeak = "vinMaxRamp", v1Peak = "v1MaxRamp", vinSquare = "vinStep", vinTriangle = "vinMaxRamp" }
local function setLabels(V, d, dc)
  for k = 1, 5 do
    local pdef = d.params[k]
    local name = pdef and ((dc and DC_LABEL[pdef[1]]) or pdef[1])
    V["l" .. k] = pdef and (translate("param." .. name) .. (pdef[3] ~= "" and ("  (" .. pdef[3] .. ")") or "")) or ""
  end
end

function F.onFrame(V, w)
  local isSingle = (V.supplyMode or 1) >= 2
  local isDC = isSingle and V.couplingMode == 2
  if CTL.l_vcc then CTL.l_vcc.text = isSingle and translate("ui.voltageSingle") or translate("ui.voltageSym") end
  V.divPage = isSingle and 2 or 1
  V.vrefPage = isDC and 2 or (isSingle and 3 or 1)          -- (DC: Vref; AC: Cin / Cout)
  local d = DEFS[V.circuit] or DEFS[1]
  V.nParams = #d.params
  local st = V.store[V.circuit]
  local texts = {}
  for k = 1, #d.params do st[k] = V["p" .. k]; texts[k] = st[k] or "" end
  local key = table.concat({ V.circuit, table.concat(texts, "|"), tostring(V.vcc), tostring(V.langCode),
                             tostring(V.supplyMode), tostring(V.rdiv), tostring(V.cdec), tostring(V.couplingMode),
                             tostring(V.vref), tostring(V.r2r), tostring(V.cin), tostring(V.cout) }, "|")
  if key == V.key then return end
  V.key = key
  setLabels(V, d, isDC)
  fillNotes(V, d, isSingle, isDC)
  local p, bad = {}, nil
  for k, pdef in ipairs(d.params) do
    p[k] = parseSI(texts[k])
    if not p[k] then bad = bad or translate("param." .. pdef[1])
    elseif pdef[3] == "Ω" or pdef[3] == "F" or pdef[1] == "frequency" then
      if p[k] <= 0 then bad = bad or translate("param." .. pdef[1]) end
    end
  end
  local vcc = parseSI(V.vcc)
  if not vcc or vcc <= 0 then bad = bad or translate("ui.supply") end
  local single, buffered, dc = isSingle, V.supplyMode == 3, isDC
  local rdiv, cdec = parseSI(V.rdiv), parseSI(V.cdec)
  local vref = 0
  if dc then vref = parseSI(V.vref) end          -- (nil: not a value)
  if single then
    if not rdiv or rdiv <= 0 then bad = bad or translate("ui.dividerR") end
    if not cdec or cdec <= 0 then bad = bad or translate("ui.cDec") end
    if dc and (not vref or vref < 0 or (vcc and vref >= vcc)) then bad = bad or "Vref" end
  end
  local cin, cout = parseSI(V.cin), parseSI(V.cout)           -- (the coupling capacitors: AC only)
  if single and not dc then
    if not cin or cin <= 0 then bad = bad or "Cin" end
    if not cout or cout <= 0 then bad = bad or "Cout" end
  end
  if bad then
    V.paramMsg = "✗ " .. translate("warn.notValid", bad)
    return                                       -- (the last results stay on screen)
  end
  -- Supply: symmetrical (±Vcc, signal reference 0 V), single AC (0 / +Vcc,
  -- signal reference Vcc/2, coupling capacitors) or single DC (direct,
  -- reference Vref). The circuits compute relative to the reference; the
  -- output is limited to the rails less a margin (1.5 V, 50 mV
  -- rail-to-rail), not always the same on both sides (CLIP); the scope
  -- shows absolute voltages.
  local margin = V.r2r and 0.05 or 1.5
  local vmid = single and (dc and vref or vcc / 2) or 0
  local lowAbs, highAbs = single and margin or -(vcc - margin), vcc - margin
  if highAbs - lowAbs < 0.4 then lowAbs, highAbs = vmid - 0.2, vmid + 0.2 end
  CLIP = { lowAbs - vmid, highAbs - vmid }
  local vsat = math.max(highAbs - vmid, vmid - lowAbs, 0.2)
  local sup = { single = single, buffered = buffered, dc = dc, ac = single and not dc, vmid = vmid, vref = vref,
                rdiv = rdiv, cdec = cdec, cin = cin, cout = cout, vlow = lowAbs, vhigh = highAbs, margin = margin }
  -- The reference source, seen from the circuit: R/2 of the divider in
  -- parallel with the decoupling capacitor (at the frequency f; 0: DC).
  -- Buffered, symmetrical supply or Vref = 0 V (the ground): none.
  local rth = (single and not buffered and vmid > 0) and rdiv / 2 or 0
  sup.rth = rth
  function sup.z(f)
    if rth == 0 then return 0 end
    if not f or f <= 0 then return rth end
    local wc = 2 * PI * f * cdec * rth
    return rth / math.sqrt(1 + wc * wc)
  end
  -- The input signals, relative to the reference. DC coupling: a sine
  -- becomes a ramp from 0 V to its maximum (over the 2 periods shown), a
  -- square wave a step (a constant level), a triangle a ramp.
  function sup.sine(A, f)
    if dc then return function(t) return A * t * f / 2 - vmid end end
    return sine(A, f)
  end
  function sup.square(A, f)
    if dc then return function() return A - vmid end end
    return square(A, f)
  end
  function sup.tri(A, f) if dc then return sup.sine(A, f) end return triangle(A, f) end
  function sup.const(v) return const(dc and v - vmid or v) end
  local ok, res = pcall(d.calc, p, vsat, vcc, sup)
  CLIP = nil
  if not ok then
    V.paramMsg = "✗ " .. tostring(res)
    return
  end
  local s = res.scope
  s.railHi, s.railLo = highAbs, lowAbs
  if single and s.kind == "time" then
    for _, t in ipairs(s.traces) do
      for i = 1, #t.s do t.s[i] = t.s[i] + vmid end
    end
    s.levels = s.levels or {}
    for _, l in ipairs(s.levels) do l[1] = l[1] + vmid end
    if vmid > 0 then table.insert(s.levels, 1, { vmid, dc and "Vref" or "Vcc/2" }) end
    -- the inputs of a single supply op-amp must stay between 0 and +Vcc
    for k = 1, #s.traces - 1 do
      for _, v in ipairs(s.traces[k].s) do
        if v < -0.05 or v > vcc + 0.05 then
          res.warn = res.warn or translate("warn.inputOutOfRange")
          break
        end
      end
    end
    -- AC: the coupling capacitors are high-pass filters (Cin with the input
    -- resistance of the circuit, else a 100 kΩ bias; Cout with a 10 kΩ load)
    if sup.ac then
      local f = 2 / s.T
      local rIn = d.rin and d.rin(p) or 100e3
      res.fcIn, res.fcOut = 1 / (2 * PI * rIn * cin), 1 / (2 * PI * 10e3 * cout)
      local fc = math.max(res.fcIn, res.fcOut)
      if fc > f / 10 and not res.warn then res.warn = translate("warn.couplingHigh", si(fc, "Hz"), si(f, "Hz")) end
    end
    -- DC: the output would have to go below 0 V (impossible), or only
    -- below the margin of the op-amp (a rail-to-rail one reaches it)
    if dc and s.rawMin and not res.warn then
      if s.rawMin + vmid < -0.01 then
        res.warn = vref == 0 and
          translate("warn.belowZeroGiveRef")
          or translate("warn.belowZeroRaiseVref")
      elseif s.clipLow and not V.r2r then
        res.warn = translate("warn.railToRail", si(lowAbs, "V"))
      end
    end
  end
  -- the error added by the reference source to the components connected to it
  if rth > 0 and d.refErr and not res.warn then
    for _, e in ipairs(d.refErr(p, sup)) do
      if e[2] > 0.01 then
        res.warn = translate("warn.refSource", g3(e[2] * 100), e[1])
        break
      end
    end
  end
  res.p, res.vsat, res.def, res.sup = p, vsat, d, sup
  V.res = res
  if res.warn then
    V.paramMsg = "⚠ " .. res.warn
  elseif dc then
    V.paramMsg = translate("msg.singleDc", si(vref, "V"),
                           si(lowAbs, "V"), si(highAbs, "V"))
  elseif single then
    V.paramMsg = translate("msg.single", si(vmid, "V"),
                   buffered and translate("value.zeroOhmBuffered") or (si(rth, "Ω") .. " ‖ " .. si(cdec, "F")),
                   si(lowAbs, "V"), si(highAbs, "V"))
    if res.fcIn then V.paramMsg = V.paramMsg .. translate("msg.coupling", si(res.fcIn, "Hz"), si(res.fcOut, "Hz")) end
  else
    V.paramMsg = translate("msg.symmetrical", si(highAbs, "V"))
  end
end
-- ------------------------------------------------------------
-- The schematic and the results
-- ------------------------------------------------------------
function F.drawSchematic(V, c, x1, y1, x2, y2, pid)
  local P = ui.P
  local bg = dark(P.inner, 0.2)
  ui.box(x1, y1, x2, y2, light(P.inner, 0.04), bg, P.border, 12)
  for gx = x1 + 12, x2 - 296, 20 do                -- graph paper
    for gy = y1 + 12, y2 - 8, 20 do ui.rect(gx, gy, gx + 1, gy + 1, mix(bg, P.text, 0.09)) end
  end
  local res = V.res
  if not res then return end
  -- the 580 x 285 drawing, scaled to the place left of the results card
  S.k = math.max(0.8, math.min((x2 - x1 - 320) / 580, (y2 - y1 - 14) / 285))
  S.ox, S.oy, S.bg = x1 + 18, y1 + 6, bg
  S.wire, S.text, S.val, S.dim = mix(P.text, bg, 0.2), P.text, mix(P.accent, WHITE, 0.35), P.dim
  S.accent = P.accent
  S.bodyTop, S.bodyBot, S.edge = light(bg, 0.12), dark(bg, 0.2), mix(P.accent, P.text, 0.3)
  S.cap = mix(P.accent, WHITE, 0.25)
  local sup = res.sup or {}
  S.single, S.ac = sup.single, sup.ac
  S.capValues = sup.ac and { Cin = sup.cin, Cout = sup.cout } or nil      -- (shown next to Cin / Cout)
  -- the reference of the signal: Vcc/2 (AC), Vref (DC), or the ground
  S.refName = sup.single and (sup.dc and (sup.vref > 0 and "Vref" or nil) or "Vcc/2") or nil
  S.caps, S.refUsed = {}, false
  AX = 260
  res.def.draw(res.p, res)
  couplingCaps()
  -- the generator of the reference: only when the circuit uses it (a part
  -- tied to it), or when an input comes through Cin (biased to Vcc/2)
  local inputCap = false
  for _, cp in ipairs(S.caps) do if cp[3] == "Cin" then inputCap = true end end
  if S.refName and (S.refUsed or inputCap) then
    local g = res.def.genPos or { 330, 236 }
    vccHalf(g[1], g[2], res.sup)
  end
  ui.animate(30)                                  -- (the LED blinks with the beam of the scope)

  -- results (a card on the right)
  local rx1, ry1, rx2, ry2 = x2 - 282, y1 + 12, x2 - 12, y2 - 12
  ui.box(rx1, ry1, rx2, ry2, mix(P.panTop, bg, 0.6), mix(P.panBot, bg, 0.7), mix(P.border, P.accent, 0.3), 10)
  ui.text(ui.fitText(translate("circuit." .. res.def.id .. ".name"), rx2 - rx1 - 28, ui.F.t), rx1 + 14, ry1 + 18, P.text, ui.F.t)
  ui.text(ui.fitText(res.formula, rx2 - rx1 - 28, ui.F.i), rx1 + 14, ry1 + 42, mix(P.accent, WHITE, 0.3), ui.F.i)
  local y = ry1 + 72
  for _, l in ipairs(res.lines) do
    local f = l[3] and "Segoe UI, Bold 12" or ui.F.n
    ui.text(l[1], rx1 + 14, y, P.dim, ui.F.s)
    ui.text(ui.fitText(l[2], rx2 - rx1 - 28, f), rx1 + 14, y + 17, l[3] and P.text or mix(P.text, P.dim, 0.3), f)
    y = y + 44
  end
  local warn = res.warn or (res.scope.clipped and translate("warn.clipped"))
  if warn then
    local wc = { 255, 120, 90 }
    ui.box(rx1 + 10, ry2 - 34, rx2 - 10, ry2 - 8, mix(wc, bg, 0.8), mix(wc, bg, 0.88), mix(wc, bg, 0.4), 8)
    ui.text(ui.fitText("⚠ " .. warn, rx2 - rx1 - 36, ui.F.s), rx1 + 18, ry2 - 21, light(wc, 0.3), ui.F.s)
  end
end

-- ------------------------------------------------------------
-- The oscilloscope / Bode plot
-- ------------------------------------------------------------
local function dashH(xa, xb, y, col)
  local x = xa
  while x < xb do ui.line(x, y, math.min(x + 6, xb), y, col) x = x + 11 end
end
local function dashV(x, ya, yb, col)
  local y = ya
  while y < yb do ui.line(x, y, x, math.min(y + 6, yb), col) y = y + 11 end
end
local function trace(xs, ys, col, bg)
  for i = 1, #xs - 1 do ui.line(xs[i], ys[i], xs[i + 1], ys[i + 1], mix(col, bg, 0.72), 5) end
  for i = 1, #xs - 1 do ui.line(xs[i], ys[i], xs[i + 1], ys[i + 1], col, 2) end
end
local function nice(x)                           -- 1, 2, 5 × 10^n just above x
  local e = 10 ^ math.floor(math.log(x, 10))
  for _, m in ipairs({ 1, 2, 5, 10 }) do if m * e >= x * 0.999 then return m * e end end
  return 10 * e
end

local function readout(px, py, lines, x1, x2)    -- a small box of values near the cursor
  local P = ui.P
  local w = 0
  for _, l in ipairs(lines) do w = math.max(w, ui.textWidth(l[1], ui.F.s)) end
  local bx = px + 12
  if bx + w + 18 > x2 then bx = px - w - 30 end
  local by = py
  ui.box(bx, by, bx + w + 18, by + 8 + #lines * 16, mix(P.panTop, BLACK, 0.3), mix(P.panBot, BLACK, 0.4), P.border, 6)
  for i, l in ipairs(lines) do ui.text(l[1], bx + 9, by + 4 + i * 16 - 8, l[2] or P.text, ui.F.s) end
end

function F.drawScope(V, c, x1, y1, x2, y2, pid)
  local P = ui.P
  local scr = { 8, 16, 14 }
  ui.box(x1, y1, x2, y2, mix(P.panTop, BLACK, 0.2), mix(P.panBot, BLACK, 0.3), P.border, 12)
  local px1, py1, px2, py2 = x1 + 46, y1 + 30, x2 - 14, y2 - 44
  ui.box(px1 - 4, py1 - 4, px2 + 4, py2 + 4, scr, dark(scr, 0.4), mix(P.border, BLACK, 0.3), 6)
  local res = V.res
  if not res then return end
  local s = res.scope
  local grid, axis = mix(scr, { 90, 160, 130 }, 0.22), mix(scr, { 90, 160, 130 }, 0.42)
  for i = 0, 10 do
    local x = px1 + (px2 - px1) * i / 10
    ui.line(x, py1, x, py2, i == 5 and axis or grid)
  end
  for j = 0, 8 do
    local y = py1 + (py2 - py1) * j / 8
    ui.line(px1, y, px2, y, j == 4 and axis or grid)
  end
  local hotId = pid .. ":plot"
  ui.area(hotId, px1, py1, px2, py2)
  local mx, my = ui.mouse()
  local hot = ui.hot(hotId)

  if s.kind == "time" then
    ui.text(translate("ui.oscilloscope"), x1 + 14, y1 + 15, P.text, ui.F.b)
    local vmax = 0
    for _, t in ipairs(s.traces) do for _, v in ipairs(t.s) do vmax = math.max(vmax, math.abs(v)) end end
    local vdiv = nice(math.max(vmax, 0.01) * 1.15 / 4)
    local mid, dy = (py1 + py2) / 2, (py2 - py1) / 8
    local function Yv(v) return mid - v / vdiv * dy end
    ui.text(si(vdiv, "V") .. "/div    " .. si(s.T / 10, "s") .. "/div", x2 - 14, y1 + 15, P.dim, ui.F.s, "r")
    for j = 0, 8, 2 do
      ui.text(g3((4 - j) * vdiv), px1 - 8, py1 + j * dy, P.dim, ui.F.s, "r")
    end
    local xs = {}
    for i = 1, N do xs[i] = px1 + (px2 - px1) * (i - 1) / (N - 1) end
    ui.withClip(px1, py1, px2, py2, function()
      local rail = { 220, 80, 80 }
      local hi, lo = s.railHi or s.vsat, s.railLo or -s.vsat
      if math.max(math.abs(hi), math.abs(lo)) / vdiv <= 4 then
        dashH(px1, px2, Yv(hi), mix(rail, scr, 0.3)); dashH(px1, px2, Yv(lo), mix(rail, scr, 0.3))
        ui.text("Vsat+", px2 - 4, Yv(hi) - 8, mix(rail, scr, 0.2), ui.F.s, "r")
        ui.text("Vsat−", px2 - 4, Yv(lo) + 8, mix(rail, scr, 0.2), ui.F.s, "r")
      end
      for _, l in ipairs(s.levels or {}) do
        dashH(px1, px2, Yv(l[1]), mix(IN2, scr, 0.25))
        ui.text(l[2], px1 + 6, Yv(l[1]) - 8, IN2, ui.F.s)
      end
      for _, t in ipairs(s.traces) do
        local ys = {}
        for i = 1, N do ys[i] = Yv(t.s[i]) end
        trace(xs, ys, t.color, scr)
      end
      -- the beam: a bright point running along the traces
      local k = beam()
      for _, t in ipairs(s.traces) do
        ui.circle(xs[k], Yv(t.s[k]), 6, mix(t.color, scr, 0.6))
        ui.circle(xs[k], Yv(t.s[k]), 3, light(t.color, 0.6))
      end
      ui.animate(30)
    end)
    -- legend
    local lx = px1
    for _, t in ipairs(s.traces) do
      local lo, hi = math.huge, -math.huge
      for _, v in ipairs(t.s) do lo, hi = math.min(lo, v), math.max(hi, v) end
      local txt = t.name .. "  " .. (hi - lo < 1e-9 and si(hi, "V") .. " DC" or si(hi - lo, "V") .. "pp")
      ui.box(lx, y2 - 30, lx + 14, y2 - 16, t.color, dark(t.color, 0.3), nil, 4)
      ui.text(txt, lx + 20, y2 - 23, P.text, ui.F.s)
      lx = lx + 34 + ui.textWidth(txt, ui.F.s)
    end
    if hot and mx >= px1 and mx <= px2 then
      local i = math.floor((mx - px1) / (px2 - px1) * (N - 1) + 0.5) + 1
      ui.line(mx, py1, mx, py2, mix(P.text, scr, 0.4))
      local lines = { { "t = " .. si(s.T * (i - 1) / (N - 1), "s"), P.dim } }
      for _, t in ipairs(s.traces) do lines[#lines + 1] = { t.name .. " = " .. si(t.s[i], "V"), t.color } end
      readout(mx, py1 + 6, lines, x1, px2)
    end
  else
    local title = translate("ui.bodePlot")
    ui.text(title, x1 + 14, y1 + 15, P.text, ui.F.b)
    local gx = x1 + 30 + ui.textWidth(title, ui.F.b)
    local gt = translate("ui.gainDb")
    ui.text(gt, gx, y1 + 15, OUT, ui.F.s)
    ui.text(translate("ui.phaseDeg"), gx + 14 + ui.textWidth(gt, ui.F.s), y1 + 15, PHASE, ui.F.s)
    local top = math.ceil((s.ref + 12) / 10) * 10
    local bot = top - 80
    local function Yd(d) return py1 + (top - math.max(bot, math.min(top, d))) / 80 * (py2 - py1) end
    local function Yp(ph) return py1 + (180 - ph) / 360 * (py2 - py1) end
    local fa, fb = s.f0 / 100, s.f0 * 100
    local function Xf(f) return px1 + math.log(f / fa, 10) / 4 * (px2 - px1) end
    for j = 0, 8, 2 do ui.text(tostring(top - j * 10), px1 - 8, py1 + j * (py2 - py1) / 8, P.dim, ui.F.s, "r") end
    ui.withClip(px1, py1, px2, py2, function()
      local d0 = 10 ^ math.floor(math.log(fa, 10))         -- minor lines of the log scale
      for dec = 0, 5 do
        for m = 2, 9 do
          local f = d0 * 10 ^ dec * m
          if f > fa and f < fb then ui.line(Xf(f), py1, Xf(f), py2, mix(grid, scr, 0.5)) end
        end
      end
      dashV(Xf(s.f0), py1, py2, mix(IN1, scr, 0.3))
      dashH(px1, px2, Yd(s.ref - 3), mix(IN2, scr, 0.4))
      ui.text("−3 dB", px1 + 6, Yd(s.ref - 3) - 8, IN2, ui.F.s)
      local xs, ys, yp = {}, {}, {}
      for i, pt in ipairs(s.pts) do xs[i], ys[i], yp[i] = Xf(pt.f), Yd(pt.db), Yp(pt.ph) end
      trace(xs, yp, PHASE, scr)
      trace(xs, ys, OUT, scr)
    end)
    for dec = 0, 4 do
      local f = fa * 10 ^ dec
      ui.text(si(f, "Hz"), px1 + (px2 - px1) * dec / 4, py2 + 14, P.dim, ui.F.s, "c")
    end
    ui.text("f0 = " .. si(s.f0, "Hz"), x2 - 14, y1 + 15, IN1, ui.F.s, "r")
    if hot and mx >= px1 and mx <= px2 then
      local f = fa * 10 ^ ((mx - px1) / (px2 - px1) * 4)
      local best = s.pts[1]
      for _, pt in ipairs(s.pts) do if math.abs(pt.f - f) < math.abs(best.f - f) then best = pt end end
      ui.line(mx, py1, mx, py2, mix(P.text, scr, 0.4))
      ui.circle(Xf(best.f), Yd(best.db), 4, OUT)
      readout(mx, py1 + 6, { { "f = " .. si(best.f, "Hz"), P.dim }, { translate("ui.gain") .. " " .. g3(best.db) .. " dB", OUT },
                             { translate("ui.phase") .. " " .. g3(best.ph) .. "°", PHASE } }, x1, px2)
    end
  end
end

-- (for tests)
F._parseSI, F._si, F._DEFS = parseSI, si, DEFS
function F._listLangs(dir) return I18n.list(dir .. "langs/") end

return F
