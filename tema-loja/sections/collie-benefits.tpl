{% set cp = section.settings %}
{% set cp_icons = {
  'truck': '<path d="M1.5 6h12v10h-12V6Zm12 4h4l4 4v2h-8v-6Z"/><circle cx="6" cy="18" r="2"/><circle cx="18" cy="18" r="2"/>',
  'gift': '<path d="M20 12v9H4v-9M2 7h20v5H2zM12 21V7M12 7H7.5a2.5 2.5 0 1 1 0-5C11 2 12 7 12 7Zm0 0h4.5a2.5 2.5 0 1 0 0-5C13 2 12 7 12 7Z"/>',
  'shield': '<path d="m12 2 9 4v6c0 6-4.1 9-9 10-4.9-1-9-4-9-10V6l9-4Zm-4 10 3 3 5-5"/>',
  'card': '<rect x="2" y="5" width="20" height="14" rx="2"/><path d="M2 10h20M7 15h5"/>',
  'headset': '<path d="M3 14v-2a9 9 0 0 1 18 0v2M3 14H2v6h5v-6H3Zm18 0h1v6h-5v-6h4Z"/>'
} %}
{% set cp_default_icons = { 1: 'truck', 2: 'shield', 3: 'card', 4: 'headset' } %}
<section class="cp-section cp-benefits" data-section-id="{{ section.id }}" aria-label="Vantagens de comprar na {{ store.name }}">
  <div class="cp-container">
  <ul class="cp-benefits__grid">
    {% for i in 1..4 %}
      {% set b_title = attribute(cp, 'b' ~ i ~ '_title') %}
      {% set b_text = attribute(cp, 'b' ~ i ~ '_text') %}
      {% if b_title %}
        <li>
          <svg viewBox="0 0 24 24" aria-hidden="true">{{ attribute(cp_icons, attribute(cp, 'b' ~ i ~ '_icon') | default(attribute(cp_default_icons, i))) | raw }}</svg>
          <span><strong>{{ b_title | escape }}</strong>{% if b_text %}<small>{{ b_text | escape }}</small>{% endif %}</span>
        </li>
      {% endif %}
    {% endfor %}
  </ul>
  </div>
</section>
{% schema %}
{
  "name":"t:collie.benefits.name",
  "class":"cp-section-wrapper",
  "settings":[
    {"type":"setting","setting_type":"select","id":"b1_icon","label":"t:collie.benefits.icon","default":"truck","options":[{"value":"truck","label":"t:collie.benefits.icon_truck"},{"value":"gift","label":"t:collie.benefits.icon_gift"},{"value":"shield","label":"t:collie.benefits.icon_shield"},{"value":"card","label":"t:collie.benefits.icon_card"},{"value":"headset","label":"t:collie.benefits.icon_headset"}]},
    {"type":"setting","setting_type":"text","id":"b1_title","label":"t:collie.benefits.item_title","default":"Frete grátis"},
    {"type":"setting","setting_type":"text","id":"b1_text","label":"t:collie.benefits.item_text","default":"Acima de R$ 349,99"},
    {"type":"setting","setting_type":"select","id":"b2_icon","label":"t:collie.benefits.icon","default":"shield","options":[{"value":"truck","label":"t:collie.benefits.icon_truck"},{"value":"gift","label":"t:collie.benefits.icon_gift"},{"value":"shield","label":"t:collie.benefits.icon_shield"},{"value":"card","label":"t:collie.benefits.icon_card"},{"value":"headset","label":"t:collie.benefits.icon_headset"}]},
    {"type":"setting","setting_type":"text","id":"b2_title","label":"t:collie.benefits.item_title","default":"Brinde secreto"},
    {"type":"setting","setting_type":"text","id":"b2_text","label":"t:collie.benefits.item_text","default":"Em compras acima de R$ 199,99"},
    {"type":"setting","setting_type":"select","id":"b3_icon","label":"t:collie.benefits.icon","default":"card","options":[{"value":"truck","label":"t:collie.benefits.icon_truck"},{"value":"gift","label":"t:collie.benefits.icon_gift"},{"value":"shield","label":"t:collie.benefits.icon_shield"},{"value":"card","label":"t:collie.benefits.icon_card"},{"value":"headset","label":"t:collie.benefits.icon_headset"}]},
    {"type":"setting","setting_type":"text","id":"b3_title","label":"t:collie.benefits.item_title","default":"Compra segura"},
    {"type":"setting","setting_type":"text","id":"b3_text","label":"t:collie.benefits.item_text","default":"Pagamento protegido"},
    {"type":"setting","setting_type":"select","id":"b4_icon","label":"t:collie.benefits.icon","default":"headset","options":[{"value":"truck","label":"t:collie.benefits.icon_truck"},{"value":"gift","label":"t:collie.benefits.icon_gift"},{"value":"shield","label":"t:collie.benefits.icon_shield"},{"value":"card","label":"t:collie.benefits.icon_card"},{"value":"headset","label":"t:collie.benefits.icon_headset"}]},
    {"type":"setting","setting_type":"text","id":"b4_title","label":"t:collie.benefits.item_title","default":"Atendimento"},
    {"type":"setting","setting_type":"text","id":"b4_text","label":"t:collie.benefits.item_text","default":"Fale com a gente"}
  ],
  "presets":[{"name":"t:collie.benefits.name"}]
}
{% endschema %}
