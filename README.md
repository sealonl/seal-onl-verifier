# SEAL.ONL — Offline SHA-512 File Seal Verifier

Lightweight, zero-dependency command-line utilities to independently counter-verify **quantum-resistant SHA-512 file seals** generated locally in your browser via [SEAL.ONL](https://seal.onl).

## Why Client-Side SHA-512?
- **100% Client-Side & Zero Uploads:** Files are hashed locally inside browser RAM using the native W3C Web Crypto API (`crypto.subtle.digest`). Nothing is ever transmitted over the network or stored in a database.
- **Quantum-Resistant Primitive:** Uses standard 128-character hexadecimal **SHA-512** digests (256-bit classical collision resistance, 256-bit quantum pre-image resistance) with zero server-held private keys.
- **No Vendor Lock-In:** Any seal generated on [SEAL.ONL](https://seal.onl) or tested in the [Live SHA-512 Simulator](https://seal.onl/sha512-simulator.php) can be independently verified offline decades later using standard OS utilities.

---

## Quick Offline Verification (No Scripts Needed)

### Linux (`sha512sum`)
```bash
echo "YOUR_128_CHAR_SHA512_SEAL  your-file.zip" | sha512sum -c -
```

### macOS (`shasum`)
```bash
echo "YOUR_128_CHAR_SHA512_SEAL  your-file.zip" | shasum -a 512 -c -
```

### Windows PowerShell (`Get-FileHash`)
```powershell
(Get-FileHash .\your-file.zip -Algorithm SHA512).Hash -eq "YOUR_128_CHAR_SHA512_SEAL"
```

---

## Using the Included Verification Scripts

### 1. Linux & macOS (`verify-seal.sh`)
```bash
chmod +x verify-seal.sh
./verify-seal.sh your-file.zip YOUR_128_CHAR_SHA512_SEAL
```

### 2. Windows (`verify-seal.ps1`)
```powershell
.\verify-seal.ps1 -FilePath .\your-file.zip -ExpectedSeal "YOUR_128_CHAR_SHA512_SEAL"
```

---

## Documentation & Guides
- **Generate or Verify a File Seal Online (Local RAM):** [SEAL.ONL](https://seal.onl/)
- **Live Text Hashing & Avalanche Effect Simulator:** [SHA-512 Simulator](https://seal.onl/sha512-simulator.php)
- **Step-by-Step CLI Guide (OpenSSL, certutil, shasum):** [Offline Verification Guide](https://seal.onl/guide-offline-verification.php)
- **How to Protect Files & ZIP Archives Without Uploading:** [File Proof Guide](https://seal.onl/guide-proof-of-existence.php)

## License
MIT License — free to audit, fork, and use in air-gapped or enterprise verification workflows.
