package main

import "testing"

func TestMultiply(t *testing.T) {
	tests := []struct {
		name     string
		a        int64
		b        int64
		expected int64
	}{
		{"positive numbers", 4, 6, 24},
		{"zero multiplication", 0, 5, 0},
		{"negative and positive", -2, 3, -6},
		{"negative numbers", -2, -3, 6},
		{"one multiplication", 7, 1, 7},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			result := multiply(tt.a, tt.b)
			if result != tt.expected {
				t.Errorf("multiply(%d, %d) = %d; want %d", tt.a, tt.b, result, tt.expected)
			}
		})
	}
}