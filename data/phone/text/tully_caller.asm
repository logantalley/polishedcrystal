TullyHangUpText:
	text "Well, I'll be"
	line "seeing you."
	done

TullyNoItemText:
	text "Have I found"
	line "anything good?"

	para "Nope, not yet."

	para "It's like fishing,"
	line "you need patience."
	done

TullyForwardText:
	text "Yup, Tully here…"

	para "<PLAYER>? What?"
	line "You're lost?"

	para "Our battle will be"
	line "on "
	text_ram wStringBuffer5
	text "."
	done

TullyHurryText:
	text "I've got something"
	line "good for you."

	para "Hustle over to"
	line ""
	text_ram wStringBuffer5
	text "."
	done
