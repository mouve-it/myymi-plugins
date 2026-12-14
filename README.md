# Myymi plugins

Official plugins that connect AI assistants to [Myymi](https://myymi.com), the second-hand marketplace for Estonia and the Baltics.

| Folder | For | How it's published |
|---|---|---|
| `plugins/myymi` | Claude (Claude Code, claude.ai) | Claude plugin directory; also installable from this marketplace |
| `chatgpt` | ChatGPT | ZIP uploaded at platform.openai.com/plugins (`DEMO_URL=… chatgpt/build.sh`) |

Both use the same Myymi MCP server, `https://myymi.com/mcp` (OAuth sign-in), and the same three skills: sell, buy and browse.

Install in Claude Code:

```
/plugin install myymi --marketplace mouve-it/myymi-plugins
```

How it works for users: https://myymi.com/ai · Support: https://myymi.com/support
