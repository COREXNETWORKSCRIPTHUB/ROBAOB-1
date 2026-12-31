--
-- Protected with Roblox Script Obfuscator
-- Generated: 2026-12-31
-- This script has been obfuscated for distribution.
--

local _dtumuTable = {["A"] = 0, ["B"] = 1, ["C"] = 2, ["D"] = 3, ["E"] = 4, ["F"] = 5, ["G"] = 6, ["H"] = 7, ["I"] = 8, ["J"] = 9, ["K"] = 10, ["L"] = 11, ["M"] = 12, ["N"] = 13, ["O"] = 14, ["P"] = 15, ["Q"] = 16, ["R"] = 17, ["S"] = 18, ["T"] = 19, ["U"] = 20, ["V"] = 21, ["W"] = 22, ["X"] = 23, ["Y"] = 24, ["Z"] = 25, ["a"] = 26, ["b"] = 27, ["c"] = 28, ["d"] = 29, ["e"] = 30, ["f"] = 31, ["g"] = 32, ["h"] = 33, ["i"] = 34, ["j"] = 35, ["k"] = 36, ["l"] = 37, ["m"] = 38, ["n"] = 39, ["o"] = 40, ["p"] = 41, ["q"] = 42, ["r"] = 43, ["s"] = 44, ["t"] = 45, ["u"] = 46, ["v"] = 47, ["w"] = 48, ["x"] = 49, ["y"] = 50, ["z"] = 51, ["0"] = 52, ["1"] = 53, ["2"] = 54, ["3"] = 55, ["4"] = 56, ["5"] = 57, ["6"] = 58, ["7"] = 59, ["8"] = 60, ["9"] = 61, ["+"] = 62, ["/"] = 63}
local function _dtumu(s)
    local bytes = {}
    local buffer, bits = 0, 0
    for i = 1, #s do
        local ch = s:sub(i, i)
        if ch == "=" then break end
        local val = _dtumuTable[ch]
        if val ~= nil then
            buffer = bit32.bor(bit32.lshift(buffer, 6), val)
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                bytes[#bytes + 1] = bit32.band(bit32.rshift(buffer, bits), 0xFF)
            end
        end
    end
    local key = "rqbitgiravlq"
    local out = {}
    for i = 1, #bytes do
        local k = key:byte(((i - 1) % #key) + 1)
        out[i] = string.char(bit32.bxor(bytes[i], k))
    end
    return table.concat(out)
end
local Players, RunService, UIS, TS = game:GetService(_dtumu("Ih0DEBEVGg==")), game:GetService(_dtumu("IAQMOhEVHxsCEw==")), game:GetService(_dtumu("JwIHGz0JGQcVJQkDBBgBDA==")), game:GetService(_dtumu("JgYHDBo0DAAXHw8U"))
local plr = Players.LocalPlayer
if not plr then return end
local parentGui = (pcall(function() return gethui and gethui() end) and gethui()) or plr:WaitForChild(_dtumu("Ih0DEBEVLgcI"))
local old = parentGui:FindFirstChild(_dtumu("ID4gKDslNiRQ"))
if old then pcall(function() old:Destroy() end) end
local MAP_NAME, OFFSET_Y = _dtumu("ksnjiczVicrCltTkksjqiczKicrLltTIksjriczEicrRltXxksn4iczTicr1ltXxksnFiczCicrTVjeRytyC0cWH0deBzvORy/mC0cY6"), (105 - 39)
local S = {min=false, floatLocked=false, spdOn=false, spd=(43 - 19), invisOn=false, topOn=false, floatTopOn=false, floatVis=true, savedCF=nil, topCF=nil, pad=nil, comboPad=nil, target=nil, comboOn=false, behindUntil=0, lockedY=nil, targetBaseY=nil, invisCache={}, refreshAll=nil, rebuildList=nil, relayout=nil, centerUI=nil}
local function corner(_v1, _v2) local _v3 = Instance.new(_dtumu("JzghBgYJDAA=")) _v3.CornerRadius = UDim.new(0, _v2 or (3 - 1)) _v3.Parent = _v1 end
local function stroke(_v4, _v5) local _v6 = Instance.new(_dtumu("JzgxHQYIAhc=")) _v6.Color = Color3.fromRGB((105 - 20),(119 - 31),(191 - 93)) _v6.Thickness = _v5 or 1 _v6.Transparency = 0.3 _v6.Parent = _v4 end
local function makeDraggable(_v7, _v8, _v9, _va)
_v8 = _v8 or _v7
local _vb, _vc, _vd, _ve = false, nil, nil, nil
local function _vf(_vk)
if not _vb or not _vd or not _ve or (_va and _va()) then return end
local _vl, _vm = _vk.Position - _vd, (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new((1709 - 429),(747 - 27)))
local _vn, _vo = _v7.AnchorPoint.X * _v7.AbsoluteSize.X, _v7.AnchorPoint.Y * _v7.AbsoluteSize.Y
_v7.Position = UDim2.fromOffset(math.clamp(_ve.X.Offset+_vl.X, _vn, math.max(_vn, _vm.X-_v7.AbsoluteSize.X+_vn)), math.clamp(_ve.Y.Offset+_vl.Y, _vo, math.max(_vo, _vm.Y-_v7.AbsoluteSize.Y+_vo)))
end
_v8.InputBegan:Connect(function(_vp)
if _va and _va() then return end
if _vp.UserInputType == Enum.UserInputType.MouseButton1 or _vp.UserInputType == Enum.UserInputType.Touch then
_vb, _vc, dragStart = true, _vp, _vp.Position
_ve = UDim2.fromOffset(_v7.AbsolutePosition.X + _v7.AnchorPoint.X*_v7.AbsoluteSize.X, _v7.AbsolutePosition.Y + _v7.AnchorPoint.Y*_v7.AbsoluteSize.Y)
_vp.Changed:Connect(function() if _vp.UserInputState == Enum.UserInputState.End then _vb = false end end)
end
end)
_v8.InputChanged:Connect(function(_vq) if _vq.UserInputType == Enum.UserInputType.MouseMovement or _vq.UserInputType == Enum.UserInputType.Touch then _vc = _vq end end)
UIS.InputChanged:Connect(function(_vr) if _vb and (_vr == _vc or _vr.UserInputType == Enum.UserInputType.MouseMovement or _vr.UserInputType == Enum.UserInputType.Touch) then _vf(_vr) end end)
if _v9 then _v7.Position = _v9 end
end
local gui = Instance.new(_dtumu("IRIQDBEJLgcI")) gui.Name = _dtumu("ID4gKDslNiRQ") gui.ResetOnSpawn = false gui.DisplayOrder = (1000002 - 3) gui.Parent = parentGui
local frame = Instance.new(_dtumu("NAMDBBE=")) frame.AnchorPoint = Vector2.new(0.5,0.5) frame.Size = UDim2.fromOffset((702 - 230),(441 - 153)) frame.Position = UDim2.new(0.5,0,0.5,0) frame.BackgroundColor3 = Color3.fromRGB((23 - 11),(21 - 9),(24 - 9)) frame.BorderSizePixel = 0 frame.ClipsDescendants = true frame.Active = true frame.Parent = gui corner(frame,(4 - 1)) stroke(frame,1)
local top = Instance.new(_dtumu("NAMDBBE=")) top.Size = UDim2.new(1,0,0,(74 - 32)) top.BackgroundColor3 = Color3.fromRGB((42 - 18),(27 - 3),(48 - 20)) top.BorderSizePixel = 0 top.Active = true top.ZIndex = (7 - 2) top.Parent = frame makeDraggable(frame, top)
local title = Instance.new(_dtumu("JhQaHTgGCxcN")) title.Size = UDim2.new(1,-(313 - 129),1,0) title.Position = UDim2.fromOffset((23 - 11),0) title.BackgroundTransparency = 1 title.Text = MAP_NAME title.TextColor3 = Color3.fromRGB((310 - 85),(446 - 219),(459 - 226)) title.TextSize = (23 - 10) title.Font = Enum.Font.GothamMedium title.TextXAlignment = Enum.TextXAlignment.Left title.TextTruncate = Enum.TextTruncate.AtEnd title.ZIndex = (8 - 2) title.Parent = top
local lockBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) lockBtn.Size = UDim2.fromOffset((104 - 38),(46 - 22)) lockBtn.Position = UDim2.new(1,-(174 - 28),0.5,-(14 - 2)) lockBtn.BackgroundColor3 = Color3.fromRGB((67 - 31),(50 - 12),(50 - 6)) lockBtn.Text = _dtumu("ksnHic3gicrMltTwksn5iczficvpltTQSB4EDw==") lockBtn.TextColor3 = Color3.fromRGB((298 - 83),(243 - 25),(294 - 68)) lockBtn.TextSize = (14 - 3) lockBtn.Font = Enum.Font.GothamMedium lockBtn.BorderSizePixel = 0 lockBtn.ZIndex = (11 - 5) lockBtn.Parent = top corner(lockBtn,(4 - 2))
local minBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) minBtn.Size = UDim2.fromOffset((42 - 10),(45 - 21)) minBtn.Position = UDim2.new(1,-(101 - 27),0.5,-(24 - 12)) minBtn.BackgroundColor3 = Color3.fromRGB((75 - 33),(84 - 42),(59 - 11)) minBtn.Text = _dtumu("Xw==") minBtn.TextColor3 = Color3.fromRGB((389 - 154),(351 - 116),(383 - 143)) minBtn.TextSize = (17 - 1) minBtn.Font = Enum.Font.GothamMedium minBtn.BorderSizePixel = 0 minBtn.ZIndex = (12 - 6) minBtn.Parent = top corner(minBtn,(4 - 2))
local closeBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) closeBtn.Size = UDim2.fromOffset((48 - 16),(27 - 3)) closeBtn.Position = UDim2.new(1,-(72 - 34),0.5,-(13 - 1)) closeBtn.BackgroundColor3 = Color3.fromRGB((38 - 6),(61 - 29),(55 - 19)) closeBtn.Text = _dtumu("Kg==") closeBtn.TextColor3 = Color3.fromRGB((207 - 27),(252 - 72),(253 - 65)) closeBtn.TextSize = (22 - 8) minBtn.Font = Enum.Font.GothamMedium closeBtn.BorderSizePixel = 0 closeBtn.ZIndex = (10 - 4) minBtn.Parent = top corner(closeBtn,(4 - 2))
local floatComboBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) floatComboBtn.Size = UDim2.fromOffset((294 - 132),(75 - 37)) floatComboBtn.BackgroundColor3 = Color3.fromRGB((30 - 2),(30 - 2),(63 - 29)) floatComboBtn.Text = _dtumu("ksnFiczVicr7R0JDksnFiczTQpLZ24zJ0JHa0JTe4ZLZ7IzJ65HawpTf2JLZ0VYeFBc=") floatComboBtn.TextColor3 = Color3.fromRGB((449 - 214),(248 - 10),(287 - 42)) floatComboBtn.TextSize = (19 - 8) floatComboBtn.Font = Enum.Font.GothamMedium floatComboBtn.BorderSizePixel = 0 floatComboBtn.ZIndex = (31 - 11) floatComboBtn.Parent = gui corner(floatComboBtn,(12 - 6)) stroke(floatComboBtn,1) makeDraggable(floatComboBtn, floatComboBtn, UDim2.fromOffset((37 - 13),(200 - 30)), function() return S.floatLocked end)
local floatEscapeBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) floatEscapeBtn.Size = UDim2.fromOffset((225 - 63),(47 - 9)) floatEscapeBtn.BackgroundColor3 = Color3.fromRGB((36 - 8),(30 - 2),(66 - 32)) floatEscapeBtn.Text = _dtumu("ksnFiczVicr7ltTaksn7iczSQpLY9ozJ5pHa3ZTf8JLY8ozJ5pHb4E4IDxQ=") floatEscapeBtn.TextColor3 = Color3.fromRGB((435 - 200),(318 - 80),(267 - 22)) floatEscapeBtn.TextSize = (20 - 9) floatEscapeBtn.Font = Enum.Font.GothamMedium floatEscapeBtn.BorderSizePixel = 0 floatEscapeBtn.ZIndex = (21 - 1) floatEscapeBtn.Parent = gui corner(floatEscapeBtn,(9 - 3)) stroke(floatEscapeBtn,1) makeDraggable(floatEscapeBtn, floatEscapeBtn, UDim2.fromOffset((45 - 21),(352 - 136)), function() return S.floatLocked end)
local body = Instance.new(_dtumu("NAMDBBE=")) body.Size = UDim2.new(1,-(35 - 11),1,-(65 - 11)) body.Position = UDim2.fromOffset((21 - 9),(83 - 35)) body.BackgroundColor3 = Color3.fromRGB((21 - 5),(19 - 3),(39 - 19)) body.BorderSizePixel = 0 body.Parent = frame corner(body,(4 - 2)) stroke(body,1)
local tab1 = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) tab1.Size = UDim2.new(0,(196 - 84),0,(37 - 3)) tab1.Position = UDim2.fromOffset((7 - 1),(11 - 5)) tab1.BackgroundColor3 = Color3.fromRGB((86 - 30),(107 - 49),(77 - 11)) tab1.Text = _dtumu("ksnJicz+icvoltTDksnJiczCicrQltTw") tab1.TextColor3 = Color3.fromRGB((403 - 158),(343 - 97),(478 - 228)) tab1.TextSize = (22 - 10) tab1.Font = Enum.Font.GothamMedium tab1.BorderSizePixel = 0 tab1.Parent = body corner(tab1,(4 - 2))
local tab2 = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) tab2.Size = UDim2.new(0,(224 - 112),0,(58 - 24)) tab2.Position = UDim2.fromOffset((8 - 2),(61 - 15)) tab2.BackgroundColor3 = Color3.fromRGB((34 - 8),(32 - 6),(31 - 1)) tab2.Text = _dtumu("ksn9iczWicrmltT7ksnTic3vicr4ltTmksnTic3uicrmltTaksnDiczz") tab2.TextColor3 = Color3.fromRGB((172 - 2),(254 - 82),(323 - 143)) tab2.TextSize = (21 - 9) tab2.Font = Enum.Font.GothamMedium tab2.BorderSizePixel = 0 tab2.Parent = body corner(tab2,(3 - 1))
local tab3 = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) tab3.Size = UDim2.new(0,(175 - 63),0,(35 - 1)) tab3.Position = UDim2.fromOffset((12 - 6),(141 - 55)) tab3.BackgroundColor3 = Color3.fromRGB((50 - 24),(34 - 8),(54 - 24)) tab3.Text = _dtumu("ksn5iczficvpltTQksnHiczKicrD") tab3.TextColor3 = Color3.fromRGB((304 - 134),(294 - 122),(285 - 105)) tab3.TextSize = (21 - 9) tab3.Font = Enum.Font.GothamMedium tab3.BorderSizePixel = 0 tab3.Parent = body corner(tab3,(4 - 2))
local sep = Instance.new(_dtumu("NAMDBBE=")) sep.Size = UDim2.new(0,1,1,-(27 - 11)) sep.Position = UDim2.fromOffset((205 - 81),(16 - 8)) sep.BackgroundColor3 = Color3.fromRGB((176 - 84),(138 - 45),(170 - 68)) sep.BorderSizePixel = 0 sep.Parent = body
local home = Instance.new(_dtumu("IRIQBhgLABwGMB4QHxQ=")) home.Size = UDim2.new(1,-(260 - 122),1,-(20 - 8)) home.Position = UDim2.fromOffset((208 - 76),(11 - 5)) home.BackgroundColor3 = Color3.fromRGB((36 - 14),(24 - 2),(29 - 3)) home.BorderSizePixel = 0 home.ScrollBarThickness = (7 - 2) home.CanvasSize = UDim2.new(0,0,0,(924 - 404)) home.Parent = body corner(home,(4 - 2))
local homeLbl = Instance.new(_dtumu("JhQaHTgGCxcN")) homeLbl.Size = UDim2.new(1,-(34 - 14),0,(964 - 464)) homeLbl.Position = UDim2.fromOffset((16 - 6),(12 - 2)) homeLbl.BackgroundTransparency = 1 homeLbl.Text = _dtumu("ksjjiczGicr/TEw=")..MAP_NAME.._dtumu("eJHa9ZTf0JLY/4zJ7JHa2JTf+5LZ74zJwJHb6JTfyJLZ6FZRMQQRHRsKGlIiGQEcBx8LHQ1ticvhltTWksnPiczEicvtltT7ksnTic3vicr4TEwjPTMjJjZHIScjVjpAeJHb6ZTf7ZLZ1YzJ5pHa3ZTf/EhBJCMzMz4gSTwyK1I6ltXxksnqic3uicrTltTzksnPiczgNHhrR0JRksjiiczCicrWltTcksnjiczticrWltX5ksnPic3kicr4VjeRyu6C0cWH0fWBzuaRysCC0PyH0euBzvuRysCC0P2H0fWBzseRytCC0eA6Y0BPVozJ1ZHa25Tf80NPRIzJ1ZHa3V+H0d+Bzs6RysiC0PyH0eiBzvWRytqC0cWH0dVbVozJ2ZHazJTf2JLZ8UxAXEOC0dOH0cZBW1JRksn4icz+icrKltTAksnFSV9RX3hSWEyRytSC0POH0d+Bzu2RyuqC0cyH0PqBzs1LHRcERhsJSZLZ04zI9ZHaxJTf6JLY9ozJ+5Ha95Tf25LZxozJ6ZHa0ZTe4ZLZ14zJ15HaxJTfy3hVWEyRyvCC0eCH0PKBzveRysWC0eBHPDtBltTaksnBiczQicrMltTwksn2icz8icrZltX5ksnDiczFicvpltTcXZHa65Tfy5LZxIzJ0JHa4ZTf2ZLZ/ozJw5Ha/ZTf6JLZwIzI+pHa7pTf6JLZ04zJwJHa7pTf4ZLZ2w==") homeLbl.TextColor3 = Color3.fromRGB((270 - 50),(432 - 210),(307 - 79)) homeLbl.TextSize = (22 - 10) homeLbl.Font = Enum.Font.GothamMedium homeLbl.TextWrapped = true homeLbl.TextXAlignment = Enum.TextXAlignment.Left homeLbl.TextYAlignment = Enum.TextYAlignment.Top homeLbl.Parent = home
local scroll = Instance.new(_dtumu("IRIQBhgLABwGMB4QHxQ=")) scroll.Size = UDim2.new(1,-(147 - 9),1,-(23 - 11)) scroll.Position = UDim2.fromOffset((140 - 8),(7 - 1)) scroll.BackgroundTransparency = 1 scroll.BorderSizePixel = 0 scroll.ScrollBarThickness = (10 - 4) scroll.CanvasSize = UDim2.new(0,0,0,(925 - 265)) scroll.Visible = false scroll.Parent = body
local floatTab = Instance.new(_dtumu("IRIQBhgLABwGMB4QHxQ=")) floatTab.Size = UDim2.new(1,-(142 - 4),1,-(19 - 7)) floatTab.Position = UDim2.fromOffset((225 - 93),(9 - 3)) floatTab.BackgroundTransparency = 1 floatTab.BorderSizePixel = 0 floatTab.ScrollBarThickness = (10 - 5) floatTab.CanvasSize = UDim2.new(0,0,0,(581 - 241)) floatTab.Visible = false floatTab.Parent = body
_G.ROBAOB_CTX = {plr=plr, RunService=RunService, TS=TS, MAP_NAME=MAP_NAME, OFFSET_Y=OFFSET_Y, S=S, gui=gui, frame=frame, top=top, title=title, body=body, lockBtn=lockBtn, minBtn=minBtn, closeBtn=closeBtn, floatComboBtn=floatComboBtn, floatEscapeBtn=floatEscapeBtn, tab1=tab1, tab2=tab2, tab3=tab3, home=home, scroll=scroll, floatTab=floatTab, corner=corner}
local ctx = _G.ROBAOB_CTX
if not ctx then return end
local plr, RunService, TS, MAP_NAME, OFFSET_Y, S = ctx.plr, ctx.RunService, ctx.TS, ctx.MAP_NAME, ctx.OFFSET_Y, ctx.S
local gui, frame, top, title, body, lockBtn, minBtn, closeBtn = ctx.gui, ctx.frame, ctx.top, ctx.title, ctx.body, ctx.lockBtn, ctx.minBtn, ctx.closeBtn
local floatComboBtn, floatEscapeBtn, tab1, tab2, tab3, home, scroll, floatTab, corner = ctx.floatComboBtn, ctx.floatEscapeBtn, ctx.tab1, ctx.tab2, ctx.tab3, ctx.home, ctx.scroll, ctx.floatTab, ctx.corner
local rows, toggleRefs, comboBtnRef, comboStatusLbl = {}, {}, nil, nil
local function centerUI()
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.Visible = true
end
S.centerUI = centerUI
local function relayout()
local _vs = 0
for _, _vt in ipairs(rows) do local _vu = _vt.getH and _vt.getH() or _vt.h _vt.obj.Position = UDim2.fromOffset(0,_vs) _vt.obj.Size = UDim2.new(1,-(15 - 5),0,_vu) _vs += _vu + (11 - 4) end
scroll.CanvasSize = UDim2.new(0,0,0,_vs+(29 - 9))
end
S.relayout = relayout
local function paint(_vv, on, _vw, _vx) _vv.Text = on and (_vw or _dtumu("HR8=")) or (_vx or _dtumu("HRcE")) _vv.BackgroundColor3 = on and Color3.fromRGB((91 - 21),(123 - 49),(156 - 72)) or Color3.fromRGB((49 - 21),(39 - 11),(41 - 7)) _vv.TextColor3 = on and Color3.fromRGB((252 - 12),(475 - 233),(317 - 69)) or Color3.fromRGB((252 - 62),(202 - 9),(225 - 23)) end
local function refreshAll()
for _, _vy in ipairs(toggleRefs) do pcall(_vy) end
paint(lockBtn, S.floatLocked, _dtumu("ksnHic3gicrMltTwksn5iczficvpltTQSB4M"), _dtumu("ksnHic3gicrMltTwksn5iczficvpltTQSB4EDw=="))
if comboBtnRef then paint(comboBtnRef, S.comboOn, _dtumu("ksnFiczVicr7R0JDksnFiczTQpLZ24zJ0JHa0JTe4ZLZ7IzJ65HawpTf2JLZ0VZRHR8="), _dtumu("ksnFiczVicr7R0JDksnFiczTQpLZ24zJ0JHa0JTe4ZLZ7IzJ65HawpTf2JLZ0VZRHRcE")) end
paint(floatComboBtn, S.comboOn, _dtumu("ksnFiczVicr7R0JDksnFiczTQpLZ24zJ0JHa0JTe4ZLZ7IzJ65HawpTf2JLZ0VYeHA=="), _dtumu("ksnFiczVicr7R0JDksnFiczTQpLZ24zJ0JHa0JTe4ZLZ7IzJ65HawpTf2JLZ0VYeFBc="))
paint(floatEscapeBtn, S.floatTopOn, _dtumu("ksnFiczVicr7ltTaksn7iczSQpLY9ozJ5pHa3ZTf8JLY8ozJ5pHb4E4IBw=="), _dtumu("ksnFiczVicr7ltTaksn7iczSQpLY9ozJ5pHa3ZTf8JLY8ozJ5pHb4E4IDxQ="))
floatComboBtn.Visible, floatEscapeBtn.Visible = S.floatVis, S.floatVis
end
S.refreshAll = refreshAll
local function makeToggle(_vz, _v10, _v11, _v12, _v13)
local _v14 = Instance.new(_dtumu("NAMDBBE=")) _v14.Size = UDim2.new(1,-(13 - 3),0,(40 - 2)) _v14.Position = UDim2.fromOffset(0,_v10) _v14.BackgroundColor3 = Color3.fromRGB((28 - 2),(27 - 1),(42 - 11)) _v14.BorderSizePixel = 0 _v14.Parent = _vz corner(_v14,(3 - 1))
local _v15 = Instance.new(_dtumu("JhQaHTgGCxcN")) _v15.Size = UDim2.new(1,-(135 - 49),1,0) _v15.Position = UDim2.fromOffset((15 - 5),0) _v15.BackgroundTransparency = 1 _v15.Text = _v11 _v15.TextColor3 = Color3.fromRGB((226 - 6),(403 - 181),(293 - 65)) _v15.TextSize = (19 - 7) _v15.Font = Enum.Font.GothamMedium _v15.TextXAlignment = Enum.TextXAlignment.Left _v15.Parent = _v14
local _v16 = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) _v16.Size = UDim2.fromOffset((98 - 32),(52 - 26)) _v16.Position = UDim2.new(1,-(104 - 30),0.5,-(24 - 11)) _v16.BackgroundColor3 = Color3.fromRGB((76 - 38),(58 - 20),(89 - 44)) _v16.Text = _dtumu("HRcE") _v16.TextColor3 = Color3.fromRGB((311 - 121),(323 - 130),(305 - 103)) _v16.TextSize = (13 - 1) _v16.Font = Enum.Font.GothamMedium _v16.BorderSizePixel = 0 _v16.Parent = _v14 corner(_v16,(3 - 1))
table.insert(toggleRefs, function() paint(_v16, _v12(), _dtumu("HR8="), _dtumu("HRcE")) end)
_v16.Activated:Connect(function() _v13() refreshAll() end)
return _v14
end
local function setInvis(on)
local _v17 = plr.Character if not _v17 then return end
if on then
S.invisCache = {}
for _, _v18 in ipairs(_v17:GetDescendants()) do
if _v18:IsA(_dtumu("MBARDCQGGwY=")) then S.invisCache[_v18] = {_v18.LocalTransparencyModifier, _v18.Transparency} _v18.LocalTransparencyModifier = 1 if _v18.Name ~= _dtumu("OgQPCBoIABYzGQMFIhAQHQ==") then _v18.Transparency = 1 end
elseif _v18:IsA(_dtumu("NhQBCBg=")) or _v18:IsA(_dtumu("JhQaHQEVDA==")) then S.invisCache[_v18] = {_v18.Transparency} _v18.Transparency = 1 end
end
else
for _v19, v in pairs(S.invisCache) do if _v19 and _v19.Parent then pcall(function() if _v19:IsA(_dtumu("MBARDCQGGwY=")) then _v19.LocalTransparencyModifier = v[1] if _v19.Name ~= _dtumu("OgQPCBoIABYzGQMFIhAQHQ==") then _v19.Transparency = v[(3 - 1)] end else _v19.Transparency = v[1] end end) end end
S.invisCache = {}
end
end
local function tp(_v1a) local _v1b = plr.Character local _v1c = _v1b and _v1b:FindFirstChild(_dtumu("OgQPCBoIABYzGQMFIhAQHQ==")) if not _v1c then return false end _v1c.AssemblyLinearVelocity, _v1c.AssemblyAngularVelocity, _v1c.CFrame = Vector3.zero, Vector3.zero, _v1a return true end
local function pad(_v1d, _v1e) local _v1f = S[_v1d] if not _v1f or not _v1f.Parent then _v1f = Instance.new(_dtumu("IhAQHQ==")) _v1f.Name = _dtumu("ID4gKDslNg==").._v1d _v1f.Size = Vector3.new(_v1e,1.2,_v1e) _v1f.Anchored = true _v1f.CanCollide = true _v1f.Transparency = 0.72 _v1f.Material = Enum.Material.Neon _v1f.Parent = workspace S[_v1d] = _v1f end return _v1f end
local function cleanPads() for _, _v1g in ipairs({_dtumu("AhAG"),_dtumu("ER4PCxs3CBY=")}) do if S[_v1g] and S[_v1g].Parent then pcall(function() S[_v1g]:Destroy() end) end S[_v1g] = nil end end
local function setTop(on, _v1h)
local _v1i = plr.Character local _v1j = _v1i and _v1i:FindFirstChild(_dtumu("OgQPCBoIABYzGQMFIhAQHQ==")) if not _v1j then return end
if on then S.comboOn, S.behindUntil, S.lockedY, S.targetBaseY = false, 0, nil, nil cleanPads() S.savedCF = S.savedCF or _v1j.CFrame S.topCF = S.savedCF * CFrame.new(0,OFFSET_Y,0) pad(_dtumu("AhAG"),(50 - 22)).CFrame = S.topCF * CFrame.new(0,-3.5,0) tp(S.topCF)
else cleanPads() S.topCF = nil local _v1k = S.savedCF S.savedCF = nil if _v1k then task.spawn(function() for _=1,(8 - 4) do tp(_v1k) task.wait() end end) end end
if not _v1h then S.floatTopOn = false end refreshAll()
end
local function toggleEscape() S.floatTopOn = not S.floatTopOn setTop(S.floatTopOn, true) if comboStatusLbl then comboStatusLbl.Text = S.floatTopOn and _dtumu("ksnFiczVicr7ltTaksn7iczSQpLY9ozJ5pHa3ZTf8JLY8ozJ5pHb4JTe6ZLZ7YzJxpHa/ZTfxJLZ1IzJy5Hb4Q==") or _dtumu("ksn5iczTicr1ltXwksnHic3uicrG") end end
local function getTargetRoot() local _v1l = S.target and Players:FindFirstChild(S.target) return _v1l and _v1l.Character and _v1l.Character:FindFirstChild(_dtumu("OgQPCBoIABYzGQMFIhAQHQ==")) end
local function startCombo() local _v1m = getTargetRoot() if not _v1m then return false end cleanPads() S.topOn, S.floatTopOn, S.comboOn, S.behindUntil, S.lockedY, S.targetBaseY = false, false, true, os.clock()+1.2, nil, _v1m.Position.Y refreshAll() return tp(CFrame.lookAt(_v1m.Position - _v1m.CFrame.LookVector*1.8, _v1m.Position)) end
local function toggleCombo() if not S.comboOn and not S.target then if comboStatusLbl then comboStatusLbl.Text = _dtumu("ksjiiczCicrWltTcksnjiczticrWltX5ksnPiczmicvpltTcksn7") end return false end if S.comboOn then S.comboOn, S.behindUntil, S.lockedY, S.targetBaseY = false, 0, nil, nil cleanPads() refreshAll() return true end local _v1n = startCombo() if comboStatusLbl then comboStatusLbl.Text = _v1n and (_dtumu("ksnJiczCicrQltT2UjE=")..S.target.._dtumu("UkBMW5TfzpLZwkxcTFGC0e6H0euBzseRysCC0dNHQg==")..OFFSET_Y) or _dtumu("ksnBiczKicvhltTqksjriczVicrKltTQksnQiczF") end return _v1n end
table.insert(rows, {obj=makeToggle(scroll,0,_dtumu("ksnFiczTicvpltT2ksjiiczEicvmltTW"),function() return S.spdOn end,function() S.spdOn = not S.spdOn end), h=(75 - 37)})
table.insert(rows, {obj=makeToggle(scroll,0,_dtumu("ksn3iczWicrGltTUksnSiczjicrCltTUksjqiczKicrmltTaksn7"),function() return S.invisOn end,function() S.invisOn = not S.invisOn setInvis(S.invisOn) end), h=(48 - 10)})
table.insert(rows, {obj=makeToggle(scroll,0,_dtumu("ksnFiczVicr7ltTaksn7iczSicr1ltX4ksnQicz+icr7ltToUllJX0JO"),function() return S.topOn end,function() S.topOn = not S.topOn setTop(S.topOn,false) end), h=(76 - 38)})
do
local exp = false
local card = Instance.new(_dtumu("NAMDBBE=")) card.Size = UDim2.new(1,-(11 - 1),0,(201 - 89)) card.BackgroundColor3 = Color3.fromRGB((52 - 26),(49 - 23),(33 - 2)) card.BorderSizePixel = 0 card.ClipsDescendants = true card.Parent = scroll corner(card,(3 - 1))
local hdr = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) hdr.Size = UDim2.new(1,-(91 - 5),0,(46 - 12)) hdr.Position = UDim2.fromOffset((14 - 6),(12 - 6)) hdr.BackgroundColor3 = Color3.fromRGB((59 - 25),(36 - 2),(46 - 6)) hdr.Text = _dtumu("ksnFiczVicr7ltX1ksn5iczMicrTTExZksjiiczCicrWltTcksnjiczticrWltX5ksnPQFQR") hdr.TextColor3 = Color3.fromRGB((344 - 116),(344 - 114),(313 - 77)) hdr.TextSize = (13 - 1) hdr.Font = Enum.Font.GothamMedium hdr.TextXAlignment = Enum.TextXAlignment.Left hdr.BorderSizePixel = 0 hdr.Parent = card corner(hdr,(3 - 1))
local refBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) refBtn.Size = UDim2.fromOffset((88 - 20),(59 - 25)) refBtn.Position = UDim2.new(1,-(117 - 41),0,(7 - 1)) refBtn.BackgroundColor3 = Color3.fromRGB((69 - 25),(58 - 12),(66 - 12)) refBtn.Text = _dtumu("ksnBiczSicvhltTuksnBiczt") refBtn.TextColor3 = Color3.fromRGB((444 - 214),(329 - 97),(284 - 46)) refBtn.TextSize = (12 - 1) hdr.Font = Enum.Font.GothamMedium refBtn.BorderSizePixel = 0 refBtn.Parent = card corner(refBtn,(3 - 1))
local comboBtn = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) comboBtn.Size = UDim2.new(1,-(28 - 12),0,(56 - 26)) comboBtn.Position = UDim2.fromOffset((15 - 7),(83 - 37)) comboBtn.BackgroundColor3 = Color3.fromRGB((49 - 11),(62 - 24),(57 - 12)) comboBtn.Text = _dtumu("ksnFiczVicr7R0JDksnFiczTQpLZ24zJ0JHa0JTe4ZLZ7IzJ65HawpTf2JLZ0VZRHRcE") comboBtn.TextColor3 = Color3.fromRGB((472 - 232),(259 - 17),(447 - 199)) comboBtn.TextSize = (21 - 9) comboBtn.Font = Enum.Font.GothamMedium comboBtn.BorderSizePixel = 0 comboBtn.Parent = card corner(comboBtn,(4 - 2)) comboBtnRef = comboBtn
local st = Instance.new(_dtumu("JhQaHTgGCxcN")) st.Size = UDim2.new(1,-(27 - 11),0,(27 - 5)) st.Position = UDim2.fromOffset((16 - 8),(106 - 24)) st.BackgroundTransparency = 1 st.Text = _dtumu("ksnIiczxicrTltToksnSU1SH0dCBzt2RyvaC0PCH0dOBz+SRy/GC0dGH0cWBzsGRyvA=") st.TextColor3 = Color3.fromRGB((221 - 56),(243 - 75),(224 - 46)) st.TextSize = (22 - 11) st.Font = Enum.Font.GothamMedium st.TextXAlignment = Enum.TextXAlignment.Left st.Parent = card comboStatusLbl = st
local list = Instance.new(_dtumu("IRIQBhgLABwGMB4QHxQ=")) list.Size = UDim2.new(1,-(20 - 4),0,(135 - 9)) list.Position = UDim2.fromOffset((9 - 1),(214 - 104)) list.BackgroundColor3 = Color3.fromRGB((23 - 7),(26 - 10),(27 - 7)) list.BorderSizePixel = 0 list.ScrollBarThickness = (9 - 4) list.Parent = card corner(list,(4 - 2))
table.insert(rows, {obj=card, h=(127 - 15), getH=function() return exp and (439 - 193) or (171 - 59) end})
S.rebuildList = function()
for _, _v1o in ipairs(list:GetChildren()) do if _v1o:IsA(_dtumu("JhQaHTYSHQYOGA==")) then _v1o:Destroy() end end
local _v1p = 0
for _, _v1q in ipairs(Players:GetPlayers()) do if _v1q ~= plr then
local _v1r = Instance.new(_dtumu("JhQaHTYSHQYOGA==")) _v1r.Size = UDim2.new(1,-(15 - 5),0,(37 - 9)) _v1r.Position = UDim2.fromOffset((7 - 3),_v1p*(45 - 13)) _v1r.BackgroundColor3 = (S.target==_v1q.Name) and Color3.fromRGB((67 - 3),(100 - 34),(98 - 22)) or Color3.fromRGB((45 - 15),(43 - 13),(61 - 25)) _v1r.Text = _v1q.DisplayName.._dtumu("Ulki").._v1q.Name.._dtumu("Ww==") _v1r.TextColor3 = Color3.fromRGB((373 - 143),(453 - 221),(289 - 51)) _v1r.TextSize = (14 - 3) _v1r.Font = Enum.Font.GothamMedium _v1r.TextXAlignment = Enum.TextXAlignment.Left _v1r.BorderSizePixel = 0 _v1r.Parent = list corner(_v1r,(3 - 1))
_v1r.Activated:Connect(function() S.target = _v1q.Name hdr.Text = _dtumu("ksnFiczVicr7ltX1ksn5iczMicrTTEw=").._v1q.DisplayName.._dtumu("Ugc=") exp = false relayout() S.rebuildList() if S.comboOn then startCombo() end refreshAll() end)
_v1p += 1
end end
list.CanvasSize = UDim2.new(0,0,0,math.max((50 - 14),_v1p*(62 - 30)+(12 - 4)))
st.Text = S.target and (_dtumu("ksjiiczCicrWltTcksnjU1Qn")..S.target.._dtumu("Ulk=").._v1p.._dtumu("UpHa7ZTf8Fs=")) or (_dtumu("ksnBiczVicrDltT7ksnVic3vicrMltXyksn7iczMicvoltTcksnlU1Q=").._v1p.._dtumu("UpHa7ZTf8A=="))
end
hdr.Activated:Connect(function() exp = not exp S.rebuildList() relayout() end)
refBtn.Activated:Connect(function() exp = true S.rebuildList() relayout() end)
comboBtn.Activated:Connect(toggleCombo)
Players.PlayerAdded:Connect(S.rebuildList)
Players.PlayerRemoving:Connect(function(_v1s) if S.target==_v1s.Name then S.target, S.comboOn = nil, false cleanPads() hdr.Text=_dtumu("ksnFiczVicr7ltX1ksn5iczMicrTTExZksjiiczCicrWltTcksnjiczticrWltX5ksnPQFQR") refreshAll() end S.rebuildList() end)
S.rebuildList() relayout()
end
makeToggle(floatTab,0,_dtumu("ksn5iczficvpltTQksnHiczKicrDVozJ1ZHa25Tf80NPRIzJ1ZHa3V+H0d+Bzs6RysiC0PyH0eiBzvWRytqC0cWH0dU="),function() return S.comboOn end,toggleCombo)
makeToggle(floatTab,(55 - 10),_dtumu("ksn5iczficvpltTQksnHiczKicrDVozJ1ZHa25Tf85LZ3YzJ65Ha3F+H0PKBzviRysWC0e2H0PaBzviRy/g="),function() return S.floatTopOn end,toggleEscape)
makeToggle(floatTab,(173 - 83),_dtumu("ksjjiczNicr1ltT2ksn5iczficvpltTQksnHiczKicrDltTrksn7iczvicrM"),function() return S.floatVis end,function() S.floatVis = not S.floatVis end)
makeToggle(floatTab,(206 - 71),_dtumu("ksnHic3gicrMltTwksn3iczUicvgltTaksn7ic3vicrmltTqksnaic3vicrAltTUksnPiczF"),function() return S.floatLocked end,function() S.floatLocked = not S.floatLocked end)
floatComboBtn.Activated:Connect(toggleCombo) floatEscapeBtn.Activated:Connect(toggleEscape)
local function setTab(n) home.Visible=(n==1) scroll.Visible=(n==(3 - 1)) floatTab.Visible=(n==(4 - 1)) for _v1t,_v1u in ipairs({tab1,tab2,tab3}) do _v1u.BackgroundColor3=(_v1t==n) and Color3.fromRGB((88 - 32),(88 - 30),(127 - 61)) or Color3.fromRGB((33 - 7),(50 - 24),(58 - 28)) end if n==(3 - 1) then relayout() end refreshAll() end
tab1.Activated:Connect(function() setTab(1) end) tab2.Activated:Connect(function() setTab((3 - 1)) end) tab3.Activated:Connect(function() setTab((4 - 1)) end)
RunService.Heartbeat:Connect(function(_v1v)
pcall(function()
local _v26 = plr.Character local _v27 = _v26 and _v26:FindFirstChildOfClass(_dtumu("OgQPCBoIABY=")) local _v28 = _v26 and _v26:FindFirstChild(_dtumu("OgQPCBoIABYzGQMFIhAQHQ==")) if not (_v26 and _v27 and _v28) then return end
if S.invisOn then for _, _v29 in ipairs(_v26:GetDescendants()) do if _v29:IsA(_dtumu("MBARDCQGGwY=")) then _v29.LocalTransparencyModifier = 1 if _v29.Name ~= _dtumu("OgQPCBoIABYzGQMFIhAQHQ==") then _v29.Transparency = 1 end end end end
if S.comboOn then
local _v2a = getTargetRoot() if not _v2a then return end
_v28.AssemblyLinearVelocity, _v28.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
if os.clock() < S.behindUntil then
S.targetBaseY = _v2a.Position.Y local _v2b = S.lockedY or _v28.Position.Y S.lockedY = _v2b
local _v2c = Vector3.new(_v2a.CFrame.LookVector.X,0,_v2a.CFrame.LookVector.Z) _v2c = _v2c.Magnitude<0.01 and Vector3.new(0,0,-1) or _v2c.Unit
local _v2d = _v2a.Position - _v2c*1.8 _v28.CFrame = CFrame.lookAt(Vector3.new(_v2d.X,_v2b,_v2d.Z), Vector3.new(_v2a.Position.X,_v2b,_v2a.Position.Z))
else
local _v2e = S.targetBaseY or _v2a.Position.Y if _v2a.Position.Y < _v2e-(4 - 2) then _v2e = _v2a.Position.Y S.targetBaseY = _v2e end
local _v2f = _v2e + OFFSET_Y S.lockedY = _v2f pad(_dtumu("ER4PCxs3CBY="),(29 - 11)).CFrame = CFrame.new(_v2a.Position.X,_v2f-3.5,_v2a.Position.Z)
_v28.CFrame = CFrame.lookAt(Vector3.new(_v2a.Position.X,_v2f,_v2a.Position.Z), Vector3.new(_v2a.Position.X,_v2e,_v2a.Position.Z))
end
elseif S.floatTopOn and S.topCF then
local _v29 = _v27.MoveDirection if _v29.Magnitude>0.05 then _v28.CFrame += _v29.Unit*(S.spdOn and S.spd or (33 - 13))*_v1v S.topCF = CFrame.new(_v28.Position.X,S.topCF.Position.Y,_v28.Position.Z) end
if S.pad and S.pad.Parent then S.pad.CFrame = CFrame.new(_v28.Position.X,S.topCF.Position.Y-3.5,_v28.Position.Z) end
elseif S.topOn and S.topCF then _v28.AssemblyLinearVelocity, _v28.AssemblyAngularVelocity = Vector3.zero, Vector3.zero if (_v28.Position-S.topCF.Position).Magnitude>(7 - 2) then _v28.CFrame = S.topCF end
elseif S.spdOn then _v27.WalkSpeed = S.spd local _v29 = _v27.MoveDirection if _v29.Magnitude>0.05 and S.spd>(28 - 12) then _v28.CFrame += _v29.Unit*(S.spd-(29 - 13))*_v1v end end
end)
end)
lockBtn.Activated:Connect(function() S.floatLocked = not S.floatLocked refreshAll() end)
minBtn.Activated:Connect(function()
S.min = not S.min
minBtn.Text = S.min and _dtumu("WQ==") or _dtumu("Xw==")
title.Text = S.min and _dtumu("ID4gKDslSSRQ") or MAP_NAME
body.Visible = not S.min
top.Size = S.min and UDim2.new(1,0,1,0) or UDim2.new(1,0,0,(69 - 27))
centerUI()
TS:Create(frame,TweenInfo.new(0.15),{Size = S.min and UDim2.fromOffset((286 - 6),(46 - 12)) or UDim2.fromOffset((571 - 99),(529 - 241))}):Play()
end)
closeBtn.Activated:Connect(function() setInvis(false) cleanPads() gui:Destroy() end)
centerUI()
refreshAll()
