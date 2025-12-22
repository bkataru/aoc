package main

import "core:fmt"
import "core:os"
import "core:strings"
import "vendor:stb/truetype"

read_input :: proc(path: string) -> (input: string, success: bool) {
	data, ok := os.read_entire_file(path)
	if !ok {
		fmt.printf("Failed to read file: %s\n", path)
		return "", false
	}
	defer delete(data)

	return strings.clone(string(data)), true
}

part_1 :: proc() {
	input, ok := read_input("../input")
	if !ok {
		return
	}
	defer delete(input)

	floor := 0

	for c in input {
		switch c {
		case '(':
			floor += 1
		case ')':
			floor -= 1
		}
	}

	fmt.println("final floor =", floor)
}

part_2 :: proc() {
	input, ok := read_input("../input")
	if !ok {
		return
	}
	defer delete(input)

	floor := 0
	found := false
	basement_position: int = ---


	for c, idx in input {
		switch c {
		case '(':
			floor += 1
		case ')':
			floor -= 1
		}
		if floor == -1 {
			basement_position = idx + 1
			found = true
			break
		}
	}

	if found {
		fmt.println("enters basement first at position", basement_position)
	}
}

main :: proc() {
	part_1()
	part_2()
}

