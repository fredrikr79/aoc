package day1

import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"

INPUT: string : #load("input")

main :: proc() {
	occurrences: map[int]int
	for line in strings.split_lines(strings.trim_space(INPUT)) {
		num, ok := strconv.parse_int(strings.trim_space(line))
		if !ok do panic("failed to parse input")
		occurrences[num] += 1
	}

	data, err := slice.map_entries(occurrences)
	if err != nil do panic("failed to get map entries")
	slice.sort_by_cmp(data, proc(x, y: slice.Map_Entry(int, int)) -> slice.Ordering {
		return slice.cmp(x.value, y.value)
	})

	product := 1
	for v in data[len(data) - 3:] do product *= v.key
	fmt.println(product)
}

