// ============================================================================
// COOL POWER CORE (CPC-Mk3.6) - PARAMETRIC OPENSCAD HARDWARE DEFINITIONS
// Components:
//   1. Waste-Heat Pelletizer Progressive Auger & WC-Co Ring Die (Ø6.0 x 18 mm)
//   2. Thomas G. Coleman Fluidic Vortex Amplifier & Coanda Exhaust Collar
// Units: Millimeters (mm) | Tolerance Class: ISO 2768-m
// ============================================================================

$fn = 72;

// --- MODULE 1: WASTE-HEAT PELLETIZER AUGER & RING DIE ---
module pelletizer_auger_and_die(
    auger_len = 140,
    root_d_start = 10.0,
    root_d_end = 16.5,
    outer_d = 21.8,
    barrel_id = 22.0,
    die_bore = 6.0,
    die_len = 18.0,
    die_holes = 4
) {
    // 17-4 PH Stainless Progressive Compression Shaft
    difference() {
        union() {
            cylinder(h = auger_len, d1 = root_d_start, d2 = root_d_end);
            // Helical compression flighting (simulated via stacked swept discs for manifold STL)
            for (z = [0 : 1.5 : auger_len - 4]) {
                t = z / auger_len;
                pitch_angle = z * (360 / (24 - 10 * t));
                rotate([0, 0, pitch_angle])
                translate([0, 0, z])
                linear_extrude(height = 2.2)
                intersection() {
                    circle(d = outer_d);
                    translate([root_d_start/2 - 1, -outer_d/2])
                        square([outer_d, outer_d]);
                }
            }
        }
        // Keyway drive bore at z=0
        translate([0, 0, -1]) cylinder(h = 16, d = 6.0);
    }

    // Tungsten-Carbide (WC-Co) Heated Ring Die positioned at discharge end
    translate([0, 0, auger_len + 2])
    difference() {
        cylinder(h = die_len, d = barrel_id + 12);
        for (i = [0 : die_holes - 1]) {
            angle = i * (360 / die_holes);
            rotate([0, 0, angle])
            translate([6.2, 0, -1]) {
                // 30-deg entry countersink + 4.5:1 compression land
                cylinder(h = 4.5, d1 = 8.4, d2 = die_bore);
                translate([0, 0, 4.0]) cylinder(h = die_len + 2, d = die_bore);
            }
        }
    }
}

// --- MODULE 2: THOMAS G. COLEMAN FLUIDIC VORTEX AMPLIFIER & COANDA COLLAR ---
module coleman_vortex_amplifier(
    chamber_d = 46.0,
    chamber_h = 12.0,
    supply_d = 8.0,
    control_d = 4.5,
    exit_d = 10.0
) {
    difference() {
        // Outer Graphene-Coated Inconel 625 Housing
        cylinder(h = chamber_h + 6, d = chamber_d + 10, center = true);
        
        // Internal Pancake Vortex Chamber
        cylinder(h = chamber_h, d = chamber_d, center = true);
        
        // Radial Supply Port (90C Cavitated Cold Steam + Pyrolysis Smoke/Dust)
        translate([chamber_d/2 + 2, 0, 0])
        rotate([0, 90, 0])
        cylinder(h = 16, d = supply_d, center = true);
        
        // Tangential Control Port (High-Temp Coanda Exhaust Pulse -> Swirl Inducer)
        translate([0, chamber_d/2 - control_d/2, 0])
        rotate([0, 90, 0])
        cylinder(h = chamber_d + 16, d = control_d, center = true);
        
        // Axial Vortex Core Exit Port -> 33.6 kV Corona & Opposed-Piston Intake
        cylinder(h = chamber_h + 12, d = exit_d, center = true);
    }
}

// Render Assembly Preview (Offset for clear inspection)
translate([-35, 0, 0]) pelletizer_auger_and_die();
translate([35, 0, 20]) coleman_vortex_amplifier();
