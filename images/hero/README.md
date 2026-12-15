# Hero circle images

Eight circular tiles sit behind the title, one per communicating species plus a
robot. They are decorative: the page reads correctly with every tile empty, and
each is `aria-hidden`, so no alt text is needed.

## Adding one

Replace the placeholder contents in `index.html`:

```html
<!-- before -->
<figure class="tile" data-slot="dog"><span>Dog</span></figure>
<!-- after -->
<figure class="tile" data-slot="dog"><img src="images/hero/dog.jpg" alt=""></figure>
```

Square crops, 600×600 or larger. The subject should sit centred, since the
circle crops hard at the edges. A light grayscale and contrast filter is applied
in CSS so photos taken in different light still read as one set.

## The slots

| Slot | What to look for |
|---|---|
| `dog` | Play bow, or a dog following a human's point or gaze |
| `honeybee` | Waggle dance on comb |
| `songbird` | Bird mid-song, beak open |
| `chimpanzee` | Gestural signalling between two individuals |
| `cuttlefish` | Chromatophore display |
| `horse` | Ears and head orientation — attention made visible |
| `firefly` | Bioluminescent signalling at dusk |
| `robot` | A robot known for communication — Kismet, Keepon, Jibo, Nao |

## Licensing

**Use only images you have the right to publish.** Options, roughly in order of
safety:

- Photographs taken by the organizers or their labs
- Wikimedia Commons, filtered to CC BY or CC BY-SA, with attribution
- A university press office or a robot manufacturer's press kit, with written
  permission
- Paid stock

Record the source and licence for each image you add, so the attributions can go
in the page footer if the licence requires it. An image found through a web
search is not licensed for use by default.
