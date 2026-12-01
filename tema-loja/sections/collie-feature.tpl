{#
  Collie | Produto em destaque ("Você precisa conhecer")
  Uses the first product of the home "Main product" list (sections.featured).
  Falls back to the image/link settings when that list is empty.
#}
{% set cp = section.settings %}
{% set cp_featured = sections.featured.products %}
{% set product = cp_featured and (cp_featured | length) > 0 ? (cp_featured | first) : null %}

{% if product %}
  {% set image_url = product.featured_image ? (product.featured_image | product_image_url('large')) : null %}
  {% set image_alt = product.featured_image and product.featured_image.alt ? product.featured_image.alt : product.name %}
  {% set link = product.url %}
  {% set title = cp.title ? cp.title : product.name %}
  {# A chosen image (or the bundled lifestyle photo) replaces the product photo #}
  {% if cp.image %}
    {% set own_media = cp.image starts with '@media-lib:' ? (cp.image | resolve_media) : null %}
    {% set image_url = own_media ? own_media.sourceUrl : cp.image %}
  {% elseif cp.use_bundled_image %}
    {% set image_url = 'images/collie-feature.webp' | static_url %}
  {% endif %}
  {% set is_product_photo = not cp.image and not cp.use_bundled_image %}
{% else %}
  {% set feature_media = cp.image and cp.image starts with '@media-lib:' ? (cp.image | resolve_media) : null %}
  {% set image_url = feature_media ? feature_media.sourceUrl : (cp.image ? cp.image : ('images/collie-feature.webp' | static_url)) %}
  {% set image_alt = cp.image_alt | default('Produto em destaque') %}
  {% set link = cp.cta_link %}
  {% set title = cp.title | default('Um cuidado especial para o seu pet') %}
{% endif %}

<section class="cp-section cp-feature" data-section-id="{{ section.id }}" aria-labelledby="cp-feature-{{ section.id }}">
  <div class="cp-container">
    <div class="cp-heading cp-feature__intro">
      {% if cp.kicker %}<p class="cp-kicker">{{ cp.kicker | escape }}</p>{% endif %}
      <h2 id="cp-feature-{{ section.id }}">{{ cp.heading | default('Você precisa conhecer') | escape }}</h2>
    </div>
    <div class="cp-feature__frame">
      <div class="cp-feature__picture {% if product and is_product_photo %}is-product{% endif %}">
        {% if image_url %}
          {% if link %}<a href="{{ link }}" tabindex="-1" aria-hidden="true">{% endif %}
          <img src="{{ image_url }}" width="800" height="800" loading="lazy" alt="{{ image_alt | escape }}">
          {% if link %}</a>{% endif %}
        {% endif %}
        {% if product and product.compare_at_price and product.display_price and product.promotional_price_percentage %}
          <span class="cp-feature__off">-{{ product.promotional_price_percentage | round }}%</span>
        {% endif %}
      </div>
      <div class="cp-feature__copy">
        {% if cp.badge %}<span class="cp-feature__pill">{{ cp.badge | escape }}</span>{% endif %}
        <h3>{{ title | escape }}</h3>
        {% if cp.description %}<p class="cp-feature__text">{{ cp.description | escape }}</p>{% endif %}

        {% if cp.point_1 or cp.point_2 or cp.point_3 %}
          <ul class="cp-feature__points">
            {% for i in 1..3 %}
              {% set point = attribute(cp, 'point_' ~ i) %}
              {% if point %}<li>{{ point | escape }}</li>{% endif %}
            {% endfor %}
          </ul>
        {% endif %}

        {% if product and product.display_price %}
          <p class="cp-feature__price">
            <strong>{{ product.price | money }}</strong>
            {% if product.compare_at_price %}<s>{{ product.compare_at_price | money }}</s>{% endif %}
          </p>
        {% endif %}

        {% if link and (product or cp.cta_label) %}
          <a class="cp-button" href="{{ link }}">{{ cp.cta_label | default('Ver produto') | escape }} <span aria-hidden="true">→</span></a>
        {% endif %}
        {% if cp.trust_line %}<p class="cp-feature__trust">{{ cp.trust_line | escape }}</p>{% endif %}
      </div>
    </div>
  </div>
</section>
{% schema %}
{
  "name":"t:collie.feature.name",
  "class":"cp-section-wrapper",
  "settings":[
    {"type":"header","content":"t:collie.feature.product_info"},
    {"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.common.kicker","default":""},
    {"type":"setting","setting_type":"text","id":"heading","label":"t:collie.feature.heading","default":"Você precisa conhecer"},
    {"type":"setting","setting_type":"text","id":"badge","label":"t:collie.feature.badge","default":"Destaque da semana"},
    {"type":"setting","setting_type":"text","id":"title","label":"t:collie.feature.title","default":""},
    {"type":"setting","setting_type":"text","id":"description","label":"t:collie.feature.description","default":"Um cuidado especial para o seu pet, com praticidade no dia a dia."},
    {"type":"setting","setting_type":"text","id":"point_1","label":"t:collie.feature.point_1","default":""},
    {"type":"setting","setting_type":"text","id":"point_2","label":"t:collie.feature.point_2","default":""},
    {"type":"setting","setting_type":"text","id":"point_3","label":"t:collie.feature.point_3","default":""},
    {"type":"setting","setting_type":"text","id":"cta_label","label":"t:collie.hero.cta_label","default":"Quero conhecer"},
    {"type":"setting","setting_type":"text","id":"trust_line","label":"t:collie.feature.trust_line","default":"Compra segura · Frete grátis acima de R$ 349,99"},
    {"type":"setting","setting_type":"toggle","id":"use_bundled_image","label":"t:collie.feature.use_bundled_image","default":false},
    {"type":"setting","setting_type":"image_picker","id":"image","label":"t:collie.hero.image"},
    {"type":"setting","setting_type":"text","id":"image_alt","label":"t:collie.hero.image_alt","default":"Produto em destaque"},
    {"type":"setting","setting_type":"url","id":"cta_link","label":"t:collie.hero.cta_link"}
  ],
  "presets":[{"name":"t:collie.feature.name"}]
}
{% endschema %}
