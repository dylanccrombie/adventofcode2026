package advent

import "core:fmt"
import "core:os"
import "core:strings"
import "core:time"

main :: proc() {
	input := get_input_lines()
	fmt.println(day_4_p1(input))
	fmt.println(day_4_p2(input))
}

get_input_lines :: proc() -> []string {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		panic("ERROR: couldn't read input file")
	}
	lines := strings.split_lines(string(data))
	return lines[:len(lines) - 1]
}
