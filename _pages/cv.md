---
layout: default
permalink: /cv/
title: CV
nav: false
cv_pdf: /assets/pdf/CV.pdf
description: Education, research interests, and honors of Haoxuan Wang.
updated: 2026-12-03
---

{% assign resume = site.data.resume %}
{% assign school = resume.education | first %}

<article class="curriculum-vitae">
  <header class="cv-header">
    <div>
      <h1>{{ resume.basics.name | escape }}</h1>
      <p class="cv-heading">Curriculum Vitae</p>
      <p class="cv-updated">Updated <time datetime="{{ page.updated | date: '%Y-%m-%d' }}">{{ page.updated | date: '%-d %B %Y' }}</time></p>
    </div>
    <address class="cv-contact">
      <p>{{ school.area | escape }}<br>
        {{ school.institution | escape }}<br>
        {{ school.location | escape }}</p>
      <p>
        <a href="mailto:{{ resume.basics.email | escape }}">{{ resume.basics.email | escape }}</a><br>
        <a href="{{ resume.basics.url | escape }}">{{ resume.basics.url | remove: 'https://' | escape }}</a>
      </p>
      <a class="cv-download" href="{{ page.cv_pdf | relative_url }}">Download PDF</a>
    </address>
  </header>

  <section class="cv-section" aria-labelledby="cv-research">
    <h2 id="cv-research">Research Interests</h2>
    <p>{{ resume.basics.summary | escape }}</p>
  </section>

  <section class="cv-section" aria-labelledby="cv-education">
    <h2 id="cv-education">Education</h2>
    {% for entry in resume.education %}
      <div class="cv-row">
        <p class="cv-date">
          <time datetime="{{ entry.startDate }}">{{ entry.startDate | date: '%b %Y' }}</time>
          –
          <time datetime="{{ entry.endDate }}">{{ entry.endDate | date: '%b %Y' }}</time><br>
          (expected)
        </p>
        <div>
          <p><strong>{{ entry.institution | escape }}</strong>, {{ entry.location | escape }}</p>
          <p>{{ entry.studyType | escape }}, {{ entry.area | escape }}</p>
          <p>{{ entry.score | escape }}</p>
        </div>
      </div>
    {% endfor %}
  </section>

  <section class="cv-section" aria-labelledby="cv-awards">
    <h2 id="cv-awards">Honors and Awards</h2>
    {% for award in resume.awards %}
      {% assign month = award.date | slice: 0, 7 %}
      <div class="cv-row">
        <p class="cv-date"><time datetime="{{ month }}">{{ month | append: '-01' | date: '%b %Y' }}</time></p>
        <p><strong>{{ award.title | escape }}</strong></p>
      </div>
    {% endfor %}
  </section>

  <section class="cv-section" aria-labelledby="cv-volunteer">
    <h2 id="cv-volunteer">Volunteer Experience</h2>
    {% for entry in resume.volunteer %}
      <div class="cv-row">
        <p class="cv-date"><time datetime="{{ entry.startDate }}">{{ entry.startDate | date: '%b %Y' }}</time></p>
        <div>
          <p><strong>{{ entry.organization | escape }}</strong>, {{ entry.location | escape }}</p>
          <p>{{ entry.position | escape }}. {{ entry.summary | escape }}</p>
        </div>
      </div>
    {% endfor %}
  </section>
</article>
