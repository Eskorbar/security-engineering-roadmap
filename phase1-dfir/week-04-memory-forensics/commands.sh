#!/bin/bash
# ========================================================================
# DAY 20 - Wireshark Foundations + tcpdump
# Date: November 02, 2026
# ========================================================================
###   **Environment Setup**

* **Tool Installation:** You cloned the official repository
git clone https://github.com/volatilityfoundation/volatility3.git
# installed its dependencies via
pip install -r requirements.txt
# and verified CLI functionality with
python3 vol.py -h
* **Evidence Handling:** You loaded the Windows 7 x64 memory dump **MemoryDump\_Lab1.raw**, storing the raw dump file outside your Git repository path to prevent pushing large evidence files to GitHub.

---

### **2\. Command Execution & Output Parsing**

You ran two primary Volatility 3 plugins to parse process structures directly from RAM:

# * **Flat Process Extraction:** Executed
python3 vol.py -f /path/to/MemoryDump_Lab1.raw windows.pslist &gt; pslist.txt
# to walk the kernel's active process list (`ActiveProcessLinks`) and record basic process metadata and timestamps.
# / * **Hierarchical Tree Mapping:** Executed
python3 vol.py -f /path/to/MemoryDump_Lab1.raw windows.pstree &gt; pstree.txt
# to map Parent Process IDs (PPIDs) into visual parent-child trees.

---

### **3\. Baseline Verification &amp; Anomaly Triage**

* **Core OS Baseline Check:** You analyzed the 48 total processes in the image, verifying that all **12** **svchost.exe** **instances** were spawned by `services.exe` (PPID 484) and that a single `lsass.exe` (PID 492) was running.
* **Suspicious Process Lineage Isolation:** You flagged four key processes based on unusual launch timing and user session context:
  * **cmd.exe** **(PID 1984 | PPID 604):** Interactive shell opened in Session 1 (`explorer.exe`) at 14:34:54 UTC.
  * **mspaint.exe** **(PID 2424 | PPID 604):** GUI image editor launched in Session 1 just 20 seconds after `cmd.exe`.
  * **WinRAR.exe** **(PID 1512 | PPID 2504):** Archive utility running in Session 2 opening `"C:\Users\Alissa Simpson\Documents\Important.rar"`.
  * **DumpIt.exe** **(PID 796 | PPID 604):** Physical RAM acquisition binary run from user `SmartNet`'s Downloads directory at 14:37:54 UTC, marking the end of the evidence window.