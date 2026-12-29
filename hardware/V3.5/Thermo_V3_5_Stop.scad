// THERMO V3.5-night. PCB end stop, mm. Derived from exact V3.4 released mesh.
// View inside rear, USB upper +Y; Z=0 outside bottom, X horizontal.
part="rear"; test="none"; $fn=48;
esp_x=18.5; usb_inner_y=44.8; length_clear=29.0;
stop_inner_y=usb_inner_y-length_clear; // 15.8
stop_th=2.0; stop_z=7.1; // touches PCB edge only; no pressure on top
module blk(x1,x2,y1,y2,z1,z2){translate([x1,y1,z1])cube([x2-x1,y2-y1,z2-z1]);}
module rear34(){import("CAD_reference_do_not_print/thermo_rear_V3_4_Wired.stl");}
module new_stops(){
 // Two separate end-stop pads; keep middle antenna area open.
 // Wire-tether at X6..12 must remain unaltered.
 for(x=[12.5,22.1])blk(x,x+2.4,stop_inner_y-stop_th,stop_inner_y,1.98,stop_z);
}
// Remove only the old V3.4 regulator supports above the rear floor, preserving everything else.
module old_regulator_support_cut(){
  for(x=[-36,-10])blk(x-.01,x+2.01,8.99,26.01,2,5.21);
  for(x=[-33,-13],y=[11,22])blk(x-.01,x+2.01,y-.01,y+2.01,2,3.69);
}
module base35(){difference(){rear34();old_regulator_support_cut();}}
module regulator35(){
  // Nominal internal rectangle X -31..-13, Y11..23: exact 18x12 mm.
  // 17x11x4 measured module can sit at z3.7..7.7 with 0.5 mm/side nominal clearance.
  for(x=[-33,-13])difference(){
    blk(x,x+2,11,23,1.98,5.2);
    for(y=[14,20])blk(x-.1,x+2.1,y-1.6,y+1.6,2.5,4.3);
  }
  for(x=[-30.5,-15.5],y=[11.5,20.5])blk(x,x+2,y,y+2,1.98,3.7);
  // Four tabs define longitudinal clear 12 mm while preserving a middle cable opening.
  for(x=[-30.5,-16],y=[9,23])blk(x,x+2.5,y,y+2,1.98,5.1);
}
module rear35(){union(){base35();new_stops();regulator35();}}
module regulator_coupon(){
 translate([22,-17,0])intersection(){rear35();blk(-36.5,-7.5,8,26.5,0,12);}
}
module regulator_measured(){blk(-30.5,-13.5,11.5,22.5,3.7,7.7);}
module regulator_wire_envelopes(){
 // Example cable corridor across the centers of the end tabs above the support plane.
 blk(-24,-20,6,11.4,3.8,7.2);
 blk(-24,-20,22.6,28,3.8,7.2);
}

module coupon(){
 // 33.6 mm deep sample: complete new stops, USB opening, original side rails.
 translate([-esp_x,-30.8,0])intersection(){rear35();blk(4,35,13.5,47.1,0,15);}
 translate([26,0,0])difference(){cube([18,18,2.2]);translate([9,9,-.1])cylinder(d=8.3,h=2.4);}
}
module actual_pcb28(){blk(esp_x-9,esp_x+9,16.3,44.3,5.7,7.3);}
module actual_board28(){blk(esp_x-9,esp_x+9,16.3,44.3,5.7,10.8);}
module carrier(){translate([0,0,13])import("source/carrier_gc9a01_demo.stl");}
module panel(){translate([0,0,36.4])rotate([180,0,0])import("source/panel_service_V3_2_P44_H94.stl");}
module ring(){translate([-9,0,40.8])rotate([180,0,0])import("source/ring_service.stl");}
module retainer(){translate([-9,0,28.6])rotate([180,0,0])import("source/retainer_V3_1_R44p5.stl");}
module trim(){translate([-9,0,16])import("source/trim_V3_2_H23p2.stl");}
if(part=="rear")rear35();
if(part=="coupon")coupon();
if(part=="regulator_coupon")regulator_coupon();
if(part=="assembly"){color("#54606a")rear35();color("#25877e")actual_pcb28();}
if(part=="check"){
 if(test=="pcb")intersection(){actual_pcb28();rear35();}
 if(test=="board")intersection(){actual_board28();rear35();}
 if(test=="board_old")intersection(){actual_board28();rear34();}
 if(test=="stop_board")intersection(){actual_board28();new_stops();}
 if(test=="stop_carrier")intersection(){new_stops();carrier();}
 if(test=="stop_panel")intersection(){new_stops();panel();}
 if(test=="stop_ring")intersection(){new_stops();ring();}
 if(test=="stop_retainer")intersection(){new_stops();retainer();}
 if(test=="stop_trim")intersection(){new_stops();trim();}
 if(test=="new_added_outside_cradles")difference(){rear35();rear34();new_stops();regulator35();}

 if(test=="board_carrier")intersection(){actual_board28();carrier();}
 if(test=="tether")intersection(){new_stops();blk(6,12,13.8,18.2,1.98,5.6);}
 if(test=="old_removed_outside_reg")difference(){rear34();rear35();old_regulator_support_cut();}
 if(test=="regulator_measured")intersection(){regulator_measured();rear35();}
 if(test=="regulator_carrier")intersection(){regulator_measured();carrier();}
 if(test=="regulator_new_cradle_carrier")intersection(){regulator35();carrier();}
 if(test=="regulator_wires")intersection(){regulator_wire_envelopes();rear35();}
 if(test=="regulator_wires_carrier")intersection(){regulator_wire_envelopes();carrier();}

}
