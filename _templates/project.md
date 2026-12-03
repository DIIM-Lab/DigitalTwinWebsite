---
# Required: use a unique URL and replace every value in this section.
layout: project
permalink: /your-project/
title: "Your project title"
description: "A short description for search engines."
author_names: "Researcher Name"
byline: "Researcher Name"

# Home page card. Set show_on_home to false to hide the card.
show_on_home: true
home_order: 20
card_image: /images/your-project/card.jpg
card_image_alt: "Describe the card image"
card_tag: "Research area"
card_author: "Researcher or journal name"
card_description: "A short description of the project for the home page."

# Optional: remove fields or entire sections that are not needed.
journal: "Journal name"
hero: /images/your-project/hero.jpg
hero_alt: "Describe the hero image"
navigation:
  - { id: overview, label: Overview }
  - { id: outcomes, label: Outcomes }
  # Add { id: gallery, label: Gallery } if using the gallery include below.
  # Add { id: publication, label: Publication } if using the publication include.

# Uncomment and fill in optional components. Add more items as needed.
# gallery:
#   - image: /images/your-project/figure.jpg
#     alt: "Describe the figure"
#     caption: "Figure caption"
# authors:
#   - { initials: RN, name: Researcher Name, email: name@example.com }
# publication:
#   url: https://doi.org/your-doi
#   title: "Paper title"
#   citation: "Authors · Journal, year"
# tool:
#   title: "Tool name"
#   url: https://example.com/
#   image: /images/your-project/tool.jpg
#   image_alt: "Describe the tool image"
#   description: "Describe the tool."
#   link_label: "Open the tool"
---

## Overview
{: #overview}

Describe the problem and why it matters.

## Outcomes
{: #outcomes}

- Describe a result.
- Describe another result.

<!-- Optional components: remove the comment markers to enable them after
     adding the corresponding data above. Keep the blank lines around each. -->
<!--
{% include project-gallery.html %}

{% include project-tool.html %}

{% include project-authors.html %}

{% include project-publication.html %}
-->
