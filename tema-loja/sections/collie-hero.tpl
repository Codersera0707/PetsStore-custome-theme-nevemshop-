{% set cp = section.settings %}
{% set hero_media = cp.image and cp.image starts with '@media-lib:' ? (cp.image | resolve_media) : null %}
{% set hero_image = hero_media ? hero_media.sourceUrl : (cp.image ? cp.image : ('images/collie-hero.webp' | static_url)) %}
{% set hero_mobile_media = cp.image_mobile and cp.image_mobile starts with '@media-lib:' ? (cp.image_mobile | resolve_media) : null %}
{% set hero_mobile = hero_mobile_media ? hero_mobile_media.sourceUrl : (cp.image_mobile ? cp.image_mobile : hero_image) %}
<section class="cp-section cp-hero" data-section-id="{{ section.id }}" aria-labelledby="cp-hero-heading-{{ section.id }}">
  <div class="cp-container cp-hero__frame">
    <picture class="cp-hero__picture">
      <source media="(max-width: 720px)" srcset="{{ hero_mobile }}">
      <img src="{{ hero_image }}" alt="{{ cp.image_alt | default('Cachorro e gato juntos') | escape }}" width="1536" height="1024" fetchpriority="high">
    </picture>
    <div class="cp-hero__copy">
      {% if cp.kicker %}<p class="cp-kicker"><svg class="cp-paw" viewBox="0 0 32 32" aria-hidden="true"><path d="M7 4c-3 1-2 7 1 8s4-5 2-7C9 4 8 4 7 4Zm10-2c-3 0-3 7 0 8s4-7 0-8Zm9 3c-3-1-5 5-3 7s5-4 3-7ZM3 15c-3 1-2 7 1 8s4-6 2-7c-1-1-2-1-3-1Zm26 0c-3-1-5 5-3 7s5-5 3-7Zm-13-3c-5 0-7 5-10 8-2 2-2 7 2 9 4 2 5-1 8-1s6 3 9 1c4-2 4-6 1-9-3-3-5-8-10-8Z"/></svg>{{ cp.kicker | escape }}</p>{% endif %}
      <h1 id="cp-hero-heading-{{ section.id }}">{{ cp.title | default('Tudo para o bem-estar do') | escape }}{% if cp.title_accent %} <span>{{ cp.title_accent | escape }}</span>{% endif %}</h1>
      {% if cp.description %}<p class="cp-hero__text">{{ cp.description | escape }}</p>{% endif %}
      {% if cp.cta_label and cp.cta_link %}<a class="cp-button" href="{{ cp.cta_link }}">{{ cp.cta_label | escape }} <span aria-hidden="true">→</span></a>{% endif %}
    </div>
  </div>
</section>
{% schema %}
{
  "name": "t:collie.hero.name",
  "class": "cp-section-wrapper",
  "settings": [
    {"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.hero.kicker","default":"A vida deles merece mais carinho"},
    {"type":"setting","setting_type":"text","id":"title","label":"t:collie.hero.title","default":"Tudo para o bem-estar do"},
    {"type":"setting","setting_type":"text","id":"title_accent","label":"t:collie.hero.title","default":"seu pet."},
    {"type":"setting","setting_type":"text","id":"description","label":"t:collie.hero.description","default":"Os favoritos de quem ama cuidar. Qualidade, diversão e carinho em cada escolha."},
    {"type":"setting","setting_type":"image_picker","id":"image","label":"t:collie.hero.image"},
    {"type":"setting","setting_type":"image_picker","id":"image_mobile","label":"t:collie.hero.image_mobile"},
    {"type":"setting","setting_type":"text","id":"image_alt","label":"t:collie.hero.image_alt","default":"Cachorro e gato juntos"},
    {"type":"setting","setting_type":"text","id":"cta_label","label":"t:collie.hero.cta_label","default":"Descubra os favoritos"},
    {"type":"setting","setting_type":"url","id":"cta_link","label":"t:collie.hero.cta_link"}
  ],
  "presets": [{"name":"t:collie.hero.name"}]
}
{% endschema %}
