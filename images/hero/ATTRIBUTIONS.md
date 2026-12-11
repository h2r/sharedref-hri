# Hero image credits

Every file below came from Wikimedia Commons and its licence was checked on the
file's own page before download. All were resized and centre-cropped to square,
which makes them derivative works: the share-alike ones must stay under the
same licence, and the credits must appear wherever the site is published.

| File | Source file on Commons | Author | Licence |
|---|---|---|---|
| `dog.jpg` | Vorderkoerpertiefstellung THWZ (cropped).jpg | Thomas Zimmermann (THWZ) | CC BY-SA 3.0 |
| `bee.jpg` | Bee waggle dance task.jpg | E-square23 | CC BY-SA 4.0 |
| `bird.jpg` | American tree sparrow singing (51102151065).jpg | USFWS Alaska | Public domain |
| `chimp.jpg` | Primate culture.jpg | Bioanthropologist1 | CC BY-SA 4.0 |
| `cuttlefish.jpg` | Camouflage.jpg | Raul654 | CC BY-SA 3.0 |
| `horse.jpg` | Pricked horse ears in black and white (Unsplash).jpg | Trent Hancock | CC0 |
| `kismet.jpg` | Kismet-IMG 6007-black.jpg | Rama | CC BY-SA 3.0 FR |
| `nao.jpg` | Nao humanoid robot.jpg | Jiuguang Wang | CC BY-SA 3.0 |
| `pepper.jpg` | Pepper the Robot.jpg | SoftBank Robotics Europe | CC BY-SA 4.0 |
| `icub.jpg` | ICub Innorobo Lyon 2014.JPG | Xavier Caré / Wikimedia Commons | CC BY-SA 4.0 |
| `aibo.jpg` | Aibo ichigo 01.jpg | Algebar | CC BY-SA 4.0 |
| `paro.jpg` | Dr Shibata discussing PARO, a robotic medical device.jpg | Geraldshields11 | CC BY-SA 4.0 |

Each source page is at `https://commons.wikimedia.org/wiki/File:<name>`.

## Known problems

Six of these do not read at circle size and should be replaced:

- `chimp.jpg` — the Commons file is an infographic with body text, not a photograph
- `cuttlefish.jpg` — a camouflaged cuttlefish; at 60px it is indistinguishable from sand
- `bee.jpg` — a hive-and-researcher scene rather than a bee on comb
- `bird.jpg` — the bird occupies a small part of a wide frame
- `horse.jpg` — the centre crop landed on the muzzle rather than the ears
- `pepper.jpg` — the centre crop landed on the robot's white torso

The fix is better source files and per-tile framing with `object-position`,
rather than a blind centre crop.
