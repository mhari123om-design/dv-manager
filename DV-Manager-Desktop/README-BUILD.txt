DV MANAGER - Desktop (Installable/Packaged App)
===============================================

This folder contains the desktop app project (Electron).

RUN (dev)
- npm install
- npm start

BUILD (packaged apps)
- Windows: npm run build:win
- Mac: npm run build:mac
- Both: npm run build:all

Output goes to the "dist" folder.
- Windows build: DV Manager-win32-x64 (contains DV Manager.exe)
- Mac build: DV Manager-darwin-x64 (Mac app bundle; best built on Mac for full compatibility)

Notes:
- The app uses the same DV Manager HTML app (app/index.html).
- Default login: admin / admin123
- Cloud DB (optional): Supabase (free) - configure in Settings.