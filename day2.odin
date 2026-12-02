package advent

day_2_p1 :: proc(input: string) -> int {
	head := 0

	for color in input {
		next := rainbow(color)
		head_color := head % 6
		head += next - head_color
		if next - head_color <= 0 {
			head += 6
		}
	}

	return head
}

day_2_p2 :: proc(input: string) -> int {
	frq: [6]int
	for color in input {
		frq[rainbow(color)] += 1
	}

	result := 0
	prev := -1
	for i in 0 ..< 6 {
		// Traverse in order Red Violet Blue Green Yellow Orange.
		// (This is almost reverse order, except we start at Red.)
		head := (i * -1 + 5 + 1) % 6

		if frq[head] == 0 {
			continue
		}

		result += 6 * frq[head]
		if prev != -1 {
			result += head - prev
			if head - prev > 0 {
				result -= 6
			}
		}
		prev = head
	}

	return result
}

@(private = "file")
rainbow :: proc(c: rune) -> int {
	switch c {
	case 'r':
		return 0
	case 'o':
		return 1
	case 'y':
		return 2
	case 'g':
		return 3
	case 'b':
		return 4
	case 'v':
		return 5
	}
	return -1
}
