{% set cp = section.settings %}
<section class="cp-section cp-shelf" data-section-id="{{ section.id }}" aria-labelledby="cp-shelf-{{ section.id }}">
  <div class="cp-container">
    <div class="cp-shelf__head">
      <div>
        {% if cp.kicker %}<p class="cp-kicker">{{ cp.kicker | escape }}</p>{% endif %}
        <h2 id="cp-shelf-{{ section.id }}">{{ cp.title | default('Produtos selecionados') | escape }} {% if cp.icon == 'percent' %}<span class="cp-percent" aria-hidden="true">%</span>{% elseif cp.icon != 'none' %}<svg class="cp-paw" viewBox="0 0 32 32" aria-hidden="true"><path d="M7 4c-3 1-2 7 1 8s4-5 2-7C9 4 8 4 7 4Zm10-2c-3 0-3 7 0 8s4-7 0-8Zm9 3c-3-1-5 5-3 7s5-4 3-7ZM3 15c-3 1-2 7 1 8s4-6 2-7c-1-1-2-1-3-1Zm26 0c-3-1-5 5-3 7s5-5 3-7Zm-13-3c-5 0-7 5-10 8-2 2-2 7 2 9 4 2 5-1 8-1s6 3 9 1c4-2 4-6 1-9-3-3-5-8-10-8Z"/></svg>{% endif %}</h2>
      </div>
      <div class="cp-shelf__actions">
        {% if cp.view_all_label and cp.view_all_link %}<a class="cp-shelf__all" href="{{ cp.view_all_link }}">{{ cp.view_all_label | escape }} <span aria-hidden="true">→</span></a>{% endif %}
        <button type="button" class="cp-scroll" data-cp-scroll="prev" aria-label="Mostrar produtos anteriores">‹</button>
        <button type="button" class="cp-scroll" data-cp-scroll="next" aria-label="Mostrar próximos produtos">›</button>
      </div>
    </div>
    <div class="cp-shelf__viewport" data-cp-viewport>
      {% set cp_products_block = null %}
      {% for block in section.blocks %}
        {% if block.type == 'products' %}
          {% set cp_products_block = block %}
          {% include 'blocks/products.tpl' with { block: block, is_priority: false } %}
        {% endif %}
      {% endfor %}
      {% set cp_products = cp_products_block ? cp_products_block.settings.products_source.products : null %}
      {% if not cp_products or cp_products | length == 0 %}
        {% if not is_preview and has_products %}
          <p class="cp-shelf__empty">Esta vitrine ainda não tem produtos. Escolha a coleção no editor do tema.</p>
        {% endif %}
      {% endif %}
    </div>
  </div>
</section>
{% schema %}
{
  "name":"t:collie.shelf.name",
  "class":"cp-section-wrapper",
  "max_blocks": 1,
  "blocks":[{"type":"products"}],
  "settings":[
    {"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.common.kicker","default":""},
    {"type":"setting","setting_type":"text","id":"title","label":"t:collie.shelf.title","default":"Mais vendidos"},
    {"type":"setting","setting_type":"select","id":"icon","label":"t:collie.shelf.icon","default":"paw","options":[{"value":"paw","label":"t:collie.shelf.icon_paw"},{"value":"percent","label":"t:collie.shelf.icon_percent"},{"value":"none","label":"t:collie.shelf.icon_none"}]},
    {"type":"setting","setting_type":"text","id":"view_all_label","label":"t:collie.shelf.view_all_label","default":"Ver todos"},
    {"type":"setting","setting_type":"url","id":"view_all_link","label":"t:collie.shelf.view_all_link"}
  ],
  "presets":[{"name":"t:collie.shelf.name","blocks":[{"type":"products"}]}]
}
{% endschema %}
