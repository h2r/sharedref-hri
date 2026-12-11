# Shared Reference in HRI — Workshop Website

Static website for the half-day workshop *Shared Reference in HRI: Cross-Species
Perspectives on Embodied Communication*, at ACM/IEEE HRI 2027 (8–12 March 2027,
Santa Clara, California; workshops on 8 March).

Plain HTML and CSS — no build step, no dependencies. Open `index.html` in a
browser to see it exactly as it will appear when deployed.

## Layout

```
index.html          the whole site (single page with anchor nav)
css/style.css       all styling; light + dark via prefers-color-scheme
images/logo.svg     the mark, standalone, fixed colours
images/favicon.svg  simplified mark for the browser tab
images/speakers/    square speaker photos
images/organizers/  square organizer photos
images/hero/        the twelve circle photos, with ATTRIBUTIONS.md
.nojekyll           tells GitHub Pages to serve the files as they are
```

All paths in the HTML are **relative**, so the site works from a subdirectory
such as `/srhri/` without edits.

## Status

Title, abstract, program, organizers, dates and venue come from the accepted
HRI 2027 workshop proposal. Daphna Buchsbaum is named as confirmed; the other
two invited speakers are shown as to-be-confirmed. Submission deadlines are the
main thing still missing. Remove the `<div class="banner">` block in
`index.html` once the details are settled.

## Things to fill in

Every placeholder is wrapped in `<span class="todo">` and renders with a
highlighted background, so unfinished text is obvious on the page itself.
Search for them:

```bash
grep -n 'class="todo"\|TODO@brown.edu' index.html
```

Currently outstanding:

- **Submission format** — length and formatting are deliberately unstated while
  OpenReview is being considered; the 4-page extended abstract wording is in
  the git history if you go back to it
- **Submission deadlines** — notification and camera-ready rows of the dates table
- **Invited speakers II and III** — schedule and speakers grid. Kate Darling
  (Robotics and AI Institute) is the tentative candidate for talk II but is
  deliberately not named on the page until confirmed
- **Submission route** — currently `xiao_he@brown.edu`; swap for a submission
  system link if you use one
- **Photos** — `images/speakers/` and `images/organizers/` are empty
- **Hero circles** — eight labelled placeholders behind the title, one per
  species plus a robot. See `images/hero/README.md` for the slots and for the
  licensing rules; use only images you have the right to publish

The Cross-Species Multimodal Communication Challenge is listed in the schedule
but deliberately not described, so participants do not read the constraints in
advance. The full description is in the proposal if you decide to publish it.

## The mark

Two cones of attention crossing, with tangent elliptical mouths. It is inlined
three times in `index.html` as `<svg class="mark">` rather than linked, so it
picks up `currentColor` in either theme. Each cone is drawn as one path that
runs apex to tangent point, round the far arc of its mouth, and back, so the
body already contains the mouth — nothing is painted over the top. An earlier
version filled the mouths with `--bg`, which left two white patches sitting on
the hero's warm gradient. `images/logo.svg` is the standalone copy with fixed colours,
for slides and posters; `images/favicon.svg` is a heavier-stroked crop, since
the hairlines and alpha overlap of the full mark turn to mud below about 24px.

To change its colour anywhere, set `color` on an ancestor.

## Organizer photos

All four are in `images/organizers/`, named `lastname_firstname.jpeg`:

```
he_ivy.jpeg  yadav_arihant.jpeg  jain_eakta.jpeg  tellex_stefanie.jpeg
```

To replace one, keep the filename and the photo swaps in with no edit to the
HTML. A new name means editing the matching `<img src>` in `index.html`, and
the extension has to be there or the browser will not load it.

The CSS crops each to a square, so a face near the centre survives best. Two
of the current files are small (240×360 and 300×202) and will look soft on a
high-resolution screen; larger versions would be worth asking for.

## Adding a speaker photo

Speakers are all TBA. When one is confirmed, drop a square image into
`images/speakers/` and swap the placeholder block for an `img`:

```html
<!-- before -->
<div class="placeholder" role="img" aria-label="Speaker to be announced">?</div>
<!-- after -->
<img src="images/speakers/name.jpg" alt="Speaker name">
```

## Adding a schedule slot

Copy any `.slot` block. Add `class="slot break"` for breaks and poster sessions
to get the sunken background. `kind` is the small uppercase label, `title` the
bold line, `who` the grey line underneath.

## Hosting

The site is served by GitHub Pages from this repository:

**https://h2r.github.io/srhri/**

To publish a change, commit and push to `main`. Pages rebuilds in a minute or
two; there is no build step and nothing else to run.

```bash
git add -A && git commit -m "..." && git push
```

If Pages is not on yet: repository **Settings → Pages**, set *Source* to
**Deploy from a branch**, branch `main`, folder `/ (root)`, then Save. The
repository has to be public for Pages to work on a free plan.
