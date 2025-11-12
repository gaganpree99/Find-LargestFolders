# 🧹 Find-LargestFolders.ps1

A simple PowerShell script to **identify the most space-consuming folders** on your Windows system.  
It recursively scans a directory (default: `C:\`), measures folder sizes, and displays the largest ones in a clear, human-readable table.

---

## 🚀 Features
- 🪶 **Lightweight** and dependency-free (built-in PowerShell only)
- 📁 **Optional target directory** argument
- 🔍 **Configurable recursion depth** and number of results
- 📊 **Readable size output** (KB, MB, GB, TB)
- ⚙️ **Handles permission errors gracefully**
- 🧾 **Includes the base directory** automatically

---

## 🧰 Requirements
- **Windows PowerShell 5.1** or **PowerShell 7+**
- Run with **sufficient permissions** to access all directories you want to scan

---

## 💻 Usage

### 1️⃣ Basic Scan
```powershell
.\Find-LargestFolders.ps1
```
Scans `C:\` (depth = 1) and shows the top 20 largest folders.

---

### 2️⃣ Scan a Specific Directory
```powershell
.\Find-LargestFolders.ps1 "D:\Downloads"
```
Scans `D:\Downloads` (depth = 1, top 20).

---

### 3️⃣ Customize Depth and Results
```powershell
.\Find-LargestFolders.ps1 "C:\Users" 2 15
```
Scans `C:\Users` up to depth 2 and shows the 15 largest folders.

---

### 📊 Example Output
```
Size        Folder
----        ------
45.21 GB    C:\Program Files
18.73 GB    C:\Users
12.04 GB    C:\Windows\Installer
6.42 GB     C:\Windows\SoftwareDistribution
...
✅ Done. Displaying top 20 largest folders under C:\
```

---

## ⚙️ Parameters

| Parameter | Type | Default | Description |
|------------|------|----------|--------------|
| `Path` | `string` | `C:\` | Directory to scan |
| `Depth` | `int` | `1` | Recursion depth (how deep to look) |
| `Top` | `int` | `20` | Number of largest folders to display |

---

## 🧠 Notes
- The script **includes the root directory** in its calculations.  
- Higher depths can take longer — start with depth `1` or `2` for faster results.  
- Export results to CSV:
  ```powershell
  .\Find-LargestFolders.ps1 "C:\" 2 50 | Export-Csv folders.csv -NoTypeInformation
  ```
- For full drive scans, **run as Administrator**.

---

## 🧩 Example Use Cases
- Quickly find what's filling up your C: drive before cleanup  
- Identify large folders in `Downloads`, `Users`, or `ProgramData`  
- Audit server or VM storage usage  

---