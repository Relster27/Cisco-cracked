# Tugas RE

## Tools
- Ghidra

## AI Chat
- https://claude.ai/share/5c62a9f0-dc84-4a7b-b517-4c0eae050468


## TL;DR
- Program ngelakuin cek 'login' kalau PC/Laptop terhubung ke internet.
- Karena ada dialog box yang ngeprompt something like '`Login Failed. Cisco Packet Tracer is shutting down.`', maka search strings `is shutting down` di memory di decompiler (in this case Ghidra).
- Patch instruction pada line `cVar4 = FUN_141f3b518(pQVar54);` atau cari saja address `1422271b9`
- Kira-kira sebelum dipatch instruction asm-nya seperti -> `TEST AL, AL`
- Patch jadi `MOV AL, 1`. Tujuannya biar if branch checknya tidak dieksekusi
- Export patched binary dan rerun Cisco

> Binary yang sudah dipatch ada di `bin/PacketTracer-cracked.exe` \
> Make sure library (dll) yang dipakai berada satu direktori dengan binarynya biar tidak error dependency.
