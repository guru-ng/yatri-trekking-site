# Yatri Trekking website redesign (English)

Homepage design for [en.yatritrekking.com](https://en.yatritrekking.com) and the photos it uses.
the currently live page https://guru-ng.github.io/yatri-trekking-site/ 
```
Yatri Trekking Home.dc.html   the homepage design (synced with the Claude design canvas)
images/                       every photo the page uses, at fixed names and paths
scripts/fetch-live-photos.sh  downloads the current live-site photos into images/
```

## Adding the photos

The page already points at the paths below. Drop each photo in with **exactly** that name and the page picks it up.

**Fastest start:** run this from the repo root on your Mac to pull the current live-site photos into place:

```bash
bash scripts/fetch-live-photos.sh
```

Then swap in better or bigger photos whenever you like, keeping the same file names.

Rules:

- Names are lowercase, with hyphens, and must match the table exactly (including the folder).
- Use `.webp` (the logo stays `.svg`). If a photo is JPG or PNG, convert it (for example with [Squoosh](https://squoosh.app)), or keep the JPG and tell Claude to change the extension in the page.
- Aim for under 400 KB per photo (hero under 700 KB). The live-site thumbnails are small (about 500 px), so larger originals at the sizes below will look much sharper.
- Destination and region cards are portrait (3:4 and 4:5); landscape photos get cropped to the centre.

## Photo checklist

| File | Shows | Used on the page | Ideal size | Live-site source |
|---|---|---|---|---|
| `images/brand/logo.svg` | Yatri Trekking logo | Header | SVG | [current](https://img.yatritrekking.com/themes/images/logo.svg) |
| `images/hero/everest-ama-dablam.webp` | Ama Dablam and Everest at sunrise | Hero background | 2400 × 1400, landscape | [current](https://img.yatritrekking.com/uploads/homeslide/desktop/everest-view-and-amadablam-.webp) |
| `images/destinations/nepal.webp` | Nepal (Mahabouddha temple, Patan) | Destination card | 900 × 1200, portrait 3:4 | [current](https://img.yatritrekking.com/uploads/category/mahabuddha-thumb-500x340.webp) |
| `images/destinations/bhutan.webp` | Bhutan | Destination card, Bhutan menu | 900 × 1200, portrait 3:4 | [current](https://img.yatritrekking.com/uploads/category/category-thumb.webp) |
| `images/destinations/tibet.webp` | Potala Palace, Lhasa | Destination card, Tibet menu | 900 × 1200, portrait 3:4 | [current](https://img.yatritrekking.com/uploads/category/potala-palace600x385.webp) |
| `images/destinations/india-ladakh.webp` | India & Ladakh (Jama Masjid, Delhi) | Destination card | 900 × 1200, portrait 3:4 | [current](https://img.yatritrekking.com/uploads/category/jama-masjid-thumb-500x385.webp) |
| `images/regions/everest-khumbu.webp` | Everest & Khumbu trail | Regions carousel, Nepal menu | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/everest-monastery-trek-thum.webp) |
| `images/regions/annapurna.webp` | Thorong La pass, Annapurna | Regions carousel | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/thorang-pass-600x385.webp) |
| `images/regions/manaslu-tsum.webp` | Manaslu circuit | Regions carousel | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/tour-du-manaslu-600x385.webp) |
| `images/regions/mustang.webp` | Tsarang, Upper Mustang | Regions carousel | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/tsarang-mustang-thumb-600x3.webp) |
| `images/regions/langtang-helambu.webp` | Langtang & Helambu | Regions carousel | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/package-thumb-500x340%282%29.webp) |
| `images/regions/kanchenjunga-makalu.webp` | Drohma peak, Kanchenjunga area | Regions carousel | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/drohma-peak-500x385.webp) |
| `images/regions/off-the-beaten-path.webp` | Remote trail (Dolpo, Humla…) | Regions carousel, About menu | 800 × 1000, portrait 4:5 | [current](https://img.yatritrekking.com/uploads/category/trek-hors-de-sentier-battus-nepal-500x385.webp) |
| `images/styles/peak-climbing-6000m.webp` | Parchamo / 6,000 m peak | Big tile in “Summit, fly, celebrate” | 1400 × 1200 | [current](https://img.yatritrekking.com/uploads/category/pachermo-peak-600x385-1.webp) |
| `images/styles/expedition-7000m.webp` | Ratna Chuli expedition | Small tile | 900 × 700 | [current](https://img.yatritrekking.com/uploads/category/expedition-ratna-chuli600x3.webp) |
| `images/styles/expedition-8000m.webp` | 8,000 m expedition | Small tile | 900 × 700 | [current](https://img.yatritrekking.com/uploads/category/category-thumb-500x385-1.webp) |
| `images/styles/private-tours.webp` | Private tour in Nepal | Small tile | 900 × 700 | [current](https://img.yatritrekking.com/uploads/category/category-thumb-500x385-4.webp) |
| `images/styles/honeymoon.webp` | Honeymoon in the Himalaya | Small tile, Travel styles menu | 900 × 700 | [current](https://img.yatritrekking.com/uploads/category/honeymoontrip-thumb-500x385.webp) |
| `images/blog/manaslu-circuit-attractions.webp` | Blog: Manaslu Circuit attractions | Blog card | 1200 × 750, 16:10 | [current](https://img.yatritrekking.com/uploads/blog/manaslu-circuit-attractions-nepal.webp) |
| `images/blog/top-7000m-peaks.webp` | Blog: top 7,000 m peaks | Blog card | 1200 × 750, 16:10 | [current](https://img.yatritrekking.com/uploads/blog/7000m-himalayan-peak-in-nepal.webp) |
| `images/blog/beginner-6000m-peaks.webp` | Blog: 6,000 m peaks for beginners | Blog card, Travel info menu | 1200 × 750, 16:10 | [current](https://img.yatritrekking.com/uploads/blog/beginner-6000m-peaks-nepal.webp) |

Some photos appear twice (a card and a dropdown-menu feature), so 21 files cover the whole page.

## Syncing with the design canvas

After pushing photos, ask Claude to “pull the photos from the repo into the design”: it copies `images/` into the canvas next to the page.
