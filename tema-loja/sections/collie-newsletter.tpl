{# Collie | Newsletter band above the footer #}
{% set cp = section.settings %}
<section class="cp-section cp-newsletter" data-section-id="{{ section.id }}" aria-labelledby="cp-news-{{ section.id }}">
  <div class="cp-container cp-newsletter__inner">
    <div>
      {% if cp.kicker %}<p class="cp-kicker">{{ cp.kicker | escape }}</p>{% endif %}
      <h2 id="cp-news-{{ section.id }}">{{ cp.title | escape }}</h2>
      {% if cp.description %}<p class="cp-newsletter__text">{{ cp.description | escape }}</p>{% endif %}
    </div>
    <form class="cp-newsletter__form newsletter-form" method="post" action="/winnie-pooh" onsubmit="this.setAttribute('action', '');" data-store="newsletter-form">
      <div class="cp-newsletter__field">
        <input type="email" name="email" placeholder="{{ cp.placeholder | escape }}" required aria-label="{{ cp.placeholder | escape }}" autocomplete="email">
        <div class="winnie-pooh" style="display: none;">
          <label for="winnie-pooh-cp-newsletter">{{ 'contact.do_not_fill' | t }}</label>
          <input id="winnie-pooh-cp-newsletter" type="text" name="winnie-pooh">
        </div>
        <input type="hidden" name="name" value="{{ 'newsletter.anonymous_name' | t }}">
        <input type="hidden" name="message" value="{{ 'newsletter.subscription_request' | t }}">
        <input type="hidden" name="type" value="newsletter">
        <button type="submit" name="contact" value="{{ cp.button | escape }}">{{ cp.button | escape }} <span aria-hidden="true">→</span></button>
      </div>
      {% if contact and contact.type == 'newsletter' %}
        {% if contact.success %}
          <div class="alert alert-success newsletter-form-alert">{{ 'footer.thanks_subscribe' | t }}</div>
        {% else %}
          <div class="alert alert-danger newsletter-form-alert">{{ 'newsletter.email_required' | t }}</div>
        {% endif %}
      {% endif %}
    </form>
  </div>
</section>
{% schema %}
{
  "name":"t:collie.newsletter.name",
  "class":"cp-section-wrapper",
  "settings":[
    {"type":"setting","setting_type":"text","id":"kicker","label":"t:collie.common.kicker","default":"Faça parte da nossa família"},
    {"type":"setting","setting_type":"text","id":"title","label":"t:collie.common.title","default":"Novidades que fazem o rabinho balançar."},
    {"type":"setting","setting_type":"text","id":"description","label":"t:collie.hero.description","default":"Receba novidades, lançamentos e dicas de cuidado."},
    {"type":"setting","setting_type":"text","id":"placeholder","label":"t:collie.newsletter.placeholder","default":"Seu melhor e-mail"},
    {"type":"setting","setting_type":"text","id":"button","label":"t:collie.hero.cta_label","default":"Quero receber"}
  ],
  "presets":[{"name":"t:collie.newsletter.name"}]
}
{% endschema %}
