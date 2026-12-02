# Patreon: Creator Workbench

Patreon is the shared membership surface for Mike Hall (`just3ws`), not a
continuation of the retired `whoistechcmty` campaign identity. The canonical
page is <https://www.patreon.com/c/just3ws>. The public site support page is
<https://www.just3ws.com/support/>.

The canonical campaign narrative and cross-surface project links live in
[`_data/patreon_campaign.yml`](../_data/patreon_campaign.yml). The website's
support page, YouTube preparation surface, campaign guide, and generated career
data should draw from or agree with that source.

The same file's `surface_management` section records the creator-page settings
and Patreon state last checked in the dashboard. Copy fields such as `about`,
`welcome_post.body`, and the Studio Notes description are canonical content.
Their `*_source` entries connect the observed page fields back to that content.
The page, tier, post, layout, and connected-account statuses are an operator
maintained snapshot, not a live API mirror. Update `last_verified_at` and those
statuses after checking Patreon. Keep credentials and member-level data out of
this public repository.

Review the local source of truth with:

```bash
bin/pipeline patreon config
bin/pipeline patreon validate-config
```

`config` reports the saved surface inventory. `validate-config` checks that
key observed settings still point to the canonical copy and campaign identity.
Neither command changes Patreon. The dashboard remains the place to apply and
verify settings, and page or post publication always requires Mike's explicit
action.

## Creator position

Mike Hall (`just3ws`) is the creator and first-person narrator. He helped start
Cloud Developers Group in 2009 and handled most of its initial setup. He was a
lead co-founder of Software Craftsmanship McHenry County and built the Chicago
Code Camp website from 2010 through 2012.
He created UGtastic, later branded WHOIS Tech
Community, and recorded more than 200 interviews. These are chapters in one
continuing interview and community-history project.

Today Mike creates Phalanx Duel and the Panoramic View technique and makes
Ramblin' & Amblin', his evolving first-person video series about software,
systems, work, and ideas he is still considering. The projects share an owner;
each keeps its own history and audience. The personal Patreon page makes that
ownership and lineage clear.

Membership is a way to make room for independent recording, editing, archive
care, and software experiments. Do not imply that a payment is ring-fenced to a
specific project unless Mike explicitly sets that up. Public videos and archive
materials stay on their public surfaces. Patreon membership does not change the
privacy decision for a recording or make private material available.

## Launch recommendation

The page is still an unpublished draft. The first release is intentionally
small:

1. Keep free following for general public updates. Do not describe it as a
   lifetime alumni membership or promise historical interviewees access.
2. Offer one paid tier, **Studio Notes**, at **$5/month**. This keeps the
   membership promise aligned with the time and material Mike can provide now.
3. Offer posts Mike chooses to publish for members, such as occasional process
   notes, topic drafts, and archive progress. Do not promise a monthly cadence,
   early access, private consulting, playtest builds, spoken credits, or other
   deliverables until they are both enabled and sustainable.
4. Add another tier only when it offers a distinct experience Mike can sustain.

Draft tier copy:

> A window into the work between finished pieces. I share occasional notes
> and early drafts on shaping video topics, lessons from building software,
> and steps in caring for the 200+ interview archive. Your support gives me
> the time and independence to dig into ideas deeply without chasing algorithms
> or sponsors. I post when I have something meaningful to show rather than on a
> rigid deadline. Public videos and interviews remain free for everyone.

The creator page is live and published. The $5 **Studio Notes** tier is the active
paid option, providing workbench notes and early drafts, alongside the open **Hallway Track**
community chatroom on Patreon. The $1, $7, $20, and $97 bootstrap tiers remain
unpublished drafts with no members.

The public support page (<https://www.just3ws.com/support/>) surfaces Patreon
membership alongside Mike's other enabled funding methods: GitHub Sponsors for open
source, Buy Me a Coffee for one-time support, and focused workflow investigations for
teams.

## Cross-surface map

| Surface | Role | Canonical link |
|---|---|---|
| Patreon | Membership, community posts, and Studio Notes | <https://www.patreon.com/c/just3ws> |
| Hallway Track Chat | Open community chatroom on Patreon | <https://www.patreon.com/c/just3ws/chats> |
| GitHub Sponsors | Open-source developer sponsorship | <https://github.com/sponsors/just3ws> |
| Buy Me a Coffee | Direct one-time tip support | <https://buymeacoffee.com/just3ws> |
| Fly.io Referral | Affiliate link defraying Phalanx Duel hosting costs | <https://fly.io/r/5x3bbrza> |
| just3ws.com/support | Central support and project map | <https://www.just3ws.com/support/> |
| Ramblin' & Amblin' | Current YouTube series | <https://www.youtube.com/@just3ws-mike> |
| Interview archive | Historical UGtastic / WHOIS Tech Community record | <https://www.just3ws.com/interviews/> |
| Phalanx Duel | Independent game project | <https://github.com/phalanxduel/phalanxduel> |
| Panoramic View | System-cartography method | <https://www.just3ws.com/panoramic-view/> |

The creator page name is **Mike Hall**; `just3ws` is the handle and part of the
campaign URL. On the website, show both together in the identity line. The
Craftsmanship accent is deep teal (`#0F766E`). This color is now saved in the
Patreon draft. Do not copy the retired campaign's "Tools for everything"
manifesto into new copy without review.

## Visual presentation

The shared visual reference is the site's Craftsmanship theme: warm paper,
deep teal (`#0F766E`), sumi ink, and amber accents (`#F59E0B`).

The creator avatar is Mike's original high-resolution illustrated mark:
- Master Transparent Avatar: `assets/images/patreon/mike-hall-avatar-1024x1024-transparent.png`
- Solid White Avatar: `assets/images/patreon/mike-hall-avatar-1024x1024.png`
- Real Photographic Portrait: `assets/images/patreon/mike-hall-photo-portrait-720x720.jpg`

The canonical Patreon cover banner is:
- Editorial Craftsman Banner: `assets/images/patreon/mike-hall-patreon-cover-craftsman-2500x625.jpg`
- Physical Workbench Photo (alternate): `assets/images/patreon/mike-hall-patreon-cover-workbench-photo-2500x625.jpg`
- Vector Source: `assets/images/patreon/mike-hall-patreon-cover-craftsman.svg`

The YouTube channel banner is:
- Channel Banner (16:9 safe-zone centered): `assets/images/youtube-channel-banner-craftsman-2048x1152.png`
- Vector Source: `assets/images/youtube-channel-banner-craftsman-2048x1152.svg`

The public support page (`/support/`) uses authentic video stills from Ramblin' &
Amblin', the original UGtastic logo, Phalanx Duel and Chicago Code Camp captures,
and the system-wave SVG from the Panoramic View method page.

The welcome post is saved as a free-access draft. The page layout keeps Latest
and Recent posts for launch, and removes empty popular-post, collection, and
product shelves. Add a collection or product when there is a real item or a
useful set of published posts. Leave the page unpublished until the launch
decision is made.

## Repeatable channel and playlist setup

Use this checklist when preparing a new YouTube channel or playlist. The
`media-pipeline` repository owns YouTube API writes; this site owns editorial
source and public context.

1. Record the channel owner as Mike Hall (`just3ws`, `mike@just3ws.com`) and
   name each project brand separately. Use `@just3ws-mike` (formerly
   `@whoistechcmty`) as Mike's official channel hosting both the historical
   UGtastic / WHOIS Tech Community interview archive and current series such as
   Ramblin' & Amblin'.
2. Set the spoken and metadata language to **English (United States)** where
   YouTube exposes a language setting. Use Mike's first-person voice in titles,
   descriptions, and captions.
3. Before creating a playlist, write its title, one-sentence scope, audience,
   visibility, and ordering rule. Use a human-readable title, never an internal
   `VID_*` label. Keep titles and descriptions consistent between YouTube and
   the site's canonical records.
4. Explain in each playlist description what belongs in it and how it relates
   to the channel. Link to the relevant archive or series page. Avoid promises
   about release cadence or benefits that are not active.
5. Review artwork, links, language, visibility, ordering, and a representative
   video in YouTube Studio. Then verify the corresponding public site and
   `media-pipeline` record. Do not publish a new channel or playlist from local
   tooling without an explicit operator request.

For the command path and verified channel inventory, follow the
[YouTube channel management runbook](runbooks/youtube-channel-management.md).

## Local CLI and data safety

`bin/patreon_pipeline.rb` is for read-only campaign inspection and local
aggregate reporting. It must not read the repository `.env`, fabricate demo
patrons, publish member names, or write identifiable membership records into
Jekyll's `_data/` directory. Inject credentials through the process environment
or a local Keychain-backed launcher; never print or commit them.

Current supported commands:

```bash
bin/pipeline patreon help
bin/pipeline patreon campaign
bin/pipeline patreon status
bin/pipeline patreon sync
```

`sync` stores aggregate-only data in the operator's local application-support
directory. `members` reports counts by tier, not names. `credits` produces only
a generic thank-you unless Mike manually supplies a separate, explicit
permissioned credit list. Patron display names are personal data; API access
does not itself grant permission to publish them.

The Patreon API defines `currently_entitled_amount_cents` separately from
lifetime support. Do not label lifetime support as monthly recurring revenue.
The local report intentionally avoids revenue estimates until billing cadence
and refunds are modeled correctly.

## Browser operation

Use the logged-in Chrome creator dashboard to inspect and edit the draft page.
Prefer Patreon’s visible editor over DOM scripts that manipulate React state.
Read the saved page back after each change. Treat **Publish page** as a separate
launch action; the automation and documentation workflows leave the page
unpublished unless Mike explicitly requests publication.

## Additional Funding & Affiliate Options for Consideration

Candidate support mechanisms not yet enabled, kept here for future evaluation:

* **Stack & Infrastructure Referrals**:
  * **Neon (Postgres)**: Already cited alongside Fly.io in `support.md` as an out-of-pocket cost; check the Neon console for an active referral or open-source/creator credit link.
  * **Other Daily-Driver Tools**: Any paid infrastructure actually in use (Backblaze B2, domain registrars, Tailscale, or AI/dev tools with referral credits) as a short "Tools I use" block on `/support/`.
  * **`.github/FUNDING.yml` `custom:`**: Add `https://fly.io/r/5x3bbrza` to the `custom:` list in `.github/FUNDING.yml` across `just3ws.github.io`, `phalanxduel/game`, and `phalanxduel/site` so it surfaces in GitHub's Sponsor modal.
* **Open-Source & Ecosystem Funding**:
  * **thanks.dev**: Passive dependency-tree funding once linked to GitHub (`@just3ws` / `@phalanxduel`).
  * **Open Collective or GitHub Sponsors Infrastructure Tier**: Transparent earmarked bucket for Phalanx Duel server hosting and tournament prize pools, or an "Infrastructure Sponsor" credit tier.
* **Game & Creator Channels**:
  * **Itch.io listing for Phalanx Duel**: Free browser/desktop listing pointing to `play.phalanxduel.com` with "Name your own price" tipping.
  * **YouTube Super Thanks & Channel Memberships** (`@just3ws-mike`): Native one-click tipping under *Ramblin' & Amblin'*, *The Sound Above*, and *Phalanx Duel* videos once eligible under YPP.
  * **Pay-What-You-Want Digital Artifacts** (Patreon Shop / itch.io): One-time-effort artifacts with no recurring schedule, such as a Phalanx Duel printable rules zine / print-and-play deck (or print-on-demand via The Game Crafter), or compiled PDF/EPUB collections of *Panoramic View* case studies and *The Sound Above* transcripts.
* **Lightweight Underwriting**:
  * **Archive / Episode Underwriting**: An "Episode / Transcript Underwriter" closing credit for *The Sound Above* and the interview archive, aligned with the existing attribution model.

## References

- [Patreon: How to write an eye-catching About section](https://support.patreon.com/hc/en-us/articles/8293386737677-How-to-write-an-eye-catching-About-section)
- [Patreon: Setting up your membership program](https://support.patreon.com/hc/en-us/articles/8293538677005-Setting-Up-Your-Membership-Program)
- [Patreon API v2 reference](https://docs.patreon.com/)
