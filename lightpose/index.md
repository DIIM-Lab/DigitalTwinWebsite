---
layout: project
show_on_home: true
home_order: 20
permalink: /lightpose/
title: "Detecting Worker Fatigue from a Camera — No Sensors Required"
description: "A lightweight AI system that tracks human body movement in real time to detect worker fatigue in manufacturing environments — without any wearable sensors."
author_names: "Da Long & Dr. Sheng Yang"
byline: "Da Long & Dr. Sheng Yang"
journal: "Journal of Industrial Information Integration"
journal_status: "Published in"
hero: "/images/lightpose/hero.png"
hero_alt: "Overview of the LightPose fatigue-aware pose estimation framework"
card_image: "/images/project3.png"
card_image_alt: "LightPose: Fatigue-Aware Pose Estimation"
card_title: "LightPose: Detecting Worker Fatigue from a Camera"
card_tag: "Smart Manufacturing"
card_author: "Journal of Industrial Information Integration"
card_description: "A lightweight AI framework that tracks 3D body pose from a standard camera and detects worker fatigue in real time — using 75× less computing power than existing models."
navigation:
  - { id: "problem", label: "Overview" }
  - { id: "outcomes", label: "Key Outcomes" }
  - { id: "applications", label: "Applications" }
  - { id: "gallery", label: "Gallery" }
  - { id: "publication", label: "Publication" }
gallery:
  - image: "/images/lightpose/gallery-1.png"
    alt: "Bone segment principle-guided dual-stream cross-supervision mechanism"
    caption: "Fig. 2 — The bone-segment cross-supervision mechanism. Each pair of connected joints (e.g. shoulder and elbow) are trained to predict each other's position, enforcing anatomical consistency without adding computational cost."
  - image: "/images/lightpose/gallery-2.png"
    alt: "Comparison of pose estimation accuracy vs computational cost across state-of-the-art models"
    caption: "Fig. 4 — LightPose versus state-of-the-art models on Human3.6M: accuracy (MPJPE) vs. computational cost (MACs/frame). LightPose sits closest to the efficiency frontier."
  - image: "/images/lightpose/gallery-3.png"
    alt: "Visual summary of fatigue metrics used in LightPose"
    caption: "Fig. 8 — The four fatigue metrics used to evaluate LightPose: K-Score (overall fatigue index), Range of Motion (joint flexibility), Continuous Relative Phase (inter-joint coordination), and CRP-STD (coordination stability)."
authors:
  - { initials: "DL", name: "Da Long", email: "dlong02@uoguelph.ca" }
  - { initials: "SY", name: "Dr. Sheng Yang", email: "syang19@uoguelph.ca" }
publications:
  - url: "https://doi.org/10.1016/j.jii.2025.100988"
    title: "LightPose: A lightweight fatigue-aware pose estimation framework"
    citation: "Da Long, Sheng Yang · Journal of Industrial Information Integration, 2025"
---

## The Problem
{: #problem}

Fatigue is one of the biggest safety risks in manufacturing. Workers who are fatigued are nearly twice as likely to suffer injury or health-related job loss — yet most factories have no reliable way to monitor fatigue in real time. Traditional methods require workers to wear uncomfortable sensors (ECG patches, EMG electrodes, IMU devices) that are impractical on a busy production floor.

Vision-based alternatives — using cameras to track movement — exist, but they typically require large, computationally heavy AI models that are too slow and too expensive to run on the kind of edge hardware found in real factories. There is a clear need for a lightweight, camera-only system that can detect fatigue accurately without disrupting work.

## Our Solution
{: #solution}

We developed **LightPose**, a lightweight AI framework that estimates a worker's full 3D body pose from a standard camera feed and uses that pose data to detect signs of fatigue — all in real time, with no wearable sensors.

The key innovation is a **bone-segment cross-supervision mechanism**: rather than analyzing each body joint independently, LightPose treats pairs of connected joints (like the shoulder and elbow) as a unit. Each joint is trained to predict where its partner joint should be, enforcing anatomically consistent body positions. This makes the model far more accurate without making it heavier. On top of this, LightPose is trained to recognize specific fatigue signals: reduced range of motion, disrupted joint coordination, and deteriorating movement smoothness — the same patterns a biomechanist would look for.

## Key Outcomes
{: #outcomes}

- **75× more efficient than leading models:** LightPose uses only 4 million operations per frame, compared to over 300 million for transformer-based models like MotionBERT — making it suitable for real-time deployment on factory edge hardware.

- **Competitive pose accuracy:** Achieves a joint position error of 41.3 mm on the Human3.6M benchmark, matching or outperforming models many times its size, and 18.17 mm on the MPI-INF-3DHP benchmark.

- **Strong fatigue detection:** Outperforms all comparable models on fatigue-relevant kinematic indicators including Range of Motion, joint coordination (CRP), and motor control smoothness (K-Score) — the metrics that matter most for fatigue assessment.

- **No wearable sensors needed:** The entire system runs from a standard RGB camera, making it practical to deploy in real manufacturing environments without disrupting workers or production workflows.

## Applications
{: #applications}

LightPose is designed for real-world deployment across several areas:

- **Smart Manufacturing:** Monitor worker fatigue on production lines in real time, enabling timely rest breaks, automatic task redistribution to collaborative robots, or safety alerts before injury occurs.

- **Ergonomics & Workplace Safety:** Continuously assess physical workload and identify high-risk postures or movements, supporting proactive ergonomic redesign of workstations without expensive motion capture equipment.

- **Human-Robot Collaboration:** Provide robots with real-time awareness of a worker's physical state, allowing them to adapt their speed, task assignment, or assistance level based on detected fatigue.

- **Rehabilitation & Sports:** Track joint coordination and movement quality over time to identify neuromuscular fatigue during physical therapy or athletic training sessions.

{% include project-gallery.html %}

{% include project-authors.html %}

{% include project-publication.html %}
