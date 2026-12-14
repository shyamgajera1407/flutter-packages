///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Slang Localization'
	String get pageTitle => 'Slang Localization';

	/// en: 'Welcome to Flutter!'
	String get greeting => 'Welcome to Flutter!';

	/// en: 'Type-safe multi-language support with Slang.'
	String get subtitle => 'Type-safe multi-language support with Slang.';

	/// en: 'Tap any language button below to translate these texts immediately.'
	String get description => 'Tap any language button below to translate these texts immediately.';

	late final Translations$languages$en languages = Translations$languages$en.internal(_root);
}

// Path: languages
class Translations$languages$en {
	Translations$languages$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'English'
	String get en => 'English';

	/// en: 'Gujarati'
	String get gu => 'Gujarati';

	/// en: 'Hindi'
	String get hi => 'Hindi';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'pageTitle' => 'Slang Localization',
			'greeting' => 'Welcome to Flutter!',
			'subtitle' => 'Type-safe multi-language support with Slang.',
			'description' => 'Tap any language button below to translate these texts immediately.',
			'languages.en' => 'English',
			'languages.gu' => 'Gujarati',
			'languages.hi' => 'Hindi',
			_ => null,
		};
	}
}
