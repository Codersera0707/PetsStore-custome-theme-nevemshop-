{#
  Promotional Modal (Collie Pets design)
  Settings: Layout > Advanced > Pop-up promocional (promotional_popup_* and collie_popup_*).
  - Image: uploaded pop-up image, or the bundled dog-and-cat photo.
  - Title: inline rich text; words in bold use the button (orange) color.
  - After sign-up the coupon code (collie_popup_coupon) is shown with a copy button.
#}

{% set has_desktop_image = settings.promotional_popup_image %}
{% set has_mobile_image = settings.promotional_popup_use_mobile_image and settings.promotional_popup_image_mobile %}
{% set image_alt = settings.promotional_popup_image | media_alt | default('Cachorro e gato juntos') %}
{% set image_right = settings.promotional_popup_image_position == 'right' %}
{% set alignment = settings.promotional_popup_alignment | default('left') %}
{% set is_newsletter = settings.promotional_popup_newsletter %}
{% set newsletter_success = contact and contact.type == 'newsletter' and contact.success %}
{% set coupon = settings.collie_popup_coupon | trim %}
{% set delay = settings.collie_popup_delay ?? 4 %}

{% embed 'snippets/modals/modal.tpl' with {
	modal_id: 'promotional-modal',
	position: {
		appear_from: 'bottom',
		appear_desktop_from: 'bottom',
	},
	layout: {
		width_mobile: 'small',
		width_desktop: 'large',
	},
	modal_classes: {
		modal: 'cp-popup-modal',
		header: 'modal-header-close-only',
		close_icon: 'icon-inline',
		body: 'cp-popup-body',
	},
	data_attributes: {
		'newsletter-success': newsletter_success ? 'true' : 'false',
		'contact-url': store.contact_url,
		'delay': delay,
	},
} %}

	{% block modal_body %}
		<div class="cp-popup {% if image_right %}cp-popup--image-right{% endif %}">
			<div class="cp-popup__visual">
				{% if has_desktop_image %}
					{% include 'snippets/image.tpl' with {
						image_src: settings.promotional_popup_image,
						image_alt: image_alt,
						image_classes: 'cp-popup__img' ~ (has_mobile_image ? ' d-none d-md-block' : ''),
						image_lazy_js: true,
					} %}
				{% else %}
					<img class="cp-popup__img{{ has_mobile_image ? ' d-none d-md-block' }}" src="{{ 'images/collie-popup.webp' | static_url }}" alt="{{ image_alt | escape }}" width="720" height="602" loading="lazy">
				{% endif %}
				{% if has_mobile_image %}
					{% include 'snippets/image.tpl' with {
						image_src: settings.promotional_popup_image_mobile,
						image_alt: settings.promotional_popup_image_mobile | media_alt | default(image_alt),
						image_classes: 'cp-popup__img d-md-none',
						image_lazy_js: true,
					} %}
				{% endif %}
				{% if settings.promotional_popup_url %}
					<a href="{{ settings.promotional_popup_url }}" class="promotional-modal-image-link" aria-label="{{ settings.promotional_popup_title | striptags }}"></a>
				{% endif %}
			</div>

			<div class="cp-popup__content text-{{ alignment }}">
				{% if store.logo %}
					<img class="cp-popup__logo" src="{{ store.logo('medium') }}" alt="{{ store.name }}" loading="lazy">
				{% endif %}

				{% if settings.promotional_popup_title %}
					<p class="cp-popup__title">{{ settings.promotional_popup_title | raw }}</p>
				{% endif %}
				{% if settings.collie_popup_pill %}
					<p class="cp-popup__pill">{{ settings.collie_popup_pill | escape }}</p>
				{% endif %}
				{% if settings.promotional_popup_description %}
					<div class="cp-popup__text">{{ settings.promotional_popup_description | raw }}</div>
				{% endif %}

				{% if is_newsletter %}
					<div class="js-newsletter-form-wrapper">
						<form class="js-newsletter-form-ajax newsletter-form cp-popup__form" method="post" action="/winnie-pooh" data-store="promotional-modal-newsletter">
							<div class="js-cp-popup-fields cp-popup__fields">
								<label class="cp-popup__field">
									<svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg>
									<input type="email" name="email" class="newsletter-form-input" placeholder="Seu e-mail" required aria-label="Seu e-mail" autocomplete="email">
								</label>
								{% if settings.collie_popup_name_field %}
									<label class="cp-popup__field">
										<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 4-6 8-6s8 2 8 6"/></svg>
										<input type="text" name="name" placeholder="Seu nome" aria-label="Seu nome" autocomplete="name">
									</label>
								{% else %}
									<input type="hidden" name="name" value="{{ 'newsletter.anonymous_name' | t }}" />
								{% endif %}
								<div class="winnie-pooh" style="display: none;">
									<label for="winnie-pooh-promotional-modal">{{ 'contact.do_not_fill' | t }}</label>
									<input id="winnie-pooh-promotional-modal" type="text" name="winnie-pooh" />
								</div>
								<input type="hidden" name="message" value="{{ 'newsletter.subscription_request' | t }}" />
								<input type="hidden" name="type" value="newsletter" />
								<button type="submit" name="contact" value="{{ settings.promotional_popup_button_text | default('Quero meu cupom') }}" class="js-newsletter-form-submit cp-button cp-popup__submit">
									<span class="js-newsletter-form-submit-label">{{ settings.promotional_popup_button_text | default('Quero meu cupom') }}</span>
									<span aria-hidden="true">→</span>
									<span class="js-newsletter-form-spinner form-spinner" style="display: none;">
										{% include 'snippets/icon.tpl' with { name: 'spinner', size: 16, class: 'icon-loading' } %}
									</span>
								</button>
							</div>

							{% if coupon %}
								<div class="js-cp-popup-coupon cp-popup__coupon" style="display: none;" role="status">
									<p>{{ settings.collie_popup_success | default('Prontinho! Use este cupom na sua primeira compra:') | escape }}</p>
									<div class="cp-popup__code">
										<strong>{{ coupon | escape }}</strong>
										<button type="button" class="js-cp-copy" data-code="{{ coupon | escape }}" data-done="Copiado!">Copiar</button>
									</div>
								</div>
							{% endif %}

							<div class="js-newsletter-success-alert alert alert-success newsletter-form-alert" style="display: none;">{{ 'newsletter.thanks_subscribe' | t }}</div>
							<div class="js-newsletter-error-alert alert alert-danger newsletter-form-alert" style="display: none;">{{ 'newsletter.email_required' | t }}</div>
						</form>
					</div>
				{% elseif settings.promotional_popup_button_text %}
					<a href="{{ settings.promotional_popup_button_link }}" class="cp-button cp-popup__submit">{{ settings.promotional_popup_button_text }} <span aria-hidden="true">→</span></a>
				{% endif %}

				{% if settings.collie_popup_trust_1 or settings.collie_popup_trust_2 or settings.collie_popup_trust_3 %}
					{% set trust_icons = {
						1: '<path d="m12 2 9 4v6c0 6-4.1 9-9 10-4.9-1-9-4-9-10V6l9-4Zm-4 10 3 3 5-5"/>',
						2: '<path d="M1.5 6h12v10h-12V6Zm12 4h4l4 4v2h-8v-6Z"/><circle cx="6" cy="18" r="2"/><circle cx="18" cy="18" r="2"/>',
						3: '<path d="M20 12v9H4v-9M2 7h20v5H2zM12 21V7M12 7H7.5a2.5 2.5 0 1 1 0-5C11 2 12 7 12 7Zm0 0h4.5a2.5 2.5 0 1 0 0-5C13 2 12 7 12 7Z"/>'
					} %}
					<ul class="cp-popup__trust">
						{% for i in 1..3 %}
							{% set trust = attribute(settings, 'collie_popup_trust_' ~ i) %}
							{% if trust %}
								<li><svg viewBox="0 0 24 24" aria-hidden="true">{{ trust_icons[i] | raw }}</svg><span>{{ trust | escape }}</span></li>
							{% endif %}
						{% endfor %}
					</ul>
				{% endif %}
			</div>
		</div>
	{% endblock %}
{% endembed %}
