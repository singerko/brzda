// =====================================================================
//  Model: U-tvarovy vrut + spodna doska s valcom
//  Dva diely sa spajaju realnym zavitom (zaskrutkovanie).
//  Jednotky: milimetre (1 cm = 10 mm)
//  Kniznica: BOSL2 (threading)
// =====================================================================

include <BOSL2/std.scad>
include <BOSL2/threading.scad>

// ---------------------------------------------------------------------
//  PARAMETRE  (vsetko v mm)
// ---------------------------------------------------------------------
body_w       = 30;     // sirka tela (3 pruhy po 2cm = 6 cm)
body_d       = 30;     // hlbka tela (3 pruhy po 2cm = 6 cm)
body_h       = 15;     // celkova vyska tela (3 cm)

slot_w       = 18;     // sirka horneho vyrezu (2 cm)
slot_depth   = 10;     // hlbka horneho vyrezu (1 cm) -> dno zostava 2 cm

screw_d      = 20;     // menovity priemer zavitu = 2 cm
screw_len    = 15;     // dlzka zavitu pod telom (2 cm)
pitch        = 2.5;    // stupanie zavitu (mm) - hrubsi, vhodny pre tlac

wall         = 3;      // hrubka steny valca (3 mm)
cyl_h        = 15;     // vyska valca na doske (2 cm)

plate_t      = 4;      // hrubka spodnej dosky (mm)
plate_size   = 40;     // strana stvorcovej dosky (mm)

clearance    = 0.4;    // vola medzi vonk. a vnut. zavitom (pre tlac)

gap          = 15;     // medzera medzi dielmi v "preview" zobrazeni

$fn          = 64;     // hladkost oblych ploch

// ---------------------------------------------------------------------
//  Co vyrenderovat:
//    "both"   = oba diely vedla seba (nahlad)
//    "top"    = iba U-vrut (orientovany na tlac)
//    "bottom" = iba doska s valcom
// ---------------------------------------------------------------------
part = "both";

// =====================================================================
//  HORNY DIEL  - U-tvarovy vrut
//   - kvader body_w x body_d x body_h
//   - horny vyrez (slot) siroky slot_w, hlboky slot_depth, cez celu hlbku
// =====================================================================
module u_body() {
    difference() {
        // plne telo, spodok na z=0
        translate([0, 0, body_h/2])
            cube([body_w, body_d, body_h], center=true);

        // horny vyrez - uprostred sirky, cez celu hlbku, zhora
        translate([0, 0, body_h - slot_depth/2 + 0.01])
            cube([slot_w, body_d + 2, slot_depth + 0.02], center=true);
    }
}

module top_part() {
    union() {
        u_body();
        // zavitova skrutka vycnievajuca SMEROM DOLE z tela
        translate([0, 0, -screw_len])
            threaded_rod(
                d        = screw_d,
                l        = screw_len + 0.5,
                pitch    = pitch,
                $fn      = 64,
                anchor   = BOTTOM,
                internal = false,
                bevel1   = true,
                blunt_start = false
            );
    }
}

// =====================================================================
//  SPODNY DIEL  - doska + valec so zavitovou dierou
// =====================================================================
module bottom_part() {
    difference() {
        union() {
            translate([0, 0, plate_t/2])
                cube([plate_size, plate_size, plate_t], center=true);
            translate([0, 0, plate_t])
                cylinder(h = cyl_h, d = screw_d + 2*wall);
        }
        translate([0, 0, plate_t - 0.01])
            threaded_rod(
                d        = screw_d + clearance,
                l        = cyl_h + 0.02,
                pitch    = pitch,
                $fn      = 64,
                internal = true,
                anchor   = BOTTOM,
                bevel2   = true,
                blunt_start = false
            );
    }
}

// =====================================================================
//  VYSTUP
// =====================================================================
if (part == "both") {
    translate([-(plate_size/2 + gap), 0, screw_len])
        top_part();
    translate([(plate_size/2 + gap), 0, 0])
        bottom_part();
}
else if (part == "top") {
    // pre tlac: telo skrutkou NAHOR, plocha (vyrezana) strana na podlozke
    rotate([180, 0, 0])
        translate([0, 0, -body_h])
            top_part();
}
else if (part == "bottom") {
    bottom_part();
}
