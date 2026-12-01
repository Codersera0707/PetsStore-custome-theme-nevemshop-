{% set cp_brand_count = 0 %}
{% for block in section.blocks %}
  {% if block.type == 'collie-brand-item' and (block.settings.logo or block.settings.name) %}
    {% set cp_brand_count = cp_brand_count + 1 %}
  {% endif %}
{% endfor %}
{% if cp_brand_count > 0 %}
<section class="cp-section cp-brands" data-section-id="{{ section.id }}" aria-labelledby="cp-brands-{{ section.id }}">
  <div class="cp-container"><div class="cp-heading">{% if section.settings.kicker %}<p class="cp-kicker">{{ section.settings.kicker | escape }}</p>{% endif %}<h2 id="cp-brands-{{ section.id }}">{{ section.settings.title | default('Marcas parceiras') | escape }}</h2></div>
    <div class="cp-brands__grid">
      {% for block in section.blocks %}
        {% if block.type == 'collie-brand-item' and (block.settings.logo or block.settings.name) %}{% include 'blocks/collie-brand-item.tpl' with {block: block} %}{% endif %}
      {% endfor %}
    </div>
  </div>
</section>
{% endif %}
{% schema %}
{
  "name":"t:collie.brands.name",
  "class":"cp-section-wrapper",
  "max_blocks": 12,
  "blocks":[{"type":"collie-brand-item"}],
  "settings":[{"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.common.kicker","default":""},{"type":"setting","setting_type":"text","id":"title","label":"t:collie.common.title","default":"Marcas parceiras"}],
  "presets":[{"name":"t:collie.brands.name","blocks":[{"type":"collie-brand-item"},{"type":"collie-brand-item"},{"type":"collie-brand-item"}]}]
}
{% endschema %}
