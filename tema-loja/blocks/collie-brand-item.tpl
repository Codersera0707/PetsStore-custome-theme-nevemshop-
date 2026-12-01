{% set brand = block.settings %}
{% set logo_media = brand.logo and brand.logo starts with '@media-lib:' ? (brand.logo | resolve_media) : null %}
{% set logo = logo_media ? logo_media.sourceUrl : (brand.logo ? brand.logo : null) %}
{% set url = brand.link ? brand.link : store.products_url %}
<a class="cp-brand-card" href="{{ url }}" {{ block | block_attributes }} aria-label="{{ brand.name | default('Marca parceira') | escape }}">
  {% if logo %}<img src="{{ logo }}" alt="{{ brand.name | default('Marca parceira') | escape }}" loading="lazy" width="180" height="90">{% else %}<span>{{ brand.name | default('Marca parceira') | escape }}</span>{% endif %}
</a>
{% schema %}
{
  "name":"t:collie.brands.item",
  "settings":[
    {"type":"setting","setting_type":"text","id":"name","label":"t:collie.brands.brand_name","default":"Marca parceira"},
    {"type":"setting","setting_type":"image_picker","id":"logo","label":"t:collie.brands.logo"},
    {"type":"setting","setting_type":"url","id":"link","label":"t:collie.hero.cta_link"}
  ]
}
{% endschema %}
