return {
	-- Penta: I'm sorry I really cannot be bothered to update the order of this table to match the new config order and grouping :(
	-- General
	--   Menu Options
	editorMenu = {
		type = "bool",
		name = "Configs in Editor",
		tooltips = { long = "Adjust the configs directly in the editor in the same menu format", short = "Show this menu in the editor" },
		default = true
	},
	documentation = {
		type = "combo",
		name = "Documentation",
		tooltips = { short = "How to explain the mod in the menu" },
		values = { "long", "short", "none" },
		valueTooltips = {
			{ long = "Thoroughly explains all noteworthy modifications with great detail\nMay require you to scroll a lot", short = "Show detailed explanation" },
			{ short = "Shorten explanation" }
		},
		default = "none"
	},
	tooltips = {
		type = "combo",
		name = "Tooltips",
		tooltips = { short = "Tooltip length when hovering" },
		values = { "long", "short", "none" },
		valueTooltips = {
			{ long = "When hovering over menu options, display a detailed tooltip", short = "Display detailed tooltip" },
			{ short = "Shorten tooltip" }
		},
		default = "long"
	},
	--   Non Editor Options
	levelSelectMultiplyBpm = {
		type = "bool",
		name = "Multiply Bpm",
		tooltips = { short = "Multiply bpm with game speed (rateMod) in level select" },
		default = true,
		off = false
	},
	levelSelectShowIncompatible = {
		type = "bool",
		name = "Show Incompatible",
		tooltips = { short = "Shows incompatible files in custom level folders" },
		default = true,
		off = false
	},
	levelSelectDynamicLoading = {
		type = "bool",
		name = "Dynamic Loading",
		tooltips = { short = "Loads levels as you scroll to reduce initial lag" },
		default = true,
		off = false
	},
	lagBack = {
		type = "bool",
		name = "Lag Back",
		tooltips = { long = "Sets you back some time before you started lagging\nYou will not miss any notes because of lag anymore this way\nHold ctrl to ignore the lagback", short = "Turns back time when you lag" },
		default = false,
		off = false
	},
	lagThreshhold = {
		type = "float",
		name = "Lag Threshhold",
		tooltips = { short = "Duration of lag to trigger" },
		default = 0.25
	},
	lagOffset = {
		type = "float",
		name = "Backtrack Amount",
		tooltips = { long = "Lag back to this amount of time before you started lagging", short = "Lag back to this offset" },
		default = 2
	},
	lagUseSeconds = {
		type = "bool",
		name = "Use Seconds",
		tooltips = { short = "Make options in seconds instead of in beats\nThis is recommended as using beats may result in unneccessary lagback on high bpms" },
		default = true
	},
	customLevelVisuals = {
		type = "bool",
		name = "Custom Level Visuals",
		tooltips = { short = "Default colors for vfx-less levels" },
		default = true,
		off = false
	},
	customWhiteColor = {
		type = "color",
		name = "White Color",
		tooltips = { short = "White color for the level" },
		default = { r = 1, g = 1, b = 1 }
	},
	customBlackColor = {
		type = "color",
		name = "Black Color",
		tooltips = { short = "Black color for the level" },
		default = { r = 0, g = 0, b = 0 }
	},
	accBar = {
		type = "bool",
		name = "Accuracy Bar",
		tooltips = { long = "Draws an accuracy bar from the previous grade to the next grade", short = "Accuracy bar within grade ingame" },
		default = false,
		off = false
	},
	accBarWidth = {
		type = "int",
		name = "Bar Width",
		tooltips = { short = "Width in pixels of the accuracy bar" },
		default = 6
	},
	accBarSide = {
		type = "combo",
		name = "Bar Side",
		tooltips = { short = "Side of the bar" },
		values = { "top", "bottom", "left", "right" },
		valueTooltips = {
			{ short = "Display bar along top of screen" },
			{ short = "Display bar along bottom of screen" },
			{ short = "Display bar along left of screen" },
			{ short = "Display bar along right of screen" }
		},
		default = "top"
	},
	accBarReverse = {
		type = "bool",
		name = "Reverse Bar",
		tooltips = { short = "Reverse the direction of the bar\nleft to right or top to bottom by default" },
		default = false
	},
	accBarColors = {
		type = "combo",
		name = "Bar Colors",
		tooltips = { short = "Colors channels the bar uses" },
		values = { "note", "player", "UI/BG", "outline/BG", "auto" },
		valueTooltips = {
			{ short = "Use the colors channels of notes" },
			{ short = "Use the color channels of the player" },
			{ short = "Use the color channels of the UI and the BG" },
			{ short = "Use the color channels of the outline and the BG" },
			{ short = "Use the color channels of the presets that have the greatest contrast" }
		},
		default = "auto"
	},
	accBarSmooth = {
		type = "float",
		name = "Bar Smooth",
		tooltips = { short = "1 is harsh, 0.1 is smooth" },
		default = 0.35
	},
	--   Advanced
	keyHandling = {
		type = "combo",
		name = "Property Filter",
		tooltips = { long = "Which filter to use when searching for changes within events to undo/redo\nThe whitelist is out of date", short = "Parameter filter for undo/redo\nWhitelist out of date" },
		values = { "whitelist", "blacklist" },
		valueTooltips = {
			{ long = "Ignores all unsupported event parameters added by other mods (especially when they are editor-only mods that auto update event parameters with irrelevant paramter changes (that you wouldnt want to be able to undo/redo), overriding your undo history, making you unable to redo anymore)", short = "Ignores unsupported parameters" },
			{ long = "Save changes of all unsupported event parameters added by other mods (especially when you want to be able to undo/redo them and they dont auto update, basically a gameplay altering mod or custom events)",                                                                                   short = "Takes unsupported parameters into account" }
		},
		default = "blacklist"
	},
	randomizeWindows = {
		type = "combo",
		name = "Randomize UI",
		tooltips = { short = "Randomizes editor UI position and size" },
		values = { "off", "edit", "playtest" },
		valueTooltips = { {}, { short = "Randomize upon entering the editor" }, { short = "Randomize upon playtest" } },
		default = "off",
		off = "off"
	},
	imguiGuide = {
		type = "bool",
		name = "ImGui Manual",
		tooltips = { short = "The official ImGui manual" },
		default = false,
		off = false
	},

	-- Visuals
	--   Editor
	editorBgColor = {
		type = "color",
		name = "White Color",
		tooltips = { short = "White color for the editor" },
		default = { r = 1, g = 1, b = 1 },
		off = { r = 1, g = 1, b = 1 }
	},
	editorSnapColor = {
		type = "color",
		name = "Grey Color",
		tooltips = { short = "Grey color for the editor" },
		default = { r = 0.75, g = 0.75, b = 0.75 },
		off = { r = 0.75, g = 0.75, b = 0.75 }
	},
	editorBlackColor = {
		type = "color",
		name = "Black Color",
		tooltips = { short = "Black color for the editor" },
		default = { r = 0, g = 0, b = 0 },
		off = { r = 0, g = 0, b = 0 }
	},
	colorPreview = {
		type = "bool",
		name = "Color Preview",
		tooltips = { long = "Adds the ability to preview the current colors of all color channels, even while they are eased, respecting load beat as well", short = "Shows current color channel color" },
		default = true,
		off = false
	},
	colorEasePreview = {
		type = "bool",
		name = "Channel Preview",
		tooltips = { short = "Adds an overlay tracking bgColor, outline, noise and HoM" },
		default = true,
		off = false
	},
	easeList = {
		type = "bool",
		name = "Ease List",
		tooltips = { short = "Shows a list of all eases and their values" },
		default = true,
		off = false
	},
	easeListUse = {
		type = "bool",
		name = "Hide Useless",
		tooltips = { short = "Hides eases that apparently do nothing" },
		default = false
	},
	easeListUsed = {
		type = "bool",
		name = "Hide Unused",
		tooltips = { short = "Hides eases not used in the level" },
		default = true
	},
	easeListSerious = {
		type = "bool",
		name = "Hide Troll",
		tooltips = { short = "Hides eases that softlock you or crash the game" },
		default = false
	},
	easeListSelectChanged = {
		type = "bool",
		name = "Select Changed",
		tooltips = { short = "Auto selects non default values" },
		default = true
	},
	easeListSelected = {
		type = "bool",
		name = "Hide Unselected",
		tooltips = { short = "Hides eases not selected by the user" },
		default = false
	},
	easeListRound = {
		type = "bool",
		name = "Round decimals",
		tooltips = { short = "Rounds to the third decimal" },
		default = true
	},
	coordsDisplay = {
		type = "bool",
		name = "Mouse Coordinates",
		tooltips = { short = "Shows the mouse coordinates" },
		default = false,
		off = false
	},
	zoomMin = {
		type = "float",
		name = "Min Zoom",
		tooltips = { short = "Minimum distance between beat circles" },
		default = 2,
		off = 20
	},
	zoomMax = {
		type = "float",
		name = "Max Zoom",
		tooltips = { short = "Maximum distance between beat circles" },
		default = 120,
		off = 100
	},
	editorBeats = {
		type = "float",
		name = "Editor Beats",
		tooltips = { short = "Amount of beats drawn in the editor" },
		default = 24,
		off = 10
	},
	scrollPast = {
		type = "float",
		name = "Scroll Past",
		tooltips = { long = "Amount of beats you can scroll past the beginning of the level", short = "Beats past the beginning" },
		default = 1,
		off = 0
	},
	shortenParams = {
		type = "bool",
		name = "Shorten Params",
		tooltips = { long = "Use Abbreviations to shorten the event parameter names in the event editor", short = "Abbreviate event parameter names" },
		default = false,
		off = false
	},
	fullSize = {
		type = "bool",
		name = "Full size",
		tooltips = { long = "Widens the input fields in the event/level properties editor as much as possible", short = "Widens input fields to the max" },
		default = true,
		off = false
	},
	inputSize = {
		type = "int",
		name = "Input Size",
		tooltips = { long = "Set the size for the input fields in the event editor", short = "Size for input fields" },
		default = 150,
		off = 0
	},
	betterCombo = {
		type = "bool",
		name = "Better Select",
		tooltips = { long = "Makes the popup menu for the selection input as large as possible and the width resize to the selected option, removing the arrow for space", short = "Adjusts visuals for the selection input" },
		default = true,
		off = false
	},
	preciseInputs = {
		type = "bool",
		name = "Precise Inputs",
		tooltips = { short = "More decimals for event parameters" },
		default = false,
		off = false
	},
	hideHelpMarkers = {
		type = "bool",
		name = "Hide Help Markers",
		tooltips = { long = "Makes the tooltip display over the label and input field instead of creating a help marker for that", short = "Remove the help marker for a tooltip" },
		default = true,
		off = false
	},
	livelyCranky = {
		type = "bool",
		name = "Lively Cranky",
		tooltips = { long = "Makes cranky (blink, fall asleep NOT IN EA), happy when holding the modifier hotkey, and >< after playtesting", short = "Animates cranky's face" },
		default = true,
		off = false
	},
	currentPaddle = {
		type = "bool",
		name = "Current Paddle",
		tooltips = { long = "Shows how the paddle looks like ingame at this beat", short = "Visualizes paddle events in the editor" },
		default = true,
		off = false
	},
	currentPaddleHeight = {
		type = "bool",
		name = "Current Paddle Height",
		tooltips = { long = "Shows how the paddle height looks like ingame at this beat", short = "Visualizes paddle height in the editor" },
		default = false,
		off = false
	},
	currentSprite = {
		type = "bool",
		name = "Current Sprite",
		tooltips = { long = "Shows how cranky's face looks like ingame at this beat", short = "Visualizes player sprite events in the editor" },
		default = true,
		off = false
	},
	easeCurrentValues = {
		type = "bool",
		name = "Current ease value",
		tooltips = { short = "Reveals the current value for the selected ease" },
		default = true,
		off = false
	},
	betterBookmarks = {
		type = "bool",
		name = "Better Bookmarks",
		tooltips = { short = "Small (visual) adjustments to the alt wheel" },
		default = true,
		off = false
	},
	--   Markers
	whiteSelected = {
		type = "combo",
		name = "Custom Select Border",
		tooltips = { short = "Select borders will be white instead of black" },
		values = { "cut corners", "on", "off" },
		valueTooltips = {
			{ short = "Cut the corners to match a popular texture pack" },
		},
		default = "off",
		off = "off"
	},
	selectedBorderColor = {
		type = "color",
		name = "Border Color",
		tooltips = { short = "Color used for the selection border" },
		default = { r = 0, g = 0, b = 0, a = 1 }
	},
	markRepeat = {
		type = "combo",
		name = "Mark Repeat",
		tooltips = { long = "Visually marks the positions or repeated eases and events", short = "Mark repeated eases and events" },
		values = { "on", "selected", "off" },
		valueTooltips = {
			nil,
			{ short = "Only show for the selected event" }
		},
		default = "on",
		off = "off"
	},
	showDuration = {
		type = "combo",
		name = "Show Duration",
		tooltips = { long = "Visually indicates the length of the durations of eases and events as lines following the event", short = "Durations are drawn as lines" },
		values = { "on", "selected", "off" },
		valueTooltips = {
			nil,
			{ short = "Only show for the selected event" }
		},
		default = "on",
		off = "off"
	},
	durationColor = {
		type = "color",
		name = "Line Color",
		tooltips = { short = "Color used for the line" },
		default = { r = 0, g = 1, b = 0, a = 0.5 }
	},
	durationSelectedColor = {
		type = "color",
		name = "Selected Color",
		tooltips = { short = "Color used for the line when selected" },
		default = { r = 1, g = 0, b = 0, a = 0.5 }
	},
	durationSameEasingColor = {
		type = "color",
		name = "Same Easing Color",
		tooltips = { short = "Color used for the line when the event eases the same thing" },
		default = { r = 0, g = 0, b = 1, a = 0.5 }
	},
	markSameEasing = {
		type = "bool",
		name = "Same Easing Markers",
		tooltips = { long = "Visually marks events easing the same value as the selected event", short = "Mark events easing the selected events value" },
		default = true,
		off = false
	},
	markEndAnglePosition = {
		type = "combo",
		name = "End Angle Markers",
		tooltips = { long = "Visually marks the start or end postitons of notes with end angles", short = "Mark start or end angles" },
		values = { "on", "selected", "off" },
		valueTooltips = {
			nil,
			{ short = "Only show for the selected event" }
		},
		default = "on",
		off = "off"
	},
	displayEndAngle = {
		type = "bool",
		name = "At End Angle",
		tooltips = { short = "Draw notes at their end angle instead" },
		default = true,
		off = false
	},
	showParam = {
		type = "combo",
		name = "Quick Property",
		tooltips = { long = "Draws one property of an event as a number on its sprite", short = "Draws numbers on events" },
		values = { "none", "order", "speedMult", "beattoolsRepeatParent", "repeats" },
		valueTooltips = {},
		default = "order",
		off = "none"
	},
	shadow = {
		type = "bool",
		name = "Shadow",
		tooltips = { short = "Draw a shadow instead of an outline" },
		default = true
	},
	fgColor = {
		type = "color",
		name = "Text Color",
		tooltips = { short = "Color used for the text" },
		default = { r = 1, g = 0.5, b = 0 }
	},
	bgColor = {
		type = "color",
		name = "Background Color",
		tooltips = { short = "Color used for the outline/shadow" },
		default = { r = 0, g = 0, b = 0 }
	},
	lineColor = {
		type = "color",
		name = "Marker Color",
		tooltips = { short = "Color used for the position marker" },
		default = { r = 0.373, g = 0.373, b = 0.373, a = 0.5 }
	},
	shadow2 = {
		type = "bool",
		name = "Shadow",
		tooltips = { short = "Draw a shodow instead of an outline" },
		default = false
	},
	fgColor2 = {
		type = "color",
		name = "Text Color",
		tooltips = { short = "Color used for the text" },
		default = { r = 0, g = 0.259, b = 1 }
	},
	bgColor2 = {
		type = "color",
		name = "Background Color",
		tooltips = { short = "Color used for the outline/shadow" },
		default = { r = 1, g = 1, b = 1 }
	},
	--   Stacking
	xOffset = {
		type = "int",
		name = "X Offset",
		tooltips = { long = "Offsets non-notes by this amount horizontally visually in the editor when stacked", short = "Visual x offset between stacked events" },
		default = 4,
		off = 0
	},
	yOffset = {
		type = "int",
		name = "Y Offset",
		tooltips = { long = "Offsets non-notes by this amount vertically visually in the editor when stacked", short = "Visual y offset between stacked events" },
		default = 4,
		off = 0
	},
	alpha = {
		type = "float",
		name = "Alpha",
		tooltips = { long = "Draws non-notes with this alpha value when stacked\n(1 = opaque)", short = "Alpha value of stacked events" },
		default = 0.5,
		off = 1
	},
	stackingNotes = {
		type = "bool",
		name = "Stacked Notes",
		tooltips = { short = "Mark stacked gameplay" },
		default = true,
		off = false
	},
	editorOutlines = {
		type = "bool",
		name = "Event Outlines",
		tooltips = { short = "Requires the mod \"Editor Outlines\" by Kakadu" },
		default = true,
		off = false
	},
	editorOutlineOutlines = {
		type = "bool",
		name = "Outline Outlines",
		tooltips = { short = "Makes difficult to see outlines more visually noticable" },
		default = false,
		off = false
	},
	editorOutlineInlines = {
		type = "bool",
		name = "Outline Inlines",
		tooltips = { short = "Makes difficult to see outlines even more visually noticable" },
		default = false,
		off = false
	},
	editorOutlineThin = {
		type = "bool",
		name = "Thin Outlines",
		tooltips = { short = "Makes outlines thinner" },
		default = false,
		off = false
	},

	-- Features
	--   Metadata
	browserCharter = {
		type = "bool",
		name = "Charter in Browser",
		tooltips = { short = "Ability to edit the charter credited in the browser" },
		default = true,
		off = false
	},
	charter = {
		type = "text",
		name = "Default Charter",
		tooltips = { long = "The name that will be automatically set when creating a new level or variant", short = "Default name for a new variant" },
		default = "Me"
	},
	--   Adjustments
	dragThreshhold = {
		type = "int",
		name = "Drag Threshhold",
		tooltips = { long = "Distance you need to move your mouse to initiate dragging", short = "Start event drag after distance" },
		default = 5,
		off = 10
	},
	roundSelectedTimes = {
		type = "bool",
		name = "Round Event Time",
		tooltips = { short = "Rounds selected event times to the third decimal" },
		default = false,
		off = false
	},
	--   Features
	saveAngleBeatSnap = {
		type = "bool",
		name = "Save Angle/Beat Snap",
		tooltips = { short = "Save angle/beat snap between editor sessions" },
		default = true,
		off = false
	},
	angleDefault = {
		type = "int",
		name = "Angle Snap",
		tooltips = { long = "Default index for the angle snap list\nStarts from 1 which is the first entry of the list till the length of the list\nDefaults to the custom angle snap if invalid", short = "Default index for the angle snap list" },
		default = 3,
		off = 3
	},
	customAngleDefault = {
		type = "int",
		name = "Custom Angle",
		tooltips = { short = "Default custom angle snap" },
		default = 32,
		off = 32
	},
	beatDefault = {
		type = "int",
		name = "Beat Snap",
		tooltips = { long = "Default index for the beat snap list\nStarts from 1 which is the first entry of the list till the length of the list\nDefaults to the custom beat snap if invalid", short = "Default index for the beat snap list" },
		default = 2,
		off = 2
	},
	customBeatDefault = {
		type = "int",
		name = "Custom Beat",
		tooltips = { short = "Default custom beat snap" },
		default = 16,
		off = 16
	},
	angleSnapValues = {
		type = "list",
		name = "Angle List",
		tooltips = { short = "Cycle between these angle snap values" },
		default = { 8, 12, 16, 24, 32 },
		off = { 8, 12, 16, 24, 32 }
	},
	beatSnapValues = {
		type = "list",
		name = "Beat List",
		tooltips = { short = "Cycle between these beat snap values" },
		default = { 1, 2, 3, 4, 6, 8, 12, 16 },
		off = { 1, 2, 3, 4, 6, 8, 12, 16 }
	},
	betterMoveSelection = {
		type = "bool",
		name = "Better Move Selection",
		tooltips = { long = "Moving the selection also takes the end angle into account", short = "Support for end angle" },
		default = true,
		off = false
	},
	betterUntagging = {
		type = "bool",
		name = "Better Untagging",
		tooltips = { long = "Untagging also takes angle2 and end angle into account\nThis is not default behavior for unmodded", short = "Support for angle2 and end angle" },
		default = true,
		off = false
	},
	fakeRepeat = {
		type = "bool",
		name = "Fake Repeat",
		tooltips = { long = "Adds a fake repeat option by updating hidden events, which are visible when unmodded, making it basically compatible\nReminder to convert repeated events instead of trying to edit them with this option off because when it's on again, they may auto update, losing your progress", short = "Fakes a unmodded-compatible repeat option for non ease events" },
		default = true,
		off = false
	},
	ignoreUntagPrompt = {
		type = "bool",
		name = "Ignore Untag Prompt",
		tooltips = { long = "Ignore the prompt that appears to confirm untagging all tags with the same name as the selected one (short: untag same tag name) and instead immediately untag the same tags", short = "Auto-confirm the prompt for untagging same tags" },
		default = false
	},
	groupTimeDifference = {
		type = "float",
		name = "Group Time Diff",
		tooltips = { long = "Grouped changes (that get undone/redone in one ctrl button press) have this much time difference to the next change in seconds", short = "Minimum time difference for a undo/redo change group to form" },
		default = 0.5
	},
	spreadSnap = {
		type = "int",
		name = "Spread Snap",
		tooltips = { long = "The angle snap that events will try to spread at when the button for it is pressed", short = "Angle snap events will try to spread to" },
		default = 32
	},
	spreadType = {
		type = "combo",
		name = "Spread Type",
		tooltips = { short = "How events get spread" },
		values = { "around", "clockwise", "counterclockwise", "absolute" },
		valueTooltips = {
			{ short = "Around original angle" },
			{ short = "Clockwise to original angle" },
			{ short = "Counterclockwise to original angle" },
			{ short = "Clockwise to angle 0" }
		},
		default = "around"
	},
	showEventGroups = {
		type = "bool",
		name = "Event Groups",
		tooltips = { short = "Adjust visibility of different events by grouping them together" },
		default = true,
		off = false
	},
	--   Buttons
	untaggingButtons = {
		type = "bool",
		name = "(Un)Tagging Buttons",
		tooltips = { long = "Buttons to tag the selected event or untag the current selected tag or all tags with the same name as the selected one (short: untag same tag name)", short = "Buttons for tagging/untagging" },
		default = true,
		off = false
	},
	spreadButtons = {
		type = "bool",
		name = "Spread Buttons",
		tooltips = { long = "Button to spread the overlapping events you've selected" },
		default = true,
		off = false
	},
	mouseCoordsButton = {
		type = "bool",
		name = "Mouse Coords Button",
		tooltips = { short = "Button to copy coordinates of mouse to parameter" },
		default = true,
		off = false
	},
	--   Hotkey
	restartInPlaytest = {
		type = "bool",
		name = "Restart In Playtest",
		tooltips = { long = "Hotkey to restart to the begin of playtest (restart hotkey)", short = "restart hotkey" },
		default = true,
		off = false
	},
	jumpEvents = {
		type = "bool",
		name = "Jump To Events",
		tooltips = { long = "Hotkeys to jump to the next/previous selected events (ctrl + up/down arrow)", short = "ctrl + up/down arrow" },
		default = true,
		off = false
	},
	decoRotation = {
		type = "bool",
		name = "Deco Rotation",
		tooltips = { short = "Up/down keys rotate deco by 1 instead of angle snap" },
		default = true,
		off = false
	},
	minInvisAt = {
		type = "float",
		name = "Min Invis End Beat",
		tooltips = { short = "..." },
		default = 0,
		off = 0
	},
	maxInvisAt = {
		type = "float",
		name = "Max Invis End Beat",
		tooltips = { short = "..." },
		default = 0,
		off = 0
	},
	minStartInvis = {
		type = "float",
		name = "Min Invis Start Beat",
		tooltips = { short = "..." },
		default = 0,
		off = 0
	},
	maxStartInvis = {
		type = "float",
		name = "Max Invis Start Beat",
		tooltips = { short = "..." },
		default = 0,
		off = 0
	},
	minCombo = {
		type = "float",
		name = "Min Combo",
		tooltips = { short = "..." },
		default = 0,
		off = 0
	},
	maxCombo = {
		type = "float",
		name = "Max Combo",
		tooltips = { short = "..." },
		default = 0,
		off = 0
	},

	-- newer options i couldnt be bothered to sort, especially after the config menu got reordered and i didnt reorder it in this file
	bookmarkList = {
		type = "bool",
		name = "Bookmark List",
		tooltips = { short = "Lists all bookmarks of a level" },
		default = true,
		off = false
	},
	sillyNisenenGimmick = {
		type = "bool",
		name = "Nisenen Gimmick",
		tooltips = { short = "Show the hidden event parameter" },
		default = true,
		off = false
	},
	bounceDragging = {
		type = "bool",
		name = "Bounce Dragging",
		tooltips = { short = "Drag bounces like holds" },
		default = true,
		off = false
	},
	bounceDoubleClick = {
		type = "bool",
		name = "Bounce Amount Dragging",
		tooltips = { short = "Double click to adjust bounce amount through dragging" },
		default = true,
		off = false
	},
	speedScrolling = {
		type = "bool",
		name = "Speed Scrolling",
		tooltips = { short = "Removes cooldown when scrolling some menus" },
		default = true,
		off = false
	},
	autoFixSides = {
		type = "bool",
		name = "Fix Sides",
		tooltips = { short = "Normalizes the angle of sides in any level you edit" },
		default = false,
		off = false
	},
	ctrlSelect = {
		type = "bool",
		name = "Ctrl Select",
		tooltips = { long = "Replaces the ctrl click with a ctrl select feature, taking overlapping events into account\n\"c\" click to copy single events", short = "Toggles the ctrl select feature" },
		default = true,
		off = false
	},
	convertSingle = {
		type = "bool",
		name = "Convert Selection",
		tooltips = { short = "Converts single multiselected event to selected event" },
		default = true,
		off = false
	},
	copySingle = {
		type = "bool",
		name = "Copy Single",
		tooltips = { short = "Allows copying a single selected event" },
		default = true,
		off = false
	},
	ignoreLoopPoints = {
		type = "bool",
		name = "Ignore Loop Points",
		tooltips = { short = "Previews the full song" },
		default = false,
		off = false
	},
	rememberMultiselectDelta = {
		type = "bool",
		name = "Remember Delta",
		tooltips = { short = "Remembers enabling delta mode in multiselect between sessions" },
		default = false,
		off = false
	},
	menuMusicInEditor = {
		type = "bool",
		name = "Editor Music",
		tooltips = { short = "Plays menu music in the editor" },
		default = true,
		off = false
	},
	editorCalculator = {
		type = "bool",
		name = "Calculator",
		tooltips = { short = "Calculator window in editor" },
		default = true,
		off = false
	},
	search = {
		type = "text",
		name = "Search",
		tooltips = { short = "Search for configs" },
		default = "",
		off = ""
	},
	angleDials = {
		type = "bool",
		name = "Angle dials",
		tooltips = { short = "Dial buttons to edit angles easier" },
		default = true,
		off = false
	},
	testKey = {
		type = "key",
		name = "Test Hotkey",
		tooltips = { short = "Generating events for Logic Gatekeeper" },
		default = {},
		off = {}
	},
	testKey2 = {
		type = "key",
		name = "Test Hotkey 2",
		tooltips = { short = "Finding ease list eases" },
		default = {},
		off = {}
	},
	testKey3 = {
		type = "key",
		name = "Test Hotkey 3",
		tooltips = { short = "Tooly" },
		default = {},
		off = {}
	},
	testKey4 = {
		type = "key",
		name = "Test Hotkey 4",
		tooltips = { short = "Show lovely warnings" },
		default = {},
		off = {}
	},
	testKey5 = {
		type = "key",
		name = "Test Hotkey 5",
		tooltips = { short = "Misc" },
		default = {},
		off = {}
	},
	easeListUsedVars = {
		type = "bool",
		name = "Hide Unused Vars Eases",
		tooltips = { short = "Hides the 100 vars eases if unused" },
		default = true
	},
	rateModLimits = {
		type = "bool",
		name = "Loosen Speed Range",
		tooltips = { short = "Game speed selector ranges from 0.01-50x instead of 0.5-5x" },
		default = true,
		off = false
	},
	undoHistory = {
		type = "bool",
		name = "Undo History",
		tooltips = { short = "Shows all changes with the ability to jump between them" },
		default = true,
		off = false
	},
	recordPosition = {
		type = "key",
		name = "Record Mouse Hotkey",
		tooltips = { short = "Hotkey to record the current mouse position (default: r)" },
		default = { { {}, "key:r" } },
		off = {}
	},
	tagSelection = {
		type = "key",
		name = "(Un)Tagging Hotkeys",
		tooltips = { long = "Hotkeys to tag selected events (default: t),\nuntag selected events (default: shift + t) or\nuntag all tags with same tag as the selected ones (default: ctrl + t)", short = "Ctrl to untag tags with same name, shift to untag, normal to tag" },
		default = { { {}, "key:t" } },
		off = {}
	},
	undoMultiple = {
		type = "key",
		name = "Undo Hotkey",
		tooltips = { long = "Hotkey to undo (default: ctrl + z)", short = "Undo multiple changes" },
		default = { { { ["bind:ctrl"] = true }, "key:z" } },
		off = {}
	},
	redoMultiple = {
		type = "key",
		name = "Redo Hotkey",
		tooltips = { long = "Hotkey to redo (default: ctrl + shift + z)", short = "Redo multiple changes" },
		default = { { { ["bind:ctrl"] = true, ["bind:shift"] = true }, "key:z" } },
		off = {}
	},
	undoSingle = {
		type = "key",
		name = "Undo Single Hotkey",
		tooltips = { long = "Hotkey to undo a single change (default: z)", short = "Undo single change" },
		default = { { {}, "key:z" } },
		off = {}
	},
	redoSingle = {
		type = "key",
		name = "Redo Single Hotkey",
		tooltips = { long = "Hotkey to redo a single change (default: shift + z)", short = "Redo single change" },
		default = { { { ["bind:shift"] = true }, "key:z" } },
		off = {}
	},
	hideMenus = {
		type = "key",
		name = "Hide Menus Hotkey",
		tooltips = { long = "Hotkey to toggle hiding the editor menus (default: h)", short = "Hide editor menus" },
		default = { { {}, "key:h" } },
		off = {}
	},
	stopImGuiMove = {
		type = "bool",
		name = "Stop ImGui Move",
		tooltips = { short = "Prevents the moving of windows in editor" },
		default = false,
		off = false
	},
	stopImGuiResize = {
		type = "bool",
		name = "Stop ImGui Resize",
		tooltips = { short = "Prevents the resizing of windows in editor\nDoes not affect docked windows" },
		default = false,
		off = false
	},
	toggleMenuMusic = {
		type = "key",
		name = "Toggle Menu Music",
		tooltips = { short = "Toggles... you guessed it, the menu music on and off" },
		default = {},
		off = {}
	},
	alphaTransparent = {
		type = "float",
		name = "Transparent",
		tooltips = { long = "Alpha value of transparent events\n(1 = opaque)", short = "Alpha value of transparent events" },
		default = 0.75,
		off = 0.3
	},
	alphaGhost = {
		type = "float",
		name = "Ghost",
		tooltips = { long = "Alpha value of ghost events\n(1 = opaque)", short = "Alpha value of ghost events" },
		default = 0.25,
		off = 0.3
	},
	focusEventEditor = {
		type = "bool",
		name = "Focus Event Editor",
		tooltips = { short = "Brings the event editor to the front when selecting an event" },
		default = true,
		off = false
	},
	multiselectColor = {
		type = "color",
		name = "Multiselect Color",
		tooltips = { short = "Color used for multiselection" },
		default = { r = 0, g = 1, b = 0 }
	},
	biggestBeatsColor = {
		type = "color",
		name = "Limit Color",
		tooltips = { short = "Color used for the largest and smallest beat with events of a level" },
		default = { r = 0.5, g = 0.5, b = 0.5 }
	},
	startingBeatColor = {
		type = "color",
		name = "Starting Beat Color",
		tooltips = { short = "Color used for the starting beat" },
		default = { r = 1, g = 0, b = 0 }
	},
	loadBeatColor = {
		type = "color",
		name = "Load Beat Color",
		tooltips = { short = "Color used for the load beat" },
		default = { r = 1, g = 0, b = 0 }
	},
	multiselectRings = {
		type = "bool",
		name = "Multiselect Rings",
		tooltips = { short = "Use modded multiselect rings for improved visual clarity" },
		default = true,
		off = false
	},
	biggestBeatsRings = {
		type = "bool",
		name = "Limit Rings",
		tooltips = { short = "Draw rings for the largest and smallest beat with events of a level" },
		default = false,
		off = false
	},
	startingBeatRing = {
		type = "bool",
		name = "Starting Beat Ring",
		tooltips = { short = "Draw a ring for the starting beat" },
		default = true,
		off = false
	},
	loadBeatRing = {
		type = "bool",
		name = "Load Beat Ring",
		tooltips = { short = "Draw a ring for the load beat" },
		default = true,
		off = false
	},
	bookmarkRings = {
		type = "bool",
		name = "Bookmark Rings",
		tooltips = { short = "Draw outline rings for bookmarks instead\nIncompatible with \"Bookmark Outline Rings\" by K4kadu" },
		default = true,
		off = false
	},
	alwaysGearshift = {
		type = "bool",
		name = "Always Hear Gearshift",
		tooltips = { short = "Hear Professor Gearshifts beautiful voice regardless of costume!" },
		default = false,
		off = false
	},
	gearshiftPopulation = {
		type = "int",
		name = "Gearshift Population",
		tooltips = { short = "Hear Professor Gearshifts beautiful voice more often!" },
		default = 1,
		off = 1
	},
	moreSplashes = {
		type = "bool",
		name = "More Splashes",
		tooltips = { short = "\"moar splash text with more refrences and community funnies™\"\n- Gotchfutchian" },
		default = true,
		off = false
	},
	["editorKeybind reset window positions"] = {
		type = "key",
		name = "[internal] editorKeybind reset window positions",
		default = { { { ["bind:ctrl"] = true }, "key:r" } },
		off = { { { ["bind:ctrl"] = true }, "key:r" } }
	},
	["editorKeybind jump to event position"] = {
		type = "key",
		name = "[internal] editorKeybind jump to event position",
		default = { { {}, "key:f" } },
		off = { { {}, "key:f" } }
	},
	["editorKeybind speedmod UP"] = {
		type = "key",
		name = "[internal] editorKeybind speedmod UP",
		default = { { { ["bind:shift"] = true }, "key:]" } },
		off = { { { ["bind:shift"] = true }, "key:]" } }
	},
	["editorKeybind speedmod DOWN"] = {
		type = "key",
		name = "[internal] editorKeybind speedmod DOWN",
		default = { { { ["bind:shift"] = true }, "key:[" } },
		off = { { { ["bind:shift"] = true }, "key:[" } }
	},
	["hardCodedEditorKeybind show navigation wheel"] = {
		type = "key",
		name = "[internal] hardCodedEditorKeybind show navigation wheel",
		default = { { {}, "bind:alt" } },
		off = { { {}, "bind:alt" } }
	},
	["hardCodedEditorKeybind jump to previous section"] = {
		type = "key",
		name = "[internal] hardCodedEditorKeybind jump to previous section",
		default = { { { ["bind:alt"] = true }, "bind:move_left" } },
		off = { { { ["bind:alt"] = true }, "bind:move_left" } }
	},
	["hardCodedEditorKeybind jump to next section"] = {
		type = "key",
		name = "[internal] hardCodedEditorKeybind jump to next section",
		default = { { { ["bind:alt"] = true }, "bind:move_right" } },
		off = { { { ["bind:alt"] = true }, "bind:move_right" } }
	},
	ctrlSelectKey = {
		type = "key",
		name = "Ctrl Select Hotkey",
		tooltips = { short = "Ctrl select events" },
		default = { { { ["bind:ctrl"] = true }, "bind:mouse1" } },
		off = {}
	},
	tooly = {
		type = "bool",
		name = "Beatsolver",
		tooltips = { short = "Solves beats and blocks for you\n(Tasbot for levels)\n(AKA: Tooly, Beatblockbot)" },
		default = false,
		off = false
	},
	copyCaching = {
		type = "bool",
		name = "Save Copied Events",
		tooltips = { short = "Saved copied events between editor sessions" },
		default = true,
		off = false
	},
	splashTextWindow = {
		type = "bool",
		name = "Splash Text Window",
		tooltips = { short = "Shows a window to set the current splash text" },
		default = true,
		off = false
	},
	betterBookmarkSnap = {
		type = "int",
		name = "Alt Wheel Snap",
		tooltips = { short = "Amount of Degrees to snap" },
		default = 10
	},
	textPopOut = {
		type = "bool",
		name = "Text Input Popup",
		tooltips = { short = "For text inputs with a large amount of text, opens a autoresizing moveable popup to see more text" },
		default = true,
		off = false
	},
	hideVanillaUndo = {
		type = "bool",
		name = "Hide Vanilla Undo",
		tooltips = { short = "Hide the vanilla undo/redo window" },
		default = false,
		off = false
	},
	compareWindow = {
		type = "bool",
		name = "Nitt's Corner",
		tooltips = { short = "Made for nittneuk related code\nCollab Merger:\nHelps with merging parts that have events in common, bc they are built on the same gameplay file, made for Velocity\nText 2 Chart:\nUses specific syntax to convert text to gameplay" },
		default = false,
		off = false
	},
	noteWhiteColor = {
		type = "color",
		name = "Note White Color",
		tooltips = { short = "White color for the notes" },
		default = { r = 1, g = 1, b = 1 }
	},
	noteBlackColor = {
		type = "color",
		name = "Note Black Color",
		tooltips = { short = "Black color for the notes" },
		default = { r = 0, g = 0, b = 0 }
	},
	playerWhiteColor = {
		type = "color",
		name = "Player White Color",
		tooltips = { short = "White color for the player" },
		default = { r = 1, g = 1, b = 1 }
	},
	playerBlackColor = {
		type = "color",
		name = "Player Black Color",
		tooltips = { short = "Black color for the player" },
		default = { r = 0, g = 0, b = 0 }
	},
	playerRedColor = {
		type = "color",
		name = "Player Red Color",
		tooltips = { short = "Red color for the player" },
		default = { r = 1, g = 0, b = 0 }
	},
	playerBlueColor = {
		type = "color",
		name = "Player Blue Color",
		tooltips = { short = "Blue color for the player" },
		default = { r = 0, g = 0, b = 1 }
	},
	playerGreenColor = {
		type = "color",
		name = "Player Green Color",
		tooltips = { short = "Green color for the player" },
		default = { r = 0, g = 1, b = 0 }
	},
	playerYellowColor = {
		type = "color",
		name = "Player Yellow Color",
		tooltips = { short = "Yellow color for the player" },
		default = { r = 1, g = 1, b = 0 }
	},
	playerPinkColor = {
		type = "color",
		name = "Player Pink Color",
		tooltips = { short = "Pink color for the player" },
		default = { r = 1, g = 0, b = 1 }
	},
	playerLightBlueColor = {
		type = "color",
		name = "Player Light Blue Color",
		tooltips = { short = "Light Blue color for the player" },
		default = { r = 0, g = 1, b = 1 }
	},
	testytest = {
		type = "wrapped",
		name = "TESTYTEST",
		tooltips = { short = "testestestestestestestestestestestest" },
		default = ""
	},
	invalidTags = {
		type = "bool",
		name = "Invalid Tags",
		tooltips = { short = "Marks invalid tags" },
		default = true,
		off = false
	},
	bounceCount = {
		type = "bool",
		name = "Bounce Count",
		tooltips = { short = "Makes bounces have their sides increase with the amount of bounces" },
		default = false,
		off = false
	},
	bounceCountMax = {
		type = "int",
		name = "Max Bounce Sides",
		tooltips = { short = "Use 0 for no limit" },
		default = 6
	},
	unhideVariants = {
		type = "bool",
		name = "Unhide Variants",
		tooltips = { short = "Shows hidden variants in Atom Map and Song Select" },
		default = false,
		off = false
	},
	betterHoldPlacing = {
		type = "bool",
		name = "Hold Placing",
		tooltips = { short = "Drag to place a hold instead of tapping" },
		default = true,
		off = false
	},
	placeNoDuration = {
		type = "bool",
		name = "No Duration Placing",
		tooltips = { short = "The default hold has 0 duration instead of 1" },
		default = false,
		off = false
	},
	betterHoldDragging = {
		type = "bool",
		name = "Hold Dragging",
		tooltips = { short = "Leaves the other hold end static when dragging" },
		default = true,
		off = false
	},
	holdSwapping = {
		type = "bool",
		name = "Hold Swapping",
		tooltips = { short = "Swaps hold start and end when dragging too far" },
		default = true,
		off = false
	},
	persistentSorting = {
		type = "bool",
		name = "Persistant Sorting",
		tooltips = { short = "Saves sorting mode between game sessions" },
		default = true,
		off = false
	},
	scrollInOptions = {
		type = "bool",
		name = "Options Scrolling",
		tooltips = { short = "Allows using the scroll wheel to increment options" },
		default = true,
		off = false
	},
	--[[ scrollStep = {
		type = "float",
		name = "Scroll step",
		tooltips = { short = "Increment step for options\nSet to 0 for default" },
		default = 0,
		off = 0
	}, ]]
	blockKey = {
		type = "key",
		name = "Block Hotkey",
		tooltips = { short = "Selects a block to place in the editor" },
		default = { { {}, "key:n" } },
		off = {}
	},
	inverseKey = {
		type = "key",
		name = "Inverse Hotkey",
		tooltips = { short = "Selects a inverse to place in the editor" },
		default = { { {}, "key:i" } },
		off = {}
	},
	sideKey = {
		type = "key",
		name = "Side Hotkey",
		tooltips = { short = "Selects a side to place in the editor" },
		default = { { {}, "key:s" } },
		off = {}
	},
	mineKey = {
		type = "key",
		name = "Mine Hotkey",
		tooltips = { short = "Selects a mine to place in the editor" },
		default = { { {}, "key:m" } },
		off = {}
	},
	holdKey = {
		type = "key",
		name = "Hold Hotkey",
		tooltips = { short = "Selects a hold to place in the editor" },
		default = { { {}, "key:h" } },
		off = {}
	},
	mineHoldKey = {
		type = "key",
		name = "Minehold Hotkey",
		tooltips = { short = "Selects a minehold to place in the editor" },
		default = { { {}, "key:w" } },
		off = {}
	},
	bounceKey = {
		type = "key",
		name = "Bounce Hotkey",
		tooltips = { short = "Selects a bounce to place in the editor" },
		default = { { {}, "key:b" } },
		off = {}
	},
	key0 = {
		type = "key",
		name = "0 Hotkey",
		tooltips = { short = "Hotkey for 0" },
		default = { { {}, "key:0" } },
		off = {}
	},
	key1 = {
		type = "key",
		name = "1 Hotkey",
		tooltips = { short = "Hotkey for 1" },
		default = { { {}, "key:1" } },
		off = {}
	},
	key2 = {
		type = "key",
		name = "2 Hotkey",
		tooltips = { short = "Hotkey for 2" },
		default = { { {}, "key:2" } },
		off = {}
	},
	key3 = {
		type = "key",
		name = "3 Hotkey",
		tooltips = { short = "Hotkey for 3" },
		default = { { {}, "key:3" } },
		off = {}
	},
	key4 = {
		type = "key",
		name = "4",
		tooltips = { short = "Hotkey for 4" },
		default = { { {}, "key:4" } },
		off = {}
	},
	key5 = {
		type = "key",
		name = "5 Hotkey",
		tooltips = { short = "Hotkey for 5" },
		default = { { {}, "key:5" } },
		off = {}
	},
	key6 = {
		type = "key",
		name = "6 Hotkey",
		tooltips = { short = "Hotkey for 6" },
		default = { { {}, "key:6" } },
		off = {}
	},
	key7 = {
		type = "key",
		name = "7 Hotkey",
		tooltips = { short = "Hotkey for 7" },
		default = { { {}, "key:7" } },
		off = {}
	},
	key8 = {
		type = "key",
		name = "8 Hotkey",
		tooltips = { short = "Hotkey for 8" },
		default = { { {}, "key:8" } },
		off = {}
	},
	key9 = {
		type = "key",
		name = "9 Hotkey",
		tooltips = { short = "Hotkey for 9" },
		default = { { {}, "key:9" } },
		off = {}
	},
	windowDefaults = {
		type = "bool",
		name = "Imgui Default Positions",
		tooltips = { short = "Imgui Default Positions" },
		default = false,
		off = false
	},
	setWindowDefaults = {
		type = "key",
		name = "Set Imgui Default Positions",
		tooltips = { short = "Set Imgui Default Positions" },
		default = {}
	},
	editorNoteRadius = {
		type = "float",
		name = "Editor Note Radius",
		tooltips = { short = "The radius of notes in the editor" },
		default = 8,
		off = 8
	},
	logNewEases = {
		type = "bool",
		name = "Log New Eases",
		tooltips = { short = "Automatically find new eases for the ease list\nMade for the developer of this mod" },
		default = false,
		off = false
	},

	-- Internal Variables (as a replacement instead of using global variables)
	keysWhiteList = {
		type = "hidden",
		name = "[internal] keysWhiteList",
		default = {
			repeats = "rep",
			repeatDelay = "delay",
			var = true,
			pitch = "ptch",
			voidColor = "void",
			drawLayer = "dLayer",
			tap = true,
			id = true,
			file = true,
			description = "desc",
			enabled = "on",
			spriteName = "sprName",
			sx = true,
			sy = true,
			time = true,
			objectName = "obj",
			duration = "dur",
			a = true,
			paddles = "pdls",
			ox = true,
			color = "col",
			kx = true,
			ky = true,
			newWidth = "nWidth",
			newAngle = "nAngle",
			enable = "on",
			intensity = "inten",
			reps = true,
			startTap = "stTap",
			endTap = true,
			value = "val",
			x = true,
			y = true,
			recolor = "col",
			paddle = "pdl",
			effectCanvas = "fxCanv",
			type = true,
			tickRate = "tickR",
			sprite = "spr",
			chance = true,
			sound = true,
			tag = true,
			parentid = "par",
			g = true,
			block = "blk",
			drawOrder = "dOrd",
			segments = "seg",
			outline = "outl",
			hide = true,
			orbit = true,
			angle2 = "ang2",
			endAngle = "endAng",
			spinEase = "spEase",
			r = true,
			mine = true,
			offset = "off",
			doDithering = "dither",
			rotationinfluence = "rotInf",
			miss = true,
			effectCanvasRaw = "fxCanvR",
			delay = true,
			order = "ord",
			ease = true,
			angleOffset = "angOff",
			volume = "vol",
			mineHold = "mineH",
			holdEase = "ease",
			start = true,
			name = true,
			b = true,
			bpm = true,
			speedMult = "spdMlt",
			oy = true,
			angle = "ang",
			traceEase = "trEase",
			side = true,
			variableName = "var"
		}
	},
	calculator = {
		type = "hidden",
		name = "[internal] calculator",
		default = {
			input = "", output = "-", history = {}, notCalculation = false
		}
	},
	multiselectDelta = {
		type = "hidden",
		name = "[internal] multiselectDelta",
		default = false,
		off = false
	},
	imguiStyles = {
		type = "hidden",
		name = "[internal] imguiStyles",
		default = {},
		off = {}
	},
	currentImguiStyle = {
		type = "hidden",
		name = "[internal] currentImguiStyle",
		default = "default",
		off = "default"
	},
	imguiColors = {
		type = "hidden",
		name = "[internal] imguiColors (deprecated)",
		default = "deprecated",
		off = "deprecated"
	},
	angleSnap = {
		type = "hidden",
		name = "[internal] angleSnap",
		default = 3
	},
	customAngleSnap = {
		type = "hidden",
		name = "[internal] angleSnap",
		default = 32
	},
	beatSnap = {
		type = "hidden",
		name = "[internal] beatSnap",
		default = 2
	},
	customBeatSnap = {
		type = "hidden",
		name = "[internal] beatSnap",
		default = 16
	},
	copyCache = {
		type = "hidden",
		name = "[internal] copyCache",
		default = {}
	},
	searches = {
		type = "hidden",
		name = "[internal] searches",
		default = {}
	},
	savedSorting = {
		type = "hidden",
		name = "[internal] savedSorting",
		default = 1
	},
	defaultImguiIni = {
		type = "hidden",
		name = "[internal] defaultImguiIni",
		default = ""
	}
}
