# TGH Social — społeczność znajomych

To jest prawdziwa aplikacja webowa oparta o Next.js i Supabase. Po podłączeniu własnego projektu Supabase konta, posty i polubienia są współdzielone przez użytkowników. Nowe posty odświeżają się na żywo.

## Co działa
- Rejestracja i logowanie e-mailem/hasłem.
- Nick użytkownika.
- Wspólny feed postów.
- Publikowanie postów.
- Polubienia (jedno polubienie na konto i post).
- Odświeżanie feedu przez Supabase Realtime.
- Polityki dostępu RLS w bazie.

## Czego jeszcze nie ma
Prywatnych wiadomości, zdjęć, stories, komentarzy, zaproszeń/znajomych i moderacji. To można dodać w następnej wersji. Na start nie publikuj prywatnych danych i zapraszaj tylko osoby, którym ufasz.

## Uruchomienie lokalne
Wymagany Node.js 20 lub nowszy.

1. Utwórz projekt w https://supabase.com/.
2. W Supabase otwórz SQL Editor i uruchom cały plik `supabase.sql`.
3. W ustawieniach projektu znajdź Project URL oraz anon/public key.
4. Skopiuj `.env.example` do `.env.local` i wstaw wartości:
   ```
   NEXT_PUBLIC_SUPABASE_URL=https://....
   NEXT_PUBLIC_SUPABASE_ANON_KEY=....
   ```
   Klucz `service_role` nigdy nie może trafić do aplikacji ani do repozytorium.
5. W terminalu, w folderze projektu:
   ```
   npm install
   npm run dev
   ```
6. Otwórz http://localhost:3000.

## Publikacja online
Wgraj folder projektu do prywatnego repozytorium GitHub, następnie zaimportuj repozytorium w https://vercel.com/. W ustawieniach projektu Vercel dodaj te same dwie zmienne środowiskowe, a potem wybierz Deploy. W Supabase Authentication ustaw dozwolone adresy witryny (Site URL i Redirect URLs) na domenę wdrożonej aplikacji.

## Ważne
Nie udostępniaj nikomu haseł ani klucza `service_role`. Ustaw potwierdzanie e-maili i rozsądne limity rejestracji. Przed zaproszeniem znajomych przetestuj aplikację na kontach testowych.