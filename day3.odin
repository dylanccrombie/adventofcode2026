package advent

import "core:fmt"

day_3_p1 :: proc(input: []string) -> int {
	Corner_Vectors :: [4][2]int{{0, 0}, {0, 1}, {1, 0}, {1, 1}}

	check_square :: proc(input: []string, i, j, size: int) -> bool {
		m, n := len(input), len(input[0])

		for vec in Corner_Vectors {
			ii := i + size * vec.x
			jj := j + size * vec.y

			if !(0 <= ii && ii < m) || !(0 <= jj && jj < n) {
				return false
			}
			if input[ii][jj] != '#' {
				return false
			}
		}

		return true
	}

	max_size := min(len(input), len(input[0]))
	result := 0

	for row, i in input {
		for cell, j in row {
			for size in 1 ..< max_size {
				result += 1 if check_square(input, i, j, size) else 0
			}
		}
	}

	return result
}

day_3_p2 :: proc(input: []string) -> int {
	trees: [dynamic][2]int
	m, n := len(input), len(input[0])

	for i in 0 ..< m {
		for j in 0 ..< n {
			if input[i][j] == '#' {
				append(&trees, {i, j})
			}
		}
	}

	// Strategy: Take a pair of points and extend it to a square.
	check_square :: proc(input: []string, p1, p2: [2]int) -> bool {
		m, n := len(input), len(input[0])
		dy := p2.y - p1.y
		dx := p2.x - p1.x

		p3 := p1 + [2]int{-dy, dx}
		p4 := p2 + [2]int{-dy, dx}

		if !(0 <= p3.x && p3.x < m) || !(0 <= p3.y && p3.y < n) {
			return false
		}

		if !(0 <= p4.x && p4.x < m) || !(0 <= p4.y && p4.y < n) {
			return false
		}

		return(
			input[p1.x][p1.y] == '#' &&
			input[p2.x][p2.y] == '#' &&
			input[p3.x][p3.y] == '#' &&
			input[p4.x][p4.y] == '#' \
		)
	}

	result := 0

	for i in 0 ..< len(trees) {
		for j in i + 1 ..< len(trees) {
			result += 1 if check_square(input, trees[i], trees[j]) else 0
		}
	}
	// Divide by 2 to avoid overcounting.
	return result / 2
}
