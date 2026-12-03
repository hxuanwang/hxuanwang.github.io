---
layout: default
permalink: /blog/
title: Blog
nav: true
nav_order: 5
pagination:
  enabled: true
  collection: posts
  permalink: /page/:num/
  per_page: 5
  sort_field: date
  sort_reverse: true
  trail:
    before: 1
    after: 3
---

<div class="blog-index">
  <header class="blog-index-header">
    <h1>{{ page.title }}</h1>
    <a class="blog-rss" href="{{ '/feed.xml' | relative_url }}" aria-label="Blog RSS feed">RSS</a>
  </header>

{% assign posts = paginator.posts | default: site.posts %}
{% for post in posts %}
{% assign post_url = post.redirect | default: post.url %}
{% unless post_url contains '://' %}
{% assign post_url = post_url | relative_url %}
{% endunless %}
{% assign title_id = post.id | slugify | prepend: 'blog-entry-' %}

    <article class="blog-entry">
      <a class="blog-entry-link{% if post.thumbnail %} blog-entry-with-cover{% endif %}" href="{{ post_url | escape }}" aria-labelledby="{{ title_id }}">
        <div class="blog-entry-copy">
          <time class="blog-meta" datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: '%-d %B %Y' }}</time>
          <h2 id="{{ title_id }}">{{ post.title | escape }}</h2>
          {% if post.description %}
            <p>{{ post.description | escape }}</p>
          {% endif %}
          <span class="blog-read-link">Read post <span aria-hidden="true">→</span></span>
        </div>
        {% if post.thumbnail %}
          <img class="blog-entry-cover" src="{{ post.thumbnail | relative_url }}"
            {% if post.thumbnail_width and post.thumbnail_height %}
              width="{{ post.thumbnail_width }}" height="{{ post.thumbnail_height }}"
            {% endif %}
            alt="" {% unless forloop.first %}loading="lazy"{% endunless %} decoding="async">
        {% endif %}
      </a>
    </article>

{% endfor %}

{% include pagination.liquid %}

</div>
