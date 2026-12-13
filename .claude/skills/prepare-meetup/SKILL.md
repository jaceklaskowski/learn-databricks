---
name: prepare-meetup
description: Prepare a meetup and its agenda notebook in this repo. Use when asked to plan, draft, rework, retitle or reschedule a meetup, or to create or change a notebook under meetups/.
---

# Prepare a meetup

The audience wants high-quality technical content with a real-life reason to watch. A meetup takes 1 hour and is mostly demos.

1. **Check the facts first.** Compare today's date with the event's date, and say so if the event is already past. Read the latest notebook in `meetups/` and look for an open meetup pull request. Work on its branch, and check other unmerged branches for commits worth including.
2. **Ask only for what is missing**: topic, date, event link, title. Do not assume a weekday: confirm the date together with its day of the week. Offer 3 or 4 titles that are tech-savvy and catchy, and that lead with what people will be able to do.
3. **Find one real-life story** that carries every demo. Do not tour a repository or a list of features.
4. **Plan the hour**: 5 minutes of welcome, mostly demos, at least 5 minutes of Q&A. The times must add up. Add one optional demo that nothing later depends on.
5. **Write the notebook** as `meetups/Meetup_YYYY_MM_DD.ipynb`, starting from `meetups/Meetup_next.ipynb` or the latest notebook. Keep slides short. Move deep technical detail to an "Extra material" section at the end.
6. **Prepare for failure**: give every live demo a fallback, and start the notebook with a "Before we start" list to delete once done. Include the starting state each demo needs, e.g. an empty folder outside this repo, so that existing demos, project skills or installed plugins do not give the answer away.
7. **Verify** versions, counts, commands and links against their source. Run the code on the slides where it is safe to, with more than the one input shown on the slide. Write `FIXME` for anything unknown, and never invent news, numbers or links.
8. **Update the references**: `meetups/README.md` (newest first, below "Meetup next") and the default path of the `notebook` recipe in `justfile`. When a meetup moves to a new date, rename its notebook with `git mv`, then update the title slide, `notebookName` in the notebook's metadata, the event link and the pull request description.
9. **Compare with the event page** once it is published: title, date, and what the announcement promises or asks the audience. Upcoming events are listed on the [group page](https://www.meetup.com/warsaw-ai-engineering/). Put the event link in the notebook.
10. **Report** what was tested and what was not. Creating the event and announcing it stay with the organizer.

For branches and pull requests, follow the `demos-and-prs` skill.
