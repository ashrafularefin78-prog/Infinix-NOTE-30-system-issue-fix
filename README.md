These ADB optimization scripts are specifically designed for the **Infinix Note 30 (Android 14 / MediaTek Helio G99)** to enhance performance, battery life, or provide a balanced daily experience.

---

### **1. Balanced Mode (`Balanced_Infinix_Note30.bat`)**
[cite_start]This script is intended for general daily use, providing a stable experience without sacrificing smoothness or battery life[cite: 1].

* [cite_start]**Best For:** Social media, YouTube, light gaming, browsing, and general tasks[cite: 1].
* **Key Optimizations:**
    * [cite_start]**CPU/GPU Governor:** Sets the governor to `ondemand`, allowing it to scale with the current load[cite: 2, 6].
    * [cite_start]**Adaptive Display:** Configures a smart adaptive 60-120Hz refresh rate to save battery when idle but stay smooth during use[cite: 2, 9].
    * [cite_start]**Power Management:** Disables only truly unnecessary services while keeping all important features working normally[cite: 2].
    * [cite_start]**Rendering:** Uses the `skiaglthreaded` renderer for stable GPU performance[cite: 13].
    * [cite_start]**Connectivity:** Optimizes for a stable network during streaming and browsing[cite: 2].

### **2. Extreme Gaming Mode (`GamingMode_Infinix_Note30.bat`)**
[cite_start]Designed to squeeze maximum performance out of the MediaTek Helio G99 for demanding 3D titles[cite: 125].

* [cite_start]**Best For:** *Free Fire*, *PUBG Mobile*, *Call of Duty*, *Genshin Impact*, and other heavy games[cite: 125].
* **Key Optimizations:**
    * [cite_start]**Performance Lock:** Forces CPU and GPU to the `performance` governor and locks them at maximum speeds[cite: 126, 130].
    * [cite_start]**Display Lock:** Forces a constant 120Hz refresh rate, disabling all adaptive/idle reductions[cite: 126, 134, 136].
    * [cite_start]**Input Latency:** Implements tweaks to reduce touch input latency for faster reaction times[cite: 126, 138].
    * [cite_start]**GPU Pipeline:** Maximizes the rendering pipeline using the `skiavkthreaded` (Vulkan) renderer[cite: 126, 138].
    * [cite_start]**Background Management:** Kills background services and logging to prioritize RAM for the foreground game[cite: 126].
* [cite_start]**Note:** This mode will cause the phone to get warm and drain battery faster[cite: 127].

### **3. Battery Saver Mode (`BatterySaver_Infinix_Note30.bat`)**
[cite_start]Focuses on aggressive power management to extend battery life as much as possible while keeping the phone usable[cite: 74, 75].

* **Best For:** Long trips, overnight use, or when you are away from a charger for extended periods.
* **Key Optimizations:**
    * [cite_start]**Power Mode:** Enables aggressive battery management and reduces background activity[cite: 75, 77].
    * [cite_start]**CPU Limitation:** Sets the CPU to `powersave` mode and caps performance[cite: 78].
    * [cite_start]**Aggressive Doze:** Enables "Smart Doze" and "Quick Doze" to put the phone into a deep sleep faster when the screen is off[cite: 75, 82].
    * [cite_start]**Refresh Rate:** Allows the screen to drop as low as 1Hz when idle to minimize power draw[cite: 75, 79].
    * [cite_start]**Radio Tuning:** Reduces network and location polling and disables unused scan services[cite: 75].

### **4. Full Reset / Fix Script (`Reset_Infinix_Note30.bat`)**
[cite_start]A safety script designed to revert all changes made by the other optimization scripts and restore the phone to its factory-default ADB state[cite: 212].

* [cite_start]**Purpose:** Use this if you encounter bugs, want to return to stock settings, or before performing a system update[cite: 212].
* **Key Actions:**
    * [cite_start]**Settings Cleanup:** Deletes custom "global" settings keys and reverts performance profiles to stock[cite: 214, 215].
    * [cite_start]**GPU Reset:** Restores default rendering (skiagl) and disables forced Vulkan layers[cite: 217, 218].
    * [cite_start]**Display Reset:** Removes all forced FPS overrides and restores standard adaptive refresh rate behavior[cite: 222, 223].
    * [cite_start]**App Re-compilation:** Runs a bonus cleanup that re-compiles apps with a safe "speed-profile" filter for optimal stability[cite: 253].

---

### **Prerequisites for All Scripts**
[cite_start]To use any of these scripts, ensure the following[cite: 3, 76, 129, 213]:
1.  **ADB Installed:** ADB must be installed on your computer and added to your system PATH.
2.  **USB Debugging:** Must be enabled in **Settings > Developer Options** on your Infinix Note 30.
3.  **Authorization:** Your phone must be connected via USB and authorized for ADB access.
