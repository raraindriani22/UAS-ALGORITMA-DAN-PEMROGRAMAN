package main

import "fmt"

const ukuran = 4

func tampilkanPapan(papan [ukuran][ukuran]string) {
	fmt.Println("\n===== TIC TAC TOE 4x4 =====")

	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				fmt.Print(" - ")
			} else {
				fmt.Printf(" %s ", papan[i][j])
			}
		}
		fmt.Println()
	}
	fmt.Println()
}

func cekMenang(papan [ukuran][ukuran]string, simbol string) bool {
	arah := [][2]int{
		{0, 1},
		{1, 0},
		{1, 1},
		{1, -1},
	}

	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {

			if papan[i][j] != simbol {
				continue
			}

			for _, a := range arah {
				menang := true

				for k := 0; k < 4; k++ {
					baris := i + k*a[0]
					kolom := j + k*a[1]

					if baris < 0 || baris >= ukuran ||
						kolom < 0 || kolom >= ukuran ||
						papan[baris][kolom] != simbol {
						menang = false
						break
					}
				}

				if menang {
					return true
				}
			}
		}
	}

	return false
}

func papanPenuh(papan [ukuran][ukuran]string) bool {
	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				return false
			}
		}
	}
	return true
}

func main() {
	var papan [ukuran][ukuran]string
	pemain := "X"

	fmt.Println("================================")
	fmt.Println("     GAME TIC TAC TOE 4x4")
	fmt.Println("================================")
	fmt.Println("Pemain 1 : X")
	fmt.Println("Pemain 2 : O")
	fmt.Println("Susun 4 simbol untuk menang!")

	for {
		tampilkanPapan(papan)

		var baris, kolom int

		fmt.Printf("Giliran Player %s\n", pemain)
		fmt.Print("Masukkan baris (1-4): ")

		_, err := fmt.Scan(&baris)
		if err != nil {
			fmt.Println("Input harus berupa angka!")
			return
		}

		fmt.Print("Masukkan kolom (1-4): ")

		_, err = fmt.Scan(&kolom)
		if err != nil {
			fmt.Println("Input harus berupa angka!")
			return
		}

		if baris < 1 || baris > 4 ||
			kolom < 1 || kolom > 4 {
			fmt.Println("Posisi tidak valid! Coba lagi.")
			continue
		}

		if papan[baris-1][kolom-1] != "" {
			fmt.Println("Kotak sudah terisi! Pilih yang lain.")
			continue
		}

		papan[baris-1][kolom-1] = pemain

		if cekMenang(papan, pemain) {
			tampilkanPapan(papan)
			fmt.Printf("SELAMAT! PLAYER %s MENANG!\n", pemain)
			break
		}

		if papanPenuh(papan) {
			tampilkanPapan(papan)
			fmt.Println("PERMAINAN SERI!")
			break
		}

		if pemain == "X" {
			pemain = "O"
		} else {
			pemain = "X"
		}
	}
}
