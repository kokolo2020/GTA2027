# Preview render of game/models/player.glb (head close-up and full body) for look checks. Output: reports/player-look/
import bpy, math, os, sys
from mathutils import Vector
tag = sys.argv[sys.argv.index("--") + 1] if "--" in sys.argv else "after"
glb = sys.argv[sys.argv.index("--") + 2] if "--" in sys.argv and len(sys.argv) > sys.argv.index("--") + 2 else "game/models/player.glb"
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=glb)
sc = bpy.context.scene
for eng in ("BLENDER_EEVEE_NEXT", "BLENDER_EEVEE"):
    try:
        sc.render.engine = eng
        break
    except TypeError:
        pass
sc.render.resolution_x = 1000
sc.render.resolution_y = 1000
w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (0.35, 0.28, 0.22, 1)
w.node_tree.nodes["Background"].inputs[1].default_value = 0.8
def light(kind, loc, energy, col):
    d = bpy.data.lights.new("l", kind); d.energy = energy; d.color = col
    o = bpy.data.objects.new("l", d); sc.collection.objects.link(o); o.location = loc
    o.rotation_euler = (Vector((0, 0, 1.5)) - Vector(loc)).to_track_quat("-Z", "Y").to_euler()
light("SUN", (2, 3, 4), 3.0, (1.0, 0.86, 0.7))
light("SUN", (-3, 2, 2), 1.2, (0.7, 0.8, 1.0))
def shot(name, loc, target, lens):
    cd = bpy.data.cameras.new("c"); cd.lens = lens
    co = bpy.data.objects.new("c", cd); sc.collection.objects.link(co)
    co.location = loc
    co.rotation_euler = (Vector(target) - Vector(loc)).to_track_quat("-Z", "Y").to_euler()
    sc.camera = co
    sc.render.filepath = os.path.abspath("reports/player-look/%s-%s.png" % (name, tag))
    bpy.ops.render.render(write_still=True)
# the model faces +Y in Blender terms; glTF import turns it to -Y, so try the front on both sides by rendering from -Y
shot("head", (0, 0.75, 1.6), (0, 0, 1.57), 85)
shot("body", (0, 3.6, 1.0), (0, 0, 0.9), 50)
