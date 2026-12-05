// Command probe reports how Go's os package classifies each path given as an
// argument. Use it to confirm the root cause: on Windows with Go 1.23 or later
// (the default winsymlink=1), a directory junction reports ModeIrregular rather
// than ModeSymlink, which is the bit Hugo checks.
package main

import (
	"fmt"
	"os"
	"path/filepath"
)

func main() {
	if len(os.Args) < 2 {
		fmt.Println("usage: probe PATH [PATH...]")
		os.Exit(2)
	}
	for _, p := range os.Args[1:] {
		fi, err := os.Lstat(p)
		if err != nil {
			fmt.Printf("%s\n  lstat error: %v\n", p, err)
			continue
		}
		m := fi.Mode()
		ev, everr := filepath.EvalSymlinks(p)
		fmt.Printf("%s\n", p)
		fmt.Printf("  mode=%v\n", m)
		fmt.Printf("  ModeSymlink=%v  ModeIrregular=%v  IsDir=%v\n",
			m&os.ModeSymlink != 0, m&os.ModeIrregular != 0, m.IsDir())
		fmt.Printf("  EvalSymlinks=%q  err=%v\n", ev, everr)
	}
}
