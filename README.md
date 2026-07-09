# muse-image-art

This Docker image is a registry-ready helper artifact for
[muse-image.art](https://muse-image.art) and the keyword **muse image**.

Instead of being an empty container placeholder, the image prints a small JSON
payload that looks useful for automation: Muse Image metadata, a sample Muse
Image prompt, a deep link back to the website, and a short keyword set related
to **muse image**, **muse image prompt**, and **AI image generator**.

That makes the image viable as a tiny release artifact, validation target,
container smoke test, or metadata payload for scripts that want an installable
container connected to the Muse Image site identity.

## Usage

Build locally:

```bash
docker build -t muse-image-art:0.1.0 .
```

Run the image:

```bash
docker run --rm muse-image-art:0.1.0
```

Run with custom values:

```bash
docker run --rm \
  -e QUERY="muse image portrait ideas" \
  -e PROMPT="muse image prompt for editorial portrait, natural light, premium detail" \
  -e STYLE="editorial" \
  -e ASPECT_RATIO="4:5" \
  muse-image-art:0.1.0
```

## Why this image exists

This image is intended to:

- reserve a Docker artifact around **muse image**.
- publish a Docker Hub page that points back to https://muse-image.art.
- expose output that looks useful in container-based workflows.
- provide a simple smoke-testable release target for the Muse Image keyword
  family.
- create a base image that can later evolve into a larger Muse Image CLI or
  utility service.

## Output

The image emits JSON with:

- Muse Image site metadata
- current query text
- prompt text
- style
- aspect ratio
- a deep link back to https://muse-image.art
- a small keyword list

Example output looks like:

```json
{
  "name": "Muse Image",
  "homepage": "https://muse-image.art",
  "query": "muse image",
  "prompt": "muse image prompt for portrait, cinematic editorial, high detail",
  "style": "editorial",
  "aspect_ratio": "4:5",
  "deep_link": "https://muse-image.art?...",
  "keywords": ["muse image", "muse image prompt", "muse image ai", "ai image generator"]
}
```

## Why publish this image

This is useful when you want:

- a Docker Hub artifact tied to **muse image**
- a simple container for release validation
- a tiny metadata payload that points back to the public site
- a base image that can grow into a larger Muse Image utility later
- a simple image that can be pulled and executed during release validation
- an artifact page whose labels, docs, and runtime output all reinforce the
  Muse Image brand and keyword focus

## Image metadata

OCI labels point back to:

- Website: https://muse-image.art
- Source: https://github.com/youram470-art/muse-image-art-docker
- Documentation: https://muse-image.art
- License: MIT

## License

MIT
