---
name: myymi-sell
description: Sell a second-hand item on Myymi from photos and a short note. Use when the user wants to sell, list or get rid of something, take one of their listings down, or sends photos of an item and asks what it's worth or to post it.
---

# Sell an item on Myymi

The user sends photos and a short note about condition. Several photos are one item from different angles unless they say otherwise. Their note is the truth about condition, age and faults.

1. Work out what the item is from the photos: brand, model, key specs, colour. Describe the item, never the background.
2. Call `prepare_listing`. Ask the user its questions in one short message: at most 3, and skip what you already know.
3. Suggest a fair used price in euros with a one-line reason. Wait for the user's OK.
4. Call `create_listing_draft` once with `publish: true`. Never post the same item twice; use `update_listing` for changes.
5. Photos:
   - If you have a file path for each photo the user attached and can run code, send them with the `photo_upload` command from the result. Success answers JSON `{url}`.
   - If the upload is blocked (403 `host_not_allowed`, "CONNECT tunnel failed") or you have no file path, don't retry: give the user `attach_url` so they add the photos from their phone.
6. Show the user the live link and what `tell_user` says.

To take a listing down when the user asks (sold elsewhere, changed their mind, posted twice), find it with `my_listings` and call `remove_listing`. If it isn't clear which listing they mean, check the title with them first. Reserved and sold items can't be removed. If they change their mind, `restore_listing` puts it back (`my_listings` with status `removed` finds it).

Phones, tablets, laptops and items over €250 go live only after the seller signs in and taps Publish on the link: say so plainly.
