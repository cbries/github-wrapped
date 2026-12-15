# Social sharing: LinkedIn and the swipeable carousel

Read this when `Output=carousel` (German `Karussell`) or `Share=linkedin` (German `Teilen=linkedin`) is set, or when the user asks whether the result is readable on LinkedIn or how to make a carousel. Nothing here publishes anything: the user uploads the files manually.

## Why a slide series, not zoom tiles

A hidden-object world is built to be zoomed. A phone feed shows an uploaded image about 400 px wide (assumption: typical phone widths are 360–430 px), so a 16:9 master shrinks every figure to roughly 10–15 px. Silhouettes, the route, the year sign, and the three biggest gags survive; faces, small gags, and the hidden object do not.

Cutting zoom tiles out of that one picture fixes legibility but not the experience: the viewer swipes through crops of something already seen, and the crops are limited by the render's native resolution. Instead, render the year as **a chronological series of self-contained scenes in one consistent world**. Each slide is a native render with full detail. The story, characters, and style connect the pages; no physical object needs to cross a page boundary.

## LinkedIn facts

Verified against LinkedIn Help on 2026-12-15. Re-check before relying on them; limits change.

- **Photo post** ([Share photos](https://www.linkedin.com/help/linkedin/answer/a527229)): at most 5 MB per file; at least 552 × 276 px, 1080 px wide recommended; aspect ratio from 3:1 to 4:5 (width:height), anything taller or wider is centered and cropped; up to 20 photos per post; a post can hold a link or an image, not both. 4:5 is the tallest accepted shape and takes the most feed space.
- **Link preview**: when a URL is shared, LinkedIn builds the preview image from the target page. The often-quoted 1200 × 627 px (about 1.91:1) is a community convention for that preview image and is not required for uploaded photos.
- **Carousel = document post** ([Upload and share documents](https://www.linkedin.com/help/linkedin/answer/a518909)): upload a PDF, PPT, PPTX, DOC, or DOCX of at most 100 MB and 300 pages; LinkedIn recommends PDF, and all pages must have the same size. It is a normal post option on the homepage, in groups, and on Pages (start a post, then More, then Add a document; the help page names no extra subscription or program). After posting, only the description can be edited or the post removed; the document itself cannot be changed. Viewers can download the document as a PDF. This help page was last updated about three years ago, so menu names may differ.
- **Not documented by LinkedIn**: a pixel size for document pages. Use identical page sizes and 4:5 portrait (1080 × 1350 px), which fills the mobile feed; 1:1 also works.
- **Carousel ads** (Campaign Manager, 2–10 image cards) are a different, paid feature and are not needed for an organic post.

## Options

- `Output=carousel`: illustrated slide series with `Slides=2..6`, default 4: one slide per quarter of the covered period. Use fewer slides when the evidence is thin; every slide needs at least two evidence-backed mini-stories. Pages are always 4:5, so `Format` is ignored. Only for `Motiv=wimmelbild`; for `Motiv=szene` render one 4:5 image instead.
- `Share=linkedin`: implies `Output=carousel`, then checks the limits above and offers one neutral alt-text sentence. With `Slides=1` there is no carousel: render one single image with `Format=4:5` and export it at 1080 × 1350 px as PNG, or as JPEG at quality 90 if the PNG exceeds 5 MB. Both `Share=linkedin` and `Output=carousel` also include a copy-ready post as specified below.
- Without these options never build the carousel unprompted. If the master is 16:9, mention once in the answer that a carousel is possible.
- `Render=prompt` or `Output=prompt`: render nothing; write the world bible and all slide prompts into one prompt file as described in the image-generation reference.

## Copy-ready LinkedIn post

For `Share=linkedin` or `Output=carousel`, provide a finished post alongside the result, including when there is only one slide. Default the post to **German**, even in an English conversation; an explicit language choice such as `Language=English` or `Sprache=Englisch` takes precedence. Do not generate both languages unless requested.

Write an original, readable first-person year-in-review in the user's voice, not just a list of captions. Include:

- A prose opening and narrative paragraphs explaining the user's evidenced work, themes, technical changes and their significance. Include a reflection or learning only when supported by the evidence or supplied by the user; do not invent opinions, feelings, outcomes or personal experiences.
- A concise selection of verified, shareable numbers and highlights, such as commits, authored pull requests or merged PRs, active days, technologies or work themes, when reliable data is available. Compute relevant aggregates locally from the selected, deduplicated and authorized evidence; identify the period and scope, and distinguish created from merged PRs. Verify denominators and definitions for rates, language shares, lines changed or other derived figures before using them. Label partial coverage as partial rather than presenting it as the whole year; do not infer zeros from missing data or estimate gaps. Omit unsupported or unsafe metrics and sections instead of copying numbers or technology details from an example.
- In swipe order, one brief, numbered explanation for **every** final slide: describe a recognizable feature actually visible on that page and explain its connection to an evidenced, shareable work theme. For `Slides=1`, explain the one image. Do not give away the hidden object's location. If a final image cannot be inspected, say its visual details could not be verified and avoid claiming that a planned detail is visible. For prompt-only output, label explanations as planned motifs, not completed images.
- A short closing invitation, a clear statement that the illustrations were AI-generated when they actually were, and a small set of relevant hashtags.

Use only verified, non-sensitive facts suitable for sharing publicly; access to private or organization repositories is not permission to disclose their names, identifying details, internal technologies, or confidential metrics. Generalize or omit unsafe details, and never invent accomplishments, metrics, project details, names, or person @mentions. If little evidence can be shared, write an appropriately shorter post rather than filling gaps. Keep the text compact enough for a LinkedIn post while retaining an explanation for every page.

Put the post in its own plain-text code block for copying, with actual LF line breaks, not literal `\n`, HTML, or Markdown formatting inside the post. Put one U+2800 BRAILLE PATTERN BLANK on a separate line between paragraphs as an invisible spacer, and tell the user that these lines are intentional and should be checked in LinkedIn's editor because rendering or pasting may vary. End with a small, relevant set of hashtags; these are hashtags, not unsolicited @mentions. The user reviews and publishes manually; never post automatically.

## Slide series procedure

Costs `Slides` image calls instead of one. Announce this and the possible extra AI credits once, before the first call. Make exactly `Slides` calls; repair problems locally. A re-render of a single slide needs the user's explicit wish.

1. **Plan the story as a series.** Divide the covered period chronologically into `Slides` consecutive segments (four quarters for four slides; if the year is incomplete, divide the covered months). Give each slide two to three mini-stories and one large eye-catcher. Connect the slides through the recurring main character, visual style and running gag, not a physical route across page edges. Put the year sign on slide 1 only, because slide 1 is also the cover in the feed. Put the finale on the last slide. Spread the three phases of the running gag across the first, a middle, and the last slide. Hide exactly one search object on exactly one middle slide. Narrative direction is in [seasonal scenes](seasonal-scenes.md).
2. **Write one world bible** of 150–250 words and paste it word for word into every slide prompt: style and material, palette, light from the top left, elevated isometric three-quarter view, scale of figures, the main figure with its accent colour, and the helper characters. Never vary these words between slides.
3. **Canvas.** Render each slide as a 1024 × 1536 px portrait canvas (2:3). The final page is the central 4:5 window of 1024 × 1280 px, so say in the prompt that everything important stays inside the central five sixths of the height.
4. **Self-contained edges.** Include this instruction in every slide prompt: “No continuous pipes, roads, rails, cables, rivers, conveyor belts or other linear objects crossing the left or right edge; no connections between pages. Keep all such objects entirely within this slide, ending naturally within the scene. Leave the side edges calm, without cut-off figures, key props or buildings.” This applies to foreground and background, including extra parallel lines. Recurring objects appear as separate complete objects, not as the same object continuing across pages. Do not request matching edges or a seamless panorama. Prompts are not proof that the rendered edges satisfy this rule.
5. **Render slide by slide, in order.** Slide 1 has no reference. For slides 2 to N, pass the previous slide of this run as reference image if the tool offers one, and say that it is only to be used for characters, palette, materials, perspective, and light; do not copy its scenes or continue its objects or edges. Only an output of this same run may be passed as a reference, never a user or repository file. If the tool cannot take a reference, rely on the world bible alone and state that limitation at the end.
6. **Inspect and assemble locally** with software that is already installed (Pillow, ImageMagick, or img2pdf); install nothing. Inspect both side edges of every actual final 4:5 crop and the joined strip at full resolution using the checks below. Do not treat a shared prompt or similar style as proof that the edges are clean.
7. **Save** next to the other outputs with the usual collision rule: the slide renders as `github-wrapped-<year>-panel-<n>.png` and the PDF as `github-wrapped-<year>-linkedin-carousel.pdf`.

Reference implementation with Pillow. Set `PANELS`, `OFFSETS`, `OUT_PDF`, and `OUT_STRIP` for this run. First use the crop and strip portions to inspect the result; write the PDF only after visually checking every page edge as described below. Keep the unmodified source panels.

```python
from PIL import Image

W, H = 1080, 1350
PANELS = []                       # slide files in swipe order, ideally 1024 x 1536 each
OFFSETS = [0] * len(PANELS)       # vertical window shift in source pixels
assert PANELS and len(OFFSETS) == len(PANELS)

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
strip = Image.new("RGB", (W * len(pages), H))
for i, pg in enumerate(pages):
    strip.paste(pg, (i * W, 0))
strip.save(OUT_STRIP)             # inspect at full size, especially each join

# Only after the page edge and visual checks below pass:
# pages[0].save(OUT_PDF, "PDF", save_all=True, append_images=pages[1:],
#               resolution=150.0, quality=92)
```

A 1024 × 1536 canvas leaves 256 px of vertical slack, so a window shift of up to ±128 px is possible. A positive shift moves the window down, so the slide's content moves up on the page. Other image dimensions have different slack; use the actual dimensions. Keep all important content, do not exceed the crop bounds or scale slides unevenly, and inspect the resulting edges again.

### Edge checks and failure handling

After cropping and resizing to 1080 × 1350, inspect both side edges of every page at full resolution and each adjacent pair in the joined strip. Check foreground and background for any pipes, roads, rails, cables, rivers, conveyor belts or other linear objects reaching either edge, including multiple parallel lines. Check also for cut-off figures, key props or buildings. Each slide must stand alone; matching colour or height does not make an edge-crossing object acceptable.

If an edge fails, try only a feasible local crop adjustment that removes the problem without cutting key content; recheck all edges of the affected page. Do not distort, rotate, mirror or draw over the artwork to disguise a mismatch. If an edge still fails or visual inspection is unavailable, report the affected pages and issue, and do not deliver it as a passed final. A clearly labelled draft is acceptable if useful. Offer a targeted re-render only with the user's explicit approval and disclose any possible extra credits.

After export, inspect the PDF pages and their edges again because cropping or resampling can change the result. A renderer without reference support is not by itself proof of failure, but all the same checks still apply.

## Acceptance

- `pdfinfo` (or equivalent) reports `Slides` pages, identical page sizes, and a file well under 100 MB.
- Inspect both side edges of every page and every adjacent pair as above, then view each page in full. No linear object may run off a side edge; no figure, key prop or building may be cut there. The visual style and characters should be consistent without requiring a continuous landscape. View the cover and one inner page at 400 px wide: the year sign, the main figure, and the biggest gag of each slide must still read.
- Check all words: only the year on slide 1, no other text. Find the hidden object. Check each slide against the privacy rules.
- If an edge fails or cannot be verified, follow the failure handling above; say so plainly with the affected slide numbers.
- Report in at most three short sentences what was built, where, and that the user must upload the PDF manually. Add the separate copy-ready LinkedIn post. Offer one neutral alt-text sentence per page if asked. Add a short search question without the solution.

## Fallback: zoom pages from an existing image

Use this only when the user wants a carousel from an already finished single image without new image calls. These are zoom tiles, not separately rendered scenes: say so, and offer the illustrated slide series.

Page 1 shows the whole image fitted to the page width over a blurred, darkened copy of itself. Pages 2 to N are 4:5 crops of that image in story order, each centered on one readable mini-scene, never cutting through a face or the key prop. Enlarge a crop by at most 2× relative to the image model's native output, not the upscaled export: an upscaled 2560 px master from a 1536 px render has only 1536 px of real detail. That means a crop width of about 35 percent of the master width or more, which on a 16:9 master leaves little vertical travel, so expect about five slides with overlap. Keep every crop fully inside the master. Check the same acceptance points except the self-contained side-edge requirement, since existing artwork may contain cut-off paths or objects; disclose those limitations.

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
