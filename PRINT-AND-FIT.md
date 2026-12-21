# TBS Source One V5 · Reinforced dark-blue print kit

Use the [nine-piece TPU plate](downloads/dark-blue-print-plate.3mf) for the camera cradle, setup gauge, rear mounts, receiver tray and four wire protectors. The [wire-only plate](downloads/wire-protectors.3mf) holds the same four protectors. Print the side armor, optional badges, PETG skid bodies and TPU pads separately.

| STL | Print | Fit |
|---|---:|---|
| `phoenix2-cradle.stl` | 1 | One-piece Phoenix 2 cradle with two full-height front post supports with lens relief, a low front bridge and one M2 pivot per side |
| `camera-tilt-gauge.stl` | 1 | Loose 15° setup gauge |
| `sma-19.47mm.stl` and `antenna-19.47mm.stl` | 1 each | Match 19.47 mm outer rear post centers. The 30° SMA mount has a 6.55 mm round bore. The antenna holder has two closed eyelets. |
| `elrs.stl` | 1 | Tie-down tray for a heat-shrunk 2.4 GHz ELRS receiver, up to 14.5 × 24 mm |
| `wire_right.stl` and `wire_left.stl` | 2 each | 45 mm enclosed wire protectors with a flat tape sole and flared openings at both ends |
| `petg-motor-skidz.stl` | 4 | 5 mm beveled PETG skid with two snap sockets and 16 mm between opposite M3 hole centers |
| `tpu-skidz-pad.stl` | 4 | 5 mm TPU tread with a wraparound rim, rounded taper and two flexible snap tabs |
| `clip-cover-left.stl` and `clip-cover-right.stl` | 1 each | Stepped PETG panels with one front catch and one closed rear collar per side, partial camera-wire hoods, diagonal vents and left-side USB-C access |
| `armor-514.stl` | 2 optional | Flat PETG stencil badges for the camera hoods |

## Print

- For the TPU parts, start with **95A TPU**, a 0.4 mm nozzle, 0.2 mm layers, four walls and 20–30% infill. Use your filament’s temperature and speed profile. The replacement STLs and 3MF plates are oriented for printing.
- Print the **wire protectors flat sole down** on a smooth bed face. The sloped interior roof closes across a short span. Disable support inside the tunnel so the wires can pass end to end. Print the **camera cradle bridge down**, with the post bores vertical. Inspect the first layers and clear any stringing before assembly.
- The updated TPU pads fit the original PETG skid bodies. If you already printed the PETG bodies, reuse them. Print the **TPU pad tread down, tabs up**, as supplied, at 0.2 mm with four walls. Test-fit one pad and clear any stringing from the snap sockets and tread vent. If you need replacement PETG bodies, print them **arm-side down**.

### PETG side armor

Print one of each side without mirroring. Left is viewed from the tail toward the camera. The H2C project uses Generic PETG, a 0.4 mm nozzle, 0.20 mm layers, four walls and a textured PEI plate. Keep the top lips on the bed as supplied. Enable normal automatic supports, including supports that start on the part under the new lower lip. The compact 3MF fits a 120 × 120 mm bed and needs your own slicer settings. Snip supports into small sections and pull them away from the collar, vents and scoop without twisting these features. Clear both ends of each duct.

1. Disconnect the battery and remove the props. Remove the top plate, lift the receiver tray clear and remove the two **inner rear posts** (20 mm centers). Leave the outer antenna posts in place. Check each loose 5 mm post slides freely through its 5.4 mm collar. Clear strings and burrs before fitting.
2. Start each panel about 10 mm outboard of its final position. Lower it beside the stack with the arm guards under the arches. Guide the camera wires below the hood and the motor leads through their exits. Keep ties and solder joints out of the sliding path.
3. Slide the panel inward so the short lower lip passes **under** the ESC between the arms. Seat the locating foot above the nose plate. Press only at the front catch to engage the inner front post (5.24 mm seat, 4.70 mm entrance). Stop if the panel bows or a wire gets caught.
4. Insert the inner rear post from above through the closed collar. Secure it to the lower plate, then refit the tray above the collars and reinstall the top plate. The collar is 9.55 mm high with 0.30 mm nominal clearance below and 0.65 mm above. Never pry it sideways over a post.
5. Before powering up, check for rocking, trapped wires and contact with the arm guards, ESC pads, solder, VTX or capacitor. The nose skirt leaves a nominal 0.55 mm gap above the plate. The lip sits 1.25 mm below the modeled ESC underside. Check the actual gap with the top plate tightened and the panel gently pressed inward. Confirm the USB plug seats fully without pushing the board or flexing the cover.

The left opening measures 16 × 11 mm at its widest points. Its center moved 7 mm aft to Y = −16.7 mm in the frame drawing. Clearance checks used a 13 × 8 mm plug housing at the requested position, a 4 mm camera harness and wire guards with up to 1 mm tape. These are CAD checks. Plug position, printed tolerances, solder height and impact resistance need a physical check.

For a second color, print two copies of `armor-514.stl` flat. Dry-fit the badges with 514 reading left to right, then bond them with PETG-compatible adhesive. Each pocket has 0.15 mm clearance per edge.

## Install

1. **Camera cradle.** With the upper carbon plate off, slide the two 22.45 mm post supports over the outer nose posts. The tops and bases wrap the posts, with lens relief along the inner face between them. The post bores are nominally Ø5.0 mm with lead-in chamfers. Printed holes can vary, so test the cradle on the posts before forcing it into place. Measure across the outside faces of the two posts and subtract 5 mm to get the center spacing. The supplied cradle uses 19 mm centers. Seat the low bridge on the nose plate, in front of the camera. The rear is open for the plug. Insert the 19 mm Phoenix 2 case from the rear. Start one M2 screw on each side before tightening either. The cheek gap is 19.05 mm and the screw passes through 3.4 mm of TPU at the seat. Choose its length to suit the thread depth in your camera. Loosening the two screws adjusts tilt about their common axis, 10.75 mm behind the nose posts. Reinstall the top plate after seating the cradle.

   CAD checks sampled the stock 13.9 mm barrel from 0° to 20° of tilt. The modeled 16.8 mm barrel interferes with the stock frame. Dry-fit your camera and check the live view with the top plate in place.

2. **SMA.** Slide the angled mount onto the outer tail posts. The two outer posts are 19.47 mm apart center to center. The SMA connector points aft and 30° up. Set the mount’s underside about 14.5 mm above the lower tail plate, and capture it vertically with tubing or split spacers. Check the connector fit, washer seating, and thread engagement through the 3.2 mm panel. Hold the bulkhead body while tightening its nut so the pigtail stays untwisted. The outer face accepts a straight SMA antenna. The 18.8 mm boss is supported by rounded gussets that tie the bulkhead into both post collars. Print in 95A TPU with four walls. The fit checks verify geometry and cable clearance. Impact durability still needs physical testing. The SMA face is 28.1 mm aft of the rear post centers. A 50 mm cable path was checked between the modeled connector exits. Match the routing to the bend radius specified for your pigtail. Check the fit around the MMCX boot on the measured 19.47 mm post row. Measure usable cable between the boots, check the minimum bend radius, and leave slack at both connectors. Check the assembled video link in your usual flight attitude.
3. **ELRS receiver.** Install the tray facing aft on the inner 20 mm-spaced tail posts. Set its underside about 10.5 mm above the lower tail plate. The illustrated BETAFPV Nano 2.4 GHz receiver has a 12 × 19 mm footprint. Thread the ties through the larger rounded slots before placing the receiver. Check your heat shrink and plug exit, and leave slack at the U.FL connector.
4. **2.4 GHz T antenna.** Slide the paired arms onto the outer rear posts below the SMA holder. Use the same post spacing as the SMA mount. Set the mount underside about 3.15 mm above the lower tail plate. The collars have a widened lead-in for the MMCX boot, and the aft crossbar sits 2 mm lower to clear the MMCX-to-SMA pigtail. Route the pigtail above the crossbar and check clearance at the MMCX boot. Capture the mount vertically with spacers. Feed the ends of one horizontal antenna through the closed eyelets and center its housing. The bores are 3.55 mm and the eyelet centers are 27 mm apart. CAD checks modeled 3.1 mm stems and a 16 × 8 × 7 mm housing. Test actual end-cap fit through the TPU and check prop clearance with the antenna flexed upward and the battery disconnected. Route the ELRS coax forward beside the VTX pigtail.
5. **Enclosed motor-wire protectors.** Use the right version on the front-right and rear-left arms and the left version on the other diagonal. The 45 mm body follows the arm taper. The wider end faces the stack, and the motor-side end sits **20 mm from the shaft center** along the arm. With both ends of the tunnel clear, feed the three loose motor leads through the motor-side opening toward the ESC before soldering them. The straight bore has a pitched roof, spans about 7.4 mm across, and measures about 4.5 mm from floor to crown. CAD checks used three 2.2 mm insulated wires lying side by side. Dry-fit the wires and leave slack at both ends. Cut **one 6 × 41 mm strip of double-sided 3M tape per arm**, center it on the flat sole, then bond it to clean carbon per the tape instructions. Clearances were checked with tape from 0.2 to 1.0 mm.
6. **Two-piece motor skidz.** Point the rounded end of the pad outboard. Align both TPU tabs with the PETG sockets and press the pad against the base until the heads enter their recesses and the TPU rim sits around the PETG perimeter. The rim rises 4.8 mm alongside the 5 mm PETG body. Check that the pad sits flush, that the tabs resist a firm hand pull, and that the heads sit below the arm-mating face. Install the assembly with low-profile M3 motor screws through the access holes. The PETG body adds 2.7 mm to the clamped thickness. Use heads up to Ø6.0 mm and 2.0 mm tall, and choose screw length that preserves thread engagement and winding clearance. The 5 mm TPU pad adds 5 mm of ground clearance. Its center opening and tread channel keep the shaft opening clear. To replace a pad, remove the skid from the arm, squeeze each tab from the arm-facing side and push it back through its slot. Print and test-fit one pair before printing the other three.
## Installed FT800 VTX

The modeled T-Motor FT800 fits beneath the receiver tray. Check the mounting ears and actual fastener locations on your frame. [T-Motor FT800 specifications](https://www.t-hobby.com/products/tmotor-ft800-vtx)

## Hardware references

- **EMAX ECO II 2306**, four motors. Check the actual motor screw positions against the skidz before assembly. [EMAX specifications](https://shop.emaxmodel.com/products/emax-eco-ii-series-2306-1700kv-1900kv-2400kv-brushless-motor-for-rc-drone-fpv-racing)
- **Axisflying Argus ECO F405 and 60A ESC**, centered on the frame’s 30.5 × 30.5 mm M3 pattern. The nominal board envelopes cleared the frame in CAD. Check the installed power leads, plugs, capacitor and soft-mount height with your actual stack. [Axisflying specifications](https://www.axisflying.com/products/argus-eco-60a-55a-f405-stack)
- **BETAFPV Nano ELRS 2.4 GHz receiver** and a single horizontal T-antenna fit envelope. The receiver shown is a 12 × 19 mm example. The antenna housing and crossbar are modeled to the fit allowances above. [Receiver specifications](https://betafpv.com/products/elrs-nano-receiver)
- **Standard RunCam Phoenix 2**, illustrated with a dark-blue housing. The mount uses the 19 mm case width and M2 side mounting shown in the RunCam dimensional drawing. [RunCam Phoenix 2 manual](https://isdb-t.com/wp-content/uploads/2024/11/Phoenix_2-Manual.pdf)

## Edit the parts

Keep `skidz-outline.scad` beside `sourceone-v5-kit.scad`. Choose a part in OpenSCAD Customizer, adjust its parameters, render with **F6**, and export an STL. The camera width, pivot and post bores, wire length and end flare, and rear hardware mounts are editable.

The OpenSCAD defaults are 19 mm front and 19.47 mm outer rear post centers. Select `sma` or `antenna` for the two rear mounts. Confirm USB seating, solder-joint clearance, camera sightline and clip retention on the physical build.
