{% set data = block.settings %}
{% set category_media = data.image and data.image starts with '@media-lib:' ? (data.image | resolve_media) : null %}
{% set picture = category_media ? category_media.sourceUrl : (data.image ? data.image : (('images/categoria-' ~ item_index ~ '.webp') | static_url)) %}
<a class="cp-category-card" href="{{ data.link ? data.link : store.products_url }}" {{ block | block_attributes }}>
  <img src="{{ picture }}" width="460" height="240" loading="lazy" alt="{{ data.title | default('Categoria') | escape }}">
  <span>{{ data.title | default('Categoria') | escape }} <b aria-hidden="true">→</b></span>
</a>
{% schema %}
{
  "name":"t:collie.categories.item",
  "settings":[
    {"type":"setting","setting_type":"text","id":"title","label":"t:collie.hero.title","default":"Categoria"},
    {"type":"setting","setting_type":"image_picker","id":"image","label":"t:collie.hero.image"},
    {"type":"setting","setting_type":"url","id":"link","label":"t:collie.hero.cta_link"}
  ]
}
{% endschema %}
