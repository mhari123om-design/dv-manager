# DV Manager (Disbursement Voucher Automation)

Simple desktop-style DV Manager for Finance Officers / Bookkeepers (Philippines).

## Features
- Auto-make Disbursement Vouchers (DV number, total, amount in words)
- Auto-mark status (Prepared → Approved → Check Issued → Released/Deposited → Cleared/Paid)
- Outstanding checks monitoring + register + CSV export
- Login page (default: `admin` / `admin123`)
- Local storage + optional free cloud DB (Supabase)
- Import/restore previous data (JSON/CSV)

## Download (Windows Desktop App)
Download the Windows zip from **GitHub Releases**:
- `DV-Manager-Windows.zip` → extract → run `DV Manager.exe`

## Mac / No-install version
Use `DV-Manager-App/`:
- Windows: `Open-DV-Manager-Windows.bat`
- Mac: `Open-DV-Manager-Mac.command`
- Or open `app/index.html`

## Build desktop app from source
See `DV-Manager-Desktop/README-BUILD.txt`.

## Cloud DB (optional, free)
Use Supabase and run `DV-Manager-App/app/supabase-setup.sql`.
