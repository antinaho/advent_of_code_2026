package main

import "base:runtime"
import "core:strings"
import "core:strconv"
import "core:slice"
import "core:os"
import "core:fmt"
import "core:sort"
import "core:math"

main :: proc() {

    file, _ := os.read_entire_file_from_path("03.txt", context.temp_allocator)

    trees: [dynamic][2]int

    lines := strings.split_lines(string(file))

    for line, Y in lines {
        for row, X in line {
            if row == '#' {
                append(&trees, {X, Y})
            }
        }
    }

    squares: int
    rotates: int
    for T0 in trees {
        for T1 in trees {

            dx := T1.x - T0.x
            dy := T1.y - T0.y

            x2, y2 := T1.x + dy, T1.y - dx
            x3, y3 := x2 - dx, y2 - dy
            x4, y4 := x3 - dy, y3 + dx
            
            if T0.x <= T1.x \ 
               && T0.y < T1.y \ 
               && T0 != T1 \
               && {x4, y4} == T0 \
               && slice.contains(trees[:], [2]int{x2, y2}) \
               && slice.contains(trees[:], [2]int{x3, y3}) {
                if T0.x == T1.x {
                    squares += 1
                }
                rotates += 1
            }
        }
    }

    fmt.println(squares)
    fmt.println(rotates)
}