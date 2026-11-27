# Manga Screentone Toon Shader for Godot 4

![Three shapes with dot, line and crosshatch screentone shadows](screenshots/cover.png)

A spatial shader that gives 3D models a printed comic look: two-tone cel shading with screentone in the shadows. Pick dots, lines or crosshatch. The pattern is drawn in screen pixels, so the dot size stays the same at any distance.

## Use it

1. Copy `addons/manga_screentone/` into your project.
2. Make a `ShaderMaterial` on your mesh and set its shader to `manga_screentone.gdshader`.
3. Tune `pattern`, `shadow_threshold`, `shadow_color` and the pattern size in the inspector.

Open this repository as a project to see the demo scene (`demo/main.tscn`) with all three patterns.

Tested with Godot 4.7 in Forward+, Mobile and Compatibility.

## More looks

Anime TV, film, 90s, sketch, painterly and neon presets with a live preview are in the free [3D Toon Shader Maker](https://gameshipkit.com/tools/toon-shader-maker-3d/). The same shader is also on [Godot Shaders](https://godotshaders.com/shader/manga-screentone-toon-shader-dots-lines-crosshatch/).

## License

MIT. Free for commercial and non-commercial projects.
