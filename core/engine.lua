return function(arg, arg2)
	assert(type(arg) == "table" and arg[1] == 1129531443)
	assert(type(arg2) == "string" and #arg2 == 45)
	local n = 1831565813
	local n2 = 461845907

	for i = 1, #arg2 do
		local v = string.byte(arg2, i)
		n = bit32.bxor(bit32.lrotate(n, 5), v, i)
		n2 = bit32.bxor(bit32.lrotate(n2, 7), n, v * 257 + i)
	end

	assert(n == 4128922676 and n2 == 842727784)
	local v = arg[2]
	local v2 = arg[3]
	local v3 = arg[5]
	local v4 = arg[6]
	local v5 = arg[10]
	local v6 = arg[11]
	local v7 = arg[19]
	local v8 = arg[22]
	local v9 = arg[24]
	local v10 = arg[29]
	local v11 = arg[32]
	local v12 = arg[37]
	local v13 = arg[40]
	local v14 = arg[45]
	local v15 = arg[46]
	local v16 = arg[47]

	for _, v17 in ipairs({
		{ 6, "_Apply", 1 },
		{ 6, "Get", 2 },
		{ 6, "Set", 3 },
		{ 6, "Subscribe", 4 },
		{ 6, "Link", 5 },
		{ 6, "LinkWhenTrue", 6 },
		{ 6, "LinkWhenFalse", 7 },
		{ 6, "LinkWhen", 8 },
		{ 6, "LinkMany", 9 },
		{ 6, "LinkManyWhenTrue", 10 },
		{ 6, "LinkInverse", 11 },
		{ 6, "LinkBidirectional", 12 },
		{ 6, "Destroy", 13 },
		{ 7, "_CountActive", 14 },
		{ 7, "_FindOldestActive", 15 },
		{ 7, "_EnforceMaximum", 16 },
		{ 7, "_CanSet", 17 },
		{ 7, "_StateChanged", 18 },
		{ 7, "Add", 19 },
		{ 7, "Remove", 20 },
		{ 7, "AddMany", 21 },
		{ 7, "Select", 22 },
		{ 7, "GetActive", 23 },
		{ 7, "GetLimits", 24 },
		{ 7, "SetMaxActive", 25 },
		{ 7, "SetMinActive", 26 },
		{ 7, "SetAllowNone", 27 },
		{ 7, "Destroy", 28 },
		{ 5, "Get", 29 },
		{ 5, "Set", 30 },
		{ 5, "GetState", 31 },
		{ 5, "BindState", 32 },
		{ 5, "ShareStateWith", 33 },
		{ 5, "Link", 34 },
		{ 5, "LinkWhenTrue", 35 },
		{ 5, "LinkWhenFalse", 36 },
		{ 5, "LinkWhen", 37 },
		{ 5, "LinkMany", 38 },
		{ 5, "LinkManyWhenTrue", 39 },
		{ 5, "LinkInverse", 40 },
		{ 5, "LinkBidirectional", 41 },
		{ 5, "JoinExclusiveGroup", 42 },
		{ 5, "_EnsureVisibilityHost", 43 },
		{ 5, "_ApplyVisibility", 44 },
		{ 5, "SetVisible", 45 },
		{ 5, "IsVisible", 46 },
		{ 5, "ShowWhen", 47 },
		{ 5, "SubOf", 48 },
		{ 5, "GetSubOptions", 49 },
		{ 5, "SubOptions", 50 },
		{ 5, "ShowOptions", 51 },
		{ 5, "GetNote", 52 },
		{ 5, "SetNote", 53 },
		{ 5, "SetOptions", 54 },
		{ 5, "GetRange", 55 },
		{ 5, "SetRange", 56 },
		{ 5, "SetMin", 57 },
		{ 5, "SetMax", 58 },
		{ 5, "GetDecimals", 59 },
		{ 5, "SetDecimals", 60 },
		{ 5, "SetIncrement", 61 },
		{ 5, "GetUnit", 62 },
		{ 5, "SetUnit", 63 },
		{ 5, "SetUnits", 64 },
		{ 5, "SetUnitEnabled", 65 },
		{ 5, "SetUnitSelectorEnabled", 66 },
		{ 5, "SetUnitFormat", 67 },
		{ 5, "SetUnitCallback", 68 },
		{ 5, "SetValueFormat", 69 },
		{ 5, "SetValueParse", 70 },
		{ 5, "GetValueColors", 71 },
		{ 5, "SetValueColors", 72 },
		{ 5, "SetValueColorEnabled", 73 },
		{ 5, "GetQuickPath", 74 },
		{ 5, "GetQuickName", 75 },
		{ 5, "SetQuickName", 76 },
		{ 5, "GetKeybindGroup", 77 },
		{ 5, "SetKeybindGroup", 78 },
		{ 5, "IsQuickEnabled", 79 },
		{ 5, "SetQuickEnabled", 80 },
		{ 5, "Press", 81 },
		{ 5, "Apply", 82 },
		{ 5, "SetHint", 83 },
		{ 5, "SetActionText", 84 },
		{ 5, "Destroy", 85 },
		{ 4, "CreateOption", 86 },
		{ 4, "SetExpanded", 87 },
		{ 4, "Toggle", 88 },
		{ 4, "Destroy", 89 },
		{ 3, "CreateSection", 90 },
		{ 3, "Select", 91 },
		{ 3, "Destroy", 92 },
		{ 2, "_reflowTabs", 93 },
		{ 2, "SelectTab", 94 },
		{ 2, "CreateTab", 95 },
		{ 2, "GetTab", 96 },
		{ 2, "GetDefaultTab", 97 },
		{ 2, "CreateState", 98 },
		{ 2, "GetState", 99 },
		{ 2, "CreateExclusiveGroup", 100 },
		{ 2, "GetExclusiveGroup", 101 },
		{ 2, "Open", 102 },
		{ 2, "Close", 103 },
		{ 2, "Toggle", 104 },
		{ 2, "Destroy", 105 },
		{ 1, "CreateWindow", 106 },
		{ 5, "SetTitle", 107 },
		{ 5, "GetTitle", 108 },
		{ 5, "SetStyle", 109 },
		{ 5, "GetStyle", 110 },
		{ 5, "SetHeader", 111 },
		{ 5, "SetItems", 112 },
		{ 5, "SetGroups", 113 },
		{ 5, "AppendItem", 114 },
		{ 5, "SetSearchEnabled", 115 },
		{ 5, "SetSearchQuery", 116 },
		{ 5, "GetSearchQuery", 117 },
		{ 5, "SetSpotlight", 118 },
		{ 5, "SetSelected", 119 },
		{ 5, "GetSelected", 120 },
		{ 5, "GetSurface", 121 },
		{ 8, "Root", 122 },
		{ 8, "Scroll", 123 },
		{ 8, "Plate", 124 },
		{ 8, "Unit", 125 },
		{ 8, "Width", 126 },
		{ 8, "TextSize", 127 },
		{ 8, "LineHeight", 128 },
		{ 8, "Font", 129 },
		{ 8, "Query", 130 },
		{ 8, "Metrics", 131 },
		{ 8, "SetContentHeight", 132 },
		{ 8, "SetContentLines", 133 },
		{ 8, "Invalidate", 134 },
		{ 8, "Clear", 135 },
		{ 8, "OnResize", 136 },
		{ 8, "SetStyle", 137 },
		{ 8, "GetStyle", 138 },
		{ 8, "SetTitle", 139 },
		{ 8, "SetSearchEnabled", 140 },
		{ 8, "SetSearchQuery", 141 },
		{ 8, "Attach", 142 },
		{ 8, "Frame", 143 },
		{ 8, "Text", 144 },
		{ 8, "Button", 145 },
		{ 8, "Image", 146 },
		{ 8, "Model", 147 },
		{ 8, "Bar", 148 },
		{ 8, "Dock", 149 },
		{ 8, "SetDock", 150 },
	}) do
		v16[v17[1]][v17[2]] = v15[v17[3]]
	end

	local v17 = v16[4]
	local v18 = v15[86]

	for _, v19 in ipairs({
		{ "CreateButton", "Button" },
		{ "CreateCycleSelector", "CycleSelector" },
		{ "CreateDynamicDropdown", "DynamicDropdown" },
		{ "CreateDropdown", "Dropdown" },
		{ "CreateMultiDropdown", "MultiDropdown" },
		{ "CreateActionDropdown", "ActionDropdown" },
		{ "CreateActionMultiDropdown", "ActionMultiDropdown" },
		{ "CreateInput", "Input" },
		{ "CreateText", "Text" },
		{ "CreateLabel", "Label" },
		{ "CreateSlider", "Slider" },
		{ "CreateSlidebar", "Slidebar" },
		{ "CreateToggle", "Toggle" },
		{ "CreateSwitch", "Switch" },
		{ "CreateParagraph", "Paragraph" },
		{ "CreateCanvas", "Canvas" },
	}) do
		local v20 = v19[2]

		v17[v19[1]] = function(arg3, arg4)
			return v18(arg3, v20, arg4)
		end
	end

	for _, v19 in ipairs({
		{ 4, "AddActionMultiDropdown", "CreateActionMultiDropdown" },
		{ 6, "Follow", "Link" },
		{ 6, "Invert", "LinkInverse" },
		{ 7, "AddOption", "Add" },
		{ 7, "AddState", "Add" },
		{ 7, "SetLimit", "SetMaxActive" },
		{ 5, "Mirror", "ShareStateWith" },
		{ 5, "Follow", "Link" },
		{ 5, "Invert", "LinkInverse" },
		{ 5, "DependsOn", "ShowWhen" },
		{ 5, "VisibleWhen", "ShowWhen" },
		{ 5, "ChildOf", "SubOf" },
		{ 5, "Under", "SubOf" },
		{ 4, "AddOption", "CreateOption" },
		{ 4, "AddButton", "CreateButton" },
		{ 4, "AddCycleSelector", "CreateCycleSelector" },
		{ 4, "AddDynamicDropdown", "CreateDynamicDropdown" },
		{ 4, "AddDropdown", "CreateDropdown" },
		{ 4, "AddMultiDropdown", "CreateMultiDropdown" },
		{ 4, "AddActionDropdown", "CreateActionDropdown" },
		{ 4, "AddInput", "CreateInput" },
		{ 4, "AddText", "CreateText" },
		{ 4, "AddLabel", "CreateLabel" },
		{ 4, "AddSlider", "CreateSlider" },
		{ 4, "AddSlidebar", "CreateSlidebar" },
		{ 4, "AddToggle", "CreateToggle" },
		{ 4, "AddSwitch", "CreateSwitch" },
		{ 3, "AddSection", "CreateSection" },
		{ 2, "AddTab", "CreateTab" },
		{ 2, "AddState", "CreateState" },
		{ 2, "AddExclusiveGroup", "CreateExclusiveGroup" },
		{ 2, "CreateSelectionGroup", "CreateExclusiveGroup" },
		{ 2, "AddSelectionGroup", "CreateExclusiveGroup" },
		{ 4, "AddParagraph", "CreateParagraph" },
		{ 4, "CreateRichText", "CreateParagraph" },
		{ 4, "AddCanvas", "CreateCanvas" },
		{ 4, "CreateSurface", "CreateCanvas" },
		{ 4, "AddSurface", "CreateCanvas" },
		{ 8, "Rect", "Frame" },
		{ 8, "Label", "Text" },
		{ 8, "Redraw", "Invalidate" },
	}) do
		local v20 = v16[v19[1]]
		v20[v19[2]] = v20[v19[3]]
	end

	local tbl = {
		button = 1,
		cycleselector = 2,
		dynamicdropdown = 2,
		dropdown = 2,
		multidropdown = 3,
		actiondropdown = 4,
		actionmultidropdown = 5,
		multiactiondropdown = 5,
		input = 6,
		textbox = 6,
		label = 7,
		text = 7,
		slider = 8,
		slidebar = 8,
		switch = 9,
		toggle = 9,
		paragraph = 10,
		richtext = 10,
		richparagraph = 10,
		canvas = 11,
		surface = 11,
		freeform = 11,
	}

	v2[101] = function(arg3)
		local str = tostring(arg3):lower():gsub("[%s_%-]", "")
		return tbl[str], str
	end

	local tbl2 = { Height = 0.0749, Gap = 0.022, Tab = nil, Silent = false }
	local function fn()local H=Instance.new("Frame");H.Name="SearchBar";H.Active=false;H.AnchorPoint=Vector2.new(0.5,0);H.BackgroundColor3=Color3.fromRGB(0,0,0);H.BackgroundTransparency=0.4;H.BorderSizePixel=0;H.Position=UDim2.fromScale(0.5,1+ tbl2 .Gap);H.Size=UDim2.fromScale(1, tbl2 .Height);H.ZIndex=6;H.Parent= v6 ; v11 (H,Enum.ApplyStrokeMode.Border,0.05);local L=Instance.new("TextLabel");L.Name="Caption";L.Active=false;L.AnchorPoint=Vector2.new(0,0.5);L.BackgroundTransparency=1;L.BorderSizePixel=0;L.Position=UDim2.fromScale(0.02,0.5);L.Size=UDim2.fromScale(0.13,0.5);L.Text="Search";L.TextWrapped=false;L.TextXAlignment=Enum.TextXAlignment.Left;L.ZIndex=7;L.Parent=H; v10 (L);local h=Instance.new("Frame");h.Name="Field";h.Active=false;h.AnchorPoint=Vector2.new(1,0.5);h.BackgroundColor3=Color3.fromRGB(0,0,0);h.BackgroundTransparency=0.6;h.BorderSizePixel=0;h.ClipsDescendants=false;h.Position=UDim2.fromScale(0.982,0.5);h.Size=UDim2.fromScale(0.82,0.6);h.ZIndex=7;h.Parent=H; v11 (h,Enum.ApplyStrokeMode.Border,0.1);local F=Instance.new("Frame");F.Name="Underline";F.Active=false;F.AnchorPoint=Vector2.new(0.5,1);F.BackgroundColor3=Color3.fromRGB(255,255,255);F.BorderSizePixel=0;F.Position=UDim2.fromScale(0.5,1);F.Size=UDim2.fromScale(0,0.11);F.ZIndex=9;F.Parent=h;local b=Instance.new("TextBox");b.Name="Input";b.Active=true;b.AnchorPoint=Vector2.new(0,0.5);b.BackgroundTransparency=1;b.BorderSizePixel=0;b.ClearTextOnFocus=false;b.MultiLine=false;b.Position=UDim2.fromScale(0.025,0.5);b.Size=UDim2.fromScale(0.9,0.62);b.Text="";b.PlaceholderText="Filter features...";b.PlaceholderColor3=Color3.fromRGB(198,198,198);b.TextXAlignment=Enum.TextXAlignment.Left;b.ZIndex=8;b.Parent=h; v10 (b);local Z=Instance.new("TextButton");Z.Name="Clear";Z.Active=true;Z.AutoButtonColor=false;Z.AnchorPoint=Vector2.new(1,0.5);Z.BackgroundTransparency=1;Z.BorderSizePixel=0;Z.Position=UDim2.fromScale(0.985,0.5);Z.Size=UDim2.fromScale(0.075,0.74);Z.Text="";Z.Visible=false;Z.ZIndex=9;Z.Parent=h; v13 (Z,1.12,0.9);L=Instance.new("UIAspectRatioConstraint");L.AspectRatio=1;L.AspectType=Enum.AspectType.FitWithinMaxSize;L.DominantAxis=Enum.DominantAxis.Height;L.Parent=Z;L={45,-45};for r,O in ipairs(L)do r=Instance.new("Frame");r.Name="Arm";r.Active=false;r.AnchorPoint=Vector2.new(0.5,0.5);r.BackgroundColor3=Color3.fromRGB(255,72,72);r.BackgroundTransparency=0;r.BorderSizePixel=0;r.Position=UDim2.fromScale(0.5,0.5);r.Rotation=O;r.Size=UDim2.fromScale(0.82,0.2);r.ZIndex=10;r.Parent=Z;end; v7 (Z,function()if b:IsFocused()then b:ReleaseFocus();end;b.Text="";end);b:GetPropertyChangedSignal("Text"):Connect(function()Z.Visible=b.Text~="";end);b.Focused:Connect(function() v3 :Create(h,TweenInfo.new(0.16),{BackgroundTransparency=0.42}):Play(); v3 :Create(F,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromScale(1,0.11)}):Play();end);b.FocusLost:Connect(function() v3 :Create(h,TweenInfo.new(0.16),{BackgroundTransparency=0.6}):Play(); v3 :Create(F,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromScale(0,0.11)}):Play();end);b:GetPropertyChangedSignal("Text"):Connect(function()if  tbl2 .Silent then return;end;local L= tbl2 .Tab;if L and not L._destroyed then L._searchQuery=b.Text;L._applySearch(b.Text);end;end);local L=nil;local h=nil;h=function()local F= v8 .Y;local Z,r= tbl2 .Height/F, tbl2 .Gap/F;H.Size=UDim2.fromScale(1,Z);local O= v6 .AbsoluteSize.Y;F= v6 .AbsolutePosition.Y+O+(Z+r)*O<= v5 .AbsoluteSize.Y;if F==L then return;end;L=F;if F then H.AnchorPoint=Vector2.new(0.5,0);H.Position=UDim2.fromScale(0.5,1+r);else H.AnchorPoint=Vector2.new(0.5,1);H.Position=UDim2.fromScale(0.5,-r);end;end; v8 .OnChanged(function()L=nil;h();end); v6 :GetPropertyChangedSignal("AbsolutePosition"):Connect(h); v6 :GetPropertyChangedSignal("AbsoluteSize"):Connect(h);task.defer(h); tbl2 .SetTab=function(H) tbl2 .Tab=H; tbl2 .Silent=true;b.Text=H and H._searchQuery or""; tbl2 .Silent=false;end;end
	fn()
	local function fn2(H,L)H.Name=L.."Page";H.Active=true;H.AnchorPoint=Vector2.new(0.5,0.5);H.BackgroundColor3=Color3.fromRGB(255,255,255);H.BackgroundTransparency=1;H.BorderSizePixel=0;H.ClipsDescendants=true; v8 .OnChanged(function(h,h)if H.Parent==nil then return false;end;local F,b=0.1454/h,1-0.01500005/h;H.Position=UDim2.new(0.5000000596046448,0,(F+b)/2,0);H.Size=UDim2.new(0.9900000095367432,0,b-F,0);end);H.ZIndex=5;H.AutomaticSize=Enum.AutomaticSize.None;H.CanvasPosition=Vector2.new(0,0);H.CanvasSize=UDim2.fromOffset(0,0);H.AutomaticCanvasSize=Enum.AutomaticSize.None;H.ScrollBarImageColor3=Color3.fromRGB(255,255,255);H.ScrollBarImageTransparency=0;H.ScrollingDirection=Enum.ScrollingDirection.Y;H.ScrollingEnabled=true;H.VerticalScrollBarInset=Enum.ScrollBarInset.None;H.HorizontalScrollBarInset=Enum.ScrollBarInset.None;H.Visible=false;for h,h in ipairs(H:GetChildren())do h:Destroy();end;local h=Instance.new("UIListLayout");h.Name="ContentLayout";h.FillDirection=Enum.FillDirection.Vertical;h.HorizontalAlignment=Enum.HorizontalAlignment.Center;h.VerticalAlignment=Enum.VerticalAlignment.Top;h.SortOrder=Enum.SortOrder.LayoutOrder;h.Padding=UDim.new(0,2);h.Parent=H;L=Instance.new("UIPadding");L.Name="ContentPadding";L.PaddingTop=UDim.new(0,0);L.PaddingBottom=UDim.new(0,0);L.PaddingLeft=UDim.new(0.014000000432133675,0);L.PaddingRight=UDim.new(0.014000000432133675,0);L.Parent=H;local L=-1;local function F()local b,Z,r=math.max(0,math.ceil(h.AbsoluteContentSize.Y)),0,0;for O,O in ipairs(H:GetChildren())do if O:IsA("GuiObject")and O.Visible then Z,r=Z+1,r+math.max(0,O.AbsoluteSize.Y);end;end;return math.max(b,math.ceil(if Z>1 then r+(Z-1)*(h.Padding.Offset+h.Padding.Scale*H.AbsoluteSize.Y)else r));end;local function b()local Z,r=F(),math.max(8,H.AbsoluteSize.Y*0.06/ v8 .Y);local F=if Z>0 then(math.ceil(Z+r))else 0;if math.abs(F-L)>=1 then L=F;H.CanvasSize=UDim2.new(0,0,0,F);end;r=math.max(0,F-H.AbsoluteSize.Y);if H.CanvasPosition.Y>r then H.CanvasPosition=Vector2.new(H.CanvasPosition.X,r);end;end;local function L()H.ScrollBarThickness=math.max(2,math.floor(H.AbsoluteSize.X*0.006/ v8 .X+0.5));b();end;h:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(b);H:GetPropertyChangedSignal("AbsoluteSize"):Connect(L);task.defer(L);return h,b;end
	local function fn3(H,L)local h=L:FindFirstChildOfClass("UIAspectRatioConstraint");if not h or h.AspectRatio<=0 then return function()end;end;local F,b,Z,r,O=h.AspectRatio,L.Size.X.Scale,L.Size.X.Offset,-1,-1;h:Destroy();L.Size=UDim2.new(b,Z,0,1);H._rowUpdaters=H._rowUpdaters or{};local h=nil;h=function(a)if H._destroyed or L.Parent==nil then return;end;if not a and( v2 .windowAnimating or not H.Tab.Page.Visible)then return;end;a=H._content.AbsoluteSize.X;a=if a<=0 then H.Tab.Page.AbsoluteSize.X else a;if a<=0 then return;end;local d= v8 .X;local P,w=a*b/d+Z,tonumber(L:GetAttribute("SecretResponsiveAspect"))or F;w=math.max(0.001,w);a=math.max(1,math.floor(P/w+0.5));w=if  v9 then b/d else b;if math.abs(a-r)>=1 or math.abs(w-O)>1.0E-6 then r,O=a,w;L.Size=UDim2.new(w,Z,0,a);end;H._refreshHeight();end; v8 .OnChanged(function()if H._destroyed or L.Parent==nil then return false;end;h();end);local z={H._content:GetPropertyChangedSignal("AbsoluteSize"):Connect(h),H.Tab.Page:GetPropertyChangedSignal("AbsoluteSize"):Connect(h),L:GetAttributeChangedSignal("SecretResponsiveAspect"):Connect(h)};table.insert(H._rowUpdaters,h);h(true);task.defer(function()h(true);end);return function()for L=#H._rowUpdaters,1,-1 do if H._rowUpdaters[L]==h then table.remove(H._rowUpdaters,L);end;end;for H=#z,1,-1 do local L=z[H];if L.Connected then L:Disconnect();end;z[H]=nil;end;end;end
	local str = "__SecretSearchResults"
	local str2 = "Other Tabs"
	local function fn4(H)local L=H._searchResultsSection;if L and not L._destroyed then return L;end;L=H:CreateSection({Name= str ,DisplayName= str2 ,Expanded=true});L._isSearchResults=true;L._container.LayoutOrder=1000000;L._container.Visible=false;L._mirrors={};L._groupHeaders={};H._searchResultsSection=L;return L;end
	tbl2.ActiveScrollTween = nil
	tbl2.NavigationSerial = 0
	tbl2.NavigateToOption = function(H)if not H or H._destroyed or not H.Instance or not H.Section or H.Section._destroyed then return;end;local L=H.Section;local h=L.Tab;local F=h and h.Window;if not h or h._destroyed or not F then return;end; tbl2 .NavigationSerial= tbl2 .NavigationSerial+1;local b= tbl2 .NavigationSerial;if  tbl2 .ActiveScrollTween then  tbl2 .ActiveScrollTween:Cancel(); tbl2 .ActiveScrollTween=nil;end;F:SelectTab(h);if not L.Expanded then L:SetExpanded(true,true);end;task.spawn(function()local Z=L._heightTween;if Z then pcall(function()Z.Completed:Wait();end);else  v4 .Heartbeat:Wait();end; v4 .Heartbeat:Wait();if b~= tbl2 .NavigationSerial or H._destroyed or L._destroyed or h._destroyed or F.SelectedTab~=h then return;end;if L._refreshLayout then L._refreshLayout();end;h._updateCanvas(); v4 .Heartbeat:Wait();local F,Z=h.Page,H._visibilityHost or H.Instance;Z=if not Z.Visible then L._header else Z;if not F or not F.Parent or not Z or not Z.Parent then return;end;local H=F.CanvasPosition;local L,h=Z.AbsolutePosition.Y-F.AbsolutePosition.Y+H.Y-F.AbsoluteSize.Y*0.28,math.max(0,F.AbsoluteCanvasSize.Y-F.AbsoluteSize.Y);L=math.clamp(L,0,h); tbl2 .ActiveScrollTween= v3 :Create(F,TweenInfo.new(0.46,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{CanvasPosition=Vector2.new(H.X,L)});local H= tbl2 .ActiveScrollTween;H:Play();pcall(function()H.Completed:Wait();end);if  tbl2 .ActiveScrollTween==H then  tbl2 .ActiveScrollTween=nil;end;if b~= tbl2 .NavigationSerial or not Z.Parent or not Z.Visible then return;end;h=Z:FindFirstChild("SecretSearchNavigationHighlight");if h then h:Destroy();end;local H=Instance.new("UIStroke");H.Name="SecretSearchNavigationHighlight";H.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;H.Color= v12 ;H.LineJoinMode=Enum.LineJoinMode.Round;H.Thickness=0.065;H.Transparency=1;pcall(function()H.BorderStrokePosition=Enum.BorderStrokePosition.Outer;H.StrokeSizingMode=Enum.StrokeSizingMode.ScaledSize;end);H.Parent=Z; v3 :Create(H,TweenInfo.new(0.16),{Transparency=0.04}):Play();task.delay(0.5,function()if H.Parent then local L= v3 :Create(H,TweenInfo.new(0.28),{Transparency=1});L:Play();L.Completed:Connect(function()if H.Parent then H:Destroy();end;end);end;end);end);end
	local tbl3 = {}
	local function fn5(H)for L=# tbl3 ,1,-1 do if  tbl3 [L]==H then table.remove( tbl3 ,L);return;end;end;end
	v14.SetNotificationsEnabled = function(...) end
	v14.AreNotificationsEnabled = function(...) end
	v14.Notify = function(...) end
	v14.Finalize = function(...) end
	v[1] = fn3
	v[2] = function(H) tbl2 .SetTab(H);end
	v[3] = fn2
	v[4] = function(...) end
	return 85750186
end
