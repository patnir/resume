# Aurelian -- Interview Prep

## Role: Tech Lead / Engineering Manager

In-office Seattle. ~70% IC / 30% leadership to start, growing into full EM.

---

## 1. What They Want You To Do

**Lead a pod of 3-4 engineers:**
- Own technical direction and code review for a surface area of the product
- As team grows, pick up 1:1s, growth plans, and performance management

**Stay hands-on (~70% IC):**
- Ship code, review code, debug production issues weekly
- Never more than a few days away from the codebase

**Mentor and develop engineers:**
- Pair, coach, help engineers grow toward bigger scope

**Hire for your pod:**
- Help bring in the next engineers

**Work directly with customers:**
- Visit 911 dispatch centers, watch how dispatchers use the product
- Use that context to drive what your team builds

**Grow into full EM:**
- More reports, less code, more strategy over time

---

## 2. The Company

| Detail | Value |
|--------|-------|
| Founded | 2022 (YC S22) |
| Funding | $14.5M total, $14M Series A led by NEA (Aug 2025) |
| Other investors | Y Combinator, FUSE, Liquid 2, Palm Drive Capital |
| Team size | ~45 people |
| HQ | Seattle, WA (in-office) |
| Founders | Max Keenan (CEO), James Liu |
| Users served | ~5M Americans |
| Status | Live in centers across the country, thousands of calls/day |

---

## 3. The Products

### AVA (non-emergency calls)
- Conversational AI voice agent that answers non-emergency 911 calls
- Routes, triages, and resolves calls without human intervention
- Handles: noise complaints, lost dogs, parking inquiries, stolen item reports, loitering, general questions
- Supports 35+ languages via voice, SMS, and web chat
- Creates service records in real-time, integrates with legacy on-prem CAD systems
- **74% of non-emergency calls automated** without dispatcher involvement
- **3 hours saved per dispatcher daily**
- **Zero-second hold times** for callers

### CORA (emergency call support)
- On-screen real-time assistant for dispatchers during emergency calls
- Delivers SOP checklists, smart reminders, contextual guidance as the call unfolds
- Does NOT take control -- supports the human dispatcher
- When AVA detects an emergency mid-call, it transfers to a human and passes caller details, location, incident type, and key statements directly into CORA
- Dispatcher never starts from scratch on a transferred call

### How they connect
AVA handles the 60-80% of calls that aren't emergencies. When AVA detects an actual emergency, it hands off to a human dispatcher with full context loaded into CORA. Two products, one seamless workflow.

---

## 4. The Problem Space

- Average emergency communications center is **30% understaffed** nationwide
- 1 in 4 PSAP seats remain unfilled
- Staffing shortages drive burnout and attrition, making the shortage worse (vicious cycle)
- **60-80% of incoming calls aren't actual emergencies**
- San Francisco has missed its 60-minute non-emergency response target in 105 of the past 108 months
- Previous attempts to modernize (cloud-era software) failed because they didn't provide enough value to justify replacing sticky legacy CAD systems
- Aurelian doesn't rip and replace -- it sits alongside existing systems and does work previously done by people, not software
- Budget often comes from labor spend for unfilled seats that PSAPs can't fill anyway
- Most customers sole-source Aurelian (very strong signal -- no competitive bake-off needed)

---

## 5. Technical Challenges (what you'll likely discuss)

**Real-time voice AI pipeline:**
- Ultra-low latency requirements -- callers are in distress or need help, can't have awkward pauses
- Speech-to-text, LLM processing, text-to-speech all in real-time
- Handling interruptions, background noise, emotional callers, accents, 35+ languages
- Guardrails to prevent hallucinations -- can't give wrong information in a safety context

**Emergency detection / false negatives:**
- AVA must correctly identify when a non-emergency call is actually an emergency
- False negatives (missing a real emergency) are the highest-stakes failure mode
- This is the reliability bar that differentiates Aurelian from horizontal voice AI solutions

**Legacy system integration:**
- PSAPs run on-prem CAD (Computer-Aided Dispatch) systems
- Many of these systems don't have APIs
- White-glove deployments customized to each center's unique workflow and tech stack
- This is why horizontal voice AI products can't compete -- they can't do the integration work

**Scaling and reliability:**
- 24/7 uptime requirement -- 911 centers never close
- SOC II Type 2 compliant, CJIS-aligned (Criminal Justice Information Services)
- All data stored in US, no data mining or sharing, no cross-training AI models
- Growing from thousands of calls/day to serving the entire country

---

## 6. Your Direct Overlap

**This is where you shine -- make these connections explicit:**

1. **You literally built for emergency services.** USDR Innovation Fellow -- built and deployed a blood tracking system for NYC Fire Department. You know the government/public-safety buyer, the deployment challenges, the stakes. (Consider mentioning this even though you removed it from your resume.)

2. **You build AI-powered systems today.** Multi-model agent PR review pipeline, automated code quality infrastructure at Coinbase. You understand LLM integration, guardrails, and evaluation.

3. **You've done the player-coach role.** Fire: hired and managed 3 engineers while being the primary IC. Ridgeline: managed 9 engineers while still architecting core systems. This is exactly the 70/30 split they describe.

4. **Customer-facing technical leadership.** Base Verify: 10+ builder relationships, visited customers, built docs, drove adoption from zero. Ridgeline: onboarded first customers. Fire: 500K MAU means you were constantly responding to user needs.

5. **You've scaled engineering teams.** 200+ interviews at Ridgeline, defined leveling, grew from 15 to 250+. They want you to hire for your pod and eventually grow the org.

6. **Startup-to-scale experience.** You've been the 15th employee (Ridgeline), the co-founder (Fire), and now at a public company (Coinbase). Aurelian at 45 people with Series A is exactly the stage where your pattern recognition is most valuable.

7. **API design and integration expertise.** Designed customer-facing APIs at Ridgeline and Coinbase. Their biggest technical moat is the legacy CAD integration work -- you understand building robust integrations with complex external systems (TikTok, X, Instagram OAuth at Coinbase).

---

## 7. Questions They'll Likely Ask

- Tell me about a time you led a team while still being hands-on technically.
- How do you mentor engineers? Give me an example of someone you helped grow.
- How do you make hiring decisions? What do you look for?
- Tell me about a time you worked directly with customers to shape what you built.
- How do you handle a situation where reliability is mission-critical?
- What's your experience with real-time systems or low-latency requirements?
- How would you approach integrating with a legacy system that doesn't have APIs?
- Why are you interested in leaving Coinbase for an early-stage startup?

---

## 8. Questions You Should Ask Them

- What's the current tech stack? (likely Python, likely using OpenAI/Anthropic APIs for the LLM layer)
- What surface area would my pod own -- AVA, CORA, infrastructure, or something else?
- What does the current on-call and incident response process look like?
- How do you evaluate AI quality and catch regressions? What does your eval pipeline look like?
- What's the hardest integration you've done with a legacy CAD system?
- What does the path from this role to a full EM seat look like in terms of timeline and milestones?
- How do you handle the false negative problem -- what's the current detection rate for emergencies on non-emergency lines?
- What's the go-to-market motion? How do you sell to PSAPs and what does the sales cycle look like?

---

## 9. Why This Role Is a Strong Fit For You

**The honest narrative:**

You're a technical founder who has built and scaled products from zero, managed teams, hired engineers, and worked directly with customers. You've done the player-coach thing multiple times -- at Fire you were the primary engineer AND the manager. At Ridgeline you architected core systems AND managed 9 engineers. You're not someone who needs to "learn" management; you've been doing it informally your whole career. Aurelian is at the stage (45 people, Series A, growing fast) where you've been the most impactful in the past.

The public safety angle is genuine -- you did the USDR fellowship building for FDNY. And you understand what it means to build mission-critical systems where failure has real consequences (privacy infrastructure at Coinbase, financial systems at Ridgeline handling 80B AUM).

**The "why leave Coinbase" answer:**

You want to go back to the stage where you can have outsized impact -- small team, real customers, building something that matters. You've done the big company thing and you know what you bring to an early-stage team. Aurelian is solving a real problem (not speculative) with paying customers and clear traction.
