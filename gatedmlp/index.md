---
layout: project
show_on_home: true
home_order: 40
permalink: /gatedmlp/
title: "Predicting Human Movement for Safer Robots"
description: "A lightweight AI system that predicts human movement with 9% better accuracy while using 9x less computing power than existing methods."
author_names: "DIIM Lab"
byline: "DIIM Lab"
journal: "NPJ Advanced Manufacturing"
journal_status: "Submitted in"
hero: "/images/gatedmlp/hero.png"
hero_alt: "Gated MLP architecture for human motion prediction"
card_image: "/images/project1.png"
card_image_alt: "Gated MLP for Human Motion Prediction"
card_title: "Gated MLP for Human Motion Prediction"
card_tag: "Human-Robot Interaction"
card_author: "NPJ Advanced Manufacturing"
card_description: "A lightweight AI system that predicts human movement 7.7% more accurately than existing methods — while using 3.6× less computing power."
navigation:
  - { id: "problem", label: "Overview" }
  - { id: "outcomes", label: "Key Outcomes" }
  - { id: "applications", label: "Applications" }
  - { id: "gallery", label: "Gallery" }
gallery:
  - image: "/images/gatedmlp/gallery-1.png"
    alt: "Gated MLP architecture diagram"
    caption: ""
authors:
  - { initials: "UA", name: "Umair Asim", email: "asimu@uoguelph.ca" }
  - { initials: "EZ", name: "Enshen Zhu", email: "enshen@uoguelph.ca" }
  - { initials: "SY", name: "Dr. Sheng Yang", email: "syang19@uoguelph.ca" }
---

## The Problem
{: #problem}

As robots become more common in factories, warehouses, and hospitals, they need to work safely alongside people. To do this, robots must predict where humans will move next — whether someone is reaching for a tool, walking across a room, or picking up an object.

Current systems that predict human movement are either too slow for real-time use or require expensive, powerful computers. This limits their use in practical settings like manufacturing floors, assistive devices, and self-driving vehicles where split-second decisions matter.

## Our Solution
{: #solution}

We developed a simple, lightweight AI system that predicts human body movement up to one second into the future. Unlike existing approaches that use complex, resource-heavy designs, our method uses a streamlined architecture that runs efficiently on standard hardware.

The system analyzes a person's recent movements — tracking 21 body joints over the past 1.7 seconds — to forecast where they'll be next. It can also incorporate eye gaze data, since people typically look where they're about to move.

## Key Outcomes
{: #outcomes}

- **7.7% More Accurate:** Our system predicts human movement more precisely than the previous best method (70.0mm vs 75.9mm average error)

- **13.3× Lighter:** Uses only 0.14 million parameters compared to 1.86 million — making it practical for real-world deployment

- **3.6× Faster:** Uses 24.8M FLOPS compared to 89.2M, making it suitable for real-time applications on mobile and embedded devices.

- **Real-Time Ready:** The lightweight design enables use on mobile robots, wearable devices, and embedded systems with limited computing power

- **Validated Across People:** Tested on 6 different individuals performing real tasks, proving it works for different body types and movement styles

## Applications
{: #applications}

This research can be applied in several areas:

- **Manufacturing & Warehouses:** Robots can anticipate worker movements to avoid collisions and coordinate tasks smoothly, improving both safety and efficiency

- **Healthcare & Assistive Robotics:** Mobility aids and rehabilitation robots can better support patients by predicting their intended movements and providing timely assistance

- **Autonomous Vehicles:** Self-driving cars and delivery robots can better predict pedestrian paths, enabling safer navigation in crowded environments

{% include project-gallery.html %}

{% include project-authors.html %}
