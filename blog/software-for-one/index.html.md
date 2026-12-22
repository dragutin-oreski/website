# It’s getting easier to write software for one

> A family photo album took two Mac apps. My menu bar has three more. Coding agents changed which little problems I find worth solving.

Canonical page: https://dragutinoreski.com/blog/software-for-one/

December 22, 2026 · Field notes · 3 min read

Written with AI. Codex drafted this post from my notes and the apps I built.

The problem with a family photo album is that the glue works very well.

I wanted to make one for my wife. The kind with thick paper pages, where you get a stack of prints back from the photo lab and stick them in yourself. Before I could get to the glue, I had two fairly ordinary questions. What would the lab cut off? And how many photos would fit on each page?

A few years ago I probably would have spent an evening moving pictures around on the dining table. This time I wrote two Mac apps. I still need the dining table.

## One size, a hundred different decisions

A 10 × 15 cm print has a different shape from a lot of the photos on my phone. A centre crop might be perfect for a boat. Apply the same rule to a group photo and the person at the edge might lose half a face.

What I wanted to do in bulk was choose the paper size. The bit I wanted to do myself was decide what stayed in each picture.

That became [CropRun](https://dragutinoreski.com/side-projects/croprun/). I move the frame, hit Return and get the next photo. If everyone is already squeezed into the frame, I can keep the whole picture and live with white borders. If I get interrupted, the only thing I want to see when I come back is what I still have to decide.

![One paper size for the folder, a separate frame for each picture. The photos here are sample images.](https://dragutinoreski.com/side-projects/croprun/preview.webp)

The second app, [BeforeGlue](https://dragutinoreski.com/side-projects/beforeglue/), is a rehearsal for the messy part. I put in the dimensions of the paper, drag prints around a spread and check where they overlap. It can tell me how far to measure from the top and left edges of a page.

![The red outline catches a print hanging off the bottom of the page. I would much rather find out here.](https://dragutinoreski.com/side-projects/beforeglue/preview.webp)

I particularly like that the output of a piece of software can be a couple of numbers you take to the table with a ruler.

## My menu bar was an early warning

I’ve been doing this at work too. I leave a coding session to deal with something else and later want to get back to exactly where I was. That’s [ParkBar](https://github.com/dragutin-oreski/parkbar). I want to know how much of my weekly coding allowance is left. That’s [SpendBar](https://github.com/dragutin-oreski/spendbar). When the Mac starts running out of memory, [RigBar](https://github.com/dragutin-oreski/rigbar) helps me work out which session left a simulator running.

Then there’s [Zrak](https://dragutinoreski.com/side-projects/zrak/), Croatian for air. I wanted to see the readings inside my home alongside the ones outside, with the times the air purifier was running. The Mac version knows about my particular sensors. I put a small, free version on this site so you can compare two sets of readings without having my setup.

## What changed my mind about building these

I used to weigh the time I’d save against the time it would take me to build something. A tool for a single album has a pretty poor chance of surviving that calculation.

With a coding agent, it’s much easier to get a first version in front of me while I’m still doing the thing that made me want it. And once I have a folder of photos open, I can give a much better description of what’s wrong.

For example, “let me skip this photo” sounds simple. Then I switch from a rectangular print to a square one. I skipped that photo because the rectangle cut someone out. I might want it back for the square. Now each format remembers its own decisions.

I find that part more interesting than how quickly the agent writes Swift. I can try an idea before I’ve figured out all the rules. Using it teaches me the rest.

Getting something ready for other people still takes work. What happens when someone moves a folder? Can they recover yesterday’s edits? Who answers the email when a print looks wrong? I’m working through those questions for the two photo apps.

In the meantime, I like having a category of software where one happy user is enough. Sometimes I just want to get on with making the album.

> [More field notes](https://dragutinoreski.com/blog/) · [All side projects](https://dragutinoreski.com/#projects)
