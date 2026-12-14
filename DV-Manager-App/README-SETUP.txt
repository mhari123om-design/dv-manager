DV MANAGER - Desktop App (Disbursement Voucher Automation)
==========================================================

Made for: Neyla Mae Dagante (Finance Officer / Bookkeeper)
Region: Philippines (professional PH-themed interface)

WHAT THIS IS
- A desktop-style Disbursement Voucher app (works on Windows and Mac).
- Auto-makes DV (DV number, total, amount-in-words).
- Auto-marks DV status (Prepared -> For Approval -> Approved -> Check Issued -> Released/Deposited -> Cleared/Paid).
- Tracks outstanding checks and shows Days Outstanding.
- Saves records locally + optional FREE global cloud database (Supabase).
- Can import/restore previous data (JSON backup or CSV).

HOW TO OPEN (DESKTOP APP STYLE)
1. Put the whole "DV-Manager-App" folder on your Desktop (or any folder).
2. Windows: double-click "Open-DV-Manager-Windows.bat"
   Mac: double-click "Open-DV-Manager-Mac.command" (if needed, allow it to run)
3. It opens like an app window (using Edge/Chrome app mode when available).

DEFAULT LOGIN (first time)
- Username: admin
- Password: admin123
(Please change this in Settings after first login.)

LOGIN / PASSWORD / OTP
- You can change username/password/phone in Settings.
- Forgot password uses phone number + OTP verification flow.
- REAL SMS OTP: set an SMS webhook URL in Settings (your SMS provider webhook). The app will POST {phone, message}.
- If no SMS webhook is set, the app shows a local verification code on-screen (for testing/recovery).

DATABASE (FREE GLOBAL MANAGEABLE) - SUPABASE
- Default: Local (saves on the device/browser).
- Optional cloud (free): Supabase
  1. Create a free project at https://supabase.com
  2. Open SQL Editor and run: app/supabase-setup.sql
  3. In app > Settings / Database, choose "Supabase Cloud"
  4. Paste Project URL and anon key (Supabase Project Settings -> API)
  5. Click "Save DB Settings" then "Test Connection"
  6. Use "Sync Local Data to Cloud" or "Load Data from Cloud"

IMPORT PREVIOUS / EXISTING DATA
- Go to DV Register / Monitoring > "Import/Restore"
- Supports:
  - JSON backup exported by this app (recommended)
  - CSV (columns like DV No, Date, Payee, Purpose, Total Amount, Status, etc.)
- You can also use "Backup Data (JSON)" anytime for safe backup.

NOTES
- Local data is stored in the browser/app storage on that computer.
- Use Backup (JSON) regularly.
- For real multi-user realtime sync across devices, use Supabase cloud mode.
- If you want the DV layout to match your exact company form 1:1, the app can be customized.