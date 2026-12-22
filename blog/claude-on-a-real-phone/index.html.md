# Giving Claude a real phone

> Claude tests its own builds and films release videos on my Android phone. On my iPhone, it can install and launch the app, but I still do the testing.

Canonical page: https://dragutinoreski.com/blog/claude-on-a-real-phone/

- Date: December 7, 2026
- Author: Dragutin Oreški (https://dragutinoreski.com/)

_Written with AI. Claude drafted this post from my work notes, and I checked it. Without that help, it would have stayed in my notes._

## At a glance

- 1 phone Claude can control (Android)
- 1 command to put a branch on the phone
- 0 production data in the test build
- ~40 min target for a team release video

Coding agents write mobile code blind: they can build it and unit-test it, but they never hold the phone. This autumn I gave Claude my Android phone. It now installs its own build, taps through the app and films the release video. On my iPhone, I still have to do the tapping and tell Claude what happened.

## I was the test harness

At work I build a health app for patients and a second one for the people who support them. Both are store apps: a thin native shell around a web app, plus a native module that talks to a Bluetooth blood-pressure cuff. Claude Code writes most of my code these days, and for the backend and the web app the loop was already closed. It writes the change, runs the tests, opens the page in a browser, looks at the result and fixes what it sees.

The phone was where the loop broke. The bugs that matter in a store app live on the device: the Android back button closing the app instead of going one step back, a web view that thinks it can't go back, the keyboard covering a field, a Bluetooth reading that takes fifteen seconds to show up. None of that shows up in a unit test or a desktop browser. So every agent session ended the same way: "please try it on your phone." I was the slowest part of my own pipeline.

The Android loop: write the change → build the test app → install on a real phone → tap through it for real → screenshots, video, verdict → back into the next change. The two middle steps used to be me.

## Android first: one cable, one command

Android was the easier start, because the whole thing can run over a USB cable. `adb reverse` makes `localhost` on the phone point at my laptop. On top of that I asked Claude to build a local test build of the store app: its own app id, so it installs next to the real app instead of replacing it, and it loads the web app from `localhost` instead of production. That one property is what makes the rest safe. Whatever an agent does on that phone, it can't touch real users or real data.

The setup is one command that Claude runs as a skill. You name a web-app branch, a backend branch and a test user. It checks out both, makes a throwaway copy of my local database, starts the servers, puts the test build on the phone and logs in. From there the agent drives the app through the web view's debugging protocol: it taps, types, reads what is on screen and takes screenshots. For Bluetooth, a pretend cuff sends readings, so most of the cuff work could be checked without me sitting there with my arm in a cuff. The real-cuff session stays last, and stays mine.

The things that bit me, so they don't bite you:

- One phone, many sessions. I often have several Claude sessions running, and two of them driving the same phone produce nonsense. A tiny lock script fixed it: take the phone before any step that touches it, renew by taking it again, and a hold nobody renews lapses after 30 minutes, so a dead session frees the phone by itself. When I want to test by hand, I hand it over to "developer", and only I can give it back.
- macOS is picky about USB. An `adb` server started by a sandboxed agent never sees the phone, even when the sandbox is off for that command. The fix is boring: I start the `adb` server from my own terminal, and agents are only clients of it.
- Never point a test build at production. The store app normally loads the live web app. If an agent can launch that, it can act as a real user. The test build exists so that an agent never has to.

## Where the loop stops on my iPhone

The iPhone took longer, and the reason is the sandbox rather than the iPhone itself. I run my agents inside a macOS sandbox profile: they can work in the project folder and not much else. Xcode needs far more of the machine than that. Opening the sandbox up wholesale wasn't an option, so I built a second sandbox variant that adds only Xcode, the Simulator, the device list for my iPhone and CocoaPods. Codex reviewed it adversarially over seven rounds before I installed it, and a probe script checks each thing it should and shouldn't be able to do.

Two design choices from that work I'd repeat. First, the Xcode sandbox is never combined with browser control. Each one widens what an agent can reach, and I didn't want to prove the combination safe. So it runs as a separate session, and the sessions hand work to each other through a small file-based mailbox. Second, the Simulator is not the phone. It has no Bluetooth, so for the cuff the agent builds a test app signed with my own developer identity, installs it on a spare iPhone over the cable and launches it there.

That’s where Claude stops. In my setup it can’t reliably tap through the app on the iPhone or see what happens next. I pick up the phone, try the change and tell Claude what I saw.

## Release videos as a side effect

On Android, Claude can also film the steps it takes. I turned that into a skill for release videos. A short flow file says what to do. The agent records real taps and real dictation in the test app, with made-up demo data, then edits the take in Remotion (https://www.remotion.dev/) with captions and visible tap ripples. It checks every frame for glitches, and an independent reviewer watches the result before I do.

My notes on the first cuts became the skill's standing rules. Show the full screen, not cropped fragments, because the feature is new and people need to see where it lives. Show the taps. If a caption says "dictate", show the dictation for real. Never say "update the app" for a web app that updates itself. Glitches are fixed at the cause, not hidden frame by frame. The agent never uploads or sends anything; I publish.

## What changed

- I stopped doing routine Android checks. Overnight builds now come back with screenshots from a real device, not with "please check on your phone".
- Reviews got concrete. A reviewer, human or agent, looks at what the phone actually showed instead of a description of what it should show.
- Mobile bugs became cheap to reproduce. "The back button closes the app" turns into a scripted check that runs before and after the fix.
- Safety came from the setup, not from asking nicely. The test build can't reach production, the sandbox can't reach what it doesn't need, and the phone lock keeps sessions from fighting. The agent's good behaviour is a bonus on top.

This is the most fun I've had with coding agents so far. When Claude writes the code, deploys it to my Android phone, taps through it and sends me a video of the new feature, I'm mostly left with the parts I like: talking to the people who have the problem, and deciding what to build next.
