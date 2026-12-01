{% set cp = section.settings %}
{% set manifesto_media = cp.image and cp.image starts with '@media-lib:' ? (cp.image | resolve_media) : null %}
{% set image_url = manifesto_media ? manifesto_media.sourceUrl : (cp.image ? cp.image : ('images/collie-hero.webp' | static_url)) %}
<section class="cp-section cp-manifesto" data-section-id="{{ section.id }}">
  <div class="cp-container cp-manifesto__frame">
    <div class="cp-manifesto__copy">
      {% if cp.kicker %}<p class="cp-kicker"><svg class="cp-paw" viewBox="0 0 32 32" aria-hidden="true"><path d="M7 4c-3 1-2 7 1 8s4-5 2-7C9 4 8 4 7 4Zm10-2c-3 0-3 7 0 8s4-7 0-8Zm9 3c-3-1-5 5-3 7s5-4 3-7ZM3 15c-3 1-2 7 1 8s4-6 2-7c-1-1-2-1-3-1Zm26 0c-3-1-5 5-3 7s5-5 3-7Zm-13-3c-5 0-7 5-10 8-2 2-2 7 2 9 4 2 5-1 8-1s6 3 9 1c4-2 4-6 1-9-3-3-5-8-10-8Z"/></svg> {{ cp.kicker | escape }}</p>{% endif %}
      <h2>{% if cp.title_accent %}{{ cp.title | default('Porque eles merecem') | escape }} <em>{{ cp.title_accent | escape }}</em>{% else %}{{ cp.title | default('Porque eles merecem o melhor...') | escape }}{% endif %}</h2>
      {% if cp.description %}<p>{{ cp.description | escape }}</p>{% endif %}
      {% if cp.cta_label and cp.cta_link %}<a href="{{ cp.cta_link }}">{{ cp.cta_label | escape }} <span aria-hidden="true">→</span></a>{% endif %}
    </div>
    <div class="cp-manifesto__photo" style="background-image:url('{{ image_url }}')" role="img" aria-label="{{ cp.image_alt | default('Pets queridos') | escape }}"></div>
    <span class="cp-manifesto__ring" aria-hidden="true"></span>
  </div>
</section>
{% schema %}
{
  "name":"t:collie.manifesto.name",
  "class":"cp-section-wrapper",
  "settings":[
    {"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.hero.kicker","default":"O amor está nos detalhes"},
    {"type":"setting","setting_type":"text","id":"title","label":"t:collie.hero.title","default":"Porque eles merecem"},
    {"type":"setting","setting_type":"text","id":"title_accent","label":"t:collie.hero.title","default":"o melhor..."},
    {"type":"setting","setting_type":"text","id":"description","label":"t:collie.hero.description","default":"Mais alegria, mais conforto e carinho em cada descoberta."},
    {"type":"setting","setting_type":"image_picker","id":"image","label":"t:collie.hero.image"},
    {"type":"setting","setting_type":"text","id":"image_alt","label":"t:collie.hero.image_alt","default":"Cão e gato"},
    {"type":"setting","setting_type":"text","id":"cta_label","label":"t:collie.hero.cta_label","default":"Conheça nossas escolhas"},
    {"type":"setting","setting_type":"url","id":"cta_link","label":"t:collie.hero.cta_link"}
  ],
  "presets":[{"name":"t:collie.manifesto.name"}]
}
{% endschema %}
