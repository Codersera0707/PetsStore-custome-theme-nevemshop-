<section class="cp-section cp-categories" data-section-id="{{ section.id }}" aria-labelledby="cp-categories-{{ section.id }}">
  <div class="cp-container">
    <div class="cp-heading">{% if section.settings.kicker %}<p class="cp-kicker">{{ section.settings.kicker | escape }}</p>{% endif %}<h2 id="cp-categories-{{ section.id }}">{{ section.settings.title | default('Um carinho para cada necessidade') | escape }}</h2></div>
    <div class="cp-categories__grid">
      {% for block in section.blocks %}
        {% if block.type == 'collie-category-item' %}
          {% include 'blocks/collie-category-item.tpl' with {block: block, item_index: loop.index} %}
        {% endif %}
      {% endfor %}
    </div>
  </div>
</section>
{% schema %}
{
  "name":"t:collie.categories.name",
  "class":"cp-section-wrapper",
  "max_blocks": 6,
  "blocks":[{"type":"collie-category-item"}],
  "settings":[{"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.common.kicker","default":""},{"type":"setting","setting_type":"text","id":"title","label":"t:collie.common.title","default":"Um carinho para cada necessidade"}],
  "presets":[{"name":"t:collie.categories.name","blocks":[{"type":"collie-category-item"},{"type":"collie-category-item"},{"type":"collie-category-item"},{"type":"collie-category-item"},{"type":"collie-category-item"},{"type":"collie-category-item"}]}]
}
{% endschema %}
