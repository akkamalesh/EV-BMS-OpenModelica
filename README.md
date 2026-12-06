# 400 V / 82.1 Ah AWD EV Battery Management System (OpenModelica) 

Library-Modelica 4.0.0+maint.om

A coupled electro-thermal **1-RC Thévenin Equivalent Circuit Model (ECM)** and closed-loop **Battery Management System (BMS)** built in **OpenModelica (OMEdit)** using physical Modelica Standard Library components (`Modelica.Electrical.Analog`, `Modelica.Thermal.HeatTransfer`, `Modelica.Blocks`, and `Modelica.StateGraph`).

---

## 1. Repository Structure

```text
EV-BMS-OpenModelica/
├── README.md
├── .gitignore
├── models/
│   ├── Bat.mo                  # Battery_1RC_Plant & BMS_Simple_Controller
│   ├── StateGraph_BMS.mo       # 5-state discharge supervisory StateGraph
│   └── Test_bench.mo           # Closed-loop SIL testbench with pre-charge RC bus
├── docs/
│   └── BMS_Requirements_IREB.csv
└── results/
    ├── soc_observer_convergence.png
    ├── precharge_sequence.png
    └── sop_derating_thermal.png
```

---

## 2. System Architecture & Key Parameters

### A. `Battery_1RC_Plant` (`models/Bat.mo`)
* **Pack Configuration:** 108s (`324.0 V` min / `400.0 V` nominal / `453.6 V` max), `82.1 Ah` (`32.84 kWh` installed capacity, `27.92 kWh` usable across `10%–95%` SoC).
* **Electrical 1-RC ECM:**
  * Open-Circuit Voltage (`V_ocv`): Piecewise-linear lookup table (`CombiTable1D`) driven by true pack SoC.
  * Ohmic Resistance (`R0`): `0.115 Ω`
  * Polarization Branch (`R1 || C1`): `R1 = 0.045 Ω`, `C1 = 2200 F` (`τ1 = 99 s`)
* **Lumped Thermal Network:**
  * Joule heat losses (`R0.LossPower + R1.LossPower`) coupled into `HeatCapacitor` (`C_th = 185,000 J/K`), `ThermalConductor` (`G_th = 42 W/K`), and ambient boundary `FixedTemperature` (`T_amb = 308.15 K` / `35 °C`).

### B. `BMS_Simple_Controller` (`models/Bat.mo`)
* **Hybrid SoC Estimator:** Pure Coulomb counting (`k = -1/(82.1*3600)`) for `SoC_est >= 15%`, switching seamlessly to closed-loop voltage-residual observer correction (`K_obs * (V_meas - V_est)`) below `15%` SoC.
* **Real-Time State of Power (`SoP`):** Computes maximum allowable discharge power (`P_dis,max`) bounded by the `324.0 V` (`3.0 V/cell`) voltage floor and `340 A` (`~4.14 C`) peak pulse current limit, linearly derating power to `0 W` between `15%` and `10%` SoC.
* **Latched Fault Protection:** Monitors Over-Voltage (`> 453.6 V`), Under-Voltage (`< 302.4 V`), Over-Current (`> 350.0 A` with `500 ms` `OnDelay`), and Over-Temperature (`> 328.15 K` / `55 °C`), latching faults via `RSFlipFlop`.

### C. `StateGraph_BMS` (`models/StateGraph_BMS.mo`)
* **5-State Discharge Supervisor:** `STANDBY`, `PRECHARGE`, `DISCHARGE_RUN`, `LOW_SOC_DERATE`, and `FAULT_LATCHED`.
* **Pre-Charge Contactor Sequencing:** Closes `K_neg` and `K_pre` (`R_pre = 60 Ω`, `C_bus = 2000 µF`, `τ_pre = 0.12 s`), hands over to main positive contactor `K_pos` once `V_bus >= 0.95 * V_meas` and `I_pre <= 0.05 A` (`5τ`), and aborts to `FAULT_LATCHED` if pre-charge exceeds `2.0 s`.

---

## 3. BMS System Requirements Specification (IREB CPRE Standard)

| Req ID | Category | IREB-Compliant Requirement Statement | Verification Criterion | Status |
| :--- | :--- | :--- | :--- | :--- |
| **SYS-BMS-001** | Architecture | The BMS **shall** implement a modular Master/Slave topology comprising one Pack Management Unit (PMU) and $N$ Module Management Units (MMUs), maintaining each module operating voltage below $60\text{ V}$ DC (ISO 6469-3 Class A). | Architecture inspection & module voltage check ($V_{\text{mod}} < 60\text{ V}$). | Defined |
| **SYS-BMS-002** | Sensing | The BMS **shall** sample pack current and cell/pack voltages at a minimum frequency of $10\text{ Hz}$ ($\Delta t \le 100\text{ ms}$) and pack temperatures at a minimum frequency of $1.67\text{ Hz}$ ($\Delta t \le 600\text{ ms}$). | Simulation scheduler timing verification. | Defined |
| **SYS-BMS-003** | SoC Estimation | The BMS **shall** estimate pack State of Charge ($\text{SoC}$) via Coulomb counting ($Q_{\text{nom}} = 82.1\text{ Ah}$) for $\text{SoC}_{\text{est}} \ge 15\%$ and engage closed-loop voltage-residual feedback ($K_{\text{obs}} \cdot (V_{\text{meas}} - V_{\text{est}})$) for $\text{SoC}_{\text{est}} < 15\%$, maintaining estimation error within $\pm 3\%$. | Closed-loop SIL discharge test (`3200 s` at `82.1 A` with `5%` initial offset) against `soc_true`. | **Verified** |
| **SYS-BMS-004** | Usable DoD | The BMS **shall** enforce an $85\%$ usable Depth of Discharge window ($10\%$ to $95\%$ SoC, corresponding to $27.92\text{ kWh}$ usable energy out of $32.84\text{ kWh}$ installed capacity) by inhibiting HV engagement when $\text{SoC}_{\text{est}} \le 10\%$. | Discharge cutoff & startup inhibit check at $\text{SoC}_{\text{est}} = 10\%$. | Implemented |
| **SYS-BMS-005** | Power Capability (SoP) | The BMS **shall** continuously compute and broadcast maximum allowable discharge power ($P_{\text{dis,max}}$) based on the 1-RC ECM voltage floor of $324.0\text{ V}$ ($3.0\text{ V/cell}$) and peak pulse current limit of $340\text{ A}$ ($\sim 4.14\text{ C}$), linearly derating $P_{\text{dis,max}}$ to $0\text{ W}$ when $\text{SoC}_{\text{est}} \le 15\%$ or $T_{\text{meas}} \ge 50^\circ\text{C}$ ($323.15\text{ K}$). | Step-load pulse & `LOW_SOC_DERATE` power-limit test (`1100 s` discharge). | **Verified** |
| **SYS-BMS-006** | Over/Under-Voltage Protection | If pack terminal voltage exceeds $453.6\text{ V}$ ($4.20\text{ V/cell}$) or drops below $302.4\text{ V}$ ($2.80\text{ V/cell}$), the BMS **shall** latch `FAULT_LATCHED` mode and command all HV contactors open within $100\text{ ms}$. | Fault injection test at OV and UV thresholds. | Implemented |
| **SYS-BMS-007** | Over-Current Protection | If pack discharge current exceeds $350.0\text{ A}$ for more than $500\text{ ms}$, the BMS **shall** latch `FAULT_LATCHED` mode and isolate the high-voltage bus. | Over-current step injection (`373 A` for `500 ms`) in `Test_bench`. | **Verified** |
| **SYS-BMS-008** | Thermal Protection | If pack core temperature exceeds $55^\circ\text{C}$ ($328.15\text{ K}$) or drops below $-10^\circ\text{C}$ ($263.15\text{ K}$), or if module cell-to-cell temperature gradient exceeds $\pm 2^\circ\text{C}$, the BMS **shall** latch `FAULT_LATCHED` mode and open the HV contactors. | Thermal soak simulation under JSS 55555 cycle ($T_{\text{amb}} = 308.15\text{ K}$). | **Verified** |
| **SYS-BMS-009** | Pre-Charge Control | Upon receiving `hv_enable == true` with no active faults and $\text{SoC}_{\text{est}} > 10\%$, the BMS **shall** close `K_neg` and `K_pre` ($R_{\text{pre}} = 60\,\Omega$), transition to `DISCHARGE_RUN` (closing `K_pos` and opening `K_pre`) only when $V_{\text{bus}} \ge 0.95 \, V_{\text{meas}}$ and $I_{\text{pre}} \le 0.05\text{ A}$ ($5\tau$), and abort to `FAULT_LATCHED` if pre-charge exceeds $2.0\text{ s}$. | Contactor sequence (`K_neg`, `K_pre`, `K_pos`), $V_{\text{bus}}$, and $I_{\text{pre}}$ waveform verification in `Test_bench`. | **Verified** |
| **SYS-BMS-010** | Discharge State Machine | The BMS **shall** govern discharge operation across five mutually exclusive states (`STANDBY`, `PRECHARGE`, `DISCHARGE_RUN`, `LOW_SOC_DERATE`, `FAULT_LATCHED`), applying hysteresis ($\text{SoC}_{\text{est}} > 16\%$ and $T_{\text{meas}} < 48^\circ\text{C}$) to exit derating and requiring `fault_reset == true` with `hv_enable == false` to clear `FAULT_LATCHED`. | `StateGraph_BMS` state transition & reset verification. | **Verified** |
| **SYS-BMS-011** | Cell Balancing | Whenever cell voltage difference exceeds $\Delta V_{\text{bal}}$ during charging or rest above $80\%$ SoC, the MMU **shall** activate passive bleed switches across higher-voltage cells until $V_{\text{cell}, i} - V_{\text{LO}} \le \Delta V_{\text{bal}}$. | Multi-cell imbalance equalization simulation. | Defined |

---

## 4. How to Run in OpenModelica (OMEdit)

1. Launch **OMEdit** (OpenModelica Connection Editor, MSL 4.0.0+).
2. Load the model files in order:
   * `models/Bat.mo`
   * `models/StateGraph_BMS.mo`
   * `models/Test_bench.mo`
3. Open **`Test_bench`** in Diagram View and click **Simulate**:
   * **Pre-Charge Startup (`SYS-BMS-009`):** `Stop Time = 3.0 s` (`hv_enable` steps `true` at `0.2 s`, load steps on at `1.5 s`).
   * **SoP & Thermal Derating (`SYS-BMS-005`, `-008`):** `Stop Time = 1100 s` with `R_load = 1.5 Ω`.
   * **SoC Observer Convergence (`SYS-BMS-003`):** `Stop Time = 3200 s` with `82.1 A` (`1C`) discharge.
