#!/usr/bin/env bash
# Downloads the current yatritrekking.com photos into images/ with the names the page expects.
# Usage (from the repo root):  bash scripts/fetch-live-photos.sh
set -uo pipefail
cd "$(dirname "$0")/.."
ok=0; fail=0
get() {
  mkdir -p "$(dirname "$1")"
  if curl -fsSL -g --retry 2 -o "$1" "$2"; then echo "ok    $1"; ok=$((ok+1)); else echo "FAIL  $1  <-  $2"; fail=$((fail+1)); fi
}
get "images/brand/logo.svg" "https://img.yatritrekking.com/themes/images/logo.svg"
get "images/hero/everest-ama-dablam.webp" "https://img.yatritrekking.com/uploads/homeslide/desktop/everest-view-and-amadablam-.webp"
get "images/destinations/nepal.webp" "https://img.yatritrekking.com/uploads/category/mahabuddha-thumb-500x340.webp"
get "images/destinations/bhutan.webp" "https://img.yatritrekking.com/uploads/category/category-thumb.webp"
get "images/destinations/tibet.webp" "https://img.yatritrekking.com/uploads/category/potala-palace600x385.webp"
get "images/destinations/india-ladakh.webp" "https://img.yatritrekking.com/uploads/category/jama-masjid-thumb-500x385.webp"
get "images/regions/everest-khumbu.webp" "https://img.yatritrekking.com/uploads/category/everest-monastery-trek-thum.webp"
get "images/regions/annapurna.webp" "https://img.yatritrekking.com/uploads/category/thorang-pass-600x385.webp"
get "images/regions/manaslu-tsum.webp" "https://img.yatritrekking.com/uploads/category/tour-du-manaslu-600x385.webp"
get "images/regions/mustang.webp" "https://img.yatritrekking.com/uploads/category/tsarang-mustang-thumb-600x3.webp"
get "images/regions/langtang-helambu.webp" "https://img.yatritrekking.com/uploads/category/package-thumb-500x340(2).webp"
get "images/regions/kanchenjunga-makalu.webp" "https://img.yatritrekking.com/uploads/category/drohma-peak-500x385.webp"
get "images/regions/off-the-beaten-path.webp" "https://img.yatritrekking.com/uploads/category/trek-hors-de-sentier-battus-nepal-500x385.webp"
get "images/styles/peak-climbing-6000m.webp" "https://img.yatritrekking.com/uploads/category/pachermo-peak-600x385-1.webp"
get "images/styles/expedition-7000m.webp" "https://img.yatritrekking.com/uploads/category/expedition-ratna-chuli600x3.webp"
get "images/styles/expedition-8000m.webp" "https://img.yatritrekking.com/uploads/category/category-thumb-500x385-1.webp"
get "images/styles/private-tours.webp" "https://img.yatritrekking.com/uploads/category/category-thumb-500x385-4.webp"
get "images/styles/honeymoon.webp" "https://img.yatritrekking.com/uploads/category/honeymoontrip-thumb-500x385.webp"
get "images/blog/manaslu-circuit-attractions.webp" "https://img.yatritrekking.com/uploads/blog/manaslu-circuit-attractions-nepal.webp"
get "images/blog/top-7000m-peaks.webp" "https://img.yatritrekking.com/uploads/blog/7000m-himalayan-peak-in-nepal.webp"
get "images/blog/beginner-6000m-peaks.webp" "https://img.yatritrekking.com/uploads/blog/beginner-6000m-peaks-nepal.webp"
echo "Done: $ok downloaded, $fail failed."
