package main

import "fmt"

var Version = "not-set"

func main() {
	fmt.Println("Hello I have bananas:", Version)
	fmt.Println("This line is added AFTER the git tag!")
}
