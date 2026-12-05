package main

import "fmt"

const N = 4

var papan [N][N]string

func tampilkanPapan() {
    fmt.Println("\n=== TIC TAC TOE 4x4 ===")
    for i := 0; i < N; i++ {
        for j := 0; j < N; j++ {
            fmt.Print(papan[i][j], " ")
        }
        fmt.Println()
    }
}

func cekMenang(p string) bool {
    arah := [][2]int{
        {0, 1},
        {1, 0},
        {1, 1},
        {1, -1},
    }

    for i := 0; i < N; i++ {
        for j := 0; j < N; j++ {
            if papan[i][j] != p {
                continue
            }

            for _, a := range arah {
                menang := true

                for k := 0; k < N; k++ {
                    r := i + k*a[0]
                    c := j + k*a[1]

                    if r < 0 || r >= N ||
                        c < 0 || c >= N ||
                        papan[r][c] != p {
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

func main() {
    for i := 0; i < N; i++ {
        for j := 0; j < N; j++ {
            papan[i][j] = "-"
        }
    }

    pemain := "X"
    jumlah := 0

    for jumlah < N*N {
        tampilkanPapan()

        var baris, kolom int

        fmt.Println("Giliran pemain:", pemain)
        fmt.Print("Masukkan baris (1-4): ")
        fmt.Scan(&baris)

        fmt.Print("Masukkan kolom (1-4): ")
        fmt.Scan(&kolom)

        if baris < 1 || baris > N ||
            kolom < 1 || kolom > N {
            fmt.Println("Posisi tidak valid!")
            continue
        }

        if papan[baris-1][kolom-1] != "-" {
            fmt.Println("Kotak sudah terisi!")
            continue
        }

        papan[baris-1][kolom-1] = pemain
        jumlah++

        if cekMenang(pemain) {
            tampilkanPapan()
            fmt.Println("Pemain", pemain, "MENANG!")
            return
        }

        if pemain == "X" {
            pemain = "O"
        } else {
            pemain = "X"
        }
    }

    tampilkanPapan()
    fmt.Println("Permainan SERI!")
}
