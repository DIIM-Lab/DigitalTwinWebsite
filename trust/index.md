---
layout: project
show_on_home: true
home_order: 50
permalink: /trust/
title: "Can a Robot Trust You? A Framework for Mutual Trust in Human-Robot Teamwork"
description: "A digital twins-driven framework that builds mutual trust between humans and robots by monitoring both sides of the collaboration in real time."
author_names: "Junfei Li, Enshen Zhu, Wenjun Lin, Simon X. Yang & Dr. Sheng Yang"
byline: "Junfei Li, Enshen Zhu, Wenjun Lin, Simon X. Yang & Dr. Sheng Yang"
journal: "Journal of Manufacturing Systems"
journal_status: "Published in"
hero: "/images/trust/hero.png"
hero_alt: "Overview of the mutual trust framework integrating human and robotic digital twins"
card_image: "/images/project5.png"
card_image_alt: "Mutual Trust Framework for Human-Robot Collaboration"
card_title: "Can a Robot Trust You? Mutual Trust in Human-Robot Teamwork"
card_tag: "Human-Robot Collaboration"
card_author: "Journal of Manufacturing Systems"
card_description: "A digital twins-driven framework that builds trust in both directions — monitoring robot reliability for the human and human fatigue and intention for the robot — to enable safer, smarter collaboration."
navigation:
  - { id: "problem", label: "Overview" }
  - { id: "outcomes", label: "Key Outcomes" }
  - { id: "applications", label: "Applications" }
  - { id: "fatigue-aware-planning", label: "Real-World Application: Fatigue-Aware Path Planning" }
  - { id: "gallery", label: "Gallery" }
  - { id: "publication", label: "Publication" }
gallery:
  - image: "/images/trust/gallery-1.png"
    alt: "Trust-aware path planning diagram showing robot and human paths under different trust conditions"
    caption: "Fig. 3 — Trust-aware path planning framework. Robot and human positions, trust factors (battery, fatigue, intention, familiarity, speed), the mutual trust model, and the APF-based path planning equations are shown together."
featured_figure:
  image: "/images/trust/gallery-4.png"
  alt: "Fatigue-aware path planning simulation showing different robot paths at high and low fatigue levels"
  caption: "Path planning results at different fatigue levels. At high fatigue (top), the robot maintains a wide safety buffer around the human work region. At low fatigue (bottom), it takes the shorter, more efficient path — including through a narrow gap."
authors:
  - { initials: "JL", name: "Junfei Li", email: "jli14@uoguelph.ca" }
  - { initials: "EZ", name: "Enshen Zhu", email: "enshen@uoguelph.ca" }
  - { initials: "JB", name: "Jasmun Banwait", email: "jbanwait@uoguelph.ca" }
  - { initials: "DL", name: "Da Long", email: "dlong02@uoguelph.ca" }
  - { initials: "SY", name: "Dr. Sheng Yang", email: "syang19@uoguelph.ca" }
publications:
  - url: "https://doi.org/10.1016/j.jmsy.2025.04.009"
    title: "A novel digital twins-driven mutual trust framework for human–robot collaborations"
    citation: "Junfei Li, Enshen Zhu, Wenjun Lin, Simon X. Yang, Sheng Yang · Journal of Manufacturing Systems, 2025"
  - url: "https://doi.org/10.3390/machines14101165"
    title: "A Novel Neurodynamics-Based Approach to Fatigue-Aware Motion Planning in Human–Robot Collaborative Assembly"
    citation: "Junfei Li, Jasmun Banwait, Da Long, Simon X. Yang, Sheng Yang · Machines, 2026, 14(10), 1165"
publication_heading: "Read the Papers"
publication_intro: "These two studies together form the trust framework and its real-world application:"
---

## The Problem
{: #problem}

As robots become more capable teammates in factories and workplaces, trust becomes the foundation of safe and effective collaboration. But most research on human-robot trust only asks one question: does the human trust the robot? It rarely asks the equally important question: does the robot trust the human?

In reality, human behavior is unpredictable. Fatigue, distraction, unfamiliarity with the system, or unclear intentions can all make a human collaborator less reliable — and a robot that can't detect these changes will make poor decisions, leading to errors, near misses, or inefficiency. A truly effective human-robot team requires trust to flow in both directions, and to adapt in real time as conditions change on both sides.

## Our Solution
{: #solution}

We developed a **mutual trust framework** that uses Digital Twins of both the human and the robot to monitor, model, and maintain trust from both perspectives simultaneously.

A **Human Digital Twin (HDT)** continuously collects data on the worker's physical state (heart rate, muscle activity), fatigue level, cognitive state, intentions, and actions. A **Robotic Digital Twin (RDT)** mirrors the robot's battery level, speed, position, and performance history. A shared digital platform fuses this real-time data to compute a trust score in both directions — how much the human trusts the robot, and how much the robot trusts the human — and uses these scores to dynamically adapt robot behavior. When worker fatigue rises, the robot takes over more tasks. When trust is high on both sides, the robot takes the most efficient path. When the system detects an unfamiliar operator, it initiates training.

## Key Outcomes
{: #outcomes}

- **First mutual trust framework using Digital Twins:** Unlike existing models that treat trust as one-directional, this framework simultaneously monitors trust from the human toward the robot (HTIR) and from the robot toward the human (RTIH), using real-time data from both digital twins.

- **Multiple trust factors on both sides:** The human's trust in the robot is shaped by battery level, speed consistency, and familiarity. The robot's trust in the human is shaped by detected fatigue and intention clarity — all monitored continuously and updated in real time.

- **Demonstrated in a path planning case study:** When mutual trust is high, the robot takes the shortest, most efficient path. When trust is low, the robot increases its safety buffer around the human. With active DT-based strategies (rest prompts, speed adaptation, operator training), trust is maintained at a high level throughout the task.

- **Scalable to multi-robot, multi-human environments:** The framework extends to scenarios with multiple robots and multiple human operators working simultaneously, with each robot maintaining and sharing a local trust model.

- **Wide range of services enabled:** The platform supports motion planning, task allocation, safety monitoring, mental workload tracking, and work efficiency optimization — all informed by live mutual trust data.

## Applications
{: #applications}

The mutual trust framework is designed for human-centred smart manufacturing and beyond:

- **Smart Manufacturing & Assembly Lines:** Robots can continuously adapt task allocation based on a worker's real-time fatigue and intention data, automatically taking over physically demanding steps when the human is tiring, and yielding control when the human is alert and engaged.

- **Collaborative Path Planning:** Robot navigation paths dynamically adjust based on mutual trust — maintaining a larger safety buffer when either party's trust is low, and optimizing for efficiency when both sides are operating reliably.

- **Safety-Critical Environments:** In high-risk settings such as construction, logistics, or surgical robotics, the framework can detect early signs of operator impairment and trigger safety interventions before errors occur.

- **Operator Training & Onboarding:** When the system detects that an operator is unfamiliar with the robot, it initiates a targeted training session to build familiarity and raise mutual trust progressively over time.

## Real-World Application: Fatigue-Aware Path Planning
{: #fatigue-aware-planning}

Building on the mutual trust framework, a follow-up study puts the robot trust in humans to practical use in a real assembly environment. By watching a worker's face with a standard camera, the system estimates their fatigue level in real time and feeds it directly into the robot's path planner — no wearable sensors required.

A bio-inspired neural network (modelled on how neurons propagate activity in the brain) generates collision-free robot paths on the fly. When the robot's trust in the human is high (low fatigue, clear intentions), it takes the shortest route. When fatigue is detected, the robot automatically widens its safety buffer and reroutes around the tired worker. This was validated in real experiments with three participants simultaneously assembling circuits while a mobile robot delivered components — adapting its path in real time as one participant began to show fatigue signs.

{% include project-figure.html figure=page.featured_figure %}

{% include project-gallery.html %}

{% include project-authors.html %}

{% include project-publication.html %}
