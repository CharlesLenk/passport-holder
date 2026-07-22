# Passport Holder

A minimalist passport holder to keep a passport from getting dinged up in pockets or luggage.

|||
|-|-|
|![](images/holder.jpg)|![](images/holder_empty.jpg)|

## Printing

This model is designed to be printed on a standard consumer grade FDM printer using any standard filament such as PLA.

The passport holder should print without supports, but requires good bed adhesion. Supports can be used if needed to
stop the model from tipping and detaching from the print bed.

## Dimensions

The holder is slightly larger than a standard passport and measures 129mm x 91mm x 7mm (L x W x D).

## Models in this Project

|Image|Name|File|Description|
|-|-|-|-|
|![](images/model_image.jpg)|`passport_case`|`passport case.scad`|The passport holder.|

# Project Setup for Local Editing

Everything below this point is only relevant if you want to download this project and make edits.

## Cloning this Repository

This project uses a submodule for common SCAD code. If the submodule is not initialized, the `openscad-utilities`
directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone [Project URL] --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`

## Exporting Model Files

There are two options for exporting the models:

1. Through the provided [SCAD Export](https://github.com/CharlesLenk/scad_export) script.
2. Manually through the [OpenSCAD](https://openscad.org/) UI.

As of 2024, the OpenSCAD development preview uses a new rendering engine called Manifold. Using the development preview
with Manifold will render the models many times faster, regardless of how you export this project.

### 1. Exporting using the Script

The `export.py` script depends on SCAD Export. To set up SCAD Export and run the script, follow the
[SCAD Export quick start guide](https://github.com/CharlesLenk/scad-export/wiki/1.-Usage#quick-start).

### 2. Exporting Manually

The `export map.scad` file contains an `if/else` condition where the call to generate each model can be seen. You can
either write OpenSCAD code using these calls to build up a print plate, or the model "name" can be manually edited to
select each model, which can then be rendered and exported through the OpenSCAD UI like any other project.
