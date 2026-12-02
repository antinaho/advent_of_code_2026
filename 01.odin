package main

import "base:runtime"
import "core:strings"
import "core:strconv"
import "core:slice"
import "core:os"
import "core:fmt"

main :: proc() {
    
    file, _ := os.read_entire_file_from_path("01.txt", context.temp_allocator)
    lines := strings.split_lines(string(file))

    items := make(map[int]int)

    for line in lines {
        container_id, e := strconv.parse_int(line)
        if !e do continue

        if container_id not_in items {
            items[container_id] = 1
        } else {
            items[container_id] += 1
        }
    }

    entries, _ := slice.map_entries(items)
    slice.sort_by_key(entries, proc(e: slice.Map_Entry(int, int)) -> int {
        return e.value
    })
    slice.reverse(entries)

    total := entries[0].key
    for i in entries[1:3] {
        total *= i.key
    }

    fmt.println(total)

    slice.reverse(entries)
    total = entries[0].key
    for i in entries[1:3] {
        total *= i.key
    }

    fmt.println(total)
}