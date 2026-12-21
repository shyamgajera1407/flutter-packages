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
class TranslationsGu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsGu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.gu,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <gu>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsGu _root = this; // ignore: unused_field

	@override 
	TranslationsGu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsGu(meta: meta ?? this.$meta);

	// Translations
	@override String get pageTitle => 'સ્લેંગ ભાષાંતર';
	@override String get greeting => 'ફ્લટરમાં આપનું સ્વાગત છે!';
	@override String get subtitle => 'Slang સાથે ટાઇપ-સેફ બહુભાષી સપોર્ટ.';
	@override String get description => 'આ લખાણનું તરત જ ભાષાંતર કરવા માટે નીચેના કોઈપણ ભાષા બટન પર ટેપ કરો.';
	@override late final _Translations$languages$gu languages = _Translations$languages$gu._(_root);
}

// Path: languages
class _Translations$languages$gu extends Translations$languages$en {
	_Translations$languages$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get en => 'English';
	@override String get gu => 'ગુજરાતી';
	@override String get hi => 'हिन्दी';
}

/// The flat map containing all translations for locale <gu>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsGu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'pageTitle' => 'સ્લેંગ ભાષાંતર',
			'greeting' => 'ફ્લટરમાં આપનું સ્વાગત છે!',
			'subtitle' => 'Slang સાથે ટાઇપ-સેફ બહુભાષી સપોર્ટ.',
			'description' => 'આ લખાણનું તરત જ ભાષાંતર કરવા માટે નીચેના કોઈપણ ભાષા બટન પર ટેપ કરો.',
			'languages.en' => 'English',
			'languages.gu' => 'ગુજરાતી',
			'languages.hi' => 'हिन्दी',
			_ => null,
		};
	}
}
