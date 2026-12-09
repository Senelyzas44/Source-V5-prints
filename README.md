# Source One V5 print kit

Dark-blue TPU parts for the TBS Source One V5. The four-post stack shroud covers the stack with compact USB-C openings, separate motor-wire exits and forward scoops. Its rounded lower rear brace clears the modeled XT60 and capacitor layout. Its front side walls overlap the camera cradle to cover the camera wiring. The RunCam Phoenix 2 cradle has full-height post supports with relief on the inward faces for the stock lens. The camera pivot is 5 mm farther forward. The matching shroud provides screw access. The rear is open for the cable. Two closed eyelets hold a single horizontal ELRS T antenna beneath the 30° SMA mount with its connector face 28.1 mm aft of the rear post centers for the 50 mm pigtail. Two rounded gussets reinforce the SMA holder at both posts. The ELRS holder’s lower crossbar adds 2 mm of cable room above the bar. Each 45 mm motor-wire protector has an enclosed tunnel, flared entrances and a flat sole for a 6 × 41 mm strip of 3M tape.

![CAD views of the stack shroud, camera cradle, wire holder and flat tape sole](previews/revision-preview.png)

## Clip-on PETG side armor

Print one left and one right panel. Two clips on each panel grip the 5 mm posts. The stepped panels shield the sides of the flight controller and ESC, and continuous diagonal lips join the stack guard to the camera hood. The lower camera-side skirt extends 5 mm farther down. Both panels have 2 mm of additional PETG on the outside, giving a nominal 3.7 mm stack wall. The left panel has a framed USB-C opening. Left and right are viewed from the tail toward the camera.

A forward-facing, Harrier-inspired 8 × 10.8 mm D-shaped intake on each shoulder opens toward the stack. Two shorter slots in a reinforced rear wing sit forward of a solid panel over the rear post. The staggered pattern has one hex port on the USB side and six on the opposite side. For a two-color finish, print two angular 514 stencil badges in accent PETG and glue one into each camera hood. [Accent STL](STL/armor-514.stl)

[H2C PETG print project](downloads/source-one-v5-side-armor-H2C.3mf) · [Left STL with USB-C](STL/clip-cover-left.stl) · [Right STL](STL/clip-cover-right.stl) · [Compact two-part plate](downloads/voron-v01-clip-camera-covers.3mf) · [Installed and inside views](previews/clip-camera-covers-preview.png)

## Motor skids and TPU pads

If you already printed the PETG motor skids, reuse them with the current TPU pads. The pad has a gradual flare into the wraparound rim and snaps into the original PETG body. Print it tread down with the tabs up.

- [Current TPU pad STL](STL/tpu-skidz-pad.stl) · [Four-pad TPU 3MF](downloads/tpu-skidz-pads.3mf)
- Replacement PETG skid bodies · [STL](STL/petg-motor-skidz.stl) · [Four-body 3MF](downloads/petg-motor-skidz.3mf)
- [Assembled and exploded preview](previews/petg-motor-skidz-preview.png)

The 95A TPU pads cover the underside and wrap 4.8 mm up the sides of each 5 mm PETG skid. They add 5 mm of ground clearance. The ground-facing edge blends into a rounded taper. Two snap tabs hold each pad, with access holes for the motor screws and an open, vented center. The four M3 holes are 16.0 mm between opposite centers. Use low-profile M3 heads no taller than 2.0 mm.

## Download and print

- [Four enclosed wire protectors, two of each hand](downloads/wire-protectors.3mf) · [Preview and cross-section](previews/wire-protectors-preview.png)
- [Forward camera cradle and matching shroud for 19 mm post centers](downloads/forward-camera.3mf) · [20 mm cradle STL](STL/phoenix2-cradle-20mm.stl) · [21 mm cradle STL](STL/phoenix2-cradle-21mm.stl)
- [Six-piece revision plate with the shroud, cradle and all four wire holders](downloads/fit-fix-print-plate.3mf)
- [Complete kit ZIP](downloads/Source-One-V5-Dark-Blue-Scoop-Kit.zip) · [10-piece TPU plate with 19.47 mm rear mounts](downloads/dark-blue-print-plate.3mf)
- 19.47 mm rear post centers · [SMA mount](STL/sma-19.47mm.stl) · [ELRS antenna mount](STL/antenna-19.47mm.stl)
- Slim PETG covers for Voron 0.1 · [Print plate](downloads/voron-v01-slim-petg-covers.3mf) · [Installed and inside views](previews/slim-petg-covers-preview.png)
- Voron 0.1 split shroud · [TPU front and rear plate](downloads/voron-v01-shroud-front-rear.3mf) · [Keyed green PETG inserts](downloads/voron-v01-shroud-accents.3mf) · [Assembled and exploded joint preview](previews/voron-v01-side-covers-preview.png)
- [Individual STLs](STL/) · [Print settings and fit guide](PRINT-AND-FIT.md)
- [Editable OpenSCAD](cad/sourceone-v5-kit.scad) · [Color assembly model](cad/dark-blue-assembly.glb)

The unsuffixed SMA and ELRS antenna mounts fit the stock 22 mm rear post spacing.

## Assembly views

[Forward camera cradle](previews/full-sleeve-cradle-preview.png)

The assembly views and GLB use the stock 22 mm rear post spacing.

[Camera wire protection, assembled and exposed](previews/camera-wire-preview.jpg) · [Assembly sketch](previews/sketch-preview.png) · [Assembled frame](previews/assembly-preview.jpg) · [USB cable and camera fit](previews/service-preview.jpg) · [Wire protector and PETG skid](previews/arm-detail-preview.jpg) · [Camera and scoop](previews/nose-preview.jpg) · [Single ELRS antenna mount](previews/rx-antenna-preview.jpg) · [Rear electronics](previews/cutaway-preview.jpg) · [VTX mount and pigtail routing](previews/vtx-mount-preview.jpg) · [Underside](previews/underside-preview.jpg)

The CAD checks use the supplied frame and modeled hardware. Confirm USB seating, lens clearance, live camera view and tape adhesion on the physical build. Check that the antenna end caps fit through the closed TPU eyelets and that the skidz sit flush with the carbon.
