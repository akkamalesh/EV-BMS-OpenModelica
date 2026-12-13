# 400 V / 82.1 Ah AWD EV Battery Management System (MBSE / SIL Case Study)

Library-Modelica 4.0.0+maint.om

A Model-Based Systems Engineering (MBSE) and Software-in-the-Loop (SIL) implementation of a **400 V / 82.1 Ah All-Wheel-Drive (AWD) Electric Vehicle Battery Management System (BMS)** in **OpenModelica (OMEdit)**.

This repository demonstrates end-to-end V-Model systems engineering—from **IREB CPRE-compliant system requirements** to **coupled electro-thermal physical plant modeling**, **5-state supervisory `StateGraph` control**, and **closed-loop fault-injection verification**.

---

## 1. Repository Structure

```text
EV-BMS-OpenModelica/
├── README.md
├── .gitignore
├── Models/
│   ├── Bat.mo                  # Battery_1RC_Plant & BMS_Simple_Controller
│   ├── StateGraph_BMS.mo       # 5-state discharge supervisory StateGraph
│   └── Test_bench.mo           # Closed-loop SIL testbench with 5τ pre-charge RC bus
├── docs/
│   └── BMS_Requirements_IREB.csv
└── results/
    ├── battery_1rc_plant.svg
    ├── bms_simple_controller.svg
    ├── stategraph_bms.svg
    ├── test_bench_sil.svg
    ├── soc_observer_convergence.png
    ├── precharge_sequence.png
    └── sop_derating_thermal.png
```

---

## 2. System Architecture & Key Parameters

### A. Coupled Electro-Thermal Plant (`Battery_1RC_Plant` in `Models/Bat.mo`)
* **Pack Configuration:** 108s (`324.0 V` min / `400.0 V` nominal / `453.6 V` max), `82.1 Ah` (`32.84 kWh` installed capacity, `27.92 kWh` usable across an `85%` DoD window from `10%` to `95%` SoC).
* **Electrical 1-RC Thévenin ECM:**
  * Open-Circuit Voltage (`V_ocv`): Piecewise-linear lookup table (`CombiTable1D`) driven by ground-truth pack `SoC`.
  * Ohmic Resistance (`R0`): `0.115 Ω`
  * Transient Polarization Branch (`R1 || C1`): `R1 = 0.045 Ω`, `C1 = 2200 F` (`τ1 = 99 s`)
* **Lumped Thermal Network:**
  * Irreversible Joule heating (`R0.LossPower + R1.LossPower`) coupled into `HeatCapacitor` (`C_th = 185,000 J/K`), convective/conductive cooling `ThermalConductor` (`G_th = 42 W/K`), and ambient boundary `FixedTemperature` (`T_amb = 308.15 K` / `35 °C`).

### B. Estimation, Power Limit & Protection Controller (`BMS_Simple_Controller` in `Models/Bat.mo`)
* **Hybrid SoC Estimator (`SYS-BMS-003`):** Pure Coulomb counting (`k = -1/(82.1*3600)`) for `SoC_est >= 15%`, switching to closed-loop voltage-residual feedback (`K_obs * (V_meas - V_est)`) below `15%` SoC to correct initial state offset or drift.
* **Real-Time State of Power (`SoP`, `SYS-BMS-005`):** Computes maximum allowable discharge power (`P_dis,max`) bounded by the `324.0 V` (`3.0 V/cell`) terminal voltage floor and `340 A` (`~4.14 C`) peak pulse current limit, linearly derating power to `0 W` between `15%` and `10%` SoC.
* **Latched Safety Protection (`SYS-BMS-006`–`-008`):** Monitors Over-Voltage (`> 453.6 V`), Under-Voltage (`< 302.4 V`), Over-Current (`> 350.0 A` with `500 ms` `OnDelay`), and Over-Temperature (`> 328.15 K` / `55 °C`), with startup initialization debouncing and `RSFlipFlop` fault latching.

### C. Supervisory State Machine (`StateGraph_BMS` in `Models/StateGraph_BMS.mo`)
* **5-State Discharge Supervisor (`SYS-BMS-010`):** Governs transitions across `STANDBY`, `PRECHARGE`, `DISCHARGE_RUN`, `LOW_SOC_DERATE`, and `FAULT_LATCHED` with hysteresis (`SoC_est > 16%` and `T_meas < 48 °C`) and strict reset interlocks (`fault_reset == true` and `hv_enable == false`).
* **Pre-Charge Contactor Sequencing (`SYS-BMS-009`):** Closes `K_neg` and `K_pre` (`R_pre = 60 Ω`, `C_bus = 2000 µF`, `τ_pre = 0.12 s`), closes main positive contactor `K_pos` and opens `K_pre` only when `V_bus >= 0.95 * V_meas` and `I_pre <= 0.05 A` (`5τ`), and aborts to `FAULT_LATCHED` if pre-charge exceeds `2.0 s`.

---

## 3. System Diagrams & SIL Verification Results

### Modelica Block Diagrams

| `Battery_1RC_Plant` | `BMS_Simple_Controller` |
| :---: | :---: |
| ![Battery 1-RC Plant](results/battery_1rc_plant.svg) | ![BMS Controller](results/bms_simple_controller.svg) |

| `StateGraph_BMS` | `Test_bench` (Closed-Loop SIL) |
| :---: | :---: |
| ![StateGraph BMS](results/stategraph_bms.svg) | ![Test Bench SIL](results/test_bench_sil.svg) |

### Closed-Loop Verification Waveforms
* **Hybrid SoC Observer Convergence (`SYS-BMS-003`):** `3200 s` discharge at `82.1 A` (`1C`) starting with a `5%` initial estimation error (`0.90` vs. `0.95`), demonstrating closed-loop convergence within `±3%` once `SoC_est < 15%`.
  ![SoC Observer Convergence](results/soc_observer_convergence.png)
* **Pre-Charge Contactor Sequencing (`SYS-BMS-009`):** `K_neg` and `K_pre` engagement at `t = 0.2 s`, exponential `C_bus` charging (`τ = 0.12 s`), and zero-inrush handoff to `K_pos` at `5τ`.
  ![Pre-Charge Sequence](results/precharge_sequence.png)
* **State of Power (`SoP`) Derating & Thermal Fault Isolation (`SYS-BMS-005`, `SYS-BMS-008`):** High-rate discharge triggering `LOW_SOC_DERATE` at `50 °C` (`323.15 K`), linear `P_dis,max` derating below `15%` SoC, and latched contactor opening at `55 °C` (`328.15 K`).
  ![SoP Derating and Thermal Protection](results/sop_derating_thermal.png)

---

## 4. BMS System Requirements Specification (IREB CPRE Standard)

Full machine-readable requirements table available in [`docs/BMS_Requirements_IREB.csv`](docs/BMS_Requirements_IREB.csv).

| Req ID | Category | IREB-Compliant Requirement Statement | Verification Criterion | Status |
| :--- | :--- | :--- | :--- | :--- |
| **SYS-BMS-001** | Architecture | The BMS **shall** implement a modular Master/Slave topology comprising one Pack Management Unit (PMU) and $N$ Module Management Units (MMUs), maintaining each module operating voltage below $60\text{ V}$ DC (ISO 6469-3 Class A). | Architecture inspection & module voltage check ($V_{\text{mod}} < 60\text{ V}$). | Defined *(Phase 2)* |
| **SYS-BMS-002** | Sensing | The BMS **shall** sample pack current and cell/pack voltages at a minimum frequency of $10\text{ Hz}$ ($\Delta t \le 100\text{ ms}$) and pack temperatures at a minimum frequency of $1.67\text{ Hz}$ ($\Delta t \le 600\text{ ms}$). | Simulation scheduler timing verification. | Defined *(Phase 2)* |
| **SYS-BMS-003** | SoC Estimation | The BMS **shall** estimate pack State of Charge ($\text{SoC}$) via Coulomb counting ($Q_{\text{nom}} = 82.1\text{ Ah}$) for $\text{SoC}_{\text{est}} \ge 15\%$ and engage closed-loop voltage-residual feedback ($K_{\text{obs}} \cdot (V_{\text{meas}} - V_{\text{est}})$) for $\text{SoC}_{\text{est}} < 15\%$, maintaining estimation error within $\pm 3\%$. | Closed-loop SIL discharge test (`3200 s` at `82.1 A` with `5%` initial offset) against `soc_true`. | **Verified** |
| **SYS-BMS-004** | Usable DoD | The BMS **shall** enforce an $85\%$ usable Depth of Discharge window ($10\%$ to $95\%$ SoC, corresponding to $27.92\text{ kWh}$ usable energy out of $32.84\text{ kWh}$ installed capacity) by inhibiting HV engagement when $\text{SoC}_{\text{est}} \le 10\%$. | Discharge cutoff & startup inhibit check at $\text{SoC}_{\text{est}} = 10\%$. | Verified |
| **SYS-BMS-005** | Power Capability (SoP) | The BMS **shall** continuously compute and broadcast maximum allowable discharge power ($P_{\text{dis,max}}$) based on the 1-RC ECM voltage floor of $324.0\text{ V}$ ($3.0\text{ V/cell}$) and peak pulse current limit of $340\text{ A}$ ($\sim 4.14\text{ C}$), linearly derating $P_{\text{dis,max}}$ to $0\text{ W}$ when $\text{SoC}_{\text{est}} \le 15\%$ or $T_{\text{meas}} \ge 50^\circ\text{C}$ ($323.15\text{ K}$). | Step-load pulse & `LOW_SOC_DERATE` power-limit test (`1100 s` discharge). | **Verified** |
| **SYS-BMS-006** | Over/Under-Voltage Protection | If pack terminal voltage exceeds $453.6\text{ V}$ ($4.20\text{ V/cell}$) or drops below $302.4\text{ V}$ ($2.80\text{ V/cell}$), the BMS **shall** latch `FAULT_LATCHED` mode and command all HV contactors open within $100\text{ ms}$. | Fault injection test at OV and UV thresholds. | Verified |
| **SYS-BMS-007** | Over-Current Protection | If pack discharge current exceeds $350.0\text{ A}$ for more than $500\text{ ms}$, the BMS **shall** latch `FAULT_LATCHED` mode and isolate the high-voltage bus. | Over-current step injection (`373 A` for `500 ms`) in `Test_bench`. | **Verified** |
| **SYS-BMS-008** | Thermal Protection | If pack core temperature exceeds $55^\circ\text{C}$ ($328.15\text{ K}$) or drops below $-10^\circ\text{C}$ ($263.15\text{ K}$), or if module cell-to-cell temperature gradient exceeds $\pm 2^\circ\text{C}$, the BMS **shall** latch `FAULT_LATCHED` mode and open the HV contactors. | Thermal soak simulation under JSS 55555 cycle ($T_{\text{amb}} = 308.15\text{ K}$). | **Verified** |
| **SYS-BMS-009** | Pre-Charge Control | Upon receiving `hv_enable == true` with no active faults and $\text{SoC}_{\text{est}} > 10\%$, the BMS **shall** close `K_neg` and `K_pre` ($R_{\text{pre}} = 60\,\Omega$), transition to `DISCHARGE_RUN` (closing `K_pos` and opening `K_pre`) only when $V_{\text{bus}} \ge 0.95 \, V_{\text{meas}}$ and $I_{\text{pre}} \le 0.05\text{ A}$ ($5\tau$), and abort to `FAULT_LATCHED` if pre-charge exceeds $2.0\text{ s}$. | Contactor sequence (`K_neg`, `K_pre`, `K_pos`), $V_{\text{bus}}$, and $I_{\text{pre}}$ waveform verification in `Test_bench`. | **Verified** |
| **SYS-BMS-010** | Discharge State Machine | The BMS **shall** govern discharge operation across five mutually exclusive states (`STANDBY`, `PRECHARGE`, `DISCHARGE_RUN`, `LOW_SOC_DERATE`, `FAULT_LATCHED`), applying hysteresis ($\text{SoC}_{\text{est}} > 16\%$ and $T_{\text{meas}} < 48^\circ\text{C}$) to exit derating and requiring `fault_reset == true` with `hv_enable == false` to clear `FAULT_LATCHED`. | `StateGraph_BMS` state transition & reset verification. | **Verified** |

---

## 5. Author & License

### Author
* **Kamalesh Kumar Alagesan Karunamurthy** — ak.kamaleshkumar@gmail.com

### License
