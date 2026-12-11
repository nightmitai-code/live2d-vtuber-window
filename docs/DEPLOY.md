# Deploy as a public link (Cloudflare Workers, free tier)

```bash
npx -y wrangler login   # first time only: log in / sign up for a free Cloudflare account
npm run build            # runs the TypeScript check first; fix any error it reports
npx -y wrangler deploy   # the wrangler.jsonc in the repo root is picked up automatically
```

The deploy prints a URL like:

```
https://live2d-vtuber-window.<your-subdomain>.workers.dev
```

Open it yourself first (check the right character loads, drag the head,
try an expression), then share the link. Anyone with the link can open it;
face tracking runs locally in their browser.

- After changing the model in `public/model/` or editing code, re-run
  `npm run build` + `npx -y wrangler deploy`. The URL stays the same.
- To host two characters at once, deploy twice with a different `name`
  in `wrangler.jsonc` for the second one — you will get a second URL.
- To take the link down, delete the Worker in the Cloudflare dashboard.

Note on AGPL-3.0: deploying a modified version as a hosted service means
the corresponding source must be available to its users — linking the
public GitHub repository from the deployed page / README satisfies this.
