---
layout: project
show_on_home: true
home_order: 10
card_image: /images/project2.png
card_image_alt: "Human Digital Twin Modelling and Simulation Review"
card_tag: "Human Digital Twin"
card_author: "Journal of Industrial Information Integration"
card_description: "A unified human digital twin model to simulate a full digital replica of a human — covering data collection, AI tools, and a practical five-layer framework for building Human Digital Twins."
permalink: /modeling/
title: "Building a Digital Copy of You: The Human Digital Twin"
browser_title: "Human Digital Twin: Modelling & Simulation Review"
description: "A comprehensive review of human modelling and simulation methods, tools, and frameworks for building Human Digital Twins."
author_names: "Enshen Zhu, Sheng Yang"
byline: "Enshen Zhu & Dr. Sheng Yang"
journal: "Journal of Industrial Information Integration"
hero: /images/modeling/hero.png
hero_alt: "Conceptual framework of HDT modelling and simulation"
navigation:
  - { id: problem, label: Overview }
  - { id: outcomes, label: Outcomes }
  - { id: gallery, label: Gallery }
  - { id: applications, label: Applications }
  - { id: tools, label: Tools }
  - { id: publication, label: Publication }
gallery:
  - image: /images/modeling/gallery-1.png
    alt: "Evolution of human modelling and simulation from physical models to digital twins"
    caption: "Fig. 9 — Conceptual framework of HDT modelling and simulation"
  - image: /images/modeling/gallery-2.png
    alt: "Digital twin-driven human-robot collaboration framework"
    caption: "Fig. 7 — Digital twin-driven human–robot collaboration framework, showing the HDT and Robot Digital Twin working together."
  - image: /images/modeling/gallery-3.png
    alt: "Roadmap for future Human Digital Twin development"
    caption: "Fig. 8 — Staged roadmap for future HDT development: from high-resolution digital shadows to real-time bidirectional twins."
tool:
  title: SMPL-X Viewer
  url: https://ez26ai.github.io/smplx-viewer/
  image: /images/modeling/tool.png
  image_alt: "SMPL-X Viewer — interactive 3D parametric human body explorer"
  description: "SMPL-X is a parametric 3D human body model that jointly parametrizes body shape, pose, and facial expressions, enabling the representation of diverse human body configurations. This interactive viewer lets users visualize the model in real time and explore how changes in shape, pose, and facial-expression parameters affect its geometric representation — making it a practical tool for understanding and prototyping HDT body models."
  link_label: Open SMPL-X Viewer
authors:
  - { initials: EZ, name: Enshen Zhu, email: enshen@uoguelph.ca }
  - { initials: SY, name: Dr. Sheng Yang, email: syang19@uoguelph.ca }
publication:
  url: https://doi.org/10.1016/j.jii.2025.100975
  title: "Towards human digital twin: Reviewing human modelling and simulation"
  citation: "Enshen Zhu, Sheng Yang · Journal of Industrial Information Integration, 2025"
---

## The Problem
{: #problem}

Imagine if a doctor could test a new treatment on a digital copy of you before touching your body. Or if a factory robot could predict exactly how tired a worker is — and automatically take over the harder tasks. These possibilities depend on one key technology: a Human Digital Twin (HDT), a detailed, personalized digital representation of an individual that mirrors their physical, mental, and social characteristics in real time.

The challenge is that creating such a digital copy is enormously complex. Humans move, feel, think, and interact in ways that are difficult to capture, model, and simulate. While previous research has explored what an HDT should be, there has been no comprehensive guide on *how* to actually build one — what data to collect, how to process it, and which tools to use.

## Our Solution

This study provides the first focused, comprehensive review of Human Digital Twin modelling and simulation. Rather than discussing HDT at a conceptual level, it dives into the technical details of how to construct one — from collecting data off a person's body, to building digital models, to running realistic simulations.

The review proposes a five-layer framework for organizing all the information an HDT needs: a **Physical layer** (body measurements, heart rate, blood pressure), a **Perception layer** (how a person senses their environment), a **Cognition layer** (how they think and make decisions), an **Action layer** (their voluntary and involuntary movements), and a **Social layer** (their relationships and interactions with others). It also introduces a practical checklist for researchers and engineers to follow when building an HDT.

## Key Outcomes
{: #outcomes}

* **A unified five-layer HDT information model:** A clear, function-driven framework that organizes all human data into five layers — physical, perception, cognition, action, and social — making HDT design simpler and more consistent.

* **A comprehensive modelling and simulation checklist:** Step-by-step guidance on what data to collect, how to process it, and which tools to use for each type of human simulation (motion, emotion, intention, trust, collaboration, and more).

* **A complete review of HDT tools and software:** From medical simulation platforms (OpenSim, AnyBody) and ergonomic tools (Siemens Jack) to game engines (Unity, Unreal Engine 5) and AI-driven physics tools (MaskedMimic), with clear comparisons of their strengths and limitations.

* **A real-world case study in human-robot collaboration:** Demonstrates how the five-layer HDT and its metamodels can enable a robot to automatically assist, slow down, or pause based on a worker's fatigue, posture risk, and stress levels — all inferred from real-time human data.

* **A staged roadmap for future HDT development:** Outlines a short-term, mid-term, and long-term path from today's digital shadows to fully real-time, bidirectional human digital twins.

{% include project-gallery.html %}

## Applications
{: #applications}

Human Digital Twin technology has wide-ranging real-world applications:

* **Smart Manufacturing & Robotics:** HDTs allow robots to continuously monitor a worker's fatigue, posture, and intentions — automatically adjusting their speed, task allocation, and safety behaviour in real time to prevent injury and improve efficiency.

* **Medical Healthcare:** Personalized digital replicas of patients can simulate how an individual responds to a treatment or drug before it is administered, and continuously monitor health conditions using wearable sensors to detect early warning signs.

* **Ergonomic Product Design:** Engineers can use HDTs to evaluate how different people interact with a product or workspace in simulation, before building a physical prototype — reducing cost and improving comfort and usability.

* **Autonomous Driving:** A Driver Digital Twin can monitor attention, drowsiness, emotion, and intention in real time, enabling self-driving systems to better understand and support the human driver.

* **Sports & Fitness:** Personalized digital models can track athletic performance, predict injury risk, and recommend individualized training plans by continuously monitoring body metrics and movement patterns.

## Tools
{: #tools}

As part of this research, a supporting interactive tool has been developed to help researchers and engineers explore human body modelling:

{% include project-tool.html %}

{% include project-authors.html %}

{% include project-publication.html %}
