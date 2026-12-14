# Myymi for Claude

Myymi is a second-hand marketplace for Estonia and the Baltics with parcel-locker delivery. This plugin connects Claude to it, so you can sell and buy used items by chatting.

## What you can do

- **Sell:** send a few photos and a word on condition. Claude identifies the item, asks at most three questions, suggests a price and posts it once you say OK.
- **Buy:** "Find an RTX 3060 under €200 near Tartu". Claude compares the best matches with the total price delivered, and starts the purchase; you approve the payment yourself.
- **Browse:** `/myymi @alo`, `/myymi forme`, `/myymi deals`, `/myymi near Riga`.
- **Alerts and orders:** ask Claude to watch for an item, follow a store, or check where your order is.

## Setup

In Claude Code:

```
/plugin install myymi --marketplace mouve-it/myymi-plugins
```

Or find **Myymi** in Claude's plugin directory. Install the plugin, then sign in to Myymi (Google or email) when Claude asks and tap **Allow**. Search works without signing in. You can disconnect any time on your Myymi profile.

The plugin adds the Myymi MCP server (`https://myymi.com/mcp`) and three skills: `sell`, `buy` and `browse`.

## Safety

Claude can't pay by itself: every payment needs your own tap. Phones, tablets, laptops and items over €250 go live only after you sign in and tap Publish.

## Links

- How it works: https://myymi.com/ai
- Support: https://myymi.com/support
- Privacy policy: https://myymi.com/privacy
- Terms: https://myymi.com/terms
