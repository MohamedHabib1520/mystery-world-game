extends Control

# Mystery World - Godot 3.5
# Progression update: home, 10 worlds, 200 level slots, save/load and hints.
const WORLD_NAMES = [
    "البيت القديم", "المتحف الغامض", "المدينة المهجورة", "السفينة",
    "القلعة", "الغابة", "المعمل", "الفندق", "الجزيرة", "القصر الأخير"
]
const WORLD_ITEMS = [
    [
        {"id":"clock","name":"ساعة جيب","pos":Vector2(0.24,0.266)},
        {"id":"book","name":"كتاب أحمر","pos":Vector2(0.707,0.449)},
        {"id":"vase","name":"مزهرية","pos":Vector2(0.50,0.583)},
        {"id":"ball","name":"كرة","pos":Vector2(0.796,0.651)},
        {"id":"keychain","name":"ميدالية مفاتيح","pos":Vector2(0.18,0.30)},
        {"id":"candle","name":"شمعة","pos":Vector2(0.39,0.30)},
        {"id":"teddy","name":"دب صغير","pos":Vector2(0.61,0.30)},
        {"id":"photo","name":"صورة قديمة","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"key","name":"مفتاح ذهبي","pos":Vector2(0.18,0.32)},
        {"id":"mask","name":"قناع","pos":Vector2(0.76,0.28)},
        {"id":"scroll","name":"لفافة","pos":Vector2(0.43,0.55)},
        {"id":"gem","name":"جوهرة زرقاء","pos":Vector2(0.82,0.66)},
        {"id":"coin","name":"عملة أثرية","pos":Vector2(0.18,0.30)},
        {"id":"scarab","name":"جعران ذهبي","pos":Vector2(0.39,0.30)},
        {"id":"brush","name":"فرشاة أثرية","pos":Vector2(0.61,0.30)},
        {"id":"urn","name":"إناء فخاري","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"lantern","name":"فانوس","pos":Vector2(0.22,0.30)},
        {"id":"hat","name":"قبعة","pos":Vector2(0.70,0.34)},
        {"id":"bottle","name":"زجاجة","pos":Vector2(0.48,0.58)},
        {"id":"map","name":"خريطة","pos":Vector2(0.80,0.68)},
        {"id":"umbrella","name":"مظلة","pos":Vector2(0.18,0.30)},
        {"id":"ticket","name":"تذكرة قديمة","pos":Vector2(0.39,0.30)},
        {"id":"newspaper","name":"صحيفة","pos":Vector2(0.61,0.30)},
        {"id":"trafficlight","name":"إشارة مرور","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"anchor","name":"مرساة صغيرة","pos":Vector2(0.20,0.31)},
        {"id":"compass","name":"بوصلة","pos":Vector2(0.73,0.29)},
        {"id":"shell","name":"صدفة","pos":Vector2(0.45,0.57)},
        {"id":"telescope","name":"منظار","pos":Vector2(0.81,0.67)},
        {"id":"rope","name":"حبل بحري","pos":Vector2(0.18,0.30)},
        {"id":"wheel","name":"دفة سفينة","pos":Vector2(0.39,0.30)},
        {"id":"parrot","name":"ببغاء","pos":Vector2(0.61,0.30)},
        {"id":"anchor_badge","name":"شارة مرساة","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"crown","name":"تاج","pos":Vector2(0.22,0.29)},
        {"id":"shield","name":"درع","pos":Vector2(0.75,0.33)},
        {"id":"sword","name":"سيف","pos":Vector2(0.46,0.57)},
        {"id":"chalice","name":"كأس ملكي","pos":Vector2(0.81,0.67)},
        {"id":"helmet","name":"خوذة فارس","pos":Vector2(0.18,0.30)},
        {"id":"ring","name":"خاتم ملكي","pos":Vector2(0.39,0.30)},
        {"id":"seal","name":"ختم ملكي","pos":Vector2(0.61,0.30)},
        {"id":"torch","name":"شعلة","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"feather","name":"ريشة","pos":Vector2(0.20,0.30)},
        {"id":"mushroom","name":"فطر","pos":Vector2(0.73,0.31)},
        {"id":"nest","name":"عش طائر","pos":Vector2(0.45,0.57)},
        {"id":"acorn","name":"ثمرة بلوط","pos":Vector2(0.81,0.67)},
        {"id":"leaf","name":"ورقة شجر","pos":Vector2(0.18,0.30)},
        {"id":"pinecone","name":"كوز صنوبر","pos":Vector2(0.39,0.30)},
        {"id":"butterfly","name":"فراشة","pos":Vector2(0.61,0.30)},
        {"id":"lantern_forest","name":"فانوس غابة","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"flask","name":"قارورة","pos":Vector2(0.20,0.30)},
        {"id":"gear","name":"ترس","pos":Vector2(0.73,0.31)},
        {"id":"testtube","name":"أنبوب اختبار","pos":Vector2(0.45,0.57)},
        {"id":"battery","name":"بطارية","pos":Vector2(0.81,0.67)},
        {"id":"magnet","name":"مغناطيس","pos":Vector2(0.18,0.30)},
        {"id":"microscope","name":"مجهر","pos":Vector2(0.39,0.30)},
        {"id":"atom","name":"نموذج ذرة","pos":Vector2(0.61,0.30)},
        {"id":"wrench","name":"مفتاح صيانة","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"bell","name":"جرس","pos":Vector2(0.20,0.30)},
        {"id":"keycard","name":"بطاقة مفتاح","pos":Vector2(0.73,0.31)},
        {"id":"suitcase","name":"حقيبة","pos":Vector2(0.45,0.57)},
        {"id":"teacup","name":"فنجان","pos":Vector2(0.81,0.67)},
        {"id":"pillow","name":"وسادة","pos":Vector2(0.18,0.30)},
        {"id":"slippers","name":"شبشب","pos":Vector2(0.39,0.30)},
        {"id":"tray","name":"صينية خدمة","pos":Vector2(0.61,0.30)},
        {"id":"keytag","name":"ميدالية غرفة","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"pearl","name":"لؤلؤة","pos":Vector2(0.20,0.30)},
        {"id":"starfish","name":"نجم البحر","pos":Vector2(0.73,0.31)},
        {"id":"shell_necklace","name":"عقد صدف","pos":Vector2(0.45,0.57)},
        {"id":"message","name":"زجاجة رسالة","pos":Vector2(0.81,0.67)},
        {"id":"coconut","name":"ثمرة جوز هند","pos":Vector2(0.18,0.30)},
        {"id":"crab","name":"سلطعون","pos":Vector2(0.39,0.30)},
        {"id":"coral","name":"مرجان","pos":Vector2(0.61,0.30)},
        {"id":"seaglass","name":"زجاج مصقول","pos":Vector2(0.82,0.30)}
    ],
    [
        {"id":"diadem","name":"إكليل ملكي","pos":Vector2(0.20,0.30)},
        {"id":"ruby","name":"ياقوتة","pos":Vector2(0.73,0.31)},
        {"id":"scepter","name":"صولجان","pos":Vector2(0.45,0.57)},
        {"id":"golden_apple","name":"تفاحة ذهبية","pos":Vector2(0.81,0.67)},
        {"id":"necklace","name":"قلادة ملكية","pos":Vector2(0.18,0.30)},
        {"id":"goblet","name":"كأس مرصع","pos":Vector2(0.39,0.30)},
        {"id":"orb","name":"كرة بلورية","pos":Vector2(0.61,0.30)},
        {"id":"royalfan","name":"مروحة ملكية","pos":Vector2(0.82,0.30)}
    ]
]

var screen = "home"
var selected_world = 0
var current_level = 1
var unlocked_level = 1
var completed_levels = {}
var level_stars = {}
var coins = 0
var hint_inventory = 0
const HINT_COST = 5
var level_finished = false
var found = {}
var stage_targets = []
var object_buttons = {}
var status_label
var progress_label
var hint_button
var pause_button
var game_paused = false
var time_label
var elapsed_time = 0.0
var hint_count = 0
var hint_flash_id = ""
var hint_flash_left = 0.0
var save_file = ConfigFile.new()
var font_cache = {}
var level_catalog = {}
var music_enabled = true
var sfx_enabled = true
var audio_player
var result_overlay = null
var audio_playback
var audio_phase = 0.0
var music_clock = 0.0
var music_index = 0
var sfx_frequency = 0.0
var sfx_left = 0.0
const AUDIO_RATE = 22050
const MUSIC_NOTES = [261.63, 329.63, 392.0, 329.63, 293.66, 349.23, 440.0, 349.23]

func _setup_audio():
    var stream = AudioStreamGenerator.new()
    stream.mix_rate = AUDIO_RATE
    stream.buffer_length = 0.15
    audio_player = AudioStreamPlayer.new()
    audio_player.stream = stream
    audio_player.volume_db = -12
    add_child(audio_player)
    audio_player.play()
    audio_playback = audio_player.get_stream_playback()

func _play_effect(frequency = 660.0):
    if sfx_enabled:
        sfx_frequency = frequency
        sfx_left = 0.16

func _process_audio():
    if audio_playback == null:
        return
    var frames = audio_playback.get_frames_available()
    if frames <= 0:
        return
    var buffer = PoolVector2Array()
    buffer.resize(frames)
    for i in range(frames):
        var sample = 0.0
        if music_enabled:
            music_clock += 1.0 / AUDIO_RATE
            if music_clock >= 0.32:
                music_clock -= 0.32
                music_index = (music_index + 1) % MUSIC_NOTES.size()
            sample += sin(audio_phase * MUSIC_NOTES[music_index] * 6.28318) * 0.035
        if sfx_left > 0.0:
            sample += sin(audio_phase * sfx_frequency * 6.28318) * 0.16 * min(1.0, sfx_left / 0.04)
            sfx_left -= 1.0 / AUDIO_RATE
        audio_phase += 1.0 / AUDIO_RATE
        if audio_phase >= 1.0:
            audio_phase -= 1.0
        buffer[i] = Vector2(sample, sample)
    audio_playback.push_buffer(buffer)

func _ready():
    set_process(true)
    _load_level_catalog()
    _load_progress()
    _setup_audio()
    _show_splash()

func _show_splash():
    screen = "splash"
    _clear_screen()
    _brand_background()
    var shade = ColorRect.new()
    shade.color = Color(0.02, 0.06, 0.10, 0.28)
    shade.anchor_right = 1
    shade.anchor_bottom = 1
    shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(shade)
    var logo = TextureRect.new()
    logo.texture = load("res://assets/game_logo.svg")
    logo.rect_position = Vector2(120, 330)
    logo.rect_size = Vector2(300, 300)
    logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
    logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(logo)
    _label("MYSTERY WORLD", Vector2(20, 660), Vector2(500, 62), 34, "#ffe6a3", true)
    _label("HIDDEN OBJECT ADVENTURE", Vector2(20, 720), Vector2(500, 38), 17, "#f4e6c6", true)
    _label("Created by Mohamed Ahmed Habib", Vector2(15, 890), Vector2(510, 30), 14, "#e2d2ae", true)
    yield(get_tree().create_timer(3.0), "timeout")
    if screen == "splash":
        _show_home()

func _process(delta):
    _process_audio()
    var active_items = _current_items()
    if screen == "game" and not game_paused and found.size() < active_items.size():
        elapsed_time += delta
        if time_label != null and int(elapsed_time) != int(elapsed_time - delta):
            time_label.text = "الوقت: " + _format_time(elapsed_time)
        if hint_flash_left > 0:
            hint_flash_left -= delta
            if hint_flash_left <= 0 and object_buttons.has(hint_flash_id) and not found.has(hint_flash_id):
                object_buttons[hint_flash_id].text = ""
                object_buttons[hint_flash_id].modulate = Color(1, 1, 1, 0.01)
                hint_flash_id = ""

func _load_level_catalog():
    var file = File.new()
    if file.file_exists("res://data/level_catalog.json") and file.open("res://data/level_catalog.json", File.READ) == OK:
        var parsed = JSON.parse(file.get_as_text())
        file.close()
        if parsed.error == OK and typeof(parsed.result) == TYPE_DICTIONARY:
            level_catalog = parsed.result

func _catalog_level_at(level_number):
    if level_catalog.empty() or not level_catalog.has("worlds"):
        return {}
    var world_index = int((level_number - 1) / 20)
    var stage_index = int((level_number - 1) % 20)
    var worlds = level_catalog["worlds"]
    if world_index < 0 or world_index >= worlds.size():
        return {}
    var levels = worlds[world_index].get("levels", [])
    if stage_index < 0 or stage_index >= levels.size():
        return {}
    return levels[stage_index]

func _level_data():
    if level_catalog.empty() or not level_catalog.has("worlds"):
        return {}
    var worlds = level_catalog["worlds"]
    if selected_world < 0 or selected_world >= worlds.size():
        return {}
    var levels = worlds[selected_world].get("levels", [])
    var stage_index = _level_stage() - 1
    if stage_index < 0 or stage_index >= levels.size():
        return {}
    return levels[stage_index]

func _target_count():
    # Keep catalog values inside the real object pool so a bad or edited
    # catalog can never request more objects than the scene can display.
    var available = WORLD_ITEMS[selected_world].size()
    return clamp(int(_level_data().get("target_count", available)), 1, available)

func _stage_background_path():
    # Photoreal artwork takes priority when its optimized mobile asset exists.
    var meta = _level_data()
    var explicit_path = str(meta.get("background", ""))
    if explicit_path != "" and ResourceLoader.exists(explicit_path):
        return explicit_path
    if selected_world == 0 and ResourceLoader.exists("res://assets/backgrounds/room_01_photoreal.jpg"):
        return "res://assets/backgrounds/room_01_photoreal.jpg"
    var variant = int(meta.get("variant", 1))
    var variant_path = "res://assets/backgrounds/world_%02d_variant_%02d.svg" % [selected_world + 1, variant]
    if ResourceLoader.exists(variant_path):
        return variant_path
    return "res://assets/room_%02d.svg" % (selected_world + 1)

func _build_stage_targets():
    # Each level selects a repeatable combination from the world's four
    # illustrated objects. Early stages request fewer targets; later stages
    # request all four. The same level always keeps the same target list.
    var pool = WORLD_ITEMS[selected_world].duplicate()
    var rng = RandomNumberGenerator.new()
    rng.seed = int((selected_world + 1) * 100000 + current_level * 1777 + 31)
    for i in range(pool.size() - 1, 0, -1):
        var j = rng.randi_range(0, i)
        var temp = pool[i]
        pool[i] = pool[j]
        pool[j] = temp
    var targets = []
    for i in range(_target_count()):
        targets.append(pool[i])
    return targets

func _current_items():
    if stage_targets.empty():
        return WORLD_ITEMS[selected_world]
    return stage_targets

func _format_time(value):
    var total = int(value)
    return "%02d:%02d" % [int(total / 60), total % 60]

func _level_stage():
    return int((current_level - 1) % 20) + 1

func _difficulty_name():
    return str(_level_data().get("difficulty", "متوسط"))

func _three_star_limit():
    return int(_level_data().get("three_star_seconds", 60))

func _two_star_limit():
    return max(int(_level_data().get("two_star_seconds", 120)), _three_star_limit() + 10)

func _difficulty_text():
    return "الصعوبة: %s | الأغراض المطلوبة: %d | 3 نجوم خلال %s" % [_difficulty_name(), _target_count(), _format_time(_three_star_limit())]

func _load_progress():
    var err = save_file.load("user://mystery_world_progress.cfg")
    if err == OK:
        unlocked_level = int(save_file.get_value("progress", "unlocked_level", 1))
        completed_levels = save_file.get_value("progress", "completed_levels", {})
        level_stars = save_file.get_value("progress", "level_stars", {})
        coins = int(save_file.get_value("progress", "coins", 0))
        hint_inventory = int(save_file.get_value("progress", "hint_inventory", 0))
        music_enabled = bool(save_file.get_value("settings", "music_enabled", true))
        sfx_enabled = bool(save_file.get_value("settings", "sfx_enabled", true))
    unlocked_level = clamp(unlocked_level, 1, 201)

func _save_progress():
    save_file.set_value("progress", "unlocked_level", unlocked_level)
    save_file.set_value("progress", "completed_levels", completed_levels)
    save_file.set_value("progress", "level_stars", level_stars)
    save_file.set_value("progress", "coins", coins)
    save_file.set_value("progress", "hint_inventory", hint_inventory)
    save_file.set_value("settings", "music_enabled", music_enabled)
    save_file.set_value("settings", "sfx_enabled", sfx_enabled)
    save_file.save("user://mystery_world_progress.cfg")

func _clear_screen():
    for child in get_children():
        remove_child(child)
        child.queue_free()
    object_buttons.clear()
    pause_button = null
    hint_button = null
    time_label = null
    status_label = null
    progress_label = null
    result_overlay = null

func _background():
    var bg = ColorRect.new()
    bg.color = Color("#101c28")
    bg.anchor_right = 1
    bg.anchor_bottom = 1
    add_child(bg)

func _brand_background():
    var art = TextureRect.new()
    art.texture = load("res://assets/title_background.svg")
    art.rect_position = Vector2.ZERO
    art.rect_size = Vector2(540, 960)
    art.stretch_mode = TextureRect.STRETCH_SCALE
    art.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(art)

func _ui_font(font_size):
    var size = max(12, int(font_size))
    if font_cache.has(size):
        return font_cache[size]
    var data = DynamicFontData.new()
    data.font_path = "res://assets/fonts/Amiri-Regular.ttf"
    data.antialiased = true
    var font = DynamicFont.new()
    font.font_data = data
    font.size = size
    font.use_filter = true
    font_cache[size] = font
    return font

func _label(text_value, pos, size, font_size, color = "#f4e7c8", centered = false):
    var label = Label.new()
    label.text = str(text_value)
    label.rect_position = pos
    label.rect_size = size
    label.add_font_override("font", _ui_font(font_size))
    label.add_color_override("font_color", Color(color))
    label.valign = Label.VALIGN_CENTER
    label.autowrap = true
    if centered:
        label.align = Label.ALIGN_CENTER
    add_child(label)
    return label

func _make_button_style(fill, border, shadow = 8):
    var style = StyleBoxFlat.new()
    style.bg_color = Color(fill)
    style.border_color = Color(border)
    style.set_border_width_all(2)
    style.set_corner_radius_all(13)
    style.shadow_color = Color(0, 0, 0, 0.32)
    style.shadow_size = shadow
    style.shadow_offset = Vector2(0, 3)
    style.content_margin_left = 12
    style.content_margin_right = 12
    style.content_margin_top = 8
    style.content_margin_bottom = 8
    return style

func _style_card(button, locked = false):
    button.add_font_override("font", _ui_font(22))
    button.add_color_override("font_color", Color("#f7e8ca"))
    button.add_color_override("font_color_hover", Color("#ffffff"))
    button.add_color_override("font_color_disabled", Color("#777078"))
    var normal_fill = "#292b35" if locked else "#3d303c"
    var normal_border = "#514b52" if locked else "#bd9657"
    button.add_stylebox_override("normal", _make_button_style(normal_fill, normal_border, 5))
    button.add_stylebox_override("hover", _make_button_style("#5b4148", "#f0d18e", 8))
    button.add_stylebox_override("pressed", _make_button_style("#28232e", "#f0d18e", 1))
    button.add_stylebox_override("disabled", _make_button_style("#252832", "#45434a", 1))

func _button(text_value, pos, size, callback, args = [], font_size = 20):
    var b = Button.new()
    b.text = text_value
    b.rect_position = pos
    b.rect_size = size
    b.add_color_override("font_color", Color("#fff1cf"))
    b.add_color_override("font_color_hover", Color("#ffffff"))
    b.add_color_override("font_color_pressed", Color("#ffe7a0"))
    b.add_color_override("font_color_disabled", Color("#8e8170"))
    b.add_font_override("font", _ui_font(font_size))
    b.add_stylebox_override("normal", _make_button_style("#49313b", "#d6a95c", 7))
    b.add_stylebox_override("hover", _make_button_style("#62404a", "#f3d18b", 9))
    b.add_stylebox_override("pressed", _make_button_style("#302631", "#f3d18b", 2))
    b.add_stylebox_override("disabled", _make_button_style("#292b31", "#62545a", 2))
    b.connect("pressed", self, callback, args)
    add_child(b)
    return b

func _show_home():
    screen = "home"
    _clear_screen()
    _brand_background()
    var veil = ColorRect.new()
    veil.color = Color(0.02, 0.05, 0.08, 0.40)
    veil.anchor_right = 1
    veil.anchor_bottom = 1
    veil.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(veil)
    var logo = TextureRect.new()
    logo.texture = load("res://assets/game_logo.svg")
    logo.rect_position = Vector2(185, 48)
    logo.rect_size = Vector2(170, 170)
    logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
    logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(logo)
    _label("MYSTERY WORLD", Vector2(20, 220), Vector2(500, 55), 30, "#ffe6a3", true)
    _label("HIDDEN OBJECT ADVENTURE", Vector2(20, 270), Vector2(500, 32), 15, "#f4e6c6", true)
    _label("اكتشف الأسرار وابحث عن الأشياء المخفية", Vector2(20, 325), Vector2(500, 42), 18, "#ffffff", true)
    var done = completed_levels.size()
    var total_stars = 0
    for star_value in level_stars.values():
        total_stars += int(star_value)
    _label("المراحل: %d / 200     ★ %d / 600" % [done, total_stars], Vector2(25, 385), Vector2(490, 34), 17, "#ffe19a", true)
    _label("العملات: %d     |     التلميحات: %d" % [coins, hint_inventory], Vector2(25, 422), Vector2(490, 32), 16, "#ffe19a", true)
    _button("ابدأ المغامرة", Vector2(75, 490), Vector2(390, 68), "_show_worlds", [], 23)
    _button("متابعة اللعب", Vector2(75, 570), Vector2(390, 58), "_continue_game", [], 20)
    _button("المتجر", Vector2(75, 640), Vector2(185, 54), "_show_shop", [], 18)
    _button("إعدادات الصوت", Vector2(275, 640), Vector2(190, 54), "_show_settings", [], 17)
    _label("© جميع حقوق النشر محفوظة — Mohamed Ahmed Habib", Vector2(10, 880), Vector2(520, 34), 13, "#e6d3a8", true)

func _show_settings():
    screen = "settings"
    _clear_screen()
    _background()
    _label("إعدادات الصوت", Vector2(20, 100), Vector2(500, 65), 30, "#f4e7c8", true)
    _label("يمكنك تشغيل الموسيقى الهادئة أو كتمها،\nوكذلك التحكم في المؤثرات الصوتية.", Vector2(25, 195), Vector2(490, 75), 18, "#ffffff", true)
    _button("الموسيقى: " + ("تشغيل" if music_enabled else "كتم"), Vector2(55, 330), Vector2(430, 70), "_toggle_music", [], 22)
    _button("المؤثرات: " + ("تشغيل" if sfx_enabled else "كتم"), Vector2(55, 430), Vector2(430, 70), "_toggle_sfx", [], 22)
    _button("رجوع", Vector2(20, 880), Vector2(150, 52), "_show_home", [], 19)

func _toggle_music():
    music_enabled = not music_enabled
    _save_progress()
    _show_settings()

func _toggle_sfx():
    sfx_enabled = not sfx_enabled
    _save_progress()
    _show_settings()

func _show_shop():
    screen = "shop"
    _clear_screen()
    _background()
    _label("متجر الأدوات", Vector2(20, 70), Vector2(500, 60), 30, "#f4e7c8", true)
    _label("رصيدك: %d عملة   |   التلميحات المتاحة: %d" % [coins, hint_inventory], Vector2(20, 145), Vector2(500, 42), 18, "#e8c46b", true)
    _label("اشترِ حزم تلميحات واستخدمها لاحقاً دون إنترنت", Vector2(20, 205), Vector2(500, 48), 17, "#ffffff", true)
    _button("3 تلميحات — 12 عملة", Vector2(65, 310), Vector2(410, 72), "_buy_hint_pack", [3, 12], 21)
    _button("8 تلميحات — 28 عملة", Vector2(65, 410), Vector2(410, 72), "_buy_hint_pack", [8, 28], 21)
    _button("رجوع", Vector2(20, 880), Vector2(150, 52), "_show_home", [], 19)
    _label("التلميح الواحد يكلف 5 عملات عند الشراء أثناء اللعب.\nالحزم توفر العملات وتُحفظ على جهازك.", Vector2(25, 540), Vector2(490, 90), 17, "#b8c7c8", true)

func _buy_hint_pack(amount, price):
    if coins < price:
        _show_shop_message("عملاتك لا تكفي لشراء هذه الحزمة.")
        return
    coins -= price
    hint_inventory += amount
    _save_progress()
    _show_shop_message("تم شراء %d تلميحات بنجاح!" % amount)

func _show_shop_message(message):
    _show_shop()
    _label(message, Vector2(25, 700), Vector2(490, 55), 18, "#e8c46b", true)

func _continue_game():
    var level_to_open = clamp(unlocked_level, 1, 200)
    _open_level(level_to_open)

func _show_worlds():
    screen = "worlds"
    _clear_screen()
    _background()
    _label("خريطة العوالم", Vector2(20, 28), Vector2(500, 55), 29, "#f4e7c8", true)
    _button("رجوع", Vector2(20, 890), Vector2(130, 48), "_show_home", [], 18)
    for i in range(10):
        var col = i % 2
        var row = int(i / 2)
        var first_level = i * 20 + 1
        var unlocked = unlocked_level >= first_level
        var completed = 0
        for n in range(first_level, first_level + 20):
            if completed_levels.has(str(n)):
                completed += 1
        var world_meta = {}
        if level_catalog.has("worlds") and i < level_catalog["worlds"].size():
            world_meta = level_catalog["worlds"][i]
        var door_state = "🚪 مفتوح" if unlocked else "🔒 باب مغلق"
        var door_theme = str(world_meta.get("door_theme", ""))
        var title = ("🔒 " if not unlocked else "✦ ") + WORLD_NAMES[i]
        var detail = "%d / 20 مرحلة" % completed
        var b = Button.new()
        b.text = title + "\n" + detail + "\n" + door_state + " • " + door_theme
        b.rect_position = Vector2(18 + col * 252, 110 + row * 148)
        b.rect_size = Vector2(240, 126)
        b.disabled = not unlocked
        _style_card(b, not unlocked)
        b.connect("pressed", self, "_open_world", [i])
        add_child(b)

func _open_world(world_index):
    selected_world = world_index
    _show_levels()

func _show_levels():
    screen = "levels"
    _clear_screen()
    _background()
    _label(WORLD_NAMES[selected_world], Vector2(20, 28), Vector2(500, 55), 27, "#f4e7c8", true)
    _button("رجوع للعوالم", Vector2(20, 890), Vector2(180, 48), "_show_worlds", [], 17)
    var first_level = selected_world * 20 + 1
    for i in range(20):
        var level_number = first_level + i
        var col = i % 4
        var row = int(i / 4)
        var unlocked = level_number <= unlocked_level
        var is_done = completed_levels.has(str(level_number))
        var earned_stars = int(level_stars.get(str(level_number), 0))
        var star_text = "★".repeat(earned_stars)
        var meta = _catalog_level_at(level_number)
        var room_name = str(meta.get("room", "غرفة"))
        var door_mark = "🚪" if unlocked else "🔒"
        var b = Button.new()
        b.text = (door_mark + " " + str(level_number) + "\n" + room_name + "\n" + star_text) if unlocked else ("🔒 " + str(level_number) + "\n" + room_name)
        b.rect_position = Vector2(22 + col * 128, 145 + row * 135)
        b.rect_size = Vector2(112, 112)
        b.disabled = not unlocked
        _style_card(b, not unlocked)
        b.connect("pressed", self, "_open_level", [level_number])
        add_child(b)

func _open_level(level_number):
    game_paused = false
    current_level = level_number
    selected_world = int((current_level - 1) / 20)
    stage_targets = _build_stage_targets()
    found.clear()
    level_finished = false
    elapsed_time = 0.0
    hint_count = 0
    hint_flash_id = ""
    hint_flash_left = 0.0
    screen = "game"
    _build_game()

func _stage_positions():
    # Eight safe display anchors inside the illustrated room. Their order is
    # shuffled once per world/level using a stable seed, so replaying a level
    # always produces the same layout.
    var positions = [
        Vector2(0.20, 0.30), Vector2(0.50, 0.30),
        Vector2(0.80, 0.30), Vector2(0.25, 0.47),
        Vector2(0.72, 0.47), Vector2(0.42, 0.59),
        Vector2(0.65, 0.66), Vector2(0.82, 0.66)
    ]
    var rng = RandomNumberGenerator.new()
    rng.seed = int((selected_world + 1) * 100000 + current_level * 7919)
    for i in range(positions.size() - 1, 0, -1):
        var j = rng.randi_range(0, i)
        var temp = positions[i]
        positions[i] = positions[j]
        positions[j] = temp
    return positions

func _build_game():
    _clear_screen()
    _background()
    var room_art = TextureRect.new()
    var room_path = _stage_background_path()
    room_art.texture = load(room_path)
    if room_art.texture == null:
        room_art.texture = load("res://assets/room_01.svg")
    room_art.rect_position = Vector2(0, 0)
    room_art.rect_size = Vector2(540, 960)
    room_art.stretch_mode = TextureRect.STRETCH_SCALE
    room_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(room_art)
    _label(WORLD_NAMES[selected_world] + " - " + str(_level_data().get("room", "المرحلة")) + " - " + str(current_level), Vector2(10, 18), Vector2(520, 48), 20, "#f4e7c8", true)
    _label(_difficulty_text(), Vector2(10, 116), Vector2(520, 30), 16, "#e8c46b", true)
    pause_button = _button("إيقاف", Vector2(205, 72), Vector2(130, 42), "_toggle_pause", [], 17)
    pause_button.disabled = false

    var stage_positions = _stage_positions()
    var photoreal_scene = selected_world == 0 and ResourceLoader.exists("res://assets/backgrounds/room_01_photoreal.jpg")
    if photoreal_scene:
        # Hotspots align with the real objects painted into the first room image.
        stage_positions = [
            Vector2(0.25, 0.72), Vector2(0.43, 0.72),
            Vector2(0.49, 0.60), Vector2(0.82, 0.73),
            Vector2(0.58, 0.83), Vector2(0.83, 0.51),
            Vector2(0.26, 0.45), Vector2(0.61, 0.34)
        ]
    var object_atlas = load("res://assets/objects/world_%02d.svg" % (selected_world + 1))
    if object_atlas == null:
        object_atlas = load("res://assets/objects/world_01.svg")
    if object_atlas == null:
        status_label = _label("تعذر تحميل صور الأغراض لهذه المرحلة", Vector2(20, 760), Vector2(500, 50), 18, "#ffcf8a", true)
        return
    var targets = {}
    for target in _current_items():
        targets[target.id] = true
    var item_index = 0
    var art_size = 82 if _level_stage() <= 5 else (76 if _level_stage() <= 14 else 68)
    for item in WORLD_ITEMS[selected_world]:
        # Every world object is drawn. Only requested targets receive a hit
        # area; the remaining visible objects act as harmless visual decoys.
        var item_texture = AtlasTexture.new()
        item_texture.atlas = object_atlas
        item_texture.region = Rect2(item_index * 120, 0, 120, 120)
        var item_art = TextureRect.new()
        item_art.texture = item_texture
        item_art.rect_size = Vector2(art_size, art_size)
        item_art.rect_position = Vector2(stage_positions[item_index].x * 540 - art_size / 2, stage_positions[item_index].y * 960 - art_size / 2)
        item_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
        item_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
        if not targets.has(item.id):
            item_art.modulate = Color(0.72, 0.76, 0.78, 0.82)
        if not photoreal_scene:
            add_child(item_art)

        if targets.has(item.id):
            var b = Button.new()
            b.text = ""
            b.flat = true
            b.focus_mode = Control.FOCUS_NONE
            b.modulate = Color(1, 1, 1, 0.01)
            b.rect_size = Vector2(72, 72)
            b.hint_tooltip = item.name
            b.rect_position = Vector2(stage_positions[item_index].x * 540 - 36, stage_positions[item_index].y * 960 - 36)
            b.connect("pressed", self, "_on_object_pressed", [item.id])
            add_child(b)
            object_buttons[item.id] = b
        item_index += 1

    var panel = Panel.new()
    var panel_style = StyleBoxFlat.new()
    panel_style.bg_color = Color(0.10, 0.12, 0.17, 0.96)
    panel_style.border_color = Color("#c69a56")
    panel_style.set_border_width_all(2)
    panel_style.set_corner_radius_all(16)
    panel_style.shadow_color = Color(0, 0, 0, 0.38)
    panel_style.shadow_size = 10
    panel.add_stylebox_override("panel", panel_style)
    panel.rect_position = Vector2(18, 680)
    panel.rect_size = Vector2(504, 250)
    add_child(panel)
    progress_label = _label("", Vector2(28, 690), Vector2(484, 34), 19, "#f4e7c8", true)
    var task_label = _label(_task_text(), Vector2(30, 738), Vector2(480, 50), 16, "#ffffff", true)
    task_label.autowrap = true
    time_label = _label("الوقت: 00:00", Vector2(28, 772), Vector2(484, 30), 17, "#e8c46b", true)
    status_label = _label("ابحث عن الأغراض المطلوبة داخل الغرفة", Vector2(28, 800), Vector2(484, 38), 16, "#f4e7c8", true)
    hint_button = _button("تلميح (%d)" % hint_inventory if hint_inventory > 0 else "تلميح (5 عملات)", Vector2(350, 860), Vector2(145, 52), "_on_hint", [], 18)
    _button("خريطة المراحل", Vector2(45, 860), Vector2(190, 52), "_show_levels", [], 17)
    _refresh_ui()

func _toggle_pause():
    if screen != "game" or level_finished:
        return
    game_paused = not game_paused
    if game_paused:
        pause_button.text = "استئناف"
        status_label.text = "اللعبة متوقفة مؤقتاً — اضغط استئناف للمتابعة"
        hint_button.disabled = true
        for item_id in object_buttons.keys():
            if not found.has(item_id):
                object_buttons[item_id].disabled = true
    else:
        pause_button.text = "إيقاف"
        status_label.text = "تابع البحث عن الأغراض المخفية"
        hint_button.disabled = false
        for item_id in object_buttons.keys():
            if not found.has(item_id):
                object_buttons[item_id].disabled = false

func _add_decoration(pos, size, color):
    var shape = ColorRect.new()
    shape.color = color
    shape.rect_position = pos
    shape.rect_size = size
    add_child(shape)

func _on_object_pressed(item_id):
    if game_paused or level_finished or found.has(item_id):
        return
    found[item_id] = true
    _play_effect(740.0)
    object_buttons[item_id].text = "✓"
    object_buttons[item_id].modulate = Color(0.35, 1, 0.55, 0.9)
    object_buttons[item_id].disabled = true
    if hint_flash_id == item_id:
        hint_flash_id = ""
        hint_flash_left = 0
    status_label.text = "أحسنت! عثرت على: " + _item_name(item_id)
    _refresh_ui()

func _task_text():
    var names = []
    for item in _current_items():
        names.append(item.name)
    return "ابحث عن: " + " • ".join(names)

func _item_name(item_id):
    for item in _current_items():
        if item.id == item_id:
            return item.name
    return "غرض مخفي"

func _on_hint():
    if game_paused or level_finished:
        return
    if hint_inventory > 0:
        hint_inventory -= 1
    elif coins >= HINT_COST:
        coins -= HINT_COST
    else:
        status_label.text = "لا توجد تلميحات أو عملات كافية. افتح المتجر من الشاشة الرئيسية."
        return
    _save_progress()
    _play_effect(520.0)
    hint_button.text = "تلميح (%d)" % hint_inventory if hint_inventory > 0 else "تلميح (5 عملات)"
    if hint_flash_id != "" and object_buttons.has(hint_flash_id) and not found.has(hint_flash_id):
        object_buttons[hint_flash_id].text = ""
        object_buttons[hint_flash_id].modulate = Color(1, 1, 1, 0.01)
    for offset in range(_current_items().size()):
        var index = (hint_count + offset) % _current_items().size()
        var item = _current_items()[index]
        if not found.has(item.id):
            hint_count += 1
            status_label.text = "تلميح: " + item.name + " — راقب الوميض داخل الغرفة."
            hint_flash_id = item.id
            hint_flash_left = 1.8
            object_buttons[item.id].text = "◉"
            object_buttons[item.id].modulate = Color(1, 0.82, 0.15, 0.95)
            return
    status_label.text = "رائع! أنهيت المرحلة."

func _refresh_ui():
    progress_label.text = "تم العثور على %d من %d" % [found.size(), _current_items().size()]
    if found.size() == _current_items().size() and not level_finished:
        level_finished = true
        _play_effect(880.0)
        var first_completion = not completed_levels.has(str(current_level))
        completed_levels[str(current_level)] = true
        if current_level < 200:
            unlocked_level = max(unlocked_level, current_level + 1)
        _save_progress()
        var stars = 1
        if hint_count == 0 and elapsed_time <= _three_star_limit():
            stars = 3
        elif hint_count <= 1 and elapsed_time <= _two_star_limit():
            stars = 2
        level_stars[str(current_level)] = max(int(level_stars.get(str(current_level), 0)), stars)
        var reward = 10 + stars * 5
        if first_completion:
            coins += reward
        _save_progress()
        status_label.text = "أحسنت! " + "★".repeat(stars) + " | مكافأة: +" + str(reward if first_completion else 0) + " عملة | الرصيد: " + str(coins)
        if pause_button != null:
            pause_button.disabled = true
        hint_button.text = "المرحلة التالية"
        hint_button.disabled = false
        hint_button.disconnect("pressed", self, "_on_hint")
        hint_button.connect("pressed", self, "_next_level")
        _show_level_result(stars, reward if first_completion else 0)

func _show_level_result(stars, earned_coins):
    if result_overlay != null:
        result_overlay.queue_free()
    result_overlay = ColorRect.new()
    result_overlay.color = Color(0.015, 0.025, 0.04, 0.82)
    result_overlay.anchor_right = 1
    result_overlay.anchor_bottom = 1
    result_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
    add_child(result_overlay)

    var card = Panel.new()
    card.rect_position = Vector2(38, 300)
    card.rect_size = Vector2(464, 360)
    var card_style = StyleBoxFlat.new()
    card_style.bg_color = Color("#202d37")
    card_style.border_color = Color("#d6ad68")
    card_style.set_border_width_all(3)
    card_style.set_corner_radius_all(22)
    card_style.shadow_color = Color(0, 0, 0, 0.55)
    card_style.shadow_size = 18
    card.add_stylebox_override("panel", card_style)
    add_child(card)

    _label("اكتملت المرحلة!", Vector2(55, 335), Vector2(430, 55), 29, "#ffe3a0", true)
    _label("★".repeat(stars), Vector2(55, 405), Vector2(430, 60), 42, "#ffd45c", true)
    _label("مكافأتك: %d عملة" % earned_coins, Vector2(55, 475), Vector2(430, 42), 20, "#f4e7c8", true)
    _label("رصيدك الحالي: %d عملة" % coins, Vector2(55, 520), Vector2(430, 38), 17, "#d9e2e5", true)
    var next_text = "المرحلة التالية" if current_level < 200 else "العودة للرئيسية"
    _button(next_text, Vector2(85, 570), Vector2(370, 58), "_next_level", [], 20)
    _button("خريطة المراحل", Vector2(85, 640), Vector2(370, 52), "_show_levels", [], 18)

func _next_level():
    if current_level < 200:
        _open_level(current_level + 1)
    else:
        _show_home()