///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';

import 'strings.g.dart';

// Path: <root>
class TranslationsHi extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHi({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hi>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsHi _root = this; // ignore: unused_field

	@override 
	TranslationsHi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHi(meta: meta ?? this.$meta);

	// Translations
	@override String get pageTitle => 'स्लैंग अनुवाद';
	@override String get greeting => 'फ़्लटर में आपका स्वागत है!';
	@override String get subtitle => 'Slang के साथ टाइप-सेफ बहुभाषी समर्थन।';
	@override String get description => 'इस टेक्स्ट का तुरंत अनुवाद करने के लिए नीचे किसी भी भाषा बटन पर टैप करें।';
	@override late final _Translations$languages$hi languages = _Translations$languages$hi._(_root);
}

// Path: languages
class _Translations$languages$hi extends Translations$languages$en {
	_Translations$languages$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get en => 'English';
	@override String get gu => 'ગુજરાતી';
	@override String get hi => 'हिन्दी';
}

/// The flat map containing all translations for locale <hi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHi {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'pageTitle' => 'स्लैंग अनुवाद',
			'greeting' => 'फ़्लटर में आपका स्वागत है!',
			'subtitle' => 'Slang के साथ टाइप-सेफ बहुभाषी समर्थन।',
			'description' => 'इस टेक्स्ट का तुरंत अनुवाद करने के लिए नीचे किसी भी भाषा बटन पर टैप करें।',
			'languages.en' => 'English',
			'languages.gu' => 'ગુજરાતી',
			'languages.hi' => 'हिन्दी',
			_ => null,
		};
	}
}
