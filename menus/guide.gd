extends Window

func _on_line_edit_text_submitted(new_text: String) -> void:
	print(new_text)
	for child in $Control/Guide.get_children():
		if child.name == new_text.capitalize():
			child.show()
		else:
			child.hide()
