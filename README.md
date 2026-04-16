# Get-Hash (File Hash Logger) 🛠️

A lightweight, "no-nonsense" Windows Batch script designed to calculate file hashes and maintain a persistent history log. It’s specifically built to handle Windows file permission quirks by using absolute path referencing.

---

## 🌟 Features
* **Forced Path Precision:** Automatically detects its own directory to ensure logs are never lost in `System32` or temp folders.
* **Multiple Algorithms:** Supports **SHA256**, **SHA1**, and **MD5** via native Windows `CertUtil`.
* **Space-Stripping:** Automatically cleans hashes (removes spaces) for easy copy-pasting into verification tools.
* **Auto-Logging:** Appends every check to `hash_history.txt` with a timestamp for future auditing.
* **Visual Feedback:** Dynamic color changes to indicate success (Green) or critical path errors (Red).

---

## 🚀 How to Use
1.  **Download** the `get-hash.bat` file.
2.  **Place** the script in the same folder as the files you want to check.
3.  **Run** the script (no Admin rights required for local folders).
4.  **Enter** the filename (e.g., `setup.exe`).
5.  **View** the result instantly in the console or the auto-opening `hash_history.txt`.

---

Made by **Najah-PKTR**
