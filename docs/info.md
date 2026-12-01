## How it works

This ultra-low-power ASIC monitors wrist nerve/muscle vibrations (EMG signals) to provide early warnings for epileptic seizures. It uses an event-driven sleep/wake-up architecture to minimize battery current consumption.

## How to test

Apply a normal resting vibration signal (< 90) on `ui_in` to verify the chip stays in low-power sleep mode (`uo_out = 0`). Apply consecutive high-amplitude nerve tremor pulses (> 185) on `ui_in` for 5 clock cycles to trigger the early warning alarm (`uo_out = 1`).

## External hardware

Wrist-worn EMG nerve vibration sensor connected to an 8-bit ADC feeding `ui_in`, and a piezo buzzer or BLE alert module connected to `uo_out`.

