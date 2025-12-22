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

	return string(data), true
}

main :: proc() {
	input, ok := read_input("../input")
	if !ok {
		return
	}
	defer delete(input)

	content := string(data)
	fmt.println(content)
}

