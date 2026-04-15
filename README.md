# Payment Transfer App

## Pregled

Payment Transfer App je jednostavna iOS aplikacija razvijena u SwiftUI-u koja omogućava prenos sredstava između računa unutar iste bankarske platforme.

Aplikacija omogućava:
- izbor računa pošiljaoca i primaoca
- unos iznosa
- validaciju transfera
- evidenciju uspešnih transakcija
- pregled stanja svih računa

---

## Arhitektura

Projekat je organizovan po slojevima:

- **App** – sastavljanje zavisnosti i entry point aplikacije
- **Domain** – modeli, protokoli, greške i poslovna logika
- **Data** – in-memory repozitorijumi
- **Presentation** – SwiftUI ekrani, formatteri i ViewModel

Korišćen je **MVVM** pristup kako bi UI bio odvojen od poslovne logike.

---

## Tehničke odluke

### Decimal za finansijske vrednosti
Za rad sa novcem korišćen je `Decimal` kako bi se izbegli problemi preciznosti karakteristični za `Double`.

### Actor za thread safety
Repozitorijumi su implementirani kao `actor`, čime je obezbeđen bezbedan pristup deljenom mutable stanju u konkurentnom okruženju.

### Validacija na više nivoa
Validacija se sprovodi:
- u UI sloju, kroz kontrolu forme i filtriranje inputa
- u servis sloju, kao finalna poslovna validacija

### LocalizedError
Greške su modelovane preko `LocalizedError` kako bi se interne poslovne greške prikazale kroz korisniku razumljive poruke.

---

## Funkcionalnosti

- prenos sredstava između računa
- provera da iznos bude veći od nule
- provera da pošiljalac i primalac nisu isti račun
- provera postojanja računa
- provera dovoljnog stanja
- evidentiranje uspešne transakcije
- prikaz svih računa i istorije transakcija
- formatiranje iznosa u RSD

---

## Testovi

Implementirani su unit testovi za servis sloj koji pokrivaju:

- uspešan transfer
- nevalidan iznos
- isti račun kao pošiljalac i primalac
- nepostojeći pošiljalac
- nepostojeći primalac
- nedovoljno sredstava
- evidenciju uspešne transakcije

Pokretanje testova:
```bash
Cmd + U
