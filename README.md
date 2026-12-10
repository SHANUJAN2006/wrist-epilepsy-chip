# 🩺 Ultra-Low-Power Wrist Epilepsy Early Warning ASIC (`tt_um_wrist_epilepsy_monitor`)

[![GDS](https://github.com)](https://github.com)
[![Docs](https://github.com)](https://github.com)
[![Test](https://github.com)](https://github.com)

 🌐 Live 3D Silicon Layout Viewer:
https://shanujan2006.github.io/wrist-epilepsy-chip/

🌐 Live Cloud Deployment: (AWS Amplify)
https://wrist-epilepsy-chip.amplify.app/  

🌐 doi number: https://doi.org/10.5281/zenodo.24820128

🌐 youtube link: https://youtu.be/q_LBcdZAuvI
---

## 💡 Overview & Real-World Impact
Epileptic seizures often strike without warning, putting patients at severe risk of injury. This project presents a custom, **ultra-low-power, event-driven Application-Specific Integrated Circuit (ASIC)** designed to be worn comfortably on the underside of the wrist. 

By continuously monitoring micro-vibrations in wrist nerves and muscles (EMG signals), this silicon chip detects abnormal pre-seizure tremors **minutes before a full seizure occurs**, providing life-saving early alerts to patients, caregivers, and doctors via **Cloud integration**.


QNX 8.0 Real-Time OS Integration

This project integrates QNX SDP 8.0 (Neutrino RTOS) to monitor and evaluate real-time hardware pin states from the custom Sky130A Tiny Tapeout ASIC (wrist-epilepsy-chip).

---

## ⚡ Key Technical Features
* **Ultra-Low-Power Sleep/Wake-Up Architecture:** The chip remains in a near-zero dynamic power **Deep Sleep Mode** during normal resting states (`ui_in <= 90`) and wakes up instantaneously only when abnormal nerve vibrations occur, extending wearable battery life to weeks or months.
* **Smart False-Alarm Filtering:** Normal daily hand movements (typing, walking, lifting) are filtered out. The early warning alarm (`uo_out`) triggers only after **5 consecutive abnormal nerve tremor cycles** (`ui_in > 185`).
* **Zero Floating Pin Leakage:** All unused I/O pins are tied directly to ground (`0`) at the hardware level to eliminate static current leakage in the SkyWater 130nm (`sky130A`) silicon process.
* **Cloud & IoT Connectivity Ready:** The hardware interrupt pin (`uo_out`) connects directly to a low-power BLE/Wi-Fi microcontroller to push real-time emergency alerts, GPS location, and health telemetry to the **Cloud** for remote doctor monitoring.

---

## ☁️ Cloud & Wearable System Architecture
1. **Wrist Nerve Sensor (EMG):** Captures subtle muscle/nerve micro-vibrations on the underside of the wrist.
2. **Custom Silicon ASIC (This Chip):** Processes sensor data locally at the edge with minimal current draw and triggers an instant hardware alert (`seizure_alarm = 1`).
3. **Cloud Health Platform:** Receives the alert via smartphone/BLE gateway, automatically notifying family members, emergency contacts, and logging seizure patterns in the cloud for medical diagnosis.

---

## 📌 Pinout Configuration

| Pin | Signal Name | Direction | Description |
| :--- | :--- | :--- | :--- |
| `ui_in[7:0]` | `nerve_vibration` | Input | 8-bit digitized EMG nerve/muscle vibration intensity (0–255) |
| `uo_out` | `seizure_alarm` | Output | **High (1)** triggers buzzer & Cloud emergency alert |
| `uo_out` | `chip_awake` | Output | **High (1)** when active; **Low (0)** in Deep Sleep Mode |
| `uo_out[4:2]`| `tremor_counter` | Output | Real-time abnormal pulse confirmation count (0 to 5) |
| `uo_out[7:5]`| `unused` | Output | Grounded (`0`) for zero static power leakage |

---

## 🛠️ Tools & Technology Used
* **Hardware Description Language:** Verilog HDL
* **Verification & Simulation:** Cocotb (Python), Icarus Verilog
* **ASIC Flow & 3D GDSII Generation:** OpenLane, Tiny Tapeout (`ttsky26d`), SkyWater 130nm PDK
* **Cloud & IoT Integration:** Edge-to-Cloud Telemetry Architecture

## 📊 Simulation & Timing Waveform Verification


* <img width="1366" height="768" alt="Screenshot (643)" src="https://github.com/user-attachments/assets/c199a4ba-3989-4f1d-9b44-2e0d323538cc" />


## 3D out put
<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/9e72dd3f-00a2-4e9a-aa38-46e3a84d67b2" />


---

## 👨‍💻 Author
**Janarthanan Shanujan**  
*Hardware & AI Systems Developer | Sri Lanka*  
GitHub: [@SHANUJAN2006](https://github.com)
