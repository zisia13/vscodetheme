package main

import (
	"fmt"
)

type Number int

type Person struct {
	Name string
	Age  Number
}

func (p Person) Greet() string {
	return fmt.Sprintf("Hello, %s!", p.Name)
}

func add(a, b Number) Number {
	return a + b
}

func main() {
	p := Person{Name: "World", Age: 42}
	fmt.Println(p.Greet())
	fmt.Println(add(1, 2))
}
