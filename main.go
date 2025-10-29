package main

import (
	"fmt"
)

func main() {
	result := add(3, 5)
	fmt.Printf("3 + 5 = %d\n", result)
	
	multiplyResult := multiply(4, 6)
	fmt.Printf("4 * 6 = %d\n", multiplyResult)
}

func add(a int64, b int64) int64 {
	return a + b
}

func multiply(a int64, b int64) int64 {
	return a * b
}
