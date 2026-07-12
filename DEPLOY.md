# Deploy the explorer to GitHub Pages

Run these two commands from a stable network (NOT the VPN/proxy that blocked the
large upload). The repo and remote are already configured.

## 1. Push the site (~102 MB, one-off)
    cd ~/Documents/GitHub/dvt-vein-scrnaseq-explorer
    git push -u origin main

## 2. Enable GitHub Pages (serve from main / root)
    gh api --method POST repos/bt-heidi/dvt-vein-scrnaseq-explorer/pages \
      -f 'source[branch]=main' -f 'source[path]=/'

(Or, in the browser: repo Settings -> Pages -> Source = "Deploy from a branch",
Branch = main, folder = / (root), Save.)

## 3. Your public URL (live ~1 minute after step 2)
    https://bt-heidi.github.io/dvt-vein-scrnaseq-explorer/

If `git push` still stalls on a good network, retry it once or twice; a `.nojekyll`
file is already included so Pages serves the shinylive assets unprocessed.
