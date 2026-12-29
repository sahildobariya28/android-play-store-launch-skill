# Example prompts

Copy, paste, adapt. The skill triggers automatically in skill-aware agents;
in other agents, attach `SKILL.md` first.

Pick by situation — every prompt below is written the way a real developer
would actually ask at that moment.

---

## 🚀 "It's my first launch"

```text
This is my first Play Store release. I have a KMP app and a Ktor backend.
Walk me through it one stage at a time: release bundle, signing, internal
testing, closed testing, listing, declarations, production rollout.
Stop after each stage and wait for my confirmation.
```

```text
Audit this project for Google Play launch readiness. Check the release build
config, signing, permissions, target SDK, and backend URLs. Report blockers
first, then should-fix, then nice-to-have, with exact file paths.
```

## 😱 "Google rejected my app" (panic mode)

```text
Google rejected my app. Here is the exact rejection email: [paste].
Don't panic me, just tell me: 1) which declaration or behaviour it points
at, 2) exactly what to change in the app and in Play Console,
3) the resubmission note I should send. Short and in order.
```

```text
My app got a policy warning for [policy name]. Is this a fix-it-now or
fix-it-before-next-release problem? What happens if I ignore it?
```

## 🔥 "Roast my store listing"

```text
Roast my Play Store listing like a brutally honest ASO expert, then fix it.
Title: [paste]. Short description: [paste]. Full description: [paste].
Tell me what makes users scroll past, then rewrite all three within the
character limits. No keyword stuffing, no unverifiable claims.
```

```text
Write my Play Store listing. App: [one-line description]. Audience: [who].
Main benefit: [benefit]. Give me 3 title options (30 chars), a short
description (80 chars), and a full description with a feature list.
```

```text
I have 8 screenshot slots. Plan each one: headline text (max 5 words),
what the screen should show, and the order that tells my app's story
best. My app does [one-line description].
```

## 🧪 "Testing tracks are confusing me"

```text
I'm a new personal developer account. Explain my exact path: internal
testing, closed testing with 12+ testers for 14 days, then production
access. What do I prepare at each step so I don't lose a single day?
```

```text
Draft a WhatsApp message I can send to friends to recruit 15 closed
testers. Friendly, not spammy, explains they must stay opted in for
14 days and actually open the app a few times.
```

## 📋 "Forms, forms, forms"

```text
Here are the SDKs in my app: [list]. Help me fill the Data safety form:
for each data type, whether it is collected/shared, purpose, optional or
required, encrypted in transit, and deletable. Flag anything my privacy
policy must also mention.
```

```text
My app has accounts. Check my account-deletion flow against Play policy:
in-app path, web URL, what data gets deleted vs retained, and the exact
wording for the Data safety section.
```

## 🎯 "Release day"

```text
Version [x.y.z] fixes [changes] and adds [feature]. Plan a staged rollout:
percentages, how long at each step, what metrics to watch, halt criteria,
and user-facing release notes under 500 characters.
```

```text
Crash rate jumped after my 20% rollout. Here are the top stack traces:
[paste]. Should I halt the rollout, roll forward with a fix, or wait?
Give me the decision tree, not just an opinion.
```

## 🇮🇳 Hinglish mode (for Indian indie devs)

```text
Bhai, mera app Play Store pe launch karna hai. KMP app hai, backend Ktor
pe hai. Mujhe step by step batao kya karna hai — signing, closed testing,
listing, sab kuch. Simple Hinglish mein samjhao, technical terms English
mein rakho. Ek step ke baad ruko aur meri confirmation ka wait karo.
```

```text
Mera app reject ho gaya hai, ye email aaya hai: [paste]. Mujhe simple
Hinglish mein batao galti kya hai aur fix kya karna hai. Play Console
mein kahan click karna hai wo bhi batao.
```

## ⛓️ The 3-prompt launch chain

Run these in order, in the same chat:

```text
1) Audit this project for Play launch readiness. Blockers first.
```

```text
2) Fix the blockers you found, one commit-sized change at a time.
   Show me the diff before applying each.
```

```text
3) Now write my store listing and release notes based on what the app
   actually does — you just read the code, so no made-up features.
```

---

💡 **Tip:** the more real context you paste (rejection email, SDK list,
stack trace), the sharper the answer. The skill knows the Play rules —
your job is to give it your app's facts.
