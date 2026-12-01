{#
  Collie | Metas do carrinho.
  Targets and wording come from Settings > Cart (collie_*).
  The bars only show progress: free shipping and the gift must be created as real rules in the admin.
#}
{% if settings.collie_rewards_enabled %}
  {% set cp_total = cart.total | default(0) %}
  {% set cp_rules = [
    { key: 'shipping', target: ((settings.collie_shipping_target | default(0)) * 100) | round, label: settings.collie_shipping_label | default('frete grátis'), done: settings.collie_shipping_done | default('Frete grátis garantido!') },
    { key: 'gift', target: ((settings.collie_gift_target | default(0)) * 100) | round, label: settings.collie_gift_label | default('um brinde secreto'), done: settings.collie_gift_done | default('Brinde secreto garantido!') }
  ] %}
  <div class="cp-rewards js-visible-on-cart-filled" data-cp-rewards data-cart-total-cents="{{ cp_total }}" {% if cart.items_count == 0 %}style="display:none;"{% endif %}>
    {% for rule in cp_rules %}
      {% if rule.target > 0 %}
        {% set left = cp_total < rule.target ? rule.target - cp_total : 0 %}
        {% set pct = left == 0 ? 100 : ((cp_total / rule.target) * 100) | round %}
        <div class="cp-reward {% if left == 0 %}is-complete{% endif %}" data-cp-reward="{{ rule.key }}" data-target="{{ rule.target }}" data-label="{{ rule.label | escape }}" data-done="{{ rule.done | escape }}">
          <p class="cp-reward__label" data-cp-label>
            {% if left > 0 %}Faltam <strong>{{ left | money }}</strong> para ganhar <strong>{{ rule.label | escape }}</strong>{% else %}<strong>{{ rule.done | escape }}</strong>{% endif %}
          </p>
          <div class="cp-reward__track" role="progressbar" aria-label="{{ rule.label | escape }}" aria-valuemin="0" aria-valuemax="100" aria-valuenow="{{ pct }}"><span style="width:{{ pct }}%" data-cp-bar></span></div>
        </div>
      {% endif %}
    {% endfor %}
  </div>
{% endif %}
