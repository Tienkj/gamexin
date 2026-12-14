extends Node

const VIETNAMESE_FONT_PATH := "res://fonts/fonts language/GothicA1-Medium.ttf"
const FONT_PATHS := [
	"res://fonts/fake receipt.otf",
	"res://fonts/DOTMATRI.TTF",
	"res://fonts/OLDSSCH_.TTF",
	"res://fonts/steelfish rg.otf",
	"res://fonts/AveriaSerif-Regular.ttf",
	"res://fonts/AveriaSerif-Bold.ttf",
	"res://fonts/fonts language/NanumGothic-Regular.ttf",
	"res://fonts/fonts language/NotoSansKR-Medium.ttf",
	"res://fonts/fonts language/NotoSansKR-Regular.ttf",
	"res://fonts/fonts language/RobotoSlab-Medium_cyrillic.ttf",
]

func _ready() -> void:
	var vietnamese_font := load(VIETNAMESE_FONT_PATH) as Font
	if vietnamese_font == null:
		push_error("Không tải được phông chữ tiếng Việt.")
		return

	for font_path in FONT_PATHS:
		var font := load(font_path) as Font
		if font == null:
			push_warning("Không tải được phông chữ: " + font_path)
			continue
		var fallbacks: Array[Font] = font.fallbacks.duplicate()
		if not fallbacks.has(vietnamese_font):
			fallbacks.append(vietnamese_font)
			font.fallbacks = fallbacks
