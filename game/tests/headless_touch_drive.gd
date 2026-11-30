extends SceneTree
## Getting into a car on a phone (owner's report, 2026-11-11: on an iPhone held
## upright the keyboard's "F  Drive" showed under RUN, and no touch button got the
## player into the vans beside it). Headless in the generated world (run with
## --fixed-fps 60): main set up for touch play by its own use_touch_controls(), as
## on a touch browser, in an iPhone's Safari window held upright (the owner's
## screenshot) and then turned sideways. First, as on a touch browser (owner,
## 2026-11-15), play waits behind the start prompt: the game paused, the pause
## menu showing only its "Tap to play" button under the game's name, a big
## target inside the page held upright and sideways, no touch control, no bed
## started and no frame rate (switched on before play); its button holds the
## keyboard focus with a ring that shows on its blue. With the notes an iPhone's
## Safari page asks for (owner, 2026-11-16: the home screen hint and the silent
## mode line) both lines lie under the button, clear of it and of each other,
## each centred on the panel, inside the panel and the page, the panel still over
## the top of the page, in characters the web build's font has. Space (as its
## tap) starts play: the touch controls and the frame rate show, the notes go with
## the prompt, the menu is the pause menu again and the beds come in (the wind
## starts, and plays where the sounds are fetched; a checkout without them is
## silent, tools/sfx/README.md). Then at each shape:
##   - the touch pause button, then Resume, as the player taps them (the shipped
##     fault: Resume showed the HUD's prompt, whose label still held the scene's
##     "F  Drive", and nothing on a touch screen ever cleared it);
##   - the touch pause button, the pause menu's Options and its Credits and their
##     Licences (owner, 2026-11-12): each lies inside the page with thumb-sized
##     buttons and a finger's drag scrolls the credits; Back and Resume play on.
##     Options has the rows each touch screen gets, both in turn: a touch browser's,
##     the web's graphics (owner, 2026-11-14) and the sound, no shadow levels or
##     time of day; and the iPhone and iPad app's, a native build's, with the
##     shadow levels and the time of day too; a finger's tap on a resolution puts
##     it on;
##   - the frame rate, shown throughout, mirrors the pause button in the other top
##     corner of the touch controls' safe area, clear of every touch control;
##   - look anywhere (owner, 2026-11-20), on foot at the spawn, every finger sent
##     through the HUD's window as a touch screen sends it: a drag from the left
##     half above the stick turns the stock camera by its stroke; a drag from the
##     stick walks the player out past the stick and never turns; the stick and a
##     look finger together each do their own; a look drag over RUN and RISE,
##     lifted on RISE, presses neither and the player stays on the ground;
##   - the touch glance in a car (owner, 2026-11-20), in the first car at each
##     shape: got into with a look finger held, which then turns neither view and
##     leaves the car at rest; a drag from open screen glances the chase camera
##     by its stroke (the look's turn a pixel, as the mouse's glance), holds it,
##     and it swings back; one finger glances while others steer and brake; drags
##     that start on the stick or BRAKE never glance; a glance finger sliding over
##     BRAKE brakes nothing; and got out of with a glance finger held: the stock
##     camera takes the car's view, glance and all, with no jump, the finger turns
##     nothing on foot, and a new finger looks;
##   - beside a parked vehicle of every drivable body (the street cars',
##     street_clutter_kit.gd CAR_BODIES, and the storage yards' vans, trucks and
##     RVs, vehicle_spots.gd yard_bodies(); a different one at each shape where
##     the world has another) the use button shows DRIVE: the car icon, inside
##     the screen and clear of the stick, RUN, RISE, the pause button and their
##     labels; a tap gets the player into that vehicle, where it shows GET OUT,
##     inside and clear the same way, also after a pause and Resume there; a tap
##     gets the player out;
##   - at every step no keyboard prompt shows (a touch screen has no F key), and
##     nothing else of the HUD lies over a touch control.
## The first failure stops the run.

# It reads what the sound manager plays from the real takes (the wind's bed), so
# tools/test.sh runs it a second time with --no-sfx where the sounds are fetched.
# sfx: takes-dependent

const SPOTS := preload("res://game/tests/shared/vehicle_spots.gd")
const KIT := preload("res://game/scripts/world/street_clutter_kit.gd")
## An iPhone's Safari page in device pixels: upright as in the owner's screenshot
## (1206 px wide, 2148 px under the status bar and over the address bar), and
## sideways (874 x 370 points at 3x).
const SHAPES := {"upright": Vector2i(1206, 2148), "sideways": Vector2i(2622, 1110)}## The height of a menu button on a touch screen (hud.gd's set_touch_instructions),
## and how far a finger drags the credits.
const THUMB_PX := 64.0
const CREDITS_DRAG_PX := 120.0
## The least contrast the start prompt's focus ring must have on its blue (WCAG 2's
## 3:1 for a control's parts).
const FOCUS_CONTRAST := 3.0
## Where this run keeps the graphics its checks choose (never the player's file).
const SETTINGS_PATH := "user://test-touch-drive-%d.cfg"
## The upstream look (mobile_controls.gd): degrees a pixel of the HUD. A look
## check's start lies at least LOOK_CLEAR_PX from every touch control, and its
## finger slides LOOK_STEP_PX at a time.
const DEGREES_PER_PX := 0.1
const LOOK_CLEAR_PX := 24.0
const LOOK_STEP_PX := 8.0
const ACTIONS := [&"jetpack", &"handbrake", &"run", &"fast_drop", &"vehicle_enter_exit"]

var _failure := ""
var _main: GameMain
var _touch: TouchControls
var _vehicles: VehicleManager
## The parked vehicles got into so far, by row id: each shape uses others where
## the world has them.
var _used := {}
var _checked: Array[String] = []
## Where play starts (the spawn) and the camera's yaw there: each shape's look
## checks stand the player there, facing so.
var _spawn_at := Vector3.ZERO
var _spawn_yaw := 0.0


func _initialize() -> void:
	create_timer(900.0, true, false, true).timeout.connect(_on_timeout)
	ShadowQuality.settings_path = SETTINGS_PATH % OS.get_process_id()
	DirAccess.remove_absolute(ShadowQuality.settings_path)
	# The sound manager's log: when the wind's bed starts, with takes or silent.
	Sound.record_requests = true
	call_deferred("_run")


func _run() -> void:
	root.size = SHAPES.upright
	_main = (load("res://game/scenes/main.tscn") as PackedScene).instantiate() as GameMain
	_main.capture_mouse_on_ready = false
	# The default shadows, never a level saved in the shared user folder (main.gd).
	_main.use_saved_settings = false
	# As on a touch browser: play waits behind the start prompt.
	_main.start_prompt = true
	var load_failures: Array[String] = []
	(_main.get_node("WorldRoot") as WorldLoader).world_failed.connect(func(code: String, message: String, _keys: Array) -> void: load_failures.append("%s: %s" % [code, message]))
	root.add_child(_main)
	# As main.gd's _ready does on a touch browser, before the world is ready.
	_touch = _main.use_touch_controls()
	# The frame rate shown from the start, as for a player who switched it on
	# before: hidden behind the start prompt, then every HUD check below keeps it
	# clear of the touch controls.
	_main._on_graphics_chosen(GraphicsSettings.SHOW_FRAME_RATE_KEY, true)
	var started := Time.get_ticks_msec()
	while not _main.is_play_ready() and load_failures.is_empty() and Time.get_ticks_msec() - started < 180000:
		await process_frame
	if not _require(load_failures.is_empty() and _main.is_play_ready(), "World did not reach play: %s" % [load_failures]):
		return _finish()
	_vehicles = _main.vehicles
	if not await _start_prompt():
		return _finish()
	if not _require(_vehicles != null and _touch.vehicles == _vehicles and _touch.visible, "main.gd did not hand the touch controls the cars and start them (visible %s)." % _touch.visible):
		return _finish()
	await _ticks(10)
	_spawn_at = _main.player.global_position
	_spawn_yaw = _main.player.camera_rig.rotation.y
	if not _check_frame_rate_corner("at the start"):
		return _finish()
	if not _check_hud("at the start"):
		return _finish()
	for shape: String in SHAPES:
		if not await _check_shape(shape):
			return _finish()
	print("PASS: touch drive (Options passed with the iPhone and iPad app's rows as well as the web's): play waited behind the start prompt (only \"Tap to play\", inside the page held upright and sideways, no touch control, the wind's bed not started and no frame rate though it was switched on, its button focused with a ring that shows on its blue; with an iPhone's notes, the home screen hint and the silent mode line, each centred under the button inside the panel and the page at both shapes, in the web font's characters) and Space on it started play and the wind (%s) as its tap does, the frame rate showing, the notes gone; held upright (%s) and sideways (%s), the touch pause button and Resume left no keyboard prompt and nothing of the HUD over the touch controls, nor did Options (the web's rows: graphics and sound, a finger's tap putting a resolution on), Credits and its Licences, which lay inside the page with thumb-sized buttons, the credits scrolling under a finger; the frame rate shown throughout opposite the pause button, clear of every touch control; beside a parked %s, a different one at each shape where the world has another, DRIVE showed the car inside the screen and clear of the stick, RUN, RISE and the pause button and their labels, a tap got the player in, GET OUT showed the same way there (also after a pause and Resume) and a tap got the player out; look anywhere at both shapes: on foot a drag from the left half above the stick turned the camera, one from the stick walked and never turned, the stick and a look finger worked together and a look drag over RUN and RISE pressed neither; in a car, got into and out of with a finger held and no stuck finger or jump, a drag from open screen glanced the chase camera by its stroke, held and swung back, glanced while other fingers steered and braked and over BRAKE without braking, and drags from the stick or BRAKE never glanced; no keyboard prompt at any step (%d checks)" % ["playing" if Sound.has_takes(Sound.WIND_BED) else "silent, with no takes", _size_text("upright"), _size_text("sideways"), ", ".join(PackedStringArray(_bodies())), _checked.size()])
	_finish()


## The start prompt as play is ready, held upright and then sideways: the game
## paused with no touch control, the wind's bed not started and no frame rate
## (switched on before play, it stays hidden behind the prompt), the pause menu
## showing
## only "Tap to play" under the game's name (no line of desktop controls), a
## button inside the page at least THUMB_PX tall, the panel over the top
## START_PANEL_SHARE of the page (the sky, clear of the chest) and the island
## only lightly dimmed; Esc there (an iPad's keyboard) does nothing. Its button
## has the keyboard focus, with a focus ring that shows on its blue, so Space
## (Enter does the same) starts play as its tap does: from the idle step, where
## input arrives, ending the prompt (the menu centred and the pause's dim back for
## a later pause), showing the frame rate and starting the wind: playing it where
## the sounds are fetched, silent in a checkout without them (_wind_started).
func _start_prompt() -> bool:
	var hud := _main.hud
	for shape: String in ["sideways", "upright"]:
		root.size = SHAPES[shape]
		for _frame in 3:
			await process_frame
		var button := hud.resume_button.get_global_rect()
		var panel := hud.pause_box.get_global_rect()
		var page := hud.get_viewport_rect()
		var others := [hud.controls_button, hud.options_button, hud.credits_button, hud.exit_button].filter(func(control: Control) -> bool: return control.visible)
		if not _require(paused and hud.pause_panel.visible and hud.start_prompt_text() == "Tap to play" and hud.resume_button.text == "Tap to play" and hud.pause_title.text == "Grand Treasure Island" and others.is_empty() and hud.find_child("StartControls", true, false) == null and not _touch.visible and not _wind_started() and not hud.frame_rate_label.visible, "%s: play must wait behind the start prompt (paused %s, menu %s, prompt %s, button %s, title %s, other buttons %d, controls line %s, touch controls %s, wind started %s, frame rate shown %s)." % [shape, paused, hud.pause_panel.visible, hud.start_prompt_text(), hud.resume_button.text, hud.pause_title.text, others.size(), hud.find_child("StartControls", true, false) != null, _touch.visible, _wind_started(), hud.frame_rate_label.visible]):
			return false
		if not _require(page.encloses(button) and button.size.y >= THUMB_PX and absf(button.get_center().x - page.get_center().x) < 1.0 and panel.end.y <= page.size.y * GameHUD.START_PANEL_SHARE + 1.0 and hud.pause_dim.color.a <= GameHUD.START_DIM_ALPHA, "%s: the start prompt's button must lie inside the page, centred, at least %d px tall, its panel within the top %.2f of the page, the island lightly dimmed (button %s, panel %s, page %s, dim %.2f)." % [shape, int(THUMB_PX), GameHUD.START_PANEL_SHARE, button, panel, page, hud.pause_dim.color.a]):
			return false
	# The notes an iPhone's Safari page asks for (main.gd's _show_start_notes).
	hud.set_start_notes(true, true)
	for shape: String in ["sideways", "upright"]:
		root.size = SHAPES[shape]
		for _frame in 3:
			await process_frame
		if not _check_start_notes(shape):
			return false
	for pressed: bool in [true, false]:
		var esc := InputEventAction.new()
		esc.action = &"pause"
		esc.pressed = pressed
		Input.parse_input_event(esc)
		await _ticks(2)
	if not _require(paused and hud.start_prompt_text() == "Tap to play", "Esc at the start prompt must do nothing (paused %s, prompt %s)." % [paused, hud.start_prompt_text()]):
		return false
	var ring := hud.resume_button.get_theme_stylebox("focus") as StyleBoxFlat
	var contrast := _contrast(ring.border_color, GameHUD.CONTROLS_HEADING_COLOR) if ring != null else 0.0
	if not _require(hud.resume_button.has_focus() and ring != null and not ring.draw_center and contrast >= FOCUS_CONTRAST, "The start prompt's button must have the keyboard focus, with a focus ring of at least %.0f:1 on its blue (focused %s, ring %s, contrast %.1f)." % [FOCUS_CONTRAST, hud.resume_button.has_focus(), ring, contrast]):
		return false
	await process_frame
	for down: bool in [true, false]:
		var space := InputEventKey.new()
		space.keycode = KEY_SPACE
		space.physical_keycode = KEY_SPACE
		space.pressed = down
		Input.parse_input_event(space)
		await process_frame
	await _ticks(60)
	if not _require(not paused and _touch.visible and hud.start_prompt_text().is_empty() and hud.resume_button.text == "Play / Resume" and hud.pause_title.text == "Paused" and hud.controls_button.visible and is_equal_approx(hud.pause_center.anchor_bottom, 1.0) and hud.pause_dim.color.a > GameHUD.START_DIM_ALPHA and _wind_started() and (_main.sound.loop_playing(Sound.WIND_BED, _main.sound) or not Sound.has_takes(Sound.WIND_BED)) and hud.frame_rate_label.visible, "The start prompt's tap must start play with the touch controls showing, end the prompt (the menu centred again, the pause's dim back), show the frame rate and start the wind, playing it where it has takes (paused %s, touch controls %s, prompt %s, button %s, title %s, Controls %s, menu bottom %.2f, dim %.2f, wind started %s, playing %s, takes %s, frame rate shown %s)." % [paused, _touch.visible, hud.start_prompt_text(), hud.resume_button.text, hud.pause_title.text, hud.controls_button.visible, hud.pause_center.anchor_bottom, hud.pause_dim.color.a, _wind_started(), _main.sound.loop_playing(Sound.WIND_BED, _main.sound), Sound.has_takes(Sound.WIND_BED), hud.frame_rate_label.visible]):
		return false
	var notes := hud.start_notes_state()
	if not _require(not notes.home_screen and not notes.silent_mode, "Play's start must take the start prompt's notes away with it (%s)." % [notes]):
		return false
	_checked.append("the start prompt")
	return true


## The start prompt's notes at one window shape: the home screen hint and the
## silent mode line showing, each under the Play button and clear of it, inside the
## panel and the page, the two clear of each other, each line's text centred on
## the panel as the button is; the panel still within the top START_PANEL_SHARE of
## the page; and every character of the lines in the font the web build draws them
## with (it has no other).
func _check_start_notes(shape: String) -> bool:
	var hud := _main.hud
	var state := hud.start_notes_state()
	var notes := hud.find_child("StartNotes", true, false) as Control
	if not _require(notes != null and state.home_screen and state.silent_mode, "%s: the start prompt must show the home screen hint and the silent mode line (%s)." % [shape, state]):
		return false
	var page := hud.get_viewport_rect()
	var panel := hud.pause_box.get_global_rect()
	var button := hud.resume_button.get_global_rect()
	var labels: Array[Label] = [notes.get_node("HomeScreenHint") as Label, notes.get_node("SilentNote") as Label]
	var hint := labels[0].get_global_rect()
	var line := labels[1].get_global_rect()
	var placed := [hint, line].all(func(rect: Rect2) -> bool: return page.encloses(rect) and panel.encloses(rect) and rect.position.y >= button.end.y)
	var centred := labels.all(func(label: Label) -> bool: return label.horizontal_alignment == HORIZONTAL_ALIGNMENT_CENTER and absf(label.get_global_rect().get_center().x - panel.get_center().x) < 1.0)
	if not _require(placed and centred and not hint.intersects(line) and panel.end.y <= page.size.y * GameHUD.START_PANEL_SHARE + 1.0, "%s: the start prompt's notes must lie under its button (%s), clear of it and of each other, each centred on its panel (%s) inside it and the page (%s), and the panel within the top %.2f of the page (hint %s, silent mode line %s)." % [shape, button, panel, page, GameHUD.START_PANEL_SHARE, hint, line]):
		return false
	var missing := []
	for text: String in [GameHUD.START_HOME_SCREEN_NOTE, GameHUD.START_SILENT_NOTE]:
		for index in text.length():
			if not ThemeDB.fallback_font.has_char(text.unicode_at(index)):
				missing.append(text[index])
	return _require(missing.is_empty(), "The start prompt's notes use characters the web build's font lacks: %s." % [missing])


## Whether the wind's bed has started: its loop_start in the sound manager's log
## where it has takes, its loop_silent where it has none (a checkout without the
## sounds).
func _wind_started() -> bool:
	return _main.sound.requested(Sound.WIND_BED).any(func(entry: Dictionary) -> bool: return entry.result in ["loop_start", "loop_silent"])


## On a touch screen the frame rate mirrors the pause button in the other top corner
## of the safe area: its left edge as far in as the button's disc is from the right,
## level with the disc's centre.
func _check_frame_rate_corner(when: String) -> bool:
	var safe := _touch.safe_area()
	var label := _main.hud.frame_rate_label.get_global_rect()
	var pause: Array = _touch.describe().pause
	var disc_gap := safe.end.x - (float(pause[0]) + TouchControls.PAUSE_RADIUS_PX)
	return _require(_main.hud.frame_rate_label.visible and is_equal_approx(label.position.x - safe.position.x, disc_gap) and is_equal_approx(label.get_center().y, float(pause[1])), "%s: the frame rate must mirror the pause button (%s) in the safe area %s, not sit at %s." % [when, pause, safe, label])


## One window shape: the page turned to it, a pause and Resume, then every
## drivable body.
func _check_shape(shape: String) -> bool:
	root.size = SHAPES[shape]
	for _frame in 2:
		await process_frame
	var screen := _main.hud.get_viewport_rect().size
	var upright := shape == "upright"
	if not _check_frame_rate_corner(shape):
		return false
	if not _require((screen.y > screen.x) == upright and is_equal_approx(minf(screen.x, screen.y), float(GameMain.TOUCH_LAYOUT_PX)), "The %s page laid out at %s, not %s with its short side %d px." % [shape, screen, "upright" if upright else "sideways", GameMain.TOUCH_LAYOUT_PX]):
		return false
	if not await _pause_and_resume(shape) or not _check_hud("%s, after the pause and Resume" % shape) \
	or not await _credits_and_resume(shape) or not await _check_look(shape):
		return false
	for body: String in _bodies():
		if not await _drive(shape, body):
			return false
	return true


## Every drivable body: the street cars' and the yards' vehicles'.
func _bodies() -> Array:
	return KIT.CAR_BODIES + SPOTS.yard_bodies()


## Beside a parked vehicle of this body: DRIVE, a tap in, GET OUT (and after a
## pause and Resume), a tap out.
func _drive(shape: String, body: String) -> bool:
	var spot := SPOTS.beside(_main, _vehicles, body, _used)
	if not _require(not spot.is_empty(), "No parked %s left with room to stand beside it on its own." % body):
		return false
	var id: String = spot.id
	_used[id] = true
	var label := "%s, beside the %s %s" % [shape, body, id]
	if not await _stand_player(spot.at, label):
		return false
	if not _require(_vehicles.can_enter(), "%s at %s: the vehicle is not within reach." % [label, _main.player.global_position]) \
	or not _check_use(label, TouchUseButton.Mode.ENTER):
		return false
	print("TOUCH_DRIVE %s %s %s: standing at %s, DRIVE at %s" % [shape, body, id, _main.player.global_position, _touch.use_button.get_global_rect()])
	# The first body at each shape is got into with a look finger held, and out of
	# with a glance finger held.
	var first: bool = body == _bodies()[0]
	if first:
		if not await _get_in_mid_look(label):
			return false
	else:
		await _tap_use()
	await _ticks(30)
	var car := _vehicles.active_car()
	if not _require(car != null and car.row_id == id and car.body == body, "%s: a tap on DRIVE did not get the player into it (in %s)." % [label, car.row_id if car != null else "no car"]) \
	or not _check_use("%s, in it" % label, TouchUseButton.Mode.EXIT) \
	or not await _pause_and_resume("%s, in it" % label) \
	or not _check_use("%s, in it after the pause and Resume" % label, TouchUseButton.Mode.EXIT):
		return false
	if first:
		if not await _check_car_touch("%s, in it" % label, car) or not await _get_out_mid_glance(label):
			return false
	else:
		await _tap_use()
	await _ticks(45)
	if not _require(not _vehicles.is_driving() and not _main.player.is_driving() and _main.player.is_on_floor(), "%s: a tap on GET OUT did not get the player out onto the ground (driving %s, on the floor %s)." % [label, _vehicles.is_driving(), _main.player.is_on_floor()]):
		return false
	print("TOUCH_DRIVE %s %s %s: out at %s, the button %s" % [shape, body, id, _main.player.global_position, _touch.use_button.mode_name()])
	# Out beside the vehicle, DRIVE again.
	return _check_use("%s, out again" % label, TouchUseButton.Mode.ENTER) if _vehicles.can_enter() else _check_hud("%s, out again" % label)


## Look anywhere on foot at this shape (owner, 2026-11-20; see the header), the
## player stood at the spawn facing as there.
func _check_look(shape: String) -> bool:
	if not await _stand_player(_spawn_at, "%s, at the spawn for the look checks" % shape):
		return false
	var player := _main.player
	var rig := player.camera_rig
	rig.rotation.y = _spawn_yaw
	await _ticks(2)
	var shown := _touch.describe()
	var stick := _point(shown.stick)
	var run := _point(shown.run)
	var rise := _point(shown.rise)
	var reach := float(shown.stick_reach)
	var stick_rect := (_touch.get_node("MoveStick") as Control).get_global_rect()
	var safe := _touch.safe_area()
	# The left half above the stick, and open screen above RUN.
	var left := Vector2(safe.position.x + safe.size.x * 0.25, stick_rect.position.y - stick_rect.size.y * 0.5)
	var above_run := run - Vector2(0, 200)
	if not _require(left.x < safe.get_center().x and _off_controls(left) and _off_controls(above_run), "%s: the look checks' starts, %s on the left half and %s above RUN, must lie off the touch controls (%s)." % [shape, left, above_run, _footprints()]):
		return false
	# A drag from the left half above the stick turns the stock camera by its stroke.
	var yaw := rig.rotation.y
	var pitch := rig.spring_arm.rotation.x
	var problem: String = await _slide_along(30, [left, left + Vector2(40, -24)], func() -> String: return _pressed_or_moved())
	var turned := Vector2(rad_to_deg(angle_difference(yaw, rig.rotation.y)), rad_to_deg(rig.spring_arm.rotation.x - pitch))
	if not _require(problem == "" and turned.distance_to(Vector2(-40, 24) * DEGREES_PER_PX) < 0.01, "%s: a drag on the left half above the stick, from %s, must turn the camera by (%.1f, %.1f) degrees and do nothing else (turned %s%s)." % [shape, left, -40 * DEGREES_PER_PX, 24 * DEGREES_PER_PX, turned, problem]):
		return false
	# A drag from the stick walks the player, out past the stick too, and never turns.
	yaw = rig.rotation.y
	var from_at := player.global_position
	problem = await _slide_along(31, [stick, stick + Vector2(0, -stick_rect.size.y)], func() -> String: return "" if is_equal_approx(rig.rotation.y, yaw) else ", the camera turned", LOOK_STEP_PX, false)
	await _ticks(20)
	var walking := player.touch_input_vector
	var walked := Vector2(player.global_position.x - from_at.x, player.global_position.z - from_at.z).length()
	_push(31, stick + Vector2(0, -stick_rect.size.y), false)
	await _ticks(2)
	if not _require(problem == "" and walking.y < -0.9 and walked > 0.5 and is_equal_approx(rig.rotation.y, yaw) and player.touch_input_vector.is_zero_approx(), "%s: a drag from the stick out past it must walk the player and never turn (stick %s, walked %.2f m, camera turned %.3f rad%s; stick after the lift %s)." % [shape, walking, walked, angle_difference(yaw, rig.rotation.y), problem, player.touch_input_vector]):
		return false
	# The stick held and a look finger together: the player walks while the camera turns.
	_push(31, stick, true)
	_push_slide(31, stick + Vector2(0, -reach))
	yaw = rig.rotation.y
	problem = await _slide_along(32, [left, left + Vector2(-40, 0)], func() -> String: return "" if player.touch_input_vector.y < -0.9 else ", the stick let go (%s)" % player.touch_input_vector)
	var together := rad_to_deg(angle_difference(yaw, rig.rotation.y))
	_push(31, stick + Vector2(0, -reach), false)
	await _ticks(2)
	if not _require(problem == "" and absf(together - 40 * DEGREES_PER_PX) < 0.01, "%s: the stick and a look finger together must each do their own (turned %.3f degrees%s)." % [shape, together, problem]):
		return false
	# A look drag over RUN and RISE, lifted on RISE, presses neither.
	yaw = rig.rotation.y
	problem = await _slide_along(33, [above_run, run, rise], func() -> String: return _pressed_or_moved())
	await _ticks(5)
	var over := rad_to_deg(angle_difference(yaw, rig.rotation.y))
	if not _require(problem == "" and _pressed_or_moved() == "" and absf(over + (rise.x - above_run.x) * DEGREES_PER_PX) < 0.01, "%s: a look drag over RUN and RISE, lifted on RISE, must turn the camera by %.1f degrees and press neither (turned %.3f%s; after %s)." % [shape, -(rise.x - above_run.x) * DEGREES_PER_PX, over, problem, _pressed_or_moved()]):
		return false
	print("TOUCH_LOOK %s: on foot at %s, left half %s, over RUN and RISE from %s; turned %s, then %.2f and %.2f degrees" % [shape, player.global_position, left, above_run, turned, together, over])
	_checked.append("%s, look anywhere on foot" % shape)
	return true


## In a car at this shape (owner, 2026-11-20: a drag off the controls glances as
## the mouse does; see the header): a drag from open screen glances the chase
## camera by its stroke, holds, then swings back; while one finger glances, the
## stick steers and BRAKE brakes with others; drags that start on the stick or
## BRAKE never glance; and a glance finger sliding over BRAKE glances on and brakes
## nothing.
func _check_car_touch(label: String, car: DrivableCar) -> bool:
	var shown := _touch.describe()
	var stick := _point(shown.stick)
	var brake := _point(shown.rise)
	var reach := float(shown.stick_reach)
	var start := _open_start()
	if not _require(_off_controls(start), "%s: the car checks' start %s lies on a touch control (%s)." % [label, start, _footprints()]):
		return false
	var chase := _vehicles.driving_camera()
	# The glance a layout px gives (rad): the look's turn on foot, as the mouse motion
	# that makes it there, at the chase camera's own sensitivity.
	var per_px := deg_to_rad(DEGREES_PER_PX) * chase.look_sensitivity / _main.player.camera_rig.look_sensitivity
	var at_rest := func() -> String:
		return "" if not car.handbrake and absf(car.drive_input) < 0.01 and absf(car.steer_input) < 0.01 else ", the car took it (handbrake %s, drive %.2f, steer %.2f)" % [car.handbrake, car.drive_input, car.steer_input]
	# A glance by the stroke, held for a moment, then swung back.
	var rest := chase.view_yaw()
	var problem: String = await _slide_along(34, [start, start + Vector2(60, 0)], at_rest)
	var glanced := angle_difference(rest, chase.view_yaw())
	await _ticks(30)
	var held := angle_difference(rest, chase.view_yaw())
	await _ticks(150)
	var back := angle_difference(rest, chase.view_yaw())
	if not _require(problem == "" and absf(glanced + 60.0 * per_px) < deg_to_rad(0.1) and absf(held - glanced) < deg_to_rad(0.1) and absf(back) < absf(glanced) * 0.1, "%s: a drag of 60 px from open screen must glance the chase camera by %.2f degrees, hold it half a second and swing back (glanced %.2f, held %.2f, then %.2f degrees%s)." % [label, rad_to_deg(-60.0 * per_px), rad_to_deg(glanced), rad_to_deg(held), rad_to_deg(back), problem]):
		return false
	# One finger glances while others steer and brake.
	rest = chase.view_yaw()
	_push(35, stick, true)
	_push_slide(35, stick + Vector2(reach, 0))
	_push(36, brake, true)
	problem = await _slide_along(37, [start, start + Vector2(-60, 0)], func() -> String: return "" if car.steer_input > 0.9 and car.handbrake else ", the stick or BRAKE let go (steer %.2f, handbrake %s)" % [car.steer_input, car.handbrake])
	var together := angle_difference(rest, chase.view_yaw())
	_push(36, brake, false)
	_push(35, stick + Vector2(reach, 0), false)
	await _ticks(3)
	if not _require(problem == "" and absf(together - 60.0 * per_px) < deg_to_rad(0.1) and at_rest.call() == "", "%s: a glance while other fingers steer and brake must glance by its stroke and leave them steering and braking (glanced %.2f degrees%s; after the lifts%s)." % [label, rad_to_deg(together), problem, at_rest.call()]):
		return false
	# Drags that start on the stick or BRAKE never glance (the glance back at rest first).
	await _ticks(240)
	rest = chase.view_yaw()
	var no_glance := func() -> String:
		return "" if absf(angle_difference(rest, chase.view_yaw())) < deg_to_rad(0.05) else ", it glanced %.2f degrees" % rad_to_deg(angle_difference(rest, chase.view_yaw()))
	var from_stick: String = await _slide_along(35, [stick, stick + Vector2(reach * 3.0, 0)], no_glance, LOOK_STEP_PX, false)
	var steering := car.steer_input
	_push(35, stick + Vector2(reach * 3.0, 0), false)
	await _ticks(2)
	var from_brake: String = await _slide_along(36, [brake, brake + Vector2(-200, -150)], func() -> String: return no_glance.call() + ("" if car.handbrake else ", BRAKE let go"))
	await _ticks(3)
	if not _require(from_stick == "" and steering > 0.9 and from_brake == "" and at_rest.call() == "", "%s: drags that start on the stick or BRAKE must work them and never glance (stick%s, steering %.2f out past its reach; BRAKE%s; after the lifts%s)." % [label, from_stick, steering, from_brake, at_rest.call()]):
		return false
	# A glance finger sliding over BRAKE glances on and brakes nothing.
	rest = chase.view_yaw()
	var end := brake + Vector2(-150, -60)
	problem = await _slide_along(38, [start, brake, end], at_rest, 16.0)
	var over := angle_difference(rest, chase.view_yaw())
	if not _require(problem == "" and absf(over + (end.x - start.x) * per_px) < deg_to_rad(0.2), "%s: a glance finger sliding over BRAKE must glance by its travel (%.2f degrees) and brake nothing (glanced %.2f degrees%s)." % [label, rad_to_deg(-(end.x - start.x) * per_px), rad_to_deg(over), problem]):
		return false
	print("TOUCH_GLANCE %s: a 60 px drag from %s glanced %.2f degrees, held %.2f, swung back to %.2f; with the stick and BRAKE held %.2f; over BRAKE %.2f degrees; drags from the stick and BRAKE never glanced" % [label, start, rad_to_deg(glanced), rad_to_deg(held), rad_to_deg(back), rad_to_deg(together), rad_to_deg(over)])
	_checked.append("%s, the touch glance and the car's controls" % label)
	return true


## Getting in with a look finger held (no stuck finger, no jump): the finger that
## looked on foot as DRIVE was tapped turns neither the chase camera nor the stock
## rig once in the car, and the car stays at rest. (A new finger glances: the
## checks after this, _check_car_touch.)
func _get_in_mid_look(label: String) -> bool:
	var at := _open_start()
	if not _require(_off_controls(at), "%s: the get-in look's start %s lies on a touch control (%s)." % [label, at, _footprints()]):
		return false
	var rig := _main.player.camera_rig
	var yaw := rig.rotation.y
	_push(40, at, true)
	_push_slide(40, at + Vector2(20, 0))
	await _ticks(1)
	var looked := rad_to_deg(angle_difference(yaw, rig.rotation.y))
	await _tap_use()
	await _ticks(30)
	if not _require(_vehicles.is_driving() and absf(looked + 20 * DEGREES_PER_PX) < 0.01, "%s: a tap on DRIVE with a look finger held must get in (driving %s; the finger looked %.2f degrees on foot)." % [label, _vehicles.is_driving(), looked]):
		return false
	var car := _vehicles.active_car()
	var chase := _vehicles.driving_camera()
	var view := chase.view_yaw()
	var rig_yaw := rig.rotation.y
	var problem := ""
	for step in 5:
		_push_slide(40, at + Vector2(20.0 + 16.0 * (step + 1), 0))
		await _ticks(1)
		if absf(angle_difference(view, chase.view_yaw())) > deg_to_rad(0.05) or not is_equal_approx(rig.rotation.y, rig_yaw) or car.handbrake or absf(car.drive_input) > 0.01 or absf(car.steer_input) > 0.01:
			problem = "chase view turned %.2f degrees, stock rig %.2f, handbrake %s, drive %.2f, steer %.2f" % [rad_to_deg(angle_difference(view, chase.view_yaw())), rad_to_deg(angle_difference(rig_yaw, rig.rotation.y)), car.handbrake, car.drive_input, car.steer_input]
			break
	_push(40, at + Vector2(100, 0), false)
	await _ticks(1)
	return _require(problem == "", "%s: a look finger held through getting in must turn and press nothing in the car (%s)." % [label, problem])


## Getting out with a glance finger held (no stuck finger, no jump): the stock
## rig takes the view the car had, glance and all; the finger then turns nothing on
## foot; and a new finger looks on foot.
func _get_out_mid_glance(label: String) -> bool:
	var at := _open_start()
	var chase := _vehicles.driving_camera()
	var rest := chase.view_yaw()
	_push(41, at, true)
	for step in 3:
		_push_slide(41, at + Vector2(16.0 * (step + 1), 0))
		await _ticks(1)
	var glancing := chase.view_yaw()
	await _tap_use()
	await _ticks(45)
	if not _require(not _vehicles.is_driving() and absf(angle_difference(rest, glancing)) > deg_to_rad(4.0), "%s: a tap on GET OUT with a glance finger held must get out (driving %s; the glance turned %.2f degrees)." % [label, _vehicles.is_driving(), rad_to_deg(angle_difference(rest, glancing))]):
		return false
	var rig := _main.player.camera_rig
	var yaw := rig.rotation.y
	var jump := angle_difference(glancing, yaw)
	for step in 5:
		_push_slide(41, at + Vector2(48.0 + 16.0 * (step + 1), 0))
		await _ticks(1)
	var turned_after := angle_difference(yaw, rig.rotation.y)
	_push(41, at + Vector2(128, 0), false)
	await _ticks(1)
	var before := rig.rotation.y
	var problem: String = await _slide_along(42, [at, at + Vector2(40, 0)], func() -> String: return _pressed_or_moved())
	var looked := rad_to_deg(angle_difference(before, rig.rotation.y))
	return _require(absf(jump) < deg_to_rad(0.5) and is_zero_approx(turned_after) and problem == "" and absf(looked + 40 * DEGREES_PER_PX) < 0.01, "%s: getting out with a glance finger held must hand the stock rig the car's view (off by %.2f degrees), the finger then turning nothing (it turned %.2f degrees), and a new finger must look on foot (it turned %.2f degrees%s)." % [label, rad_to_deg(jump), rad_to_deg(turned_after), looked, problem])


## Open screen for the in-car checks: a quarter in from the safe area's left and
## 40 % down it, clear of every touch control at both shapes.
func _open_start() -> Vector2:
	var safe := _touch.safe_area()
	return Vector2(safe.position.x + safe.size.x * 0.25, safe.position.y + safe.size.y * 0.4)


## A finger down at the path's first point, slid along it step_px at a time with a
## physics tick and an idle step after each slide, and lifted at its last point
## unless lift is false; all through the HUD's window as a touch screen sends it.
## After every slide `check` says what went wrong ("" nothing): the first such
## answer lifts the finger there and is returned, with where it happened.
func _slide_along(index: int, path: Array, check: Callable, step_px := LOOK_STEP_PX, lift := true) -> String:
	_push(index, path[0], true)
	await _ticks(1)
	for leg in range(1, path.size()):
		var from: Vector2 = path[leg - 1]
		var to: Vector2 = path[leg]
		var steps := maxi(1, ceili(from.distance_to(to) / step_px))
		for step in steps:
			var at := from.lerp(to, float(step + 1) / steps)
			_push_slide(index, at)
			await _ticks(1)
			var problem: String = check.call()
			if problem != "":
				_push(index, at, false)
				return "%s at %s" % [problem, at]
	if lift:
		_push(index, path[-1], false)
		await _ticks(1)
	return ""


## What a look finger must not do on foot: press an action, move the player or
## lift them off the ground ("" none of it).
func _pressed_or_moved() -> String:
	var held := ACTIONS.filter(func(action: StringName) -> bool: return Input.is_action_pressed(action))
	if not held.is_empty():
		return ", %s held" % [held]
	if not _main.player.touch_input_vector.is_zero_approx():
		return ", the stick moved (%s)" % _main.player.touch_input_vector
	return "" if _main.player.is_on_floor() else ", the player left the ground"


## Whether a point lies at least LOOK_CLEAR_PX from every touch control the player
## sees (_footprints: their rects down to their labels, the pause disc).
func _off_controls(at: Vector2) -> bool:
	return _footprints().values().all(func(rect: Rect2) -> bool: return not rect.grow(LOOK_CLEAR_PX).has_point(at))


## A finger down or up at `at`, and the same finger dragged to `at`, through the
## HUD's window as a touch screen sends them (in the HUD's pixels).
func _push(index: int, at: Vector2, down: bool) -> void:
	var touch := InputEventScreenTouch.new()
	touch.index = index
	touch.position = at
	touch.pressed = down
	root.push_input(touch, true)


func _push_slide(index: int, at: Vector2) -> void:
	var drag := InputEventScreenDrag.new()
	drag.index = index
	drag.position = at
	root.push_input(drag, true)


static func _point(at: Array) -> Vector2:
	return Vector2(float(at[0]), float(at[1]))


## The use button in this mode as the player sees it: the car icon, inside the
## screen and clear of every other touch control the player sees; then the HUD
## (_check_hud).
func _check_use(label: String, mode: TouchUseButton.Mode) -> bool:
	var use := _touch.use_button
	var icon := use.get_node("Icon") as TextureRect
	if not _require(use.mode == mode and use.is_visible_in_tree() and icon.texture == TouchUseButton.CAR_ICON, "%s: the use button must show %s with the car (it shows %s, visible %s)." % [label, TouchUseButton.LABELS[mode], use.mode_name(), use.is_visible_in_tree()]):
		return false
	var parts := _footprints()
	var at: Rect2 = parts.use
	var screen := Rect2(Vector2.ZERO, _main.hud.get_viewport_rect().size)
	if not _require(screen.encloses(at), "%s: %s at %s is not inside the screen %s." % [label, TouchUseButton.LABELS[mode], at, screen]):
		return false
	for part: String in parts:
		if part != "use" and at.intersects(parts[part]):
			return _require(false, "%s: %s at %s overlaps %s at %s." % [label, TouchUseButton.LABELS[mode], at, part, parts[part]])
	return _check_hud(label)


## No keyboard prompt on a touch screen, and nothing else the HUD shows lies over
## a touch control the player sees.
func _check_hud(label: String) -> bool:
	_checked.append(label)
	var hud := _main.hud
	if not _require(not hud.prompt_panel.is_visible_in_tree(), "%s: the keyboard prompt \"%s\" shows on a touch screen." % [label, hud.prompt_text.text]):
		return false
	var parts := _footprints()
	for child: Node in hud.get_children():
		var control := child as Control
		if control == null or control == _touch or not control.is_visible_in_tree():
			continue
		var rect := control.get_global_rect()
		for part: String in parts:
			if rect.intersects(parts[part]):
				return _require(false, "%s: the HUD's %s at %s lies over the touch %s at %s." % [label, control.name, rect, part, parts[part]])
	return true


## Where each touch control the player sees lies, in the HUD's pixels: the
## stick's ring and the buttons down to the bottom of the labels drawn under them
## (touch_controls.gd STICK_LABEL_AT, touch_use_button.gd LABEL_BASELINE_PX, in
## the fallback font at LABEL_FONT_SIZE), and the pause disc (PAUSE_RADIUS_PX).
func _footprints() -> Dictionary:
	var descent := ThemeDB.fallback_font.get_descent(TouchUseButton.LABEL_FONT_SIZE)
	var parts := {}
	var stick := _touch.get_node("MoveStick") as Control
	if stick.is_visible_in_tree():
		parts["the stick"] = _down_to(stick.get_global_rect(), TouchControls.STICK_LABEL_AT.y + descent)
	for child: Node in _touch.get_children():
		var button := child as SelgeselVirtualButton
		if button != null and button.is_visible_in_tree():
			parts["RISE" if button.action == "jetpack" else button.action.to_upper()] = _down_to(button.get_global_rect(), TouchUseButton.LABEL_BASELINE_PX + descent)
	if _touch.use_button.is_visible_in_tree():
		parts["use"] = _down_to(_touch.use_button.get_global_rect(), TouchUseButton.LABEL_BASELINE_PX + descent)
	var pause: Array = _touch.describe().pause
	parts["the pause button"] = Rect2(Vector2(pause[0], pause[1]) - Vector2.ONE * TouchControls.PAUSE_RADIUS_PX, Vector2.ONE * TouchControls.PAUSE_RADIUS_PX * 2.0)
	return parts


## A control's rect reaching at least this far below its top (its label).
static func _down_to(rect: Rect2, below: float) -> Rect2:
	return rect.grow_side(SIDE_BOTTOM, maxf(0.0, below - rect.size.y))


## The touch pause button, then the pause menu's Resume, as the player taps them
## (from the idle step, where input arrives).
func _pause_and_resume(label: String) -> bool:
	await process_frame
	var at: Array = _touch.describe().pause
	_finger(4, Vector2(at[0], at[1]), true)
	_finger(4, Vector2(at[0], at[1]), false)
	if not _require(paused and _main.hud.pause_panel.visible and not _touch.visible, "%s: the touch pause button did not pause (paused %s, menu %s)." % [label, paused, _main.hud.pause_panel.visible]):
		return false
	_main.hud.resume_button.pressed.emit()
	await process_frame
	if not _require(not paused and _touch.visible, "%s: Resume did not go back to play." % label):
		return false
	await _ticks(5)
	return true


## The pause menu's Options and Credits on a phone, as the player taps them: the
## touch pause button, Options and Back, Credits, then Licences. Each view lies inside the page, the
## game still paused, with its buttons at least THUMB_PX tall, and a finger dragging
## it up scrolls it as far. Back twice returns to the pause menu, and Resume to play,
## where no keyboard prompt shows and nothing of the HUD lies over a touch control.
func _credits_and_resume(shape: String) -> bool:
	await process_frame
	var hud := _main.hud
	var at: Array = _touch.describe().pause
	_finger(4, Vector2(at[0], at[1]), true)
	_finger(4, Vector2(at[0], at[1]), false)
	if not _require(paused and hud.pause_panel.visible, "%s: the touch pause button did not pause before Options and Credits." % shape):
		return false
	# Options with the rows each touch screen gets (a touch browser's, the iPhone
	# and iPad app's), inside the page, every button and slider thumb-sized and
	# clear of the others; a finger's tap on 50 % puts it on and one on 100 % puts
	# the full resolution back; Back to the pause menu.
	for app: bool in [false, true]:
		if not await _check_options(shape, app):
			return false
	var page := Rect2(Vector2.ZERO, hud.get_viewport_rect().size)
	hud.credits_button.pressed.emit()
	for view: ScrollContainer in [hud.credits_list, hud.credits_licences]:
		if view == hud.credits_licences:
			hud.credits_licences_button.pressed.emit()
		for _frame in 2:
			await process_frame
		var label := "%s, the credits' %s" % [shape, "Licences" if view == hud.credits_licences else "list"]
		var panel := hud.credits_panel.get_global_rect()
		if not _require(paused and hud.credits_visible() and view.is_visible_in_tree() and page.encloses(panel), "%s: shows at %s, not inside the page %s (paused %s)." % [label, panel, page, paused]):
			return false
		for button: Button in [hud.credits_licences_button, hud.credits_back_button]:
			if button.is_visible_in_tree() and not _require(button.size.y >= THUMB_PX and panel.encloses(button.get_global_rect()), "%s: %s must lie in the panel and be at least %d px tall (%s)." % [label, button.text, THUMB_PX, button.get_global_rect()]):
				return false
		var bar := view.get_v_scroll_bar()
		var expected := minf(CREDITS_DRAG_PX, bar.max_value - bar.page)
		if expected >= 1.0:
			_screen_drag(5, view.get_global_rect().get_center() + Vector2(0.0, CREDITS_DRAG_PX * 0.5), -CREDITS_DRAG_PX)
			await process_frame
			if not _require(absf(bar.value - expected) <= 1.0, "%s: a finger dragging up %.0f px scrolled it %.0f px, not %.0f." % [label, CREDITS_DRAG_PX, bar.value, expected]):
				return false
	hud.credits_back_button.pressed.emit()
	hud.credits_back_button.pressed.emit()
	if not _require(paused and not hud.credits_visible() and hud.pause_panel.visible, "%s: Back twice on the Licences must go back to the pause menu, still paused." % shape):
		return false
	hud.resume_button.pressed.emit()
	await process_frame
	if not _require(not paused and _touch.visible, "%s: Resume after the credits did not go back to play." % shape):
		return false
	await _ticks(5)
	return _check_hud("%s, after the credits and Resume" % shape)


## Options from the pause menu with one touch screen's rows (_touch_rows), and
## Back: see _credits_and_resume.
func _check_options(shape: String, app: bool) -> bool:
	var hud := _main.hud
	var label := "%s, %s Options" % [shape, "the iPhone and iPad app's" if app else "a touch browser's"]
	_touch_rows(hud, app)
	hud.options_button.pressed.emit()
	for _frame in 2:
		await process_frame
	var page := Rect2(Vector2.ZERO, hud.get_viewport_rect().size)
	var options := hud.options_panel.get_global_rect()
	if not _require(paused and hud.options_visible() and page.encloses(options), "%s show at %s, not inside the page %s (paused %s)." % [label, options, page, paused]) \
	or not _require(hud.shadow_row.is_visible_in_tree() == app and hud.time_row.is_visible_in_tree() == app and hud.resolutions.is_visible_in_tree() and hud.show_frame_rate.is_visible_in_tree() and hud.sound_volume.is_visible_in_tree(), "%s must show the graphics and the sound, %s shadow levels or time of day (shadows %s, time %s)." % [label, "with" if app else "no", hud.shadow_row.is_visible_in_tree(), hud.time_row.is_visible_in_tree()]):
		return false
	var controls: Array = (hud.shadow_levels.get_children() if app else []) + (hud.frame_rates.get_children() if hud.frame_rates.is_visible_in_tree() else []) + hud.resolutions.get_children() + [hud.show_frame_rate] + ([hud.time_date_slider, hud.time_slider, hud.time_now_button] if app else []) + [hud.sound_volume, hud.sound_mute, hud.options_back_button]
	for i in controls.size():
		var control := controls[i] as Control
		if not _require(control.size.y >= THUMB_PX and options.encloses(control.get_global_rect()), "%s: %s must lie in the panel %s and be at least %d px tall (%s)." % [label, control.name, options, THUMB_PX, control.get_global_rect()]):
			return false
		for other: Control in controls.slice(i + 1):
			if not _require(not control.get_global_rect().intersects(other.get_global_rect()), "%s: %s and %s overlap." % [label, control.name, other.name]):
				return false
	for id: String in ["50", "100"]:
		_screen_tap(6, (hud.resolutions.get_node(id) as Control).get_global_rect().get_center())
		await process_frame
		var scale := _main.get_viewport().scaling_3d_scale
		if not _require(paused and _main.graphics.current.resolution == id and (hud.resolutions.get_node(id) as Button).button_pressed and is_equal_approx(scale, float(GraphicsSettings.find(GraphicsSettings.RESOLUTION_KEY, id).get("scale", 1.0))), "%s: a finger's tap on %s %% must put it on (on: %s, 3D scale %.2f, paused %s)." % [label, id, _main.graphics.current.resolution, scale, paused]):
			return false
	hud.options_back_button.pressed.emit()
	return _require(not hud.options_visible() and hud.pause_panel.visible, "%s: Back must go back to the pause menu." % label)


## The options rows a touch screen gets, as main.gd gives them: in a touch
## browser the web's, Off alone (no shadow row), no time of day and the graphics
## as the web offers them; in the iPhone and iPad app (app) a native build's,
## every shadow level, the time of day (DayClock.enabled there) and every
## graphics choice (GraphicsSettings.offered).
func _touch_rows(hud: GameHUD, app: bool) -> void:
	hud.set_shadow_levels(ShadowQuality.LEVELS.filter(func(level: Dictionary) -> bool: return app or level.web), "medium" if app else "off")
	hud.set_time_controls(app)
	hud.set_graphics(GraphicsSettings.offered(GraphicsSettings.FRAME_RATE_KEY, not app), GraphicsSettings.offered(GraphicsSettings.RESOLUTION_KEY, not app), _main.graphics.current)


## WCAG's contrast ratio of two colours (sRGB, alpha aside): 1 to 21.
static func _contrast(a: Color, b: Color) -> float:
	var lighter := maxf(a.srgb_to_linear().get_luminance(), b.srgb_to_linear().get_luminance())
	var darker := minf(a.srgb_to_linear().get_luminance(), b.srgb_to_linear().get_luminance())
	return (lighter + 0.05) / (darker + 0.05)


## A finger's tap at `at`, down and lifted, through the HUD's window as a touch
## screen sends it (in the HUD's pixels).
func _screen_tap(index: int, at: Vector2) -> void:
	for down: bool in [true, false]:
		var touch := InputEventScreenTouch.new()
		touch.index = index
		touch.position = at
		touch.pressed = down
		root.push_input(touch, true)


## A finger down at `from`, dragged `by` px down (negative: up) and lifted, through
## the HUD's window as a touch screen sends it (in the HUD's pixels).
func _screen_drag(index: int, from: Vector2, by: float) -> void:
	var touch := InputEventScreenTouch.new()
	touch.index = index
	touch.position = from
	touch.pressed = true
	root.push_input(touch, true)
	var drag := InputEventScreenDrag.new()
	drag.index = index
	drag.relative = Vector2(0.0, by)
	drag.position = from + drag.relative
	root.push_input(drag, true)
	touch = touch.duplicate() as InputEventScreenTouch
	touch.position = drag.position
	touch.pressed = false
	root.push_input(touch, true)


## The stock player standing still on the ground here, walking enabled.
func _stand_player(at: Vector3, label: String) -> bool:
	var player := _main.player
	player.set_gameplay_enabled(false)
	player.global_transform = Transform3D(Basis.IDENTITY, at + Vector3.UP * 0.1)
	player.velocity = Vector3.ZERO
	player.set_gameplay_enabled(true)
	for _tick in 90:
		await physics_frame
		if player.is_on_floor() and player.velocity.length() < 0.05:
			await _ticks(5)
			return true
	return _require(false, "%s: the player did not settle at %s." % [label, at])


## A quick tap on the use button, lifted before any physics tick.
func _tap_use() -> void:
	var at := _touch.use_button.get_global_rect().get_center()
	_finger(9, at, true)
	_finger(9, at, false)
	await _ticks(3)


func _finger(index: int, at: Vector2, down: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = index
	event.position = at
	event.pressed = down
	_touch._input(event)


## Physics ticks, then an idle step, where the touch controls show what changed.
func _ticks(count: int) -> void:
	for _tick in count:
		await physics_frame
	await process_frame


func _size_text(shape: String) -> String:
	var window: Vector2i = SHAPES[shape]
	var scale := float(GameMain.TOUCH_LAYOUT_PX) / float(mini(window.x, window.y))
	return "%d x %d px" % [roundi(window.x * scale), roundi(window.y * scale)]


func _require(condition: bool, message: String) -> bool:
	if not condition and _failure == "":
		_failure = message
	return condition


func _on_timeout() -> void:
	if _failure == "":
		_failure = "The touch drive test timed out."
	_finish()


func _finish() -> void:
	for action: StringName in GameMain.GAMEPLAY_ACTIONS:
		Input.action_release(action)
	DirAccess.remove_absolute(ShadowQuality.settings_path)
	if _failure != "":
		push_error("FAIL: " + _failure)
		print("FAIL: " + _failure)
		quit(1)
	else:
		quit(0)
