# Social sharing: LinkedIn and the swipeable panorama carousel

Read this when `Output=carousel` (German `Karussell`) or `Share=linkedin` (German `Teilen=linkedin`) is set, or when the user asks whether the result is readable on LinkedIn or how to make a carousel. Nothing here publishes anything: the user uploads the files manually.

## Why a panorama, not zoom tiles

A hidden-object world is built to be zoomed. A phone feed shows an uploaded image about 400 px wide (assumption: typical phone widths are 360–430 px), so a 16:9 master shrinks every figure to roughly 10–15 px. Silhouettes, the route, the year sign, and the three biggest gags survive; faces, small gags, and the hidden object do not.

Cutting zoom tiles out of that one picture fixes legibility but not the experience: the viewer swipes through crops of something already seen, and the crops are limited by the render's native resolution. Instead, render the year as **one continuous world told from left to right**. Each swipe walks further along the route and forward in time, and each slide is a native render with full detail.

## LinkedIn facts

Verified against LinkedIn Help on 2026-12-15. Re-check before relying on them; limits change.

- **Photo post** ([Share photos](https://www.linkedin.com/help/linkedin/answer/a527229)): at most 5 MB per file; at least 552 × 276 px, 1080 px wide recommended; aspect ratio from 3:1 to 4:5 (width:height), anything taller or wider is centered and cropped; up to 20 photos per post; a post can hold a link or an image, not both. 4:5 is the tallest accepted shape and takes the most feed space.
- **Link preview**: when a URL is shared, LinkedIn builds the preview image from the target page. The often-quoted 1200 × 627 px (about 1.91:1) is a community convention for that preview image and is not required for uploaded photos.
- **Carousel = document post** ([Upload and share documents](https://www.linkedin.com/help/linkedin/answer/a518909)): upload a PDF, PPT, PPTX, DOC, or DOCX of at most 100 MB and 300 pages; LinkedIn recommends PDF, and all pages must have the same size. It is a normal post option on the homepage, in groups, and on Pages (start a post, then More, then Add a document; the help page names no extra subscription or program). After posting, only the description can be edited or the post removed; the document itself cannot be changed. Viewers can download the document as a PDF. This help page was last updated about three years ago, so menu names may differ.
- **Not documented by LinkedIn**: a pixel size for document pages. Use identical page sizes and 4:5 portrait (1080 × 1350 px), which fills the mobile feed; 1:1 also works.
- **Carousel ads** (Campaign Manager, 2–10 image cards) are a different, paid feature and are not needed for an organic post.

## Options

- `Output=carousel`: panorama carousel with `Slides=2..6`, default 4: one slide per quarter of the covered period. Use fewer slides when the evidence is thin; every slide needs at least two evidence-backed mini-stories. Pages are always 4:5, so `Format` is ignored. Only for `Motiv=wimmelbild`; for `Motiv=szene` render one 4:5 image instead.
- `Share=linkedin`: implies `Output=carousel`, then checks the limits above and offers one neutral alt-text sentence. With `Slides=1` there is no carousel: render one single image with `Format=4:5` and export it at 1080 × 1350 px as PNG, or as JPEG at quality 90 if the PNG exceeds 5 MB.
- Without these options never build the carousel unprompted. If the master is 16:9, mention once in the answer that a carousel is possible.
- `Render=prompt` or `Output=prompt`: render nothing; write the world bible and all slide prompts into one prompt file as described in the image-generation reference.

## Panorama procedure

Costs `Slides` image calls instead of one. Announce this and the possible extra AI credits once, before the first call. Make exactly `Slides` calls; repair problems locally. A re-render of a single slide needs the user's explicit wish.

1. **Plan the story as a strip.** Divide the covered period chronologically into `Slides` consecutive segments (four quarters for four slides; if the year is incomplete, divide the covered months). Give each slide two to three mini-stories, one large eye-catcher, and the one red thread, the single route element such as the orange rail, which runs through all slides. Put the year sign on slide 1 only, as a gate the route passes through, because slide 1 is also the cover in the feed. Put the finale on the last slide. Spread the three phases of the running gag across the first, a middle, and the last slide. Hide exactly one search object on exactly one middle slide. Narrative direction is in [seasonal scenes](seasonal-scenes.md).
2. **Write one world bible** of 150–250 words and paste it word for word into every slide prompt: style and material, palette, light from the top left, elevated isometric three-quarter view, scale of figures, the main figure with its accent colour, the helper characters, and the red thread with colour, material, and width (about 4 percent of the page height). Never vary these words between slides.
3. **Canvas.** Render each slide as a 1024 × 1536 px portrait canvas (2:3). The final page is the central 4:5 window of 1024 × 1280 px, so say in the prompt that everything important stays inside the central five sixths of the height.
4. **Seams.** The red thread crosses the left and right edges horizontally at 62 percent of the canvas height from the top (65 percent of the 4:5 page) with the same width and colour. The outer 10 percent of the width on each side is calm ground, meadow, water, or a bridge approach: no figure, no key prop, no building cut by the edge. At every seam both slides show the same transitional season and state, for example melting snow patches and the first crocuses. Write each seam as one sentence and paste it identically into the right-edge description of slide k and the left-edge description of slide k+1. The left edge of slide 1 and the right edge of the last slide are closed (gate, finale), not seams.
5. **Render slide by slide, in order.** Slide 1 has no reference. For slides 2 to N, pass the previous slide of this run as reference image if the tool offers one, and say that it is only to be used for characters, palette, materials, light, thread width, and for continuing its right edge into the left edge of the new slide, and that none of its content may be copied. Only an output of this same run may be passed as a reference, never a user or repository file. If the tool cannot take a reference, rely on the world bible and the seam sentences alone and state that limitation at the end.
6. **Assemble locally** with software that is already installed (Pillow, ImageMagick, or img2pdf); install nothing.
7. **Save** next to the other outputs with the usual collision rule: the slide renders as `github-wrapped-<year>-panel-<n>.png` and the PDF as `github-wrapped-<year>-linkedin-carousel.pdf`.

Reference implementation with Pillow. It crops the central 4:5 window of every slide, optionally shifts it vertically so the thread heights match at the seams, writes the PDF, and writes a joined strip that previews the swipe:

```python
from PIL import Image

W, H = 1080, 1350
PANELS = []                       # slide files in swipe order, ideally 1024 x 1536 each
OFFSETS = [0] * len(PANELS)       # vertical window shift in source pixels

def page(path, shift):
    im = Image.open(path).convert("RGB")
    if im.width * 1.25 <= im.height:               # portrait canvas: window slides vertically
        w, h = im.width, round(im.width * 1.25)
        left, top = 0, (im.height - h) // 2 + shift
    else:                                          # wider canvas: centered 4:5 window
        w, h = round(im.height * 0.8), im.height
        left, top = (im.width - w) // 2, 0
    assert 0 <= left and left + w <= im.width and 0 <= top and top + h <= im.height, path
    return im.crop((left, top, left + w, top + h)).resize((W, H), Image.Resampling.LANCZOS)

pages = [page(p, o) for p, o in zip(PANELS, OFFSETS)]
pages[0].save(OUT_PDF, "PDF", save_all=True, append_images=pages[1:],
              resolution=150.0, quality=92)

strip = Image.new("RGB", (W * len(pages), H))
for i, pg in enumerate(pages):
    strip.paste(pg, (i * W, 0))
strip.resize((strip.width // 3, strip.height // 3), Image.Resampling.LANCZOS).save(OUT_STRIP)
```

A 1024 × 1536 canvas leaves 256 px of vertical slack, so a window shift of up to ±128 px is possible. A positive shift moves the window down, so the slide's content moves up on the page. Compare the thread height at the right edge of slide k with the left edge of slide k+1 in the strip and choose the offsets so they match, with 3 percent of the page height as tolerance. Do not exceed the slack and do not scale the slides unevenly to force a match.

## Acceptance

- `pdfinfo` (or equivalent) reports `Slides` pages, identical page sizes, and a file well under 100 MB.
- View the strip, then each page in full. Check the seams: the thread, ground, season, light, and character style must continue without a visible jump, and no figure may be cut at an edge. View the cover and one inner page at 400 px wide: the year sign, the main figure, and the biggest gag of each slide must still read.
- Check all words: only the year on slide 1, no other text. Find the hidden object. Check each slide against the privacy rules.
- If a seam still jumps after the offset fix, or the tool ignored the reference, say so plainly with the affected slide numbers instead of presenting it as seamless; offer a single-slide re-render.
- Report in at most three short sentences what was built, where, and that the user must upload the PDF manually. Offer one neutral alt-text sentence per page if asked. Add a short search question without the solution.

## Fallback: zoom pages from an existing image

Use this only when the user wants a carousel from an already finished single image without new image calls. These are zoom tiles, not a panorama: say so, and offer the panorama carousel.

Page 1 shows the whole image fitted to the page width over a blurred, darkened copy of itself. Pages 2 to N are 4:5 crops of that image in story order, each centered on one readable mini-scene, never cutting through a face or the key prop. Enlarge a crop by at most 2× relative to the image model's native output, not the upscaled export: an upscaled 2560 px master from a 1536 px render has only 1536 px of real detail. That means a crop width of about 35 percent of the master width or more, which on a 16:9 master leaves little vertical travel, so expect about five slides with overlap. Keep every crop fully inside the master. Check the same acceptance points except the seams.

```python
from PIL import Image, ImageEnhance, ImageFilter

W, H = 1080, 1350
master = Image.open(MASTER).convert("RGB")
BOXES = []                       # (left, top, width, height), ratio 4:5, story order
assert all(x >= 0 and y >= 0 and x + w <= master.width and y + h <= master.height
           and abs(w / h - 0.8) < 0.005 for x, y, w, h in BOXES)
cover = ImageEnhance.Brightness(
    master.resize((W, H)).filter(ImageFilter.GaussianBlur(40))).enhance(0.6)
fit = master.resize((W, round(W * master.height / master.width)), Image.Resampling.LANCZOS)
cover.paste(fit, (0, (H - fit.height) // 2))
slides = [cover] + [master.crop((x, y, x + w, y + h)).resize((W, H), Image.Resampling.LANCZOS)
                    for x, y, w, h in BOXES]
slides[0].save(OUT_PDF, "PDF", save_all=True, append_images=slides[1:],
               resolution=150.0, quality=92)
```
