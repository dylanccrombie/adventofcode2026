package advent

import "core:slice"
import "core:sort"
import sv "core:strconv"


day_1_p1 :: proc(input_lines: []string) -> int {
	frq: map[int]int

	for line in input_lines {
		num, ok := sv.parse_int(line)
		assert(ok, "ERROR: failed to parse int")
		frq[num] += 1
	}

	items, _ := slice.map_entries(frq)
	sort.quick_sort_proc(
		items,
		proc(a: slice.Map_Entry(int, int), b: slice.Map_Entry(int, int)) -> int {
			return sort.compare_ints(b.value, a.value)
		},
	)
	return items[0].key * items[1].key * items[2].key
}

day_1_p2 :: proc(input_lines: []string) -> int {
	frq: map[int]int

	for line in input_lines {
		num, ok := sv.parse_int(line)
		assert(ok, "ERROR: failed to parse int")
		frq[num] += 1
	}

	items, _ := slice.map_entries(frq)
	sort.quick_sort_proc(
		items,
		proc(a: slice.Map_Entry(int, int), b: slice.Map_Entry(int, int)) -> int {
			return sort.compare_ints(a.value, b.value)
		},
	)
	return items[0].key * items[1].key * items[2].key
}
