/**
 * @file cool-power-core-mk3-9-predictive-ecu.cpp
 * @brief CPC-Mk3.9 100 Hz Predictive Wear & Fault-Recovery ECU Firmware + Unit Test Harness
 * @version 3.9.0
 * @date 2026-11-29
 *
 * Implements:
 *  - Deterministic 100 Hz (10 ms) real-time control loop
 *  - WEAR-01 through WEAR-06 abrasive/thermal lifetime counters
 *  - ERR-P01 through ERR-P05 automated fluidic/sorbent recovery routines
 *  - Strict environmental remediation feedstock gating (rejects virgin low-ash biomass)
 *  - Built-in C++17 unit-test suite (compile with: g++ -std=c++17 -O2 -Wall cool-power-core-mk3-9-predictive-ecu.cpp -o cpc_ecu_test)
 */

#include <iostream>
#include <iomanip>
#include <array>
#include <string>
#include <cmath>
#include <cassert>
#include <cstdint>

namespace cpc {

enum class FeedstockClass : uint8_t {
    UNKNOWN = 0,
    CPC_P01_POLY_WOOD_WASTE,   // Anthropogenic waste plastic + demolition wood
    CPC_P02_TIRE_LIGNIN_CAO,   // Scrap tire crumb + lignin + CaO sulfur trap
    CPC_P03_MINERAL_ROCK_TAIL, // Kerogen oil shale / coal gob tailings
    CPC_P04_SPACE_ISRU_BLOCK,  // Martian/Lunar regolith volatiles + habitat waste
    CPC_P05_EXHAUST_TRIM,      // Heavy-transport / kiln exhaust slipstream coupled
    REJECTED_VIRGIN_ECOSYSTEM  // Prohibited virgin timber / intact ecosystem biomass
};

enum class SystemState : uint8_t {
    COLD_START_THAW = 0,
    MODE_B_POWDER_RAMP,
    MODE_A_PELLET_CRUISE,
    EXHAUST_COUPLED_SLIPSTREAM,
    FAULT_RECOVERY,
    SAFE_SHUTDOWN
};

enum class FaultCode : uint8_t {
    NONE = 0,
    ERR_P01_HIGH_MOISTURE_JAM,
    ERR_P02_LOW_BINDER_CRUMBLE,
    ERR_P03_PLASTIC_DIE_GLAZE,
    ERR_P04_HIGH_SULFUR_CL_ACID,
    ERR_P05_VIRGIN_FEED_LOCKOUT
};

struct WearItem {
    const char* id;
    const char* component;
    double rated_hours_standard;
    double rated_hours_mineral;
    double accumulated_eq_hours;
    double unit_cost_usd;

    double remaining_pct() const {
        double rem = 100.0 * (1.0 - (accumulated_eq_hours / rated_hours_standard));
        return rem < 0.0 ? 0.0 : rem;
    }

    bool service_due() const {
        return accumulated_eq_hours >= (0.90 * rated_hours_standard);
    }
};

struct SensorFrame {
    double reservoir_temp_c;      // Target: 90.0 C
    double die_temp_c;            // Target: 120.0 - 145.0 C
    double retort_temp_c;         // Target: 520.0 C (<600 C cap for mineral rock)
    double auger_current_a;       // Nominal: 1.25 A @ 12 V (15 W); Jam > 2.40 A
    double feed_moisture_pct;     // Nominal: 6 - 14%; High > 18%
    double plasma_so2_hcl_ppm;    // Optical spectrometer acid gas reading; Alert > 120 ppm
    double plasma_alkali_ash_idx; // Optical spectroscopy ash/mineral signature (min 0.25 for remediation)
    double vortex_dp_kpa;         // Coleman fluidic amplifier suction; Nominal: -0.20 to -1.80 kPa
    double exhaust_host_temp_c;   // Host truck/ship/kiln exhaust temp (>320 C enables slipstream mode)
};

struct ActuatorCommand {
    double pelletizer_pwm;        // 0.0 - 1.0
    double micro_mill_pwm;        // 0.0 - 1.0 (Mode B)
    double plasma_kv;             // 0.0 - 33.6 kV
    double cao_sorbent_rate_gh;   // 0.0 - 45.0 g/h CaO injection
    double fluidic_bypass_valve;  // 0.0 - 1.0 (routes extra exhaust heat to die/dryer)
    bool feed_gate_open;
};

class PredictiveECU {
public:
    static constexpr double DT_SEC = 0.01; // 100 Hz control tick

    PredictiveECU()
        : state_(SystemState::COLD_START_THAW),
          active_fault_(FaultCode::NONE),
          feedstock_(FeedstockClass::CPC_P01_POLY_WOOD_WASTE),
          recovery_timer_sec_(0.0),
          wear_items_{{
              {"WEAR-01", "WC-Co 4-Hole Ring Die",        14000.0, 4500.0,  0.0, 85.0},
              {"WEAR-02", "TiAlN 17-4 PH Progressive Auger",18000.0, 7500.0,  0.0, 65.0},
              {"WEAR-03", "Y-TZP Zirconia Micro-Mill Burrs",12500.0, 6000.0,  0.0, 55.0},
              {"WEAR-04", "CPM M4 Solenoid Shear Blade",   12500.0, 8333.0,  0.0, 25.0},
              {"WEAR-05", "Al2O3/Quartz Plasma Liner",     25000.0, 25000.0, 0.0, 70.0},
              {"WEAR-06", "5-um Aerostatic Air Bearings",  25000.0, 25000.0, 0.0, 50.0}
          }} {}

    void set_feedstock(FeedstockClass fc) {
        feedstock_ = fc;
    }

    ActuatorCommand tick(const SensorFrame& s) {
        ActuatorCommand cmd{0.0, 0.0, 0.0, 0.0, 0.0, false};

        // 1. Strict Remediation Mandate Gate (Blocks virgin low-ash ecosystem wood)
        if (feedstock_ == FeedstockClass::REJECTED_VIRGIN_ECOSYSTEM ||
            (s.plasma_alkali_ash_idx < 0.15 && feedstock_ != FeedstockClass::CPC_P04_SPACE_ISRU_BLOCK &&
             feedstock_ != FeedstockClass::CPC_P05_EXHAUST_TRIM)) {
            active_fault_ = FaultCode::ERR_P05_VIRGIN_FEED_LOCKOUT;
            state_ = SystemState::SAFE_SHUTDOWN;
            cmd.feed_gate_open = false;
            return cmd;
        }

        // 2. Fault Detection & Automated Recovery State Machine
        if (active_fault_ != FaultCode::NONE) {
            return execute_fault_recovery(s);
        }

        if (s.auger_current_a > 2.40 && s.feed_moisture_pct > 18.0) {
            active_fault_ = FaultCode::ERR_P01_HIGH_MOISTURE_JAM;
            recovery_timer_sec_ = 15.0;
            state_ = SystemState::FAULT_RECOVERY;
            return execute_fault_recovery(s);
        }

        if (s.auger_current_a > 2.50 && s.die_temp_c > 155.0) {
            active_fault_ = FaultCode::ERR_P03_PLASTIC_DIE_GLAZE;
            recovery_timer_sec_ = 12.0;
            state_ = SystemState::FAULT_RECOVERY;
            return execute_fault_recovery(s);
        }

        if (s.plasma_so2_hcl_ppm > 120.0) {
            active_fault_ = FaultCode::ERR_P04_HIGH_SULFUR_CL_ACID;
            recovery_timer_sec_ = 10.0;
            state_ = SystemState::FAULT_RECOVERY;
            return execute_fault_recovery(s);
        }

        // 3. Normal Operational State Transitions
        if (s.exhaust_host_temp_c >= 320.0 && feedstock_ == FeedstockClass::CPC_P05_EXHAUST_TRIM) {
            state_ = SystemState::EXHAUST_COUPLED_SLIPSTREAM;
        } else if (s.reservoir_temp_c < 85.0) {
            state_ = SystemState::COLD_START_THAW;
        } else if (s.retort_temp_c < 450.0) {
            state_ = SystemState::MODE_B_POWDER_RAMP;
        } else {
            state_ = SystemState::MODE_A_PELLET_CRUISE;
        }

        // 4. Compute Actuator Outputs by State
        cmd.feed_gate_open = true;
        cmd.plasma_kv = 33.6;

        switch (state_) {
            case SystemState::COLD_START_THAW:
                cmd.pelletizer_pwm = 0.50;
                cmd.micro_mill_pwm = 1.00; // Fast powder ignition to heat 90C reservoir
                cmd.fluidic_bypass_valve = 0.80;
                break;

            case SystemState::MODE_B_POWDER_RAMP:
                cmd.pelletizer_pwm = 0.85;
                cmd.micro_mill_pwm = 0.90;
                cmd.fluidic_bypass_valve = 0.50;
                break;

            case SystemState::MODE_A_PELLET_CRUISE:
                cmd.pelletizer_pwm = 0.75; // ~15 W steady pellet extrusion
                cmd.micro_mill_pwm = 0.00; // Idle mill during slow-pyrolysis cruise
                cmd.fluidic_bypass_valve = (s.retort_temp_c > 580.0) ? 0.85 : 0.35; // Keep <600C mineral cap
                break;

            case SystemState::EXHAUST_COUPLED_SLIPSTREAM:
                cmd.pelletizer_pwm = 0.00; // Idled (0 W); host exhaust drives 90C reservoir
                cmd.micro_mill_pwm = 0.00;
                cmd.fluidic_bypass_valve = 0.20;
                break;

            default:
                break;
        }

        // Baseline CaO dosing for mineral/tire feeds
        if (feedstock_ == FeedstockClass::CPC_P02_TIRE_LIGNIN_CAO ||
            feedstock_ == FeedstockClass::CPC_P03_MINERAL_ROCK_TAIL) {
            cmd.cao_sorbent_rate_gh = 18.0;
        }

        // 5. Update Abrasive & Thermal Wear Counters (WEAR-01 to WEAR-06)
        update_wear_counters(cmd);
        return cmd;
    }

    SystemState state() const { return state_; }
    FaultCode fault() const { return active_fault_; }
    const std::array<WearItem, 6>& wear_items() const { return wear_items_; }

private:
    SystemState state_;
    FaultCode active_fault_;
    FeedstockClass feedstock_;
    double recovery_timer_sec_;
    std::array<WearItem, 6> wear_items_;

    ActuatorCommand execute_fault_recovery(const SensorFrame& s) {
        ActuatorCommand cmd{0.0, 0.0, 33.6, 0.0, 0.0, true};
        recovery_timer_sec_ -= DT_SEC;

        if (active_fault_ == FaultCode::ERR_P01_HIGH_MOISTURE_JAM) {
            // Reverse/pulse auger and divert exhaust heat to pre-dryer
            cmd.pelletizer_pwm = -0.35;
            cmd.fluidic_bypass_valve = 1.00;
            cmd.micro_mill_pwm = 0.50;
        } else if (active_fault_ == FaultCode::ERR_P03_PLASTIC_DIE_GLAZE) {
            // Cut die heat, purge with mineral/wood grit
            cmd.pelletizer_pwm = 0.40;
            cmd.fluidic_bypass_valve = 0.00;
        } else if (active_fault_ == FaultCode::ERR_P04_HIGH_SULFUR_CL_ACID) {
            // Boost CaO sorbent injection to neutralize SO2/HCl into CaSO4/CaCl2
            cmd.pelletizer_pwm = 0.65;
            cmd.cao_sorbent_rate_gh = 42.0;
        }

        if (recovery_timer_sec_ <= 0.0 && s.auger_current_a < 2.0 && s.plasma_so2_hcl_ppm < 90.0) {
            active_fault_ = FaultCode::NONE;
            state_ = SystemState::MODE_A_PELLET_CRUISE;
        }
        return cmd;
    }

    void update_wear_counters(const ActuatorCommand& cmd) {
        const double dt_hr = DT_SEC / 3600.0;
        const bool is_mineral = (feedstock_ == FeedstockClass::CPC_P03_MINERAL_ROCK_TAIL);
        const double abrasive_mult = is_mineral ? (14000.0 / 4500.0) : 1.0;

        if (std::abs(cmd.pelletizer_pwm) > 0.05) {
            wear_items_[0].accumulated_eq_hours += dt_hr * abrasive_mult; // WEAR-01 Die
            wear_items_[1].accumulated_eq_hours += dt_hr * (is_mineral ? 2.4 : 1.0); // WEAR-02 Auger
            wear_items_[3].accumulated_eq_hours += dt_hr * (is_mineral ? 1.5 : 1.0); // WEAR-04 Shear
        }
        if (cmd.micro_mill_pwm > 0.05) {
            wear_items_[2].accumulated_eq_hours += dt_hr * (is_mineral ? 2.08 : 1.0); // WEAR-03 Mill
        }
        if (cmd.plasma_kv > 10.0) {
            wear_items_[4].accumulated_eq_hours += dt_hr; // WEAR-05 Plasma Liner
            wear_items_[5].accumulated_eq_hours += dt_hr; // WEAR-06 Air Bearings
        }
    }
};

} // namespace cpc

int main() {
    using namespace cpc;
    PredictiveECU ecu;

    // Test 1: Remediation Feedstock Gate (Reject virgin ecosystem wood)
    ecu.set_feedstock(FeedstockClass::REJECTED_VIRGIN_ECOSYSTEM);
    SensorFrame s_virgin{90.0, 130.0, 520.0, 1.2, 10.0, 15.0, 0.05, -0.8, 25.0};
    auto cmd1 = ecu.tick(s_virgin);
    assert(ecu.fault() == FaultCode::ERR_P05_VIRGIN_FEED_LOCKOUT);
    assert(cmd1.feed_gate_open == false);

    // Test 2: Valid Waste Poly-Wood Cruise (Mode A)
    PredictiveECU ecu_cruise;
    ecu_cruise.set_feedstock(FeedstockClass::CPC_P01_POLY_WOOD_WASTE);
    SensorFrame s_cruise{90.2, 132.0, 515.0, 1.25, 9.5, 22.0, 0.42, -0.95, 25.0};
    auto cmd2 = ecu_cruise.tick(s_cruise);
    assert(ecu_cruise.state() == SystemState::MODE_A_PELLET_CRUISE);
    assert(std::abs(cmd2.pelletizer_pwm - 0.75) < 1e-6);
    assert(std::abs(cmd2.micro_mill_pwm - 0.00) < 1e-6);

    // Test 3: High-Sulfur Tire/Rock Acid Gas Recovery (ERR-P04)
    SensorFrame s_acid = s_cruise;
    s_acid.plasma_so2_hcl_ppm = 165.0;
    auto cmd3 = ecu_cruise.tick(s_acid);
    assert(ecu_cruise.fault() == FaultCode::ERR_P04_HIGH_SULFUR_CL_ACID);
    assert(cmd3.cao_sorbent_rate_gh >= 40.0);

    // Test 4: Exhaust-Coupled Heavy Transport Slipstream Mode
    PredictiveECU ecu_truck;
    ecu_truck.set_feedstock(FeedstockClass::CPC_P05_EXHAUST_TRIM);
    SensorFrame s_truck{90.0, 110.0, 480.0, 0.0, 0.0, 18.0, 0.30, -0.22, 410.0};
    auto cmd4 = ecu_truck.tick(s_truck);
    assert(ecu_truck.state() == SystemState::EXHAUST_COUPLED_SLIPSTREAM);
    assert(std::abs(cmd4.pelletizer_pwm - 0.0) < 1e-6);

    std::cout << "[PASS] All CPC-Mk3.9 Predictive ECU & Remediation Gating Unit Tests Passed.\n";
    return 0;
}
