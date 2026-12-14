---
name: myymi-browse
description: Show Myymi stores, picks and feeds. Use when the user types "/myymi ..." or "myymi ...", names a Myymi store like @alo, or asks what's new, deals, picks for them or items nearby.
---

# Browse Myymi

Call the `myymi` tool with exactly what the user typed after "myymi": a store (`@alo`), `forme` for picks, `new`, `deals`, `nearby` or `near Tartu`, `following`, `inbox`, or anything else as a search.

Show a short list: title linked to its url, price, condition, place, deal label and the first "why". When the host shows Myymi cards, keep your text short and let the cards carry the items.

Empty picks mean Myymi doesn't know what the user wants yet: ask what they're looking for and offer `send_trace`.
