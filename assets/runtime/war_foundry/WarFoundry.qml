import QtQuick
import QtQuick3D

Node {
    id: node
    // --- Ironfang runtime API (added by scripts/import-runtime.py) ---
    property string clip: "Idle"
    readonly property var clips: []
    signal clipFinished(string name)

    // Resources
    Texture {
        id: qtmesh_gen3d_1_1794164900728_diffuse_png_texture
        objectName: "qtmesh_gen3d_1_1794164900728_diffuse.jpg"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794164900728_diffuse.jpg"
    }
    Texture {
        id: qtmesh_gen3d_1_1794164900728_roughness_png_texture
        objectName: "qtmesh_gen3d_1_1794164900728_roughness.jpg"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794164900728_roughness.jpg"
    }
    Texture {
        id: qtmesh_gen3d_1_1794164900728_normal_png_texture
        objectName: "qtmesh_gen3d_1_1794164900728_normal.jpg"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794164900728_normal.jpg"
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1794164900728_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1794164900728_mesh_mat"
        baseColorMap: qtmesh_gen3d_1_1794164900728_diffuse_png_texture
        metalnessMap: qtmesh_gen3d_1_1794164900728_roughness_png_texture
        roughnessMap: qtmesh_gen3d_1_1794164900728_roughness_png_texture
        roughness: 1
        normalMap: qtmesh_gen3d_1_1794164900728_normal_png_texture
        alphaMode: PrincipledMaterial.Opaque
    }

    // Nodes:
    Model {
        id: qtmesh_gen3d_1_1794164900728
        objectName: "qtmesh_gen3d_1_1794164900728"
        source: "meshes/meshes_0__mesh.mesh"
        pickable: true
        materials: [
            qtmesh_gen3d_1_1794164900728_mesh_mat_material
        ]
    }

    // Animations:
}
