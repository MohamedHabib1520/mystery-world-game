extends Control

const ITEMS = [
    {"id":"clock", "name":"ساعة", "pos":Vector2(0.22, 0.34), "color":Color("#e8c46b")},
    {"id":"book", "name":"كتاب أحمر", "pos":Vector2(0.72, 0.55), "color":Color("#bd4545")},
    {"id":"vase", "name":"مزهرية", "pos":Vector2(0.48, 0.70), "color":Color("#4e9c9a")},
    {"id":"ball", "name":"كرة", "pos":Vector2(0.82, 0.82), "color":Color("#e18b42")}
]

var found = {}
var object_buttons = {}
var status_label
var progress_label
var hint_button

func _ready():
    _build_screen()

func _build_screen():
    var bg = ColorRect.new()
    bg.color = Color("#17232c")
    bg.anchor_right = 1
    bg.anchor_bottom = 1
    add_child(bg)

    var title = Label.new()
    title.text = "أسرار العالم الغامض"
    title.align = Label.ALIGN_CENTER
    title.rect_position = Vector2(12, 18)
    title.rect_size = Vector2(516, 48)
    title.add_color_override("font_color", Color("#f4e7c8"))
    title.add_font_override("font", _make_font(27))
    add_child(title)

    var subtitle = Label.new()
    subtitle.text = "ابحث عن الأشياء المخفية"
    subtitle.align = Label.ALIGN_CENTER
    subtitle.rect_position = Vector2(12, 66)
    subtitle.rect_size = Vector2(516, 32)
    subtitle.add_color_override("font_color", Color("#b8c7c8"))
    add_child(subtitle)

    var room = ColorRect.new()
    room.color = Color("#52645e")
    room.rect_position = Vector2(18, 116)
    room.rect_size = Vector2(504, 570)
    add_child(room)

    var wall = ColorRect.new()
    wall.color = Color("#7c8270")
    wall.rect_position = Vector2(34, 132)
    wall.rect_size = Vector2(472, 430)
    add_child(wall)

    var floor = ColorRect.new()
    floor.color = Color("#55483d")
    floor.rect_position = Vector2(34, 562)
    floor.rect_size = Vector2(472, 108)
    add_child(floor)

    _add_decoration(Vector2(70, 180), Vector2(120, 150), Color("#394e58"))
    _add_decoration(Vector2(350, 170), Vector2(110, 175), Color("#594c3f"))
    _add_decoration(Vector2(190, 470), Vector2(160, 65), Color("#806347"))

    for item in ITEMS:
        var b = Button.new()
        b.text = "?"
        b.rect_size = Vector2(54, 54)
        b.rect_position = Vector2(item.pos.x * 504 + 18 - 27, item.pos.y * 570 + 116 - 27)
        b.add_color_override("font_color", Color("#ffffff"))
        b.add_color_override("font_color_pressed", Color("#ffffff"))
        b.add_color_override("font_color_hover", Color("#ffffff"))
        b.add_color_override("font_color_focus", Color("#ffffff"))
        b.add_color_override("font_color_disabled", Color("#ffffff"))
        b.add_color_override("font_color", Color("#ffffff"))
        b.connect("pressed", self, "_on_object_pressed", [item.id])
        add_child(b)
        object_buttons[item.id] = b

    var panel = ColorRect.new()
    panel.color = Color("#24343b")
    panel.rect_position = Vector2(18, 704)
    panel.rect_size = Vector2(504, 236)
    add_child(panel)

    progress_label = Label.new()
    progress_label.align = Label.ALIGN_CENTER
    progress_label.rect_position = Vector2(28, 712)
    progress_label.rect_size = Vector2(484, 34)
    progress_label.add_color_override("font_color", Color("#f4e7c8"))
    add_child(progress_label)

    var list_label = Label.new()
    list_label.text = "الأشياء المطلوبة:"
    list_label.rect_position = Vector2(38, 752)
    list_label.rect_size = Vector2(460, 30)
    list_label.add_color_override("font_color", Color("#ffffff"))
    add_child(list_label)

    status_label = Label.new()
    status_label.align = Label.ALIGN_CENTER
    status_label.rect_position = Vector2(28, 824)
    status_label.rect_size = Vector2(484, 38)
    status_label.add_color_override("font_color", Color("#f4e7c8"))
    add_child(status_label)

    hint_button = Button.new()
    hint_button.text = "تلميح"
    hint_button.rect_position = Vector2(190, 872)
    hint_button.rect_size = Vector2(160, 48)
    hint_button.connect("pressed", self, "_on_hint")
    add_child(hint_button)

    _refresh_ui()

func _add_decoration(pos, size, color):
    var shape = ColorRect.new()
    shape.color = color
    shape.rect_position = pos
    shape.rect_size = size
    add_child(shape)

func _on_object_pressed(item_id):
    if found.has(item_id):
        return
    found[item_id] = true
    object_buttons[item_id].text = "✓"
    object_buttons[item_id].disabled = true
    status_label.text = "أحسنت! عثرت على غرض جديد."
    _refresh_ui()

func _on_hint():
    for item in ITEMS:
        if not found.has(item.id):
            status_label.text = "ابحث قرب علامة الاستفهام التالية: " + item.name
            return
    status_label.text = "رائع! أنهيت هذه الغرفة."

func _refresh_ui():
    progress_label.text = "تم العثور على %d من %d" % [found.size(), ITEMS.size()]
    if found.size() == ITEMS.size():
        status_label.text = "ممتاز! أكملت المرحلة التجريبية."

func _make_font(size):
    var font = DynamicFont.new()
    font.size = size
    return font
