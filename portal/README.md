# Portal kit: itch.io + Newgrounds (free traffic)

Download: https://infinite-arena-ten.vercel.app/infinite-arena-portal.zip (793 bytes: a full-screen frame of the live game).
Game updates go live on the portals automatically. You never re-upload.
Traffic shows up in Vercel Analytics as utm_source=itch / newgrounds (and referrer itch.io / ungrounded.net).

## itch.io (~10 min)
1. itch.io → Dashboard → Create new project.
2. Title: `99% Impossible: Infinite Arena`
3. Kind of project: **HTML**. Upload the zip, tick **"This file will be played in the browser"**.
4. Embed options: Viewport **480 x 800**, tick **Mobile friendly** (orientation: portrait), **Fullscreen button**, and **Automatically start on page load**. Leave "SharedArrayBuffer" off.
5. Classification: Games · Genre: Action · Pricing: **No payments** (the in-game store keeps working).
6. Tags: `arcade, bullet-hell, dodge, hard, high-score, leaderboard, mobile, one-button, rage-game, endless`
7. Short description: `Dodge everything. The levels never end. 99% of players won't beat level 10.`
8. Description (paste):

> **The levels never end. They just get harder.**
> Dodge everything, grab the orbs, chain close calls for huge combos, and survive 8 bosses. A trash-talking announcer named Petty roasts every death.
>
> - 5 modes: Classic, Survival, Boss Rush, Daily Challenge, Weekly
> - Online leaderboards
> - Close-call chains: RISKY → DAREDEVIL → MADMAN → UNTOUCHABLE
> - Share your death replay and challenge friends
> - Plays great on phones
>
> Made by Petty Games Studio.

9. Screenshots: use the App Store screenshots in `mobile/store/` (or grab 3 from your phone). Cover image: `og.jpg` (1200x630).
10. Save as **Public**.

## Newgrounds (~5 min)
newgrounds.com → Upload → Game. Upload the same zip, size 480x800, "Mobile friendly" on, same title/description, rating E.

## Not supported
CrazyGames, Poki, GameDistribution need their own SDK and ban outside payments. Ask before pursuing those.
