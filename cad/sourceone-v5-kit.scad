// TBS Source One V5 FPV accessories. Dimensions in mm.
// Select a part and render (F6) before exporting STL.
part = "stack-shroud"; // [armor-514,stack-shroud,stack-shroud-front,stack-shroud-rear,slim-cover-left,slim-cover-right,clip-cover-left,clip-cover-right,shroud-accent-left,shroud-accent-right,phoenix2-cradle,wire_right,wire_left,camera-tilt-gauge,sma,elrs,petg-motor-skidz,tpu-skidz-pad,antenna]
camera_width = 19.05;       // Inside distance between the screw seats
camera_screw_d = 2.5;
camera_rail_thickness = 3.4;
camera_post_bore = 5.0;     // Snug nominal bore for 5 mm posts
camera_post_pitch = 19;     // Center distance between the nose posts
camera_pivot_setback = 10.75; // Rearward from the front post axis
camera_pivot_height = 10.95;   // Above the nose plate
camera_up_tilt = 15;
clip_usb_side = "left";    // [right,left,both]
standoff_bore = 5.35;
rear_post_pitch = 22;      // Use 19.47 for the measured outer rear posts
shroud_post_bore = 5.85;
shroud_tail = -47.55;
shroud_top = 32.15;
sma_d = 6.55;
sma_panel = 3.2;
sma_up_tilt = 30;
sma_face_setback = 28.1; // Extend the outlet aft for a 50 mm pigtail
receiver_width = 14.5; // Including heat shrink
receiver_length = 24;
wire_start = -65;          // Distances along the arm measured from the motor axis
wire_end = -20;
wire_floor = 1.5;
wire_mouth_flare = .22;    // Extra clearance around the bore at both ends
$fn = 64;
e = 0.03;

module rounded_polygon(points,r) {
    offset(r=r,$fn=32) offset(delta=-r) polygon(points);
}

module slab(points, height, z=0) {
    translate([0,0,z]) linear_extrude(height) polygon(points);
}

module post_holes(pitch, h) {
    for (s=[-1,1])
        translate([s*pitch/2,0,-e]) cylinder(d=standoff_bore,h=h+2*e);
}

module post_rings(pitch, h, outer=8.7) {
    for (s=[-1,1])
        translate([s*pitch/2,0,0]) cylinder(d=outer,h=h);
}

// Full-height post supports have lens relief on their inward faces.
camera_sleeve_height = 22.45;
module cheek_profile() {
    rounded_polygon([[-25,2.0],[-25,15],[-22.4,19.5],[-17.5,22.4],
                     [-10.5,22.4],[-7.8,19.5],[-4.6,9.0],[-3.4,7.15],
                     [.35,7.15],[.35,0],[-22.6,0]],1.15);
}

module camera_sleeve_profile(clearance=0) {
    // A slim lens-side wall leaves room for the wide-angle lens.
    hull() {
        circle(r=3.4-clearance);
        translate([.9,0]) circle(r=3.1-clearance);
    }
}

module camera_post_sleeve() {
    translate([camera_post_pitch/2,0,0]) union() {
        hull() {
            translate([0,0,4.35]) linear_extrude(.1) camera_sleeve_profile();
            intersection() {
                hull() {
                    cylinder(r=4.93,h=.45);
                    translate([0,0,.65]) cylinder(r=5.1,h=2.2);
                }
                translate([-3.4,-6,-e]) cube([10,12,3]);
            }
        }
        translate([0,0,4.3]) linear_extrude(camera_sleeve_height-4.8)
            camera_sleeve_profile();
        hull() {
            translate([0,0,camera_sleeve_height-.55])
                linear_extrude(.1) camera_sleeve_profile();
            translate([0,0,camera_sleeve_height-.05])
                linear_extrude(.05) camera_sleeve_profile(.15);
        }
    }
}

module camera_side() {
    camera_post_sleeve();
    // Blend the side wall into the sleeve along its rear surface.
    translate([camera_width/2+.42,0,0]) rotate([90,0,90])
        linear_extrude(camera_rail_thickness-.42)
            rounded_polygon([[-9.5,6.6],[-1.95,6.6],[-1.95,22.12],
                             [-10.8,22.12],[-11.35,19.05],[-8.75,13.4]],.75);
    // The heel extends across the post axis. Its full width enters the sleeve.
    translate([camera_width/2,0,0]) rotate([90,0,90]) intersection() {
        // Bound the bevel to the concave profile so it cannot form a thin fin.
        linear_extrude(camera_rail_thickness) cheek_profile();
        union() {
            linear_extrude(camera_rail_thickness-.55) cheek_profile();
            hull() {
                translate([0,0,camera_rail_thickness-.6])
                    linear_extrude(.08) cheek_profile();
                translate([0,0,camera_rail_thickness-.06])
                    linear_extrude(.06) offset(delta=-.48) cheek_profile();
            }
        }
    }
}

module chamfered_post_hole(d,h) {
    translate([0,0,-e]) cylinder(d=d,h=h+2*e);
    translate([0,0,-e]) cylinder(d1=d+1.0,d2=d,h=.82);
    translate([0,0,h-.8]) cylinder(d1=d,d2=d+1.0,h=.82);
}

module pointed_screw_hole(d,h) {
    r=d/2;
    translate([0,0,0]) rotate([90,0,90])
        linear_extrude(h) union() {
            circle(d=d);
            polygon([[-.707*r,.707*r],[.707*r,.707*r],[0,1.4143*r]]);
        }
}

module camera_lens_relief() {
    // The barrel passes between the nose posts through the supported tilt range.
    translate([0,-camera_pivot_setback,camera_pivot_height]) hull()
        for (tilt=[0,20]) rotate([tilt,0,0])
            translate([0,5.9,0]) rotate([-90,0,0])
                cylinder(d=14.45,h=7.65);
}

module phoenix2_cradle() {
    difference() {
        union() {
            for (hand=[-1,1]) scale([hand,1,1]) camera_side();
            hull() for (hand=[-1,1])
                translate([hand*camera_post_pitch/2,0,0]) cylinder(r=3.75,h=3.25);
        }
        for (hand=[-1,1]) translate([hand*camera_post_pitch/2,0,0]) {
            chamfered_post_hole(camera_post_bore,camera_sleeve_height);
        }
        camera_lens_relief();
        // One common axis through the two side walls sets the camera tilt.
        translate([-17,-camera_pivot_setback,camera_pivot_height])
            pointed_screw_hole(camera_screw_d,34);
    }
}

module camera_tilt_gauge() {
    linear_extrude(4.2)
        polygon([[0,0],[33,0],[33,3+33*tan(camera_up_tilt)],[0,3]]);
}

module rear_base(pitch,h,outer=9.9,bridge=4.1) {
    post_rings(pitch,h,outer);
    slab([[-pitch/2,-3.1],[pitch/2,-3.1],[pitch/2,3.25],[-pitch/2,3.25]],bridge);
}

module sma_face() {
    translate([0,sma_face_setback,8.8])
        rotate([sma_up_tilt,0,0]) children();
}

module sma_side_gusset() {
    // Smooth ribs carry load from the bulkhead into the post collar.
    stations=[
        [rear_post_pitch/2+.9,2.1,.4,11.6,3.8],
        [rear_post_pitch/2+.65,9.3,.75,11.1,3.15],
        [rear_post_pitch/2-.6,15.8,2.4,11.2,3.0],
        [7.05,sma_face_setback-4.9,4.2,11.75,3.15]
    ];
    for(i=[0:len(stations)-2])
        hull() for(j=[i,i+1])
            let(p=stations[j]) rear_blend_node(p.x,p.y,p.z,p[3],p[4],.8);
}

module sma() {
    difference() {
        union() {
            hull() for(side=[-1,1])
                rear_blend_node(side*rear_post_pitch/2,0,0,4.45,4.5,.65);
            for(side=[-1,1]) {
                rear_blend_node(side*rear_post_pitch/2,0,0,12,6.0,.8);
                scale([side,1,1]) sma_side_gusset();
            }
            hull() {
                for(side=[-1,1])
                    rear_blend_node(side*(rear_post_pitch/2-1.4),3.45,.3,5.3,3.35,.6);
                // Wider boss with radiused lips and the stock panel thickness.
                sma_face() rotate([-90,0,0])
                    rear_blend_node(0,0,0,sma_panel,9.4,.7);
            }
        }
        post_holes(rear_post_pitch,15);
        sma_face() {
            translate([0,-7,0]) rotate([-90,0,0])
                cylinder(d=sma_d,h=14);
            // The washer bears on the flat back of the SMA face.
            translate([0,e,0]) rotate([90,0,0]) cylinder(d=11.7,h=30.25);
        }
    }
}

module receiver() {
    w = receiver_width+12.2;
    first = 3;
    last = first+receiver_length;
    difference() {
        union() {
            rear_base(20,8);
            slab([[-10,-1],[10,-1],[w/2,4],[w/2,last-4],
                  [w/2-3.35,last],[-w/2+3.35,last],[-w/2,last-4],[-w/2,4]],2.9);
            for (s=[-1,1]) scale([s,1,1])
                translate([receiver_width/2,first,0])
                    cube([2.3,receiver_length-3.5,5.7]);
        }
        post_holes(20,8);
        for (s=[-1,1], p=[0.30,0.66])
            translate([s*(receiver_width/2+3.6),first+receiver_length*p,-e])
                linear_extrude(4)
                    hull() for(y=[-.86,.86])
                        translate([0,y]) circle(d=2.08,$fn=32);
    }
}

// Arm X stations measured from the motor center along its radial axis.
// The tape sole is on the print bed and on the arm in use.
function arm_low(x) = -4.53-0.0044*x;
function arm_high(x) = 2.83-0.0553*x;

function arm_mid(x) = (arm_low(x)+arm_high(x))/2;

// Each section lies on the taper centerline. Only the full, smooth sole touches tape.
module wire_station(x) {
    translate([x,arm_mid(x),0]) rotate([90,0,90])
        linear_extrude(.06,center=true) children();
}

module wire_outer(x,relief=0) {
    foot=(arm_high(x)-arm_low(x))/2-.27;
    shoulder=max(5.2,foot+.65);
    wire_station(x) rounded_polygon([
        [-foot+.24,0],[foot-.24,0],[foot+.54,.50],[shoulder,1.30],
        [shoulder,3.6],[shoulder-.4,4.45-relief/2],[1.7,7.55-relief],
        [.85,7.8-relief],[-.85,7.8-relief],[-1.7,7.55-relief],
        [-shoulder+.4,4.45-relief/2],[-shoulder,3.6],[-shoulder,1.30],
        [-foot-.54,.50]],.25);
}

module wire_cavity(x,flare=0) {
    // The pitched shoulders meet at a short bridge over the straight bore.
    wire_station(x) offset(r=flare,$fn=32) rounded_polygon([
        [-3.36,wire_floor],[3.36,wire_floor],[3.72,wire_floor+.36],
        [3.72,3.28],[1.04,5.95],[-1.04,5.95],[-3.72,3.28],
        [-3.72,wire_floor+.36]],.27);
}

module wire_guard() {
    // The shallow saddle accepts the existing shoe tie, 34 mm inboard of the motor.
    stations=[[wire_start+.03,.20],[wire_start+2.3,0],[-37,0],
              [-36.2,.47],[-31.8,.47],[-31,0],[wire_end-2.3,0],[wire_end-.03,.20]];
    bore=[[wire_start-e,wire_mouth_flare],[wire_start+1.5,0],
          [wire_end-1.5,0],[wire_end+e,wire_mouth_flare]];
    difference() {
        union() for(i=[0:len(stations)-2])
            hull() for(k=[i,i+1]) wire_outer(stations[k][0],stations[k][1]);
        for(i=[0:len(bore)-2])
            hull() for(k=[i,i+1]) wire_cavity(bore[k][0],bore[k][1]);
    }
}

// Closed eyelets hold the two stems of a single centered T antenna.
antenna_eye_bore = 3.55;
antenna_eye_spacing = 27;
antenna_station = 24.6;
antenna_height = 4.8;
antenna_eye_width = 4.65;

module antenna_eye(cut=false) {
    translate([antenna_eye_spacing/2,antenna_station,antenna_height])
        rotate([0,90,0])
            cylinder(d=cut ? antenna_eye_bore : 7.55,
                     h=antenna_eye_width+(cut ? 2*e : 0),center=true);
}

module antenna_branch() {
    stations=[[rear_post_pitch/2,0,3.55],[rear_post_pitch/2+1.25,5.3,2.8],[14.55,11.5,2.5],
              [15.2,17,2.5],[14.45,21.45,2.65],
              [antenna_eye_spacing/2,antenna_station,2.8]];
    linear_extrude(4.35)
        for(i=[0:len(stations)-2]) hull() for(k=[i,i+1])
            translate([stations[k][0],stations[k][1]])
                circle(r=stations[k][2],$fn=40);
}

module antenna() {
    collar_height=5.75;
    difference() {
        union() {
            intersection() {
                post_rings(rear_post_pitch,collar_height,10.2);
                // The two front flats clear the VTX case and leave the jack open.
                translate([-18,-3.65,-e]) cube([36,12,7]);
            }
            // Keep the 50 mm VTX pigtail lane open above the low crossbar.
            hull() for(side=[-1,1])
                rear_blend_node(side*rear_post_pitch/2,4.35,0,2.35,2.7,.48);
            for(side=[-1,1]) scale([side,1,1]) {
                antenna_branch();
                antenna_eye();
            }
        }
        // A central lead-in clears the shoulder of the rear-facing connector.
        translate([0,0,-e]) linear_extrude(collar_height+2*e)
            rounded_polygon([[-6.85,-5],[6.85,-5],[6.85,-2.0],
                             [5.45,.12],[-5.45,.12],[-6.85,-2.0]],.28);
        post_holes(rear_post_pitch,collar_height);
        for(side=[-1,1]) scale([side,1,1]) antenna_eye(true);
    }
}

if(part=="phoenix2-cradle") phoenix2_cradle();
if(part=="camera-tilt-gauge") camera_tilt_gauge();
if(part=="sma") sma();
if(part=="elrs") receiver();
if(part=="wire_right") translate([47.5,0,0]) wire_guard();
if(part=="wire_left") translate([47.5,0,0]) mirror([0,1,0]) wire_guard();
if(part=="antenna") antenna();

// Installed frame coordinates, millimeters. Each solid flank receives two
// separate cuts: a framed service window and an oblique forward intake.
module flank_section(y,inner,outer,low) {
    translate([0,y,0]) rotate([90,0,0]) linear_extrude(.04,center=true)
        rounded_polygon([[inner,low+.85],[inner+1,low],[outer-1.4,low],
                         [outer,low+2.55],[outer,24.7],[outer-1.75,shroud_top],
                         [inner+.75,shroud_top],[inner,shroud_top-1]],.5);
}

module flank() {
    // Taper both ends around the arm roots and the propeller sweeps.
    rows=[[shroud_tail+.02,18.4,23.6,12.1],[-40,18.1,25.4,9.4],
          [-29,20.0,27.15,8.05],[-22.45,23.85,29.1,7.68],
          [21.9,23.85,29.5,7.68],[28,18.45,30.8,8.25],
          [35.9,16.75,29.85,10.2]];
    for(i=[0:len(rows)-2]) hull() for(k=[i,i+1])
        flank_section(rows[k][0],rows[k][1],rows[k][2],rows[k][3]);
}

module shroud_usb() {
    translate([16,0,0]) rotate([90,0,90]) linear_extrude(18)
        rounded_polygon([[-9.5,19.1],[-7.4,17.05],[7.4,17.05],[9.5,19.1],
                         [9.5,27.9],[7.4,29.95],[-7.4,29.95],[-9.5,27.9]],.85);
}

module shroud_wire_exits() {
    // Each motor bundle gets a low notch so the USB opening stays covered.
    for (end=[-1,1])
        translate([16,end*14.9,0]) rotate([90,0,90]) linear_extrude(18)
            rounded_polygon([[-5.15,6.0],[5.15,6.0],[5.15,11.45],
                             [3,13.75],[-3,13.75],[-5.15,11.45]],.75);
}

module inlet_station(y,x,z,w,h) {
    translate([x,y,z]) rotate([90,0,0]) linear_extrude(.10,center=true)
        rounded_polygon([[-w/2,-h/2],[w/2,-h/2],[w/2,h*.04],
                         [w*.16,h/2],[-w*.33,h/2],[-w/2,h*.22]],1.05);
}

module scoop_airway() {
    // The outer face and its USB surround stay intact. The passage turns
    // diagonally inward and opens into the stack bay behind the front posts.
    stations=[[36.8,23.05,20.55,7.25,12.0],[33,22.6,20.25,7.6,12.1],
              [28.7,20,19.7,7.2,11.7],[23.2,15.3,19.1,7.4,11.2]];
    for(i=[0:len(stations)-2]) hull() for(k=[i,i+1])
        inlet_station(stations[k][0],stations[k][1],stations[k][2],
                      stations[k][3],stations[k][4]);
}

module upper_node(x,y,r) {
    translate([x,y,shroud_top-4.1]) cylinder(r=r,h=4.1);
}

rear_brace_base = 7.0;
rear_brace_height = 4.85;

module rear_blend_node(x,y,bottom,top,radius,roundover=.65) {
    translate([x,y,bottom+roundover]) rotate_extrude($fn=36)
        intersection() {
            offset(r=roundover,$fn=16)
                square([radius-roundover,top-bottom-2*roundover]);
            translate([0,-roundover])
                square([radius+e,top-bottom+e]);
        }
}

module rear_post_boss() {
    rear_blend_node(10,-42.883,rear_brace_base,
                    rear_brace_base+rear_brace_height,5.15);
}

module lower_rear_brace() {
    // Rounded lofts enlarge the wing roots. The low crosspiece still gives
    // the upper power leads a clear path and grows from both sides of the bed.
    intersection() {
        union() for(hand=[-1,1]) scale([hand,1,1]) {
            hull() {
                rear_blend_node(22.0,-46.1,10.7,13.22,1.7,.48);
                rear_blend_node(22.7,-41.6,8.5,13.02,2.65);
                rear_blend_node(22.65,-37.2,8.65,13.02,2.75);
                rear_post_boss();
            }
            hull() {
                rear_post_boss();
                rear_blend_node(5.6,-39.1,7.0,11.85,3.2);
            }
            hull() {
                rear_blend_node(5.6,-39.1,7.0,11.85,3.2);
                rear_blend_node(0,-35.85,7.0,11.85,3.45);
            }
        }
        translate([-30,shroud_tail,6.5]) cube([60,19,10]);
    }
}

module cross_braces() {
    lower_rear_brace();
    for(hand=[-1,1]) scale([hand,1,1]) {
        hull() { upper_node(24.05,18.35,4.7); upper_node(9.5,32.883,5.1); }
        hull() { upper_node(9.5,32.883,5.1); upper_node(0,42.6,3.6); }
    }
}

// The nose side walls overlap the outside of the camera cheeks. The inward
// returns follow the carbon plates along the harness between camera and stack.
module nose_wall_section(row,section) {
    y=row[0]; inner=row[1]; outer=row[2]; lip=row[3]; low=row[4]; high=row[5];
    wall=[[inner,low+.7],[inner+.5,low],[outer-1.05,low],[outer,low+1.7],
          [outer,high-1.9],[outer-.7,high],[inner+.5,high],[inner,high-.7]];
    foot=[[lip,0],[inner+1.2,0],[inner+1.2,3.05],[inner,3.05],[lip,1.7]];
    profile=section==0 ? wall :
        [for(p=foot) [p[0],section==1 ? low+p[1] : high-p[1]]];
    translate([0,y,0]) rotate([90,0,0]) linear_extrude(.06,center=true)
        rounded_polygon(profile,section==0 ? .45 : .22);
}

module harness_wall() {
    stations=[[27.2,16.8,21.1,12.4,9.69,shroud_top],
              [33.3,15.85,19.6,11.3,9.69,shroud_top],
              [36.0,15.15,18.65,11.1,9.69,shroud_top],
              [44.8,12.5,16.45,10.9,9.69,shroud_top],
              [49.3,12.45,16.4,11.2,9.69,shroud_top],
              [51.4,13.52,16.65,13.46,9.69,shroud_top],
              [66.1,13.52,16.65,13.46,9.69,shroud_top],
              [68.65,13.52,16.42,13.46,10.35,31.7],
              [69.95,13.52,16.12,13.46,11.65,30.3],
              [70.35,13.52,15.95,13.46,12.5,29.3]];
    for (i=[0:len(stations)-2],section=[0:2]) hull() for(k=[i,i+1])
        nose_wall_section(stations[k],section);
}

module camera_driver_access() {
    // The large entry ends against the solid camera cheek and exposes its M2 screw.
    translate([12,76.883-camera_pivot_setback,9.55+camera_pivot_height])
        rotate([0,90,0]) cylinder(d=6.5,h=7);
}

module front_post_web() {
    // Both front feet seat on the nose plate, setting the USB window height.
    hull() {
        translate([9.5,32.883,9.55]) cylinder(r=4.72,h=shroud_top-9.55);
        translate([24.8,21.8,9.55]) cube([2.3,3.4,shroud_top-9.55]);
    }
}

module stack_shroud() {
    difference() {
        union() {
            cross_braces();
            for (hand=[-1,1]) scale([hand,1,1]) difference() {
                union() { flank(); front_post_web(); harness_wall(); }
                shroud_usb();
                shroud_wire_exits();
                scoop_airway();
                camera_driver_access();
            }
        }
        // The FT800 case occupies the center immediately behind the brace.
        translate([0,0,5.5]) linear_extrude(8.5)
            rounded_polygon([[-12.9,-50],[12.9,-50],[12.9,-46.65],[-12.9,-46.65]],.7);
        for(hand=[-1,1]) {
            translate([hand*9.5,32.883,9.55])
                chamfered_post_hole(shroud_post_bore,shroud_top-9.55);
            translate([hand*10,-42.883,rear_brace_base]) {
                chamfered_post_hole(shroud_post_bore,rear_brace_height);
                translate([0,0,rear_brace_height-e])
                    cylinder(d=shroud_post_bore,h=2);
            }
        }
    }
}

shroud_split_angle = atan(2);
shroud_split_plane = 28/sqrt(1.25);
shroud_accent_face = 2.3;
shroud_accent_overlap = 4.7;
shroud_accent_glue_gap = .12;

module shroud_joint_coordinates() {
    translate([0,0,-shroud_split_plane])
        rotate([shroud_split_angle,0,0]) stack_shroud();
}

module shroud_accent_envelope(glue_gap=0) {
    // The visible strip is narrow. Its sloped inner wings increase glue area.
    for(side=[-1,1]) scale([side,1,1])
        rotate([90,0,0]) linear_extrude(220,center=true)
            offset(delta=glue_gap)
                polygon([[-.05,-shroud_accent_overlap],[25.3,-shroud_accent_overlap],
                         [27.55,-shroud_accent_face],[60,-shroud_accent_face],
                         [60,shroud_accent_face],[27.55,shroud_accent_face],
                         [25.3,shroud_accent_overlap],[-.05,shroud_accent_overlap]]);
}

shroud_key_end = 7;

module shroud_joint_keys(clearance=0) {
    // Chamfered keys locate each accent inside the TPU side wall.
    for(side=[-1,1],end=[-1,1]) scale([side,1,end])
        translate([26.6,-10,0]) hull() {
            translate([0,0,2.1]) linear_extrude(.04)
                offset(r=.55+clearance) square([1.14,2.9],center=true);
            translate([0,0,shroud_key_end-.65]) linear_extrude(.04)
                offset(r=.55+clearance) square([1.14,2.9],center=true);
            translate([0,0,shroud_key_end-.04+clearance]) linear_extrude(.04)
                offset(r=.3+clearance) square([1.14,2.9],center=true);
        }
}

module print_split_shroud(direction) {
    difference() {
        translate([0,0,-shroud_accent_face-shroud_accent_glue_gap])
            intersection() {
                rotate([direction<0 ? 180 : 0,0,0]) difference() {
                    shroud_joint_coordinates();
                    shroud_accent_envelope(shroud_accent_glue_gap);
                    shroud_joint_keys(.22);
                }
                translate([-70,-110,0]) cube([140,220,130]);
            }
        // At the rear end of the joint, clear the small returns beside the wire exits.
        if (direction<0)
            for(side=[-1,1]) scale([side,1,1])
                translate([25.9,-3.15,-e]) cube([6.5,4.0,1.52]);
    }
}

module print_shroud_accent(side) {
    translate([0,0,shroud_key_end]) intersection() {
        shroud_joint_coordinates();
        union() {
            shroud_accent_envelope();
            shroud_joint_keys();
        }
        scale([side,1,1]) translate([0,-110,-10]) cube([70,220,20]);
    }
}

// Two rigid panels mount independently. The flat outside faces lie on the bed.
slim_cover_outer = 26.2;
slim_cover_wall = 1.8;
slim_cover_post_bore = 5.85;

module slim_cover_profile() {
    rounded_polygon([[-46,12.55],[-46,20.7],[-41.5,26.8],[-32,29.5],
                     [-14,31.25],[26.8,31.25],[37.8,29.5],[41.2,24.3],
                     [39.5,16.35],[34.3,13.45],[24,12.15],[19,12.15],
                     [16.4,14.4],[12.25,14.4],[9.3,12.15],[-9.3,12.15],
                     [-12.25,14.4],[-16.4,14.4],[-19,12.15],[-39,12.15]],1.15);
}

module slim_cover_mounts() {
    hull() {
        rear_blend_node(9.5,32.883,27.15,31.45,4.5,.55);
        rear_blend_node(23.55,32.4,26.0,30.85,2.52,.62);
    }
    intersection() {
        hull() {
            rear_blend_node(10,-42.883,7.5,12.0,4.55,.55);
            rear_blend_node(23.55,-39.55,11.9,17.05,2.52,.6);
        }
        // Keep the edge of the rear collar clear of the VTX housing.
        translate([0,-46.9,6]) cube([30,20,20]);
    }
}

module slim_cover_slot(y,z,length,height) {
    translate([19,y,z]) rotate([90,0,90]) linear_extrude(10)
        rounded_polygon([[-length/2,-height/2],[length/2,-height/2],
                         [length/2,height/2],[-length/2,height/2]],height/2-.14);
}

module slim_cover() {
    difference() {
        union() {
            translate([slim_cover_outer-slim_cover_wall,0,0])
                rotate([90,0,90]) linear_extrude(slim_cover_wall)
                    slim_cover_profile();
            slim_cover_mounts();
        }
        // Keep the original framed USB-C window. The other cuts are open vents.
        shroud_usb();
        for(z=[20,25.25]) slim_cover_slot(22.5,z,16.2,3.55);
        for(z=[19.5,24.65]) slim_cover_slot(-23.35,z,14.2,3.15);
        translate([9.5,32.883,27.15]) chamfered_post_hole(slim_cover_post_bore,4.3);
        translate([9.5,32.883,5]) cylinder(d=slim_cover_post_bore,h=28);
        translate([10,-42.883,7.5]) chamfered_post_hole(slim_cover_post_bore,4.5);
        translate([10,-42.883,5]) cylinder(d=slim_cover_post_bore,h=28);
    }
}

module print_slim_cover(hand) {
    translate([0,0,slim_cover_outer]) rotate([0,90*hand,0])
        scale([hand,1,1]) slim_cover();
}

// Partial PETG armor. Coordinates follow the frame, with the camera at +Y.
clip_cover_wall = 1.7;
clip_outer_build = 2.0; // Added outside the original skin.
clip_cover_lip = 1.6;
clip_cover_top = 31.8;
clip_cover_post_bore = 5.12;
clip_cover_mouth = 4.35;

// The two bends follow the arm roots and bring the ends in towards the posts.
module clip_cover_plan() {
    rounded_polygon([[-16,-55],[17.35,-55],[17.35,-42.2],[18.8,-30.7],[22.8,-28.6],[26.5,-25.5],
                     [27.85,-22.7],[27.85,22.7],[18.05,31.0],[15.65,40.5],
                     [15.65,66],[-16,66]],1.15);
}

module clip_cover_elevation() {
    // The lower edge blends both motor-wire exits directly into the shoulders.
    rotate([90,0,90]) linear_extrude(30)
        rounded_polygon([[-46,16.35],[-44.2,14.45],[-29.8,14.45],[-26.5,17.5],
                         [-24.3,17.5],[-20.1,13.95],[-12.0,13.95],[-9.2,10.15],
                         [9.2,10.15],[12.0,13.95],[20.1,13.95],
                         [24.7,17.1],[27.5,17.1],[31.9,14.5],
                         [37.6,13.4],[40.6,12.7],[57.5,12.7],[60.1,15.5],
                         [60.1,29.8],[58.05,clip_cover_top],[31.0,clip_cover_top],
                         [-20.25,clip_cover_top],[-23.2,29.3],[-25.9,29.3],
                         [-28.55,clip_cover_top],[-42.9,clip_cover_top],[-46,28.5]],.85);
}

module clip_cover_returns() {
    // Separate folded edges leave room to reach the stack and harness from above.
    translate([0,0,clip_cover_top-clip_cover_lip]) linear_extrude(clip_cover_lip)
        intersection() {
            clip_cover_plan();
            union() {
                rounded_polygon([[17.3,-45],[14.0,-42.5],[14.0,-38.9],[16.4,-35.6],
                                 [16.4,-29.3],[18.0,-27.1],[28,-27.1],[28,-45]],.85);
                rounded_polygon([[24.7,-21.5],[20.7,-18.0],[20.7,17.35],
                                 [24.55,21.6],[28,21.6],[28,-21.5]],1.05);
                // Join the stack return to the camera return along the front shoulder.
                rounded_polygon([[20.7,17],[16.4,26],[13.7,32.2],
                                 [17.6,33],[27.85,22.7],[27.85,17]],.85);
                // The front lip reaches across the cable only behind the camera cheeks.
                rounded_polygon([[16.0,29.9],[13.7,32.1],[13.7,34.4],[4.0,37.7],
                                 [.85,40.0],[.85,47.0],[3.1,48.7],[13.65,50.9],
                                 [13.65,56.9],[15.25,59.15],[27,59.15],[27,29.9]],.85);
            }
        }
}

module clip_cover_skin() {
    intersection() {
        clip_cover_elevation();
        union() {
            linear_extrude(clip_cover_top) difference() {
                offset(delta=clip_outer_build) clip_cover_plan();
                offset(delta=-clip_cover_wall) clip_cover_plan();
            }
            clip_cover_returns();
        }
    }
}

module clip_cover_mounts() {
    // A clip above the camera harness and a low rear clip below the receiver tray.
    hull() {
        rear_blend_node(9.5,32.883,25.8,clip_cover_top,4.1,.45);
        rear_blend_node(16.55,33.25,26.2,clip_cover_top,1.50,.4);
    }
    hull() {
        rear_blend_node(10,-42.883,7.4,12.52,4.05,.45);
        for(y=[-41.5,-39.0]) rear_blend_node(16.6,y,9.3,12.25,1.1,.35);
    }
    // The rear tab turns up outside the receiver tray to meet the vented wing.
    hull() {
        rear_blend_node(16.7,-41.3,9.4,16.6,1.15,.35);
        rear_blend_node(16.9,-38.9,11.3,17.9,1.15,.35);
    }
    // A short angled foot registers the USB opening against the front carbon plate.
    hull() {
        translate([13.05,32.883,9.7]) linear_extrude(.22)
            scale([1,1.65]) circle(r=.9,$fn=32);
        rear_blend_node(16.6,32.9,14.3,17.4,1.35,.35);
    }
}

module clip_cover_slot(x,y) {
    // Both jaws have a flared lead-in. The channel runs through the whole lip.
    translate([x,y,5]) linear_extrude(30) union() {
        circle(d=clip_cover_post_bore);
        rounded_polygon([[-14,-3.3],[-3.65,-3.05],[-1.65,-clip_cover_mouth/2],
                         [.15,-clip_cover_mouth/2],[.15,clip_cover_mouth/2],
                         [-1.65,clip_cover_mouth/2],[-3.65,3.05],[-14,3.3]],.3);
    }
}

module clip_cover_usb() {
    // Photo-based fit trial: shift toward the tail and raise the sill. The chamfered corners frame a 13 x 8 mm plug.
    translate([14,-9.7,25.15]) rotate([90,0,90]) linear_extrude(16)
        rounded_polygon([[-8,-3.3],[-7,-5.22],[-4.8,-5.6],[4.8,-5.6],[7,-5.22],
                         [8,-3.3],[8,3.8],[6.55,5.4],[-6.55,5.4],[-8,3.8]],.7);
}

module clip_cover_vents() {
    // Two exhaust slots forward of the rear post.
    translate([13,0,0]) rotate([90,0,90]) linear_extrude(17)
        for(slot=[[-35,22.0,8.0],
                  [-28.5,22.0,7.0]])
            translate([slot[0],slot[1]]) rotate(51) hull()
                for(end=[-1,1]) translate([end*(slot[2]-1.8)/2,0]) circle(d=1.8,$fn=32);
}

// Two staggered rows of hex ports in the rear half of the stack panel.
module clip_hex_ports(usb) {
    translate([22,0,0]) rotate([90,0,90]) linear_extrude(6+clip_outer_build)
        for(row=[0,1], col=[0:2]) if (!usb || (row==0 && col==0))
            translate([-20.7+4.55*col+1.5*row,18.6+5.25*row])
                circle(d=3.0,$fn=6);
}

// A symmetric pocket accepts the same badge on either side, face outward.
module badge_outline() {
    polygon([[-7,-2.5],[-6,-3.5],[6,-3.5],[7,-2.5],[7,2.5],
             [6,3.5],[-6,3.5],[-7,2.5]]);
}
module badge_514() {
    difference() {
        badge_outline();
        // Angular stencil numerals. Open strokes keep the badge in one piece.
        translate([-5.8,0]) polygon([[0,2.4],[3.3,2.4],[3.3,1.5],[1,1.5],
            [1,.5],[2.7,.5],[3.3,-.1],[3.3,-1.8],[2.7,-2.4],[0,-2.4],
            [0,-1.5],[2.3,-1.5],[2.3,-.4],[0,-.4]]);
        translate([-.6,0]) polygon([[-.9,.8],[.2,2.4],[1.2,2.4],
            [1.2,-2.4],[.2,-2.4],[.2,1],[-.3,.3]]);
        translate([2.4,0]) polygon([[.5,2.4],[1.5,2.4],[.9,-.3],
            [2.4,-.3],[2.4,1.2],[3.4,1.2],[3.4,-2.4],[2.4,-2.4],
            [2.4,-1.2],[-.2,-1.2]]);
    }
}
module armor_inlay_socket() {
    translate([15+clip_outer_build,49,24.3]) rotate([90,0,90]) linear_extrude(1)
        offset(delta=.15) badge_outline();
}
if(part=="armor-514") linear_extrude(.8) badge_514();

// Stations are [noseward position, lateral center, height, width, depth].
module intake_station(s) {
    translate([s[1],s[0],s[2]]) rotate([90,0,0]) linear_extrude(.04)
        scale([s[3],s[4]]) hull() {
            translate([-.39,0]) scale([.11,.44]) circle(r=1,$fn=32);
            scale([.50,.50]) circle(r=1,$fn=48);
        }
}

module intake_loft(stations) {
    for(i=[0:len(stations)-2]) hull() {
        intake_station(stations[i]);
        intake_station(stations[i+1]);
    }
}

module intake_shell() {
    intake_loft([[13,25.15,23.5,3.2,8.0],[17,25.65,23.6,6.1,10.4],
                 [23,25.2,23.6,9.3,12.6],[28,24.5,23.8,11.8,14.4],
                 [28.65,24.5,23.8,11.3,13.9]]);
}

module intake_passage() {
    intake_loft([[13,21.8-clip_outer_build,23.5,3.8,6.8],[14,21.8,23.5,3.8,6.8],
                 [17.5,23.1,23.6,4.2,7.2],[20,24.8,23.6,4.1,7.9],
                 [24,25,23.6,6.1,9.2],[28,24.5,23.8,8,10.8],
                 [29,24.5,23.8,8,10.8]]);
}

module clip_wire_cover(usb) {
    difference() {
        union() {
            clip_cover_skin();
            // Laminated outside the rear wing, leaving the inside clear for wires.
            intersection() {
                clip_cover_elevation();
                linear_extrude(clip_cover_top) intersection() {
                    difference() {
                        offset(delta=1.3+clip_outer_build) clip_cover_plan();
                        offset(delta=-.4) clip_cover_plan();
                    }
                    offset(delta=clip_outer_build) polygon([[14,-45],[16.4,-45],[20,-40],[25,-28],
                             [25,-24],[21,-25],[14,-39]]);
                }
            }
            translate([2+clip_outer_build,0,0]) intake_shell();
            intersection() {
                clip_cover_mounts();
                linear_extrude(clip_cover_top) clip_cover_plan();
            }
        }
        clip_cover_slot(9.5,32.883);
        clip_cover_slot(10,-42.883);
        if (usb) clip_cover_usb();
        translate([2+clip_outer_build,0,0]) intake_passage();
        clip_cover_vents();
        clip_hex_ports(usb);
        armor_inlay_socket();
    }
}

module print_clip_wire_cover(hand) {
    // The top returns lie on the bed and the post clips flex in the layer plane.
    usb = clip_usb_side=="both" || clip_usb_side==(hand>0 ? "right" : "left");
    translate([0,0,clip_cover_top]) rotate([180,0,0]) scale([hand,1,1]) clip_wire_cover(usb);
}

module print_shroud() {
    translate([0,20,-shroud_tail]) rotate([90,0,0]) stack_shroud();
}

// PETG skidz. The top face seats directly against the bottom of the V5 arm.
include <skidz-outline.scad>
skidz_height = 5.0;
skidz_head_depth = 2.3;
skidz_screw_diameter = 3.5;
skidz_head_diameter = 6.25;
skidz_shaft_diameter = 7.5;
skidz_motor_pattern = 16;

skidz_bevel_height = 2.2;
skidz_tread_scale = [.88,.91];
skidz_pad_height = 5;
skidz_snap_centers = [-6.45,11.0];
skidz_snap_shoulder = 3.15;

module skidz_tread_outline() {
    scale(skidz_tread_scale) polygon(skidz_outline);
}

module skidz_capsule(width,length) {
    hull() for(side=[-1,1])
        translate([0,side*(length-width)/2]) circle(d=width);
}

module skidz_snap_socket() {
    // The widened top chamber leaves the TPU head recessed below the arm.
    translate([0,0,-e]) linear_extrude(skidz_height+2*e)
        skidz_capsule(2.85,3.55);
    translate([0,0,skidz_snap_shoulder])
        linear_extrude(skidz_height-skidz_snap_shoulder+e)
            skidz_capsule(3.0,4.85);
    hull() {
        translate([0,0,-e]) linear_extrude(.04) skidz_capsule(3.2,3.95);
        translate([0,0,.54]) linear_extrude(.04) skidz_capsule(2.85,3.55);
    }
}

module skidz_snap_tab() {
    linear_extrude(skidz_snap_shoulder+.3) skidz_capsule(2.35,3.15);
    hull() {
        translate([0,0,skidz_snap_shoulder+.12])
            linear_extrude(.04) skidz_capsule(2.35,3.15);
        translate([0,0,skidz_snap_shoulder+.42])
            linear_extrude(.15) skidz_capsule(2.5,4.4);
    }
    hull() {
        translate([0,0,skidz_snap_shoulder+.53])
            linear_extrude(.08) skidz_capsule(2.5,4.4);
        translate([0,0,4.65])
            linear_extrude(.08) skidz_capsule(2.1,2.95);
    }
}

module petg_motor_skidz() {
    difference() {
        union() {
            linear_extrude(skidz_bevel_height,slices=4,
                           scale=[1/skidz_tread_scale.x,1/skidz_tread_scale.y])
                skidz_tread_outline();
            translate([0,0,skidz_bevel_height])
                linear_extrude(skidz_height-skidz_bevel_height) polygon(skidz_outline);
        }
        translate([0,0,-e]) cylinder(d=skidz_shaft_diameter,h=skidz_height+2*e);
        for (x=[-1,1],y=[-1,1])
            translate([x*skidz_motor_pattern/sqrt(8),y*skidz_motor_pattern/sqrt(8),-e]) {
                cylinder(d=skidz_screw_diameter,h=skidz_height+2*e);
                cylinder(d=skidz_head_diameter,h=skidz_head_depth+e);
            }
        for (x=skidz_snap_centers) translate([x,0,0]) skidz_snap_socket();
    }
}

// Round the landing edge without thinning the walls beside the screw pockets.
function tpu_pad_tip_inset(x) =
    x>9.25 ? min(1.35,(x-9.25)*.28) :
    x< -9.75 ? max(-.75,(x+9.75)*.26) : 0;

function tpu_pad_taper_point(p,z,taper) =
    let(x=p.x*skidz_tread_scale.x, y=p.y*skidz_tread_scale.y)
        [x*(1-.02*taper)-tpu_pad_tip_inset(x)*taper, y*(1-.02*taper),z];

module tpu_pad_blank() {
    blend_height=2.6;
    steps=10;
    count=len(skidz_outline);
    points=concat(
        [for (j=[0:steps], p=skidz_outline)
            tpu_pad_taper_point(p,blend_height*j/steps,pow(1-j/steps,1.5))],
        [for (p=skidz_outline) tpu_pad_taper_point(p,skidz_pad_height,0)]);
    bottom=[for (i=[count-1:-1:0]) i];
    top=[for (i=[0:count-1]) (steps+1)*count+i];
    side_faces=[for (k=[0:steps],i=[0:count-1])
        let(a=k*count+i,b=k*count+(i+1)%count)
            each [[a,b,b+count],[a,b+count,a+count]]];
    intersection() {
        polyhedron(points=points,faces=concat([bottom],side_faces,[top]),convexity=8);
        linear_extrude(skidz_pad_height)
            offset(delta=-.1) skidz_tread_outline();
    }
}

skidz_wrap_height = 4.8;
skidz_wrap_clearance = .24;
skidz_wrap_perimeter = 1.42;

module skidz_wrap_profile(extra) {
    offset(delta=extra) skidz_tread_outline();
}

module skidz_wrap_bevel(extra,h) {
    linear_extrude(h,slices=4,scale=[1/skidz_tread_scale.x,1/skidz_tread_scale.y])
        skidz_wrap_profile(extra);
}

module skidz_wrap_top(extra,h) {
    linear_extrude(h)
        scale([1/skidz_tread_scale.x,1/skidz_tread_scale.y])
            skidz_wrap_profile(extra);
}

module tpu_pad_side_wrap() {
    // Blend the TPU boot into the existing conical tread from below.
    difference() {
        union() {
            wrap_ramp_scale = .77;
            linear_extrude(skidz_pad_height,slices=10,scale=1/wrap_ramp_scale)
                scale(wrap_ramp_scale) skidz_wrap_profile(skidz_wrap_perimeter);
            translate([0,0,skidz_pad_height-e])
                skidz_wrap_bevel(skidz_wrap_perimeter,skidz_bevel_height+e);
            translate([0,0,skidz_pad_height+skidz_bevel_height])
                skidz_wrap_top(skidz_wrap_perimeter,skidz_wrap_height-skidz_bevel_height);
        }
        // Open pocket clears the original PETG taper without gripping the sides.
        translate([0,0,skidz_pad_height]) {
            skidz_wrap_bevel(skidz_wrap_clearance,skidz_bevel_height);
            translate([0,0,skidz_bevel_height])
                skidz_wrap_top(skidz_wrap_clearance,skidz_wrap_height-skidz_bevel_height+e);
        }
    }
}

module tpu_motor_skidz_pad() {
    difference() {
        union() {
            tpu_pad_blank();
            tpu_pad_side_wrap();
            for(x=skidz_snap_centers) translate([x,0,skidz_pad_height-e]) skidz_snap_tab();
        }
        translate([0,0,-e]) cylinder(d=skidz_shaft_diameter+.35,h=skidz_pad_height+2*e);
        // Keep access to the PETG counterbores with the pad installed.
        for (x=[-1,1],y=[-1,1])
            translate([x*skidz_motor_pattern/sqrt(8),y*skidz_motor_pattern/sqrt(8),-e])
                cylinder(d=6.4,h=skidz_pad_height+2*e);
        // The pitched groove vents the shaft opening while the pad rests on the ground.
        rotate([90,0,0]) linear_extrude(40,center=true)
            polygon([[-1.85,-e],[1.85,-e],[1.85,.35],[0,2.05],[-1.85,.35]]);
    }
}

if(part=="stack-shroud") print_shroud();
if(part=="petg-motor-skidz")
    translate([0,0,skidz_height]) rotate([180,0,0]) petg_motor_skidz();
if(part=="tpu-skidz-pad") tpu_motor_skidz_pad();

if(part=="stack-shroud-front") print_split_shroud(1);
if(part=="stack-shroud-rear") print_split_shroud(-1);

if(part=="shroud-accent-left") print_shroud_accent(-1);
if(part=="shroud-accent-right") print_shroud_accent(1);

if(part=="slim-cover-left") print_slim_cover(-1);
if(part=="slim-cover-right") print_slim_cover(1);

if(part=="clip-cover-left") print_clip_wire_cover(-1);
if(part=="clip-cover-right") print_clip_wire_cover(1);
