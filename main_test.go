package main

import "testing"

func TestGreeting(t *testing.T) {
	got := greeting("Netology")
	want := "Hello, Netology!"
	if got != want {
		t.Fatalf("greeting() = %q, want %q", got, want)
	}
}
