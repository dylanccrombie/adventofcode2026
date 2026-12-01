package advent

import "core:fmt"
import "core:os"
import "core:strings"

get_input_lines :: proc() -> []string {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		panic("ERROR: couldn't read input file")
	}
	lines := strings.split_lines(string(data))
	return lines[:len(lines) - 1]
}

main :: proc() {
	fmt.println(day_1_p1(get_input_lines()))
	fmt.println(day_1_p2(get_input_lines()))
}
