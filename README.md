# Manga Screentone Toon Shader for Godot 4

Two shaders in one addon: a **material shader** you put on each mesh, and a **post-processing shader** that turns the whole screen into a printed page.

![Three shapes with dot, line and crosshatch screentone shadows](screenshots/cover.png)

A spatial shader that gives 3D models a printed comic look: two-tone cel shading with screentone in the shadows. Pick dots, lines or crosshatch. The pattern is drawn in screen pixels, so the dot size stays the same at any distance.

## Material or post-processing?

![Left: the material shader on each mesh. Right: the post-processing shader over the whole screen](screenshots/material_vs_post.png)

- **Material shader** (`manga_screentone.gdshader`): one mesh at a time. Light and shadow are worked out per object, so you can make only the characters look like a comic and keep the rest normal.
- **Post-processing shader** (`manga_screentone_post.gdshader`): one layer over everything, 2D or 3D. Every object, the floor, the sky and cast shadows get the same tone steps, screentone and ink outlines. Quick to set up, but the same look everywhere.

## Use the material shader

1. Copy `addons/manga_screentone/` into your project.
2. Make a `ShaderMaterial` on your mesh and set its shader to `manga_screentone.gdshader`.
3. Tune `pattern`, `shadow_threshold`, `shadow_color` and the pattern size in the inspector.

## Use the post-processing shader

1. Copy `addons/manga_screentone/` into your project.
2. Add a `CanvasLayer` to your scene, and a `ColorRect` inside it set to Full Rect, with Mouse Filter set to Ignore.
3. Give the `ColorRect` a `ShaderMaterial` with `manga_screentone_post.gdshader`.
4. Tune `pattern`, `tone_steps`, `keep_color` (0 = black ink on paper, 1 = keep the colours) and the outline settings.

Open this repository as a project to see both demos: `demo/main.tscn` (material) and `demo/post_process.tscn` (post-processing, press 0 to 3 to switch the pattern).

Tested with Godot 4.7 in Forward+, Mobile and Compatibility.

## More looks

Anime TV, film, 90s, sketch, painterly and neon presets with a live preview are in the free [3D Toon Shader Maker](https://gameshipkit.com/tools/toon-shader-maker-3d/). The same shader is also on [Godot Shaders](https://godotshaders.com/shader/manga-screentone-toon-shader-dots-lines-crosshatch/).

## License

MIT. Free for commercial and non-commercial projects.
