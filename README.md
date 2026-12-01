Mijin's Private Office — an interactive personal dashboard in a single HTML file (HTML/CSS/JS, no build step).

Five tabs: 🗺️ 오피스 맵 (office map), 💬 회의실 (meeting room agenda), 📋 작업실 (today's tasks),
📊 비서현황 (assistant status + D-Day counter), 📝 메모 (quick memo and quotes).

The isometric office image carries white pill labels; tapping one opens that part of the dashboard.
Lists, memos, the D-Day date and the "움직임" (floating labels) setting are saved in your browser
(localStorage, wrapped in try/catch so private browsing still works).

## 🔐 Lock and encrypted data

The page opens on a 4-digit lock screen. Nothing personal sits in this repository as plain text:

- `data.enc` holds today's schedule, the sheet notices and the Google Sheet 작업함 in one
  AES-GCM ciphertext (key derived from the 4-digit PIN with PBKDF2-SHA256, 210,000 iterations).
  It is a base64 JSON blob `{salt, iv, ciphertext}`; the PIN is not in this repository.
- `index.html` decrypts it in the browser with the Web Crypto API after the PIN is entered.
  The header's `🔒 잠그기` button re-locks the page and clears what was rendered.
- `이 기기에서 기억하기` (checked by default) keeps the PIN in this browser's localStorage so the
  home-screen app opens without retyping. Uncheck it on a shared device.

Refresh the data with `work/update_office_data.py` (kept outside this folder) and commit the new
`data.enc`.
