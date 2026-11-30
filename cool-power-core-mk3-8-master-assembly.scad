// ============================================================================
// COOL POWER CORE (CPC-Mk3.8) — FULL-SYSTEM MASTER ASSEMBLY (OPENSCAD)
// Strict Environmental Remediation Platform (Zero Virgin Timber Mandate)
// Units: Millimeters (mm) | Envelope: 440 x 310 x 260 mm | Mass: 21.60 kg
// Subsystems Integrated:
//   1. Opposed Free-Piston Core (25 mm bore x 40 mm stroke @ 50 Hz, 5 um Air Brgs)
//   2. Radial-Magnetized N52H / Sm2Co17 Linear Alternators + Argon Aerogel Shell
//   3. 33.6 kV ZVS Cockcroft-Walton Plasma Chamber (Al2O3 / Fused Quartz Stack)
//   4. Thomas G. Coleman Fluidic Vortex Amplifier & Coanda Exhaust Splitter
//   5. 15W Waste-Heat Pelletizer (22 mm Auger + 4-Hole WC-Co Ring Die)
//   6. Counter-Flow Pyrolysis Retort (Ø68 x 220 mm) & 8W Y-TZP Zirconia Micro-Mill
//   7. 90°C Thermal Reservoir, Ultrasonic Cavitators, V2O5/TiO2 SCR & IP67 Frame
// ============================================================================

$fn = 64;

// --- Global Assembly Toggles ---
show_chassis_frame   = true;
show_piston_core     = true;
show_plasma_chamber  = true;
show_vortex_amp      = true;
show_pelletizer      = true;
show_retort_and_mill = true;
show_reservoir_scr   = true;
cutaway_view         = false;

// --- Master Dimensional Parameters ---
frame_L = 440; frame_W = 310; frame_H = 260;
bore_d  = 25.0; stroke_l = 40.0;
retort_d = 68.0; retort_h = 220.0;
auger_d  = 22.0; die_hole_d = 6.0;

// --- Color Palette ---
c_steel  = [0.68, 0.71, 0.75, 0.95];
c_copper = [0.85, 0.48, 0.25, 0.95];
c_ceramic= [0.94, 0.94, 0.96, 0.92];
c_quartz = [0.75, 0.90, 0.98, 0.45];
c_blue   = [0.18, 0.45, 0.85, 0.85];
c_gold   = [0.90, 0.72, 0.15, 0.95];
c_dark   = [0.22, 0.25, 0.30, 0.95];
c_green  = [0.15, 0.65, 0.42, 0.88];

// ============================================================================
// MODULE 1: IP67/IP69K CHASSIS FRAME & WIRE-ROPE ISOLATORS
// ============================================================================
module chassis_frame() {
    color(c_dark) {
        // Base skid plate
        cube([frame_L, frame_W, 8]);
        // Corner structural uprights
        for (x = [0, frame_L - 14])
            for (y = [0, frame_W - 14])
                translate([x, y, 8]) cube([14, 14, frame_H - 16]);
        // Top perimeter rails
        translate([0, 0, frame_H - 8]) cube([frame_L, 14, 8]);
        translate([0, frame_W - 14, frame_H - 8]) cube([frame_L, 14, 8]);
        translate([0, 0, frame_H - 8]) cube([14, frame_W, 8]);
        translate([frame_L - 14, 0, frame_H - 8]) cube([14, frame_W, 8]);
    }
    // 6x Wire-Rope Vibration Isolators (8.5 Hz natural frequency)
    color(c_steel)
    for (x = [40, frame_L/2, frame_L - 40])
        for (y = [22, frame_W - 22])
            translate([x, y, -16]) cylinder(d=26, h=16);
}

// ============================================================================
// MODULE 2: OPPOSED FREE-PISTON & LINEAR ALTERNATOR CORE (50 Hz, 30:1 CR)
// ============================================================================
module opposed_piston_core() {
    // Central YSZ combustion cylinder & Argon Aerogel jacket
    color(c_ceramic)
    rotate([0, 90, 0]) cylinder(d=bore_d + 16, h=130, center=true);

    // Symmetrical Linear Alternator Stators (Radial N52H / Sm2Co17)
    for (dir = [-1, 1]) {
        translate([dir * 105, 0, 0]) rotate([0, 90, 0]) {
            color(c_copper) cylinder(d=92, h=76, center=true);
            color(c_steel)  cylinder(d=104, h=64, center=true);
            // 5 micron air-bearing plenum end-cap
            color(c_gold) translate([0, 0, dir * 42]) cylinder(d=56, h=12, center=true);
        }
    }
}

// ============================================================================
// MODULE 3: 33.6 kV ZVS PLASMA CHAMBER & AL2O3/QUARTZ DIELECTRIC STACK
// ============================================================================
module plasma_chamber() {
    // Outer grounded aluminum shield
    color(c_steel) cylinder(d=84, h=96, center=true);
    // 6.0 mm Alumina (Al2O3) dielectric barrier (90 kV rated)
    color(c_ceramic) cylinder(d=72, h=98, center=true);
    // 4.0 mm Fused Quartz inner liner (100 kV rated)
    color(c_quartz) cylinder(d=60, h=100, center=true);
    // Ribbed Al2O3 HV feedthrough bushing (48 mm creepage)
    translate([0, 0, 62]) {
        color(c_ceramic) cylinder(d=26, h=36, center=true);
        for (z = [-12, -4, 4, 12])
            translate([0, 0, z]) color(c_ceramic) cylinder(d=38, h=3, center=true);
        color(c_gold) translate([0, 0, 22]) cylinder(d=8, h=14, center=true);
    }
}

// ============================================================================
// MODULE 4: THOMAS G. COLEMAN FLUIDIC VORTEX AMPLIFIER & COANDA COLLAR
// ============================================================================
module coleman_vortex_amplifier() {
    color(c_steel) {
        // Vortex chamber disk (Ø46 x 18 mm)
        cylinder(d=54, h=22, center=true);
        // Tangential exhaust control port
        translate([18, 22, 0]) rotate([0, 90, 0]) cylinder(d=14, h=34, center=true);
        // Radial supply port (from 90C cavitator)
        translate([-28, 0, 0]) rotate([0, 90, 0]) cylinder(d=18, h=30, center=true);
        // Axial vortex core outlet (to intake manifold)
        translate([0, 0, 20]) cylinder(d=16, h=24, center=true);
    }
}

// ============================================================================
// MODULE 5: 15W ON-THE-FLY WASTE-HEAT PELLETIZER (22mm AUGER + WC-CO DIE)
// ============================================================================
module waste_heat_pelletizer() {
    // Heated extrusion barrel (110-145°C exhaust jacket)
    color(c_steel) rotate([0, 90, 0]) cylinder(d=38, h=130, center=true);
    // Feed hopper throat
    translate([-35, 0, 28]) color(c_gold) cylinder(d1=24, d2=48, h=32, center=true);
    // 4-Hole Tungsten Carbide (WC-Co) Ring Die & Rotary Shear
    translate([70, 0, 0]) rotate([0, 90, 0]) {
        color(c_dark) cylinder(d=44, h=18, center=true);
        for (a = [0, 90, 180, 270])
            rotate([0, 0, a]) translate([11, 0, 0]) cylinder(d=die_hole_d, h=20, center=true);
    }
    // 15W Brushless Gearmotor
    translate([-85, 0, 0]) rotate([0, 90, 0]) color(c_dark) cylinder(d=36, h=42, center=true);
}

// ============================================================================
// MODULE 6: COUNTER-FLOW PYROLYSIS RETORT & 8W Y-TZP ZIRCONIA MICRO-MILL
// ============================================================================
module retort_and_micromill() {
    // Argon aerogel insulated retort shell (Ø68 mm bore + 15 mm aerogel)
    color(c_steel) cylinder(d=retort_d + 34, h=retort_h, center=true);
    // 24x Internal Graphene-Coated Heat Fins
    color(c_copper)
    for (i = [0:23])
        rotate([0, 0, i * 15]) translate([retort_d/2 - 3, 0, 0]) cube([6, 1.2, retort_h - 20], center=true);
    // Bottom 8W Y-TZP Zirconia Conical Micro-Mill (Mode B powder to D90 <= 25 um)
    translate([0, 0, -retort_h/2 - 26]) {
        color(c_ceramic) cylinder(d1=34, d2=52, h=44, center=true);
        color(c_dark) translate([0, 0, -28]) cylinder(d=32, h=20, center=true);
    }
}

// ============================================================================
// MODULE 7: 90°C THERMAL RESERVOIR, CAVITATORS & V2O5/TiO2 SCR BLOCK
// ============================================================================
module reservoir_and_scr() {
    // 90°C Insulated Water Reservoir + Dual Ultrasonic Cavitators
    color(c_blue) cube([140, 95, 85], center=true);
    // V2O5/TiO2 SCR Catalyst & Electrostatic Ash Precipitator Housing
    translate([0, 115, 0]) color(c_green) cube([140, 85, 85], center=true);
}

// ============================================================================
// MASTER ASSEMBLY PLACEMENT
// ============================================================================
difference() {
    union() {
        if (show_chassis_frame)   chassis_frame();
        if (show_piston_core)     translate([220, 95, 72]) opposed_piston_core();
        if (show_plasma_chamber)  translate([220, 95, 168]) plasma_chamber();
        if (show_vortex_amp)      translate([315, 175, 165]) coleman_vortex_amplifier();
        if (show_pelletizer)      translate([135, 225, 205]) waste_heat_pelletizer();
        if (show_retort_and_mill) translate([68, 225, 130]) retort_and_micromill();
        if (show_reservoir_scr)   translate([345, 120, 68]) reservoir_and_scr();
    }
    if (cutaway_view) {
        translate([-10, -10, -20]) cube([frame_L + 20, frame_W/2 + 10, frame_H + 50]);
    }
}
