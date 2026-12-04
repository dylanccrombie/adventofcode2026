package advent

import "core:strings"
import "core:unicode/utf8"

day_4_p1 :: proc(input: []string) -> int {
	works :: proc(line: string, size: int) -> bool {
		// need to clone so that modifying doesn't ruin the underlying string
		sub := utf8.string_to_runes(line)[:size]

		for char, idx in line {
			mod := idx % size

			if char == '?' {
				continue
			}
			if char == sub[mod] {
				continue
			}
			if sub[mod] == '?' {
				sub[mod] = char
				continue
			}

			return false
		}
		return true
	}

	result := 0
	for line in input {
		for i in 1 ..= len(line) {
			if works(line, i) {
				result += i
				break
			}
		}
	}
	return result
}

day_4_p2 :: proc(input: []string) -> int {
	return day_4_p1([]string{strings.concatenate(input)})
}
