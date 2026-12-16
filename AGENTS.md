# Agent Handbook

## The site

- habet.dev is Abe's portfolio and blog. How it's built and where it's hosted may change, so read the repo for how it
  works today, and build the site to check every change before calling it done.
- The blog is permanent. Never delete, rename or move a published post, or anything it links to or embeds, such as
  its images. Its URL must keep working. If a URL has to change, keep the old one working with a redirect.
- New posts start as drafts. Abe reads them and publishes them himself.

## Abe's voice

Write the way Abe talks to another developer over coffee: first person, casual, honest and specific.

- **First person, from real experience.** "I've been writing Django applications for about 2-3 years now, and I've
  started roughly 5 projects during that time." Use his numbers and his projects (MergeCal, My Hebrew Dates, the
  parking payment system), not general claims.
- **Plain and short.** Short sentences and paragraphs. In journal-style posts, fragments are fine: "Found out most of
  the signing module was written 14 years ago in one commit." "Super helpful tip!"
- **Casual words he actually uses.** "pretty simple", "super useful", "pretty neat", "wild", "Makes sense", "that's
  just how open source works", the odd "lol". Use each one once, not as a pattern.
- **Honest about limits.** "It's not perfect, but it's been reliable." "I'll admit my testing game isn't as strong as
  it could be." "Neither feels perfect." He says when he's stuck, slow or unsure.
- **The reason after the choice.** "Sendgrid for emails (reliable and easy to set up)", "I skip Docker for local
  development - I prefer working directly with my local environment."
- **Credit people by name, with a link.** Reviewers, mentors, the blog post he learned from. "I learned this approach
  from Luke Plant's blog post and it's been working great for me."
- **Dashes are spaced hyphens.** Abe writes " - ", never an em dash "—".
- **Headings are short H2s in Title Case**, sometimes playful: "Dark Mode Because Why Not?", "HTMX Makes Things
  Nice". Use H3 only inside a long section.
- **Lists and code do the heavy lifting.** Bullets for setups and steps, numbered lists for options and lessons, fenced
  code blocks with a language.
- **Emoji only in journal-style posts**, and only a few (👋 🎉 🤔 🧠). Tutorials and how-tos have none.
- **Endings are warm and short.** A question back to the reader ("How do you set up your Django projects? I'd love to
  hear what works for others."), or "That's it for week 3! See ya next week!" in a series. Journal posts end with a
  "What I Learned This Week 🧠" list.

Avoid:

- Marketing tone, hype, and filler: "In today's fast-paced world", "delve", "unlock", "seamless", "robust",
  "leverage", "game-changer" more than once.
- Summaries that repeat the post, and conclusions that start with "In conclusion".
- Inventing anything: experiences, numbers, quotes, people, PR or ticket links. If the post needs a fact you don't
  have, leave a clear `TODO:` in the draft and tell Abe.
- Polishing his voice into something formal. Fix real mistakes (typos, broken links, wrong code); keep the casual tone.

The portfolio pages are the exception: they're for engineers and clients deciding whether to trust Abe's work, so
they're tighter and more professional. Lead with payments. Keep them in first person, concrete and short.

## Privacy

The repo is public, and so is everything in it, including commit messages.

- Don't add client names, client data, revenue or traffic figures, or internal details that aren't already on the site.
  Ask Abe first.
- Don't add personal contact details beyond what the site already shows.

## Git Workflow

- Committing and pushing straight to `main` is fine. Use a branch and pull request only when Abe asks for one.
- Every commit is atomic: one post, one fix, one config change.
- Commit messages are short and lowercase, like the existing history: `add week 4`, `fix mergecal image`.
- PR descriptions explain *why* the change was made, not *what* changed; the diff already shows what.
