package main

import "base:runtime"
import "core:strings"
import "core:strconv"
import "core:slice"
import "core:os"
import "core:fmt"
import "core:sort"

// roygbv

main :: proc() {
    file, _ := os.read_entire_file_from_path("02.txt", context.temp_allocator)

    path := [6]u8 {
        'r',
        'o',
        'y',
        'g',
        'b',
        'v',
    }

    path_cursor: int
    distance: int
    
    for char in file {
        
        if path[path_cursor % len(path)] == char {
            distance += 6
            continue
        }

        for path[path_cursor % len(path)] != char {
            distance += 1
            path_cursor += 1
        }
    }

    fmt.println(distance)

    counts := make(map[u8]int)
    
    for char in file {
        if char not_in counts {
            counts[char] = 1
        } else {
            counts[char] += 1
        }
    }

    distance = 0
    cursor := 0

    for {
        best_index := -1
        best_distance := 0

        for i := 0; i < len(path); i += 1 {
            count, ok := counts[path[i]]
            if !ok || count == 0 do continue

            d := (i - cursor + 6) % 6
            if d == 0 do d = 6

            if d > best_distance {
                best_distance = d
                best_index = i
            }
        }

        if best_index == -1 do break

        distance += best_distance
        counts[path[best_index]] -= 1
        cursor = best_index
    }

    fmt.println(distance)
}