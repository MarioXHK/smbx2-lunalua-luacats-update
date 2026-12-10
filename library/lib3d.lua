---@meta lib3d

-- Lib3D is a library for 3D rendering. It contains a set of object primitives, and support for .obj file importing, as well as a variety of material models and custom Material Shaders.
local lib3d = {}

---@class L3D.ConstructionArgs
---@field position Vector3? The 3D position of the mesh, defaults to `(0,0,0)`.
---@field rotation Quaternion? The 3D rotation of the mesh, defaults to `vector.quatid`.
---@field scale Vector3|number? The 3D scale of the mesh, defaults to `(1,1,1)`. Supplying a number will result in a uniform scale modifier.
---@field material Material3D? A single material to apply to the entire mesh. Defaults to `lib3d.defaultMaterial`.
---@field materials table<Material3D>? A list of materials to apply to the mesh. The mesh will be drawn once with each material.
local ConstructionArgs

---@class L3D.importSettings
---@field upaxis number The axis that should be considered "positive Y" in the engine (various 3D editors treat axes differently), from the lib3d.import.axis table.
---@field uvorient number The orientation of the UV texture coorinates, whether V coordinates should be upwards or downwards on the image, from the lib3d.import.axis table.
---@field scale Vector3 Import scale multiplier for the object. Ideally, static objects should be scaled at this point, rather than using the more dynamic `scale` options during creation of the Mesh3D object.
local importSettings

---@class L3D.ConstructionArgs.Mesh : L3D.ConstructionArgs
---@field meshdata MeshData? A pre-loaded set of mesh data to instantiate.
---@field path string? A path to a .obj file that will be loaded. This will be ignored unless `meshdata` is nil.
---@field vertexCoords table<Vector3>? A list of vertices for the mesh. This will be ignored unless `meshdata` is nil.
---@field texCoords table<Vector2>? A list of texture coordinates for the mesh. This will be ignored unless `meshdata` is nil.
---@field normals table<Vector3>? A list of vertex normals for the mesh. This will be ignored unless `meshdata` is nil.
---@field vertexColors table<Color>? A list of vertex colors for the mesh. This will be ignored unless `meshdata` is nil.
---@field faces table<table<number>>  A list of triangular faces for the mesh, formatted as lists of indices into the other lists (for example: `{1,2,3}`). This will be ignored unless `meshdata` is nil.
local ConstructionArgsM

---@class L3D.ConstructionArgs.A
---@field uv integer? The UV format of the box, either lib3d.uv.TILE (maps the entire image to each face) or `lib3d.uv.UNWRAP` (maps the image to a box net). Defaults to `lib3d.uv.TILE`.
local ConstructionArgsDefault

---@class L3D.ConstructionArgs.Box : L3D.ConstructionArgs.A
---@field size Vector3? The 3D dimensions of the box, can be overridden by `width`, `height`, and `depth` arguments. Defaults to `(1,1,1)`.
---@field width number? The width of the box, defaults to `1`.
---@field height number? The height of the box, defaults to `1`.
---@field depth number? The depth of the box, defaults to `1`.
local ConstructionArgsB

---@class L3D.ConstructionArgs.Sphere : L3D.ConstructionArgs.A
---@field radius number? The radius of the sphere, defaults to `1`.
---@field smoothnormals boolean? If true, the sphere will be smoothed. Otherwise, the sphere will appear to be a high density polygon. Defaults to `true`.
---@field subdivide number? The number of subdivisions for the sphere, can be overridden by `vdiv` and `hdiv`. By default, this is automatically computed based on the `radius`.
---@field vdiv number? The number of vertical subdivisions for the sphere. Higher means a higher density mesh, vertically. By default, this is automatically computed based on the `radius`.
---@field hdiv number? The number of horizontal subdivisions for the sphere. Higher means a higher density mesh, horizontally. By default, this is automatically computed based on the `radius`.
local ConstructionArgsS

---@class L3D.ConstructionArgs.Cylinder : L3D.ConstructionArgs.A
---@field radius number? The radius of the cylinder, defaults to `1`.
---@field height number? The height of the cylinder, defaults to `1`.
---@field smoothnormals boolean? If true, the cylinder will be smoothed. Otherwise, the cylinder will appear to be a high density polygon. Defaults to `true`.
---@field subdivide number? The number of subdivisions for the cylinder. Defaults to `12`.
local ConstructionArgsC

---@class L3D.ConstructionArgs.Quad : L3D.ConstructionArgs
---@field size Vector2? The 2D dimensions of the quad, can be overridden by `width` and `height` arguments. Defaults to `(1,1)`.
---@field width number? The width of the quad, defaults to `1`.
---@field height number? The height of the quad, defaults to `1`.
---@field normal Vector2? The 3D direction the quad should face. Defaults to `(0,0,-1)`.
local ConstructionArgsQ

---@class L3D.ConstructionArgs.Plane : L3D.ConstructionArgs.Quad
---@field subdivide number? The number of subdivisions for the plane, can be overridden by `vdiv` and `hdiv`. Defaults to `8`.
---@field vdiv number? The number of vertical subdivisions for the plane. Higher means a higher density mesh, vertically. Defaults to `8`.
---@field hdiv number? The number of horizontal subdivisions for the plane. Higher means a higher density mesh, horizontally. Defaults to `8`.
local ConstructionArgsP

---@class L3D.LightArgs
---@field position Vector3? The 3D position of the light, defaults to `(0,0,0)`.
---@field rotation Quaternion? The 3D rotation of the light, defaults to `vector.quatid`.
---@field color Color? The color of the light (white is pure light, black is no light). Defaults to `Color.white`.
---@field lighttype integer? The type of the light, either `lib3d.lighttype.DIRECTIONAL` or `lib3d.lighttype.POINT`. Defaults to `lib3d.lighttype.DIRECTIONAL`.
---@field brightness number? The brightness of the light. Defaults to 10.
---@field radius number? *`If type is POINT`* The radius of the light. Defaults to `256`.
local LightArgs

---@class L3D.CameraArgs
---@field position Vector3? The 3D position of the camera, defaults to `(0,0,0)`.
---@field rotation Quaternion? The 3D rotation of the camera, defaults to `vector.quatid`.
---@field projection integer? The type of projections, either `lib3d.projection.PERSPECTIVE` or` lib3d.projection.ORTHOGRAPHIC`. Defaults to `lib3d.projection.PERSPECTIVE`.
---@field fov number? The horizontal [field of view angle](https://en.wikipedia.org/wiki/Field_of_view_in_video_games) of the camera, in degrees. Only used in `PERSPECTIVE` rendering mode. Defaults to `45`.
---@field nearclip number? The near [clipping plane](https://en.wikipedia.org/wiki/Clipping_(computer_graphics)#Clipping_in_3D_graphics) of the camera. Defaults to (100).
---@field farclip number? The far [clipping plane](https://en.wikipedia.org/wiki/Clipping_(computer_graphics)#Clipping_in_3D_graphics) of the camera. Defaults to (10000).
---@field renderscale number? A resolution multiplier. Higher values means higher quality rendering, but at substantial performance costs. Defaults to `1`.
local CameraArgs

--- Loads a .obj file, using the given import settings, and returns the mesh data that can then be instantiated using `lib3d.Mesh`.
---@param path string
---@param importsettings L3D.importSettings
---@return MeshData
function lib3d.loadMesh(path, importsettings) end

--- Constructs a mesh from a file path or MeshData object.
---@param args L3D.ConstructionArgs.Mesh
---@return Mesh3D
function lib3d.Mesh(args) end

--- Constructs a box mesh.
---@param args L3D.ConstructionArgs.Box
---@return Mesh3D
function lib3d.Box(args) end


--- Constructs a sphere mesh.
---@param args L3D.ConstructionArgs.Sphere
---@return Mesh3D
function lib3d.Sphere(args) end


--- Constructs a cylinder mesh.
---@param args L3D.ConstructionArgs.Cylinder
---@return Mesh3D
function lib3d.Cylinder(args) end

--- Constructs a quad (a simple, two-triangle rectangle) mesh.
---@param args L3D.ConstructionArgs.Quad
---@return Mesh3D
function lib3d.Quad(args) end

--- Constructs a plane mesh.
---@param args L3D.ConstructionArgs.Plane
---@return Mesh3D
function lib3d.Plane(args) end

---Create a new light
---@param args L3D.LightArgs
---@return Light3D
function lib3d.Light(args) end

---Create a new camera - objects will be drawn to camera.target when camera:draw is called
---@param args L3D.CameraArgs
---@return Camera3D
function lib3d.Camera(args) end

---@class L3D.Macros : table
---@field DEBUG number? The current debug mode, from the `lib3d.macro.DEBUG_` options.
---@field ALPHAMODE number? The current alpha rendering mode, from the `lib3d.macro.ALPHA_` options, or any number between `0` and `2`. Values between `0` and `1` will act as `ALPHA_CUTOFF`, with a cutoff threshold defined by the number supplied. `2` is `ALPHA_DITHER`.
---@field UV_MOVE number? The current uv wrap mode, from the `lib3d.macro.UV_` options.
---@field TONEMAP boolean? Whether or not the tonemapper is active.
---@field UNLIT boolean? Whether or not lighting should be ignored.
---@field FOG number? Blends the fog color into the scene.
---@field LIGHTING string? The name of a function to use for lighting calculations. Built in options are `"lighting_default"`, `"lighting_lambert"`, `"lighting_blinnphong"`, `"lighting_cel"`.
local Macros

--- Creates a new material. The `shader` object should be a lib3d Material Shader, or nil. The `uniforms` and `attributes` lists will be passed to the Material Shader. The `iChannel0` uniform can be set by assigning a `texture` uniform, and a `color` uniform can be used to tint the material. Textures registered as normal maps in the Material Shader (by using the `n_` prefix) can be assigned without the use of the normal map prefix (for example, a uniform declared as a normal map in the Material Shader named `n_normalmap` can be assigned using just `normalmap` from Lua). The `macros` list allows modification of custom `#define` macros in the material, as well as a few built in ones: 
---@param shader string?
---@param uniforms table<any>? table of uniforms
---@param attributes table<any>? table of attributes
---@param macros L3D.Macros? table of macros
---@return Material3D
function lib3d.Material(shader, uniforms, attributes, macros) end


--- Projects a point in 3D space into the screen, using the CPU.
---@param camera Camera3D
---@param point Vector3
---@return Vector2
function lib3d.project(camera, point) end

--- Internal event.
---@param idx integer
function lib3d.onCameraDraw(idx) end

--- Internal event.
---@param width number
---@param height number
function lib3d.onFramebufferResize(width, height) end

--- Internal event.
function lib3d.onInitAPI() end

--- If set to `true`, debug information for the main camera will be displayed onscreen.
---@type boolean
lib3d.debug = nil

--- The color of the ambient lighting in the scene.
---@type Color
lib3d.ambientLight = nil

--- The default material assigned to objects with no material specified.
---@type Material3D
lib3d.defaultMaterial = nil

--- The default camera used by lib3d.
---@type Camera3D
lib3d.camera = nil

--- The color of distance fog. Opacity manages the strength of the effect.
---@type boolean
lib3d.fogColor = nil

--- If set to `true`, the default camera will allow the 2D scene to "intersect" the 3D environment. Defaults to `true`.
---@type boolean
lib3d.dualCamera = nil

--- If back faces should be culled
---@type boolean
lib3d.backfaceCulling = nil

--- Default mesh settings.
---@type L3D.importSettings
lib3d.import = nil

--- Default light settings.
---@type L3D.LightArgs
lib3d.lighttype = nil

---Define shader macro constants here
---@type L3D.Macros
lib3d.macro = nil

--- projection constants
---@type table
lib3d.projection = nil

---
---@type table
lib3d.uv = nil

--- Formatted mesh data that can be instantiated.
---@class MeshData
---@field faces table<table<number>> A list of triangular faces for the mesh, formatted as lists of indices into the other lists (for example: `{1,2,3}`).
---@field verts table<number> A flattened list of vertices for the mesh.
---@field texcoords table<number> A flattened list of texture coordinates for the mesh.
---@field normals table<number> A flattened list of vertex normals for the mesh.
---@field colors table<number> A flattened list of vertex colors for the mesh.
---@field tangents table<number> A flattened list of vertex tangents for the mesh.
---@field facenormals table<number> A flattened list of face normals for the mesh.
local MeshData

--- An instantiated mesh object that will be rendered in a scene.
---@class Mesh3D : MeshData
---@field isValid boolean Will be false if the mesh has been destroyed. (Read-only)
---@field x number The x coordinate of the mesh in the scene.
---@field y number The y coordinate of the mesh in the scene.
---@field z number The z coordinate of the mesh in the scene.
---@field position Vector3 The position of the mesh in the scene (equivalent to vector(mesh.x, mesh.y, mesh.z)).
---@field rotation Quaternion The rotation of the mesh in the scene.
---@field transform Transform3D The transform that determines the mesh's position, rotation, and scale.
---@field active boolean Whether the mesh will be displayed in the scene or not. Use this to hide and show meshes.
---@field material Material3D The first material assigned to this mesh.
---@field materials table<Material3D> The list of materials assigned to this mesh.
local Mesh

--- Permanently destroys the mesh object, removing it from the scene.
function Mesh:destroy() end

--- A 3D light object that can illuminate meshes in the 3D scene.
---@class Light3D
---@field isValid boolean Will be false if the light has been destroyed. (Read-only)
---@field transform Transform3D The transform that determines the light's position and rotation.
---@field active boolean Whether the light will be displayed in the scene or not. Use this to hide and show lights.
---@field color Color The color of the light
---@field brightness number The brightness of the light
---@field radius number? *`If type is POINT`* The radius of the light source. Will be nil if the light is a `DIRECTIONAL` light.
local Light

--- Permanently destroys the light object, removing it from the scene.
function Light:destroy() end

---@class Camera3D
---@field transform Transform3D The transform that determines the camera's position and rotation.
---@field active boolean Whether the camera will be active in the scene or not. Use this to disable cameras.
---@field projection number The type of projections, either `lib3d.projection.PERSPECTIVE` or `lib3d.projection.ORTHOGRAPHIC`.
---@field fov number The horizontal field of view angle of the camera, in degrees. Only used in `PERSPECTIVE` rendering mode.
---@field othosize Vector2 The `ORTHOGRAPHIC` projection size. Only used in `ORTHOGRAPHIC` rendering mode.
---@field nearclip number The near clipping plane of the camera.
---@field farclip number The far clipping plane of the camera.
---@field flength number The camera's focal length (effectively the distance at which moving the camera by one pixel corresponds to one pixel movement of a visible object). Assigning to this will also modify the camera's `fov`.
---@field renderscale number A resolution multiplier. Higher values means higher quality rendering, but at substantial performance costs.
---@field target CaptureBuffer The camera's render target (assigned automatically at creation).
local Camera

--- Clears the camera's render target at the given priority.
---@param priority number
function Camera:clear(priority) end

--- Renders the scene to the camera's render target at the given priority.
---@param priority number
function Camera:draw(priority) end

--- Gets the focal length of the camera (effectively the distance at which moving the camera by one pixel corresponds to one pixel movement of a visible object).
---@return number
function Camera:getFocalLength() end

--- Projects a point in 3D space into the screen, using the CPU. Identical to lib3d.project(camera, point)
---@param point Vector3
function Camera:project(point) end

--- A material object that can determine how 3D meshes appear when rendered.
---@class Material3D : table
---@field shader Shader The compiled shader associated with this material.
---@field uniforms table<any> A list of the material's uniforms.
---@field attributes table<table<any>> A list of the material's attributes.
---@field texture Texture|CaptureBuffer A texture to apply to the material (readable via `iChannel0` in the Material Shader).
---@field color Color A tint applied to the material.
---@field uniformmap table<table<string,number>> A list of uniforms, with their OpenGL type values paired to their names.
---@field attributemap table<string> A list of OpenGL attribute names.
local Material = {}

--- Returns the current value of the provided uniform.
---@param name string
---@return unknown value
function Material:getUniform(name) end

--- Sets the value of the provided uniform.
---@param name string
---@param value any
function Material:setUniform(name,value) end

--- Returns the current value of the provided attribute.
---@param name string
---@return table<unknown> value
function Material:getAttribute(name) end

--- Sets the value of the provided attribute.
---@param name string
---@param value table<any>
function Material:setAttribute(name,value) end

return lib3d
