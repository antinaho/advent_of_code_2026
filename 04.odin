package main

import "base:intrinsics"
import "base:runtime"
import "core:strings"
import "core:strconv"
import "core:slice"
import "core:os"
import "core:fmt"
import "core:sort"
import "core:math"

// roygbv + ? 

Set :: struct($T: typeid) where intrinsics.type_is_comparable(T) {
	data: map[T]struct{},
}

set_init :: proc(s: ^Set($T), capacity := 0, allocator := context.allocator) {
	s.data = make(map[T]struct{}, capacity, allocator)
}

set_add :: proc(s: ^Set($T), value: T) {
	s.data[value] = {}
}

set_try_remove :: proc(s: ^Set($T), value: T) {
	delete_key(&s.data, value)
}

set_len :: proc(s: ^Set($T)) -> int {
	return len(s.data)
}


main :: proc() {

    file, _ := os.read_entire_file_from_path("04.txt", context.temp_allocator)
    bar_codes := strings.split_lines(string(file))


    total: int
    
    ans :: proc(code: string) -> int {
        for d in 1 ..< len(code) + 1 {
            ok := true
            have := make(map[int]Set(u8), capacity = d)
            for I in 0 ..< d {
                have[I] = {}
                set_init(&have[I])
            }

            for i in 0 ..< len(code) {
                set_add(&have[i % d], code[i])
            }

            for _, &value in &have {
                set_try_remove(&value, '?')
                if set_len(&value) > 1 {
                    ok = false
                }
            }

            if ok {
                return d
            }
        }
        return 0
    }

    for code in bar_codes {
        total += ans(code)
    }

    fmt.println(total)

    comb, _ := strings.remove_all(string(file), "\n")
    fmt.println(ans(comb))
}