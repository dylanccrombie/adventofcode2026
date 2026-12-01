package advent

import "core:slice"
import "core:slice/heap"
import sv "core:strconv"


day_1_p1 :: proc(input_lines: []string) -> int {
	frq: map[int]int

	for line in input_lines {
		num, ok := sv.parse_int(line)
		assert(ok, "ERROR: failed to parse int")
		frq[num] += 1
	}

	items, _ := slice.map_entries(frq)
	heap.make(items, lt)

	a := items[0]
	heap.pop(items, lt)
	items = items[:len(items) - 1]
	b := items[0]
	heap.pop(items, lt)
	items = items[:len(items) - 1]
	c := items[0]
	heap.pop(items, lt)
	items = items[:len(items) - 1]

	return a.key * b.key * c.key
}

day_1_p2 :: proc(input_lines: []string) -> int {
	frq: map[int]int

	for line in input_lines {
		num, ok := sv.parse_int(line)
		assert(ok, "ERROR: failed to parse int")
		frq[num] += 1
	}

	items, _ := slice.map_entries(frq)
	heap.make(items, lt_rev)

	a := items[0]
	heap.pop(items, lt_rev)
	items = items[:len(items) - 1]
	b := items[0]
	heap.pop(items, lt_rev)
	items = items[:len(items) - 1]
	c := items[0]
	heap.pop(items, lt_rev)
	items = items[:len(items) - 1]

	return a.key * b.key * c.key
}

lt :: proc(a: slice.Map_Entry(int, int), b: slice.Map_Entry(int, int)) -> bool {
	return a.value <= b.value
}

lt_rev :: proc(a: slice.Map_Entry(int, int), b: slice.Map_Entry(int, int)) -> bool {
	return a.value >= b.value
}
