// ============================================================================
// COOL POWER CORE (CPC-Mk3.7) - PARAMETRIC HARDWARE CAD (OPENSCAD)
// Module 1: Annular Counter-Flow Pyrolysis Retort (Ø68mm x 220mm, 0.115 m² Fins)
// Module 2: 8W Y-TZP Zirconia Ceramic Conical Micro-Mill (D90 <= 25 µm)
// Units: Millimeters (mm) | Remediation-Only Architecture
// ============================================================================

$fn = 72;

// --- MODULE 1: ANNULAR PYROLYSIS RETORT WITH GRAPHENE-COATED EXHAUST FINS ---
module pyrolysis_retort(
    bore_d = 68.0,
    wall_t = 3.0,
    height = 220.0,
    jacket_od = 96.0,
    fin_count = 24,
    fin_t = 1.2,
    aerogel_t = 15.0
) {
    outer_shell_d = jacket_od + 2 * aerogel_t;

    difference() {
        union() {
            // Inner 316L SS / YSZ-lined Pyrolysis Chamber Wall
            cylinder(h = height, d = bore_d + 2 * wall_t);

            // Outer Exhaust Jacket Wall
            difference() {
                cylinder(h = height, d = jacket_od);
                translate([0, 0, -1])
                    cylinder(h = height + 2, d = jacket_od - 4.0);
            }

            // 24 Longitudinal Heat-Transfer Fins (Graphene-Coated Inconel/SS)
            for (i = [0 : fin_count - 1]) {
                rotate([0, 0, i * (360 / fin_count)])
                    translate([bore_d/2 + wall_t - 0.5, -fin_t/2, 10])
                        cube([ (jacket_od - bore_d)/2 - wall_t - 1.5, fin_t, height - 20 ]);
            }

            // Top & Bottom Mounting Flanges
            cylinder(h = 8, d = outer_shell_d + 12);
            translate([0, 0, height - 8])
                cylinder(h = 8, d = outer_shell_d + 12);
        }

        // Central Pellet Bed Cavity (0.798 L Active Volume)
        translate([0, 0, -1])
            cylinder(h = height + 2, d = bore_d);

        // Exhaust Gas Inlet Port (Lower Tangent, 550°C Split)
        translate([jacket_od/2 - 4, 0, 24])
            rotate([0, 90, 0])
                cylinder(h = 28, d = 16);

        // Exhaust Gas Outlet Port (Upper Tangent, 190°C to Reservoir)
        translate([-(jacket_od/2 + 24), 0, height - 24])
            rotate([0, 90, 0])
                cylinder(h = 28, d = 16);

        // Syngas / Volatile Smoke Extraction Port (Top Side)
        translate([0, bore_d/2 - 2, height - 18])
            rotate([-90, 0, 0])
                cylinder(h = 35, d = 12);
    }
}

// --- MODULE 2: 8W Y-TZP ZIRCONIA CERAMIC CONICAL MICRO-MILL ---
module zirconia_micromill(
    housing_od = 64.0,
    housing_h = 75.0,
    cone_top_d = 38.0,
    cone_bot_d = 18.0,
    cone_h = 36.0,
    flute_count = 16
) {
    union() {
        // Outer Aluminum/SS Mill Housing with Venturi Discharge Plenum
        difference() {
            cylinder(h = housing_h, d = housing_od);
            translate([0, 0, 18])
                cylinder(h = housing_h, d = cone_top_d + 1.2);
            // Lower Powder Collection Plenum
            translate([0, 0, 6])
                cylinder(h = 14, d = 44.0);
            // Tangential Venturi Aspiration Outlet to 90°C Cold-Steam Intake
            translate([16, -8, 12])
                rotate([0, 90, 0])
                    cylinder(h = 25, d = 10.0);
            // Drive Shaft Bore
            translate([0, 0, -1])
                cylinder(h = 25, d = 10.0);
        }

        // Rotating Y-TZP Ceramic Conical Burr (Illustrated Elevated for Clarity)
        translate([0, 0, 22]) {
            difference() {
                cylinder(h = cone_h, d1 = cone_bot_d, d2 = cone_top_d);
                translate([0, 0, -1])
                    cylinder(h = cone_h + 2, d = 10.0);
            }
            // Progressive Shear Flutes
            for (i = [0 : flute_count - 1]) {
                rotate([0, 0, i * (360 / flute_count)])
                    translate([cone_bot_d/2 - 0.5, -0.6, 2])
                        rotate([0, -15, 0])
                            cube([2.2, 1.2, cone_h - 4]);
            }
        }
    }
}

// --- ASSEMBLY RENDER ---
pyrolysis_retort();
translate([135, 0, 0])
    zirconia_micromill();
