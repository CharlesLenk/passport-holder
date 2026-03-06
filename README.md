# Passport Holder

A minimalist passport holder.

Printed images

|||
|-|-|
|![](images/image.jpg)|![](images/image.jpg)|

# Printing

This model is designed to be printed in PLA using a standard consumer grade FDM printer with a 0.4mm nozzle and 0.2mm layer height.

The model should print without supports, but requires good bed adhesion. Supports can be used to stop the model from tipping and detaching from the print bed.

# Models in this Project

|Image|Name|File|Description|
|-|-|-|-|
|![](images/model_image.jpg)|`passport_case`|`passport code.scad`|The passport case.|

# Project Setup

Everything below this point is only relevant if you want to download this project and make edits.

## Cloning this Repository

This project uses a submodule for common SCAD code. If the submodule is not initialized, the `openscad-utilities` directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone [Project URL] --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`
