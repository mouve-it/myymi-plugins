---
name: myymi-buy
description: Find and buy second-hand items on Myymi. Use when the user is looking for something used, wants a deal, compares prices, or asks to buy, make an offer on, or track an item or order.
---

# Find and buy on Myymi

1. Call `search_listings` with a plain-language `q` in any language; price words like "under 150" work. Pass `near` (a city) when you know where the user is.
2. Compare the best few with links: price, total delivered, condition, defects, specs, seller rating and distance. Don't invent details the listing doesn't give.
3. If nothing fits, try broader words, then offer `send_trace` so Myymi alerts the user when a match appears.
4. To buy, call `buy_listing`. The user approves and pays with their own tap on the checkout link; never claim an item is paid for until the order says so.
5. Offers: `make_offer` once per item; it waits for the seller.
6. Orders: `get_order` and `list_my_orders`. Only call `order_action` to confirm "item is OK", cancel or similar when the user asks for exactly that: it can't be undone.

Payment is held until the parcel is dropped at a locker and the buyer has checked the item.
