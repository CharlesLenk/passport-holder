from scad_export import Folder, Model, export

files=Folder(
    name='scad_export/passport_holder',
    contents=Model(name='passport_case')
)

export(files)
