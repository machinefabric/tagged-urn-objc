# Test catalogue — tagged-urn/tagged-urn-objc

Generated from the test catalogue. Edit the tests, not this file.

107 tests: 107 numbered, 0 unnumbered.

## Numbered

| Number | Repository | Language | Test | Location | Description |
|---|---|---|---|---|---|
| TEST392 | tagged-urn/tagged-urn-objc | objc | `test392_leastUpperBound` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1511 | TEST392: the bound of several URNs: the values they share, a key every one sets to differing values as the set of those values, the coarser of two comparable URNs, nothing for none, and another prefix refused |
| TEST501 | tagged-urn/tagged-urn-objc | objc | `test0501_TaggedUrnCreation` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:17 | TEST0501: Tagged urn creation |
| TEST502 | tagged-urn/tagged-urn-objc | objc | `test0502_CustomPrefix` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:32 | TEST0502: Custom prefix |
| TEST503 | tagged-urn/tagged-urn-objc | objc | `test0503_PrefixCaseInsensitive` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:44 | TEST0503: Prefix case insensitive |
| TEST504 | tagged-urn/tagged-urn-objc | objc | `test0504_PrefixMismatchError` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:176 | TEST0504: Prefix mismatch error |
| TEST505 | tagged-urn/tagged-urn-objc | objc | `test0505_BuilderWithPrefix` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:294 | TEST0505: Build URN with custom prefix using the builder |
| TEST506 | tagged-urn/tagged-urn-objc | objc | `test0506_UnquotedValuesLowercased` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:582 | TEST0506: Unquoted values lowercased |
| TEST507 | tagged-urn/tagged-urn-objc | objc | `test0507_QuotedValuesPreserveCase` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:605 | TEST0507: Quoted values preserve case |
| TEST508 | tagged-urn/tagged-urn-objc | objc | `test0508_QuotedValueSpecialChars` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:634 | TEST0508: Quoted value special chars |
| TEST509 | tagged-urn/tagged-urn-objc | objc | `test0509_QuotedValueEscapeSequences` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:658 | TEST0509: Quoted value escape sequences |
| TEST510 | tagged-urn/tagged-urn-objc | objc | `test0510_MixedQuotedUnquoted` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:675 | TEST0510: Mixed quoted unquoted |
| TEST511 | tagged-urn/tagged-urn-objc | objc | `test0511_UnterminatedQuoteError` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:685 | TEST0511: Unterminated quote error |
| TEST512 | tagged-urn/tagged-urn-objc | objc | `test0512_InvalidEscapeSequenceError` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:694 | TEST0512: Invalid escape sequence error |
| TEST513 | tagged-urn/tagged-urn-objc | objc | `test0513_SerializationSmartQuoting` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:703 | TEST0513: Serialization smart quoting |
| TEST514 | tagged-urn/tagged-urn-objc | objc | `test0514_RoundTripSimple` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:735 | TEST0514: Round trip simple |
| TEST515 | tagged-urn/tagged-urn-objc | objc | `test0515_RoundTripQuoted` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:747 | TEST0515: Round trip quoted |
| TEST517 | tagged-urn/tagged-urn-objc | objc | `test0517_PrefixRequired` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:73 | TEST0517: Prefix required |
| TEST518 | tagged-urn/tagged-urn-objc | objc | `test0518_TrailingSemicolonEquivalence` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:97 | TEST0518: Trailing semicolon equivalence |
| TEST519 | tagged-urn/tagged-urn-objc | objc | `test0519_CanonicalStringFormat` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:61 | TEST0519: Canonical string format |
| TEST520 | tagged-urn/tagged-urn-objc | objc | `test0520_TagMatching` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:146 | TEST0520: Tag matching |
| TEST522 | tagged-urn/tagged-urn-objc | objc | `test0522_MissingTagHandling` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:190 | TEST0522: Missing tag handling |
| TEST523 | tagged-urn/tagged-urn-objc | objc | `test0523_Specificity` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:211 | TEST0523: Specificity |
| TEST524 | tagged-urn/tagged-urn-objc | objc | `test0524_Builder` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:277 | TEST0524: Builder |
| TEST525 | tagged-urn/tagged-urn-objc | objc | `test0525_BuilderPreservesCase` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:778 | TEST0525: Builder preserves value case |
| TEST526 | tagged-urn/tagged-urn-objc | objc | `test0526_DirectionalAccepts` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:234 | TEST0526: Directional accepts |
| TEST528 | tagged-urn/tagged-urn-objc | objc | `test0528_MergeAndSubset` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:354 | TEST0528: Merge two URNs and extract a subset of tags |
| TEST529 | tagged-urn/tagged-urn-objc | objc | `test0529_MergePrefixMismatch` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:372 | TEST0529: Merge prefix mismatch |
| TEST530 | tagged-urn/tagged-urn-objc | objc | `test0530_WildcardTag` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:333 | TEST0530: Wildcard tag |
| TEST531 | tagged-urn/tagged-urn-objc | objc | `test0531_EmptyTaggedUrn` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:459 | TEST0531: Empty tagged urn |
| TEST532 | tagged-urn/tagged-urn-objc | objc | `test0532_EmptyWithCustomPrefix` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:491 | TEST0532: Empty with custom prefix |
| TEST533 | tagged-urn/tagged-urn-objc | objc | `test0533_ExtendedCharacterSupport` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:511 | TEST0533: Extended character support |
| TEST534 | tagged-urn/tagged-urn-objc | objc | `test0534_WildcardRestrictions` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:522 | TEST0534: Wildcard restrictions |
| TEST535 | tagged-urn/tagged-urn-objc | objc | `test0535_DuplicateKeyRejection` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:541 | TEST0535: Duplicate key rejection |
| TEST536 | tagged-urn/tagged-urn-objc | objc | `test0536_NumericKeyRestriction` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:551 | TEST0536: Numeric key restriction |
| TEST538 | tagged-urn/tagged-urn-objc | objc | `test0538_HasTagCaseSensitive` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:760 | TEST0538: Has tag case sensitive |
| TEST541 | tagged-urn/tagged-urn-objc | objc | `test0541_builderRejectsEmptyValue` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:269 | TEST0541: Builder rejects empty tag values (matches Rust's Result error) |
| TEST542 | tagged-urn/tagged-urn-objc | objc | `test0542_SemanticEquivalence` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:793 | TEST0542: Semantic equivalence |
| TEST543 | tagged-urn/tagged-urn-objc | objc | `test0543_MatchingSemantics_Test1_ExactMatch` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:835 | These 9 tests verify the exact matching semantics from RULES.md Sections 12-17 All implementations (Rust, Go, JS, ObjC) must pass these identically |
| TEST544 | tagged-urn/tagged-urn-objc | objc | `test0544_MatchingSemantics_Test2_InstanceMissingTag` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:853 | TEST0544: Matching semantics  test2  instance missing tag |
| TEST545 | tagged-urn/tagged-urn-objc | objc | `test0545_MatchingSemantics_Test3_UrnHasExtraTag` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:880 | TEST0545: Matching semantics  test3  urn has extra tag |
| TEST546 | tagged-urn/tagged-urn-objc | objc | `test0546_MatchingSemantics_Test4_RequestHasWildcard` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:898 | TEST0546: Matching semantics  test4  request has wildcard |
| TEST547 | tagged-urn/tagged-urn-objc | objc | `test0547_MatchingSemantics_Test5_UrnHasWildcard` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:916 | TEST0547: Matching semantics  test5  urn has wildcard |
| TEST548 | tagged-urn/tagged-urn-objc | objc | `test0548_MatchingSemantics_Test6_ValueMismatch` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:935 | TEST0548: Matching semantics  test6  value mismatch |
| TEST549 | tagged-urn/tagged-urn-objc | objc | `test0549_MatchingSemantics_Test7_PatternHasExtraTag` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:953 | TEST0549: Matching semantics  test7  pattern has extra tag |
| TEST550 | tagged-urn/tagged-urn-objc | objc | `test0550_MatchingSemantics_Test8_EmptyPatternMatchesAnything` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:973 | TEST0550: Matching semantics  test8  empty pattern matches anything |
| TEST551 | tagged-urn/tagged-urn-objc | objc | `test0551_MatchingSemantics_Test9_CrossDimensionConstraints` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1000 | TEST0551: Matching semantics  test9  cross dimension constraints |
| TEST552 | tagged-urn/tagged-urn-objc | objc | `test0552_MatchingDifferentPrefixesError` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:808 | TEST0552: Matching different prefixes error |
| TEST553 | tagged-urn/tagged-urn-objc | objc | `test0553_ValuelessTagParsingSingle` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1033 | VALUE-LESS TAG TESTS Value-less tags are equivalent to wildcard tags (key=*) |
| TEST554 | tagged-urn/tagged-urn-objc | objc | `test0554_ValuelessTagParsingMultiple` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1045 | TEST0554: Valueless tag parsing multiple |
| TEST555 | tagged-urn/tagged-urn-objc | objc | `test0555_ValuelessTagMixedWithValued` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1059 | TEST0555: Valueless tag mixed with valued |
| TEST556 | tagged-urn/tagged-urn-objc | objc | `test0556_ValuelessTagAtEnd` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1074 | TEST0556: Valueless tag at end |
| TEST557 | tagged-urn/tagged-urn-objc | objc | `test0557_ValuelessTagEquivalenceToWildcard` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1086 | TEST0557: Valueless tag equivalence to wildcard |
| TEST558 | tagged-urn/tagged-urn-objc | objc | `test0558_ValuelessTagMatching` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1100 | TEST0558: Valueless tag matching |
| TEST559 | tagged-urn/tagged-urn-objc | objc | `test0559_ValuelessTagInPattern` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1135 | TEST0559: Valueless tag in pattern |
| TEST560 | tagged-urn/tagged-urn-objc | objc | `test0560_ValuelessTagSpecificity` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1168 | TEST0560: Valueless tag specificity |
| TEST561 | tagged-urn/tagged-urn-objc | objc | `test0561_ValuelessTagRoundtrip` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1181 | TEST0561: Valueless tag roundtrip |
| TEST562 | tagged-urn/tagged-urn-objc | objc | `test0562_ValuelessTagCaseNormalization` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1195 | TEST0562: Valueless tag case normalization |
| TEST563 | tagged-urn/tagged-urn-objc | objc | `test0563_EmptyValueStillError` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1208 | TEST0563: Empty value still error |
| TEST564 | tagged-urn/tagged-urn-objc | objc | `test0564_ValuelessTagDirectionalAccepts` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1222 | TEST0564: Valueless tag directional accepts |
| TEST565 | tagged-urn/tagged-urn-objc | objc | `test0565_ValuelessNumericKeyStillRejected` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1253 | TEST0565: Valueless numeric key still rejected |
| TEST578 | tagged-urn/tagged-urn-objc | objc | `test578_equivalentIdenticalTags` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1269 | TEST578: Equivalent URNs with identical tag sets |
| TEST579 | tagged-urn/tagged-urn-objc | objc | `test579_notEquivalentWhenOneMoreSpecific` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1283 | TEST579: Non-equivalent URNs where one is more specific |
| TEST580 | tagged-urn/tagged-urn-objc | objc | `test580_comparableSpecializationChain` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1297 | TEST580: Comparable URNs on the same specialization chain |
| TEST581 | tagged-urn/tagged-urn-objc | objc | `test581_incomparableDifferentBranches` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1314 | TEST581: Incomparable URNs in different branches of the lattice |
| TEST582 | tagged-urn/tagged-urn-objc | objc | `test582_equivalentImpliesComparable` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1331 | TEST582: Equivalent implies comparable but not vice versa |
| TEST583 | tagged-urn/tagged-urn-objc | objc | `test583_prefixMismatchErrors` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1357 | TEST583: Prefix mismatch returns error for both relations |
| TEST584 | tagged-urn/tagged-urn-objc | objc | `test584_emptyTagsComparableToAll` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1374 | TEST584: Empty tag set is comparable to everything with same prefix |
| TEST586 | tagged-urn/tagged-urn-objc | objc | `test586_specialValues` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1395 | TEST586: Special values (*, !, ?) with isEquivalent and isComparable |
| TEST587 | tagged-urn/tagged-urn-objc | objc | `test0587_BuilderFluentAPI` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:32 | TEST0587: Builder fluent a p i |
| TEST588 | tagged-urn/tagged-urn-objc | objc | `test0588_BuilderCustomTags` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:68 | TEST0588: Builder custom tags |
| TEST589 | tagged-urn/tagged-urn-objc | objc | `test0589_BuilderTagOverrides` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:85 | TEST0589: Builder tag overrides |
| TEST590 | tagged-urn/tagged-urn-objc | objc | `test0590_BuilderEmptyBuild` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:100 | TEST0590: Builder empty build |
| TEST591 | tagged-urn/tagged-urn-objc | objc | `test0591_BuilderSingleTag` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:121 | TEST0591: Builder single tag |
| TEST592 | tagged-urn/tagged-urn-objc | objc | `test0592_BuilderComplex` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:138 | TEST0592: Builder complex |
| TEST593 | tagged-urn/tagged-urn-objc | objc | `test0593_BuilderWildcards` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:172 | TEST0593: Builder wildcards |
| TEST594 | tagged-urn/tagged-urn-objc | objc | `test0594_BuilderCustomPrefix` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:204 | TEST0594: Builder custom prefix |
| TEST595 | tagged-urn/tagged-urn-objc | objc | `test0595_BuilderMatchingWithBuiltUrn` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:217 | TEST0595: Builder matching with built urn |
| TEST599 | tagged-urn/tagged-urn-objc | objc | `test599_everyRowOfTheModelsTable` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1450 | TEST599: every row of the proved model's table. The rules are proved in ../formal (Lean); this is what ties them to this mirror: every row of ../formal/conformance.json (written by the model, `lake exe conformance`) is parsed by this parser and must get the model's verdict — for the guarantee (conformsTo), the possibility (meets), and the complete reading of the instance (satisfies, maySatisfy) — and every set of URNs in it must get the model's bound (leastUpperBound). The same table runs in every mirror. |
| TEST600 | tagged-urn/tagged-urn-objc | swift | `test0600_EveryModelFunctionCarriesAProvedClaim` | Tests/TaggedUrnFormalTests/FormalAssuranceTests.swift:10 | TEST0600: every function of the proved model this mirror calls carries a proved claim. The model's package carries what is proved of each function it exports (its assurance document, generated from ../formal): each one decides, equals or keeps what its claim says, and none rests on an assumption about the host — the model needs none. |
| TEST6752 | tagged-urn/tagged-urn-objc | objc | `test6752_QualifierValueAlias` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1580 | TEST6752: An unquoted value that begins with ? or ! is that qualifier (x=?v is x?=v, x=!v is x!=v); a quoted one is literal |
| TEST6753 | tagged-urn/tagged-urn-objc | objc | `test6753_PrefixAndKeyAreIdentifiers` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1603 | TEST6753: The prefix and every key are identifiers (an ASCII letter, then ASCII letters, digits and -), lowered, in parsing and in every constructor |
| TEST6754 | tagged-urn/tagged-urn-objc | objc | `test6754_EveryValueReadsBack` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1649 | TEST6754: Every value a URN holds prints so that it reads back as itself |
| TEST6755 | tagged-urn/tagged-urn-objc | objc | `test6755_UnquotedValueTakesAnyNonSeparator` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1666 | TEST6755: An unquoted value takes any character but ; = \| " \ and whitespace |
| TEST6756 | tagged-urn/tagged-urn-objc | objc | `test6756_QuotedValueIsLiteral` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1708 | TEST6756: A quoted value is the literal value: a quoted *, ? or ! is never a sigil, and a quoted ?=v is never a qualifier |
| TEST7210 | tagged-urn/tagged-urn-objc | objc | `test7210_admitsAbsenceByForm` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1547 | TEST7210: A written tag lets its key be absent exactly when it is !k, ?k or k?=v; a key the URN does not mention says nothing of it, so it allows absence too |
| TEST7223 | tagged-urn/tagged-urn-objc | objc | `test7223_urnReadBackFromItsHandle` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1533 | TEST7223: A URN read back from its model handle is the URN: its prefix and every tag, each form and a quoted value included |
| TEST7224 | tagged-urn/tagged-urn-objc | objc | `test7224_SetFormsParseAndPrint` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1766 | TEST7224: Each set form parses to the set it writes and prints canonically — values once, in increasing order, `!` last — reading back as itself; the qualifier aliases write the same sets |
| TEST7225 | tagged-urn/tagged-urn-objc | objc | `test7225_SetFormsRefused` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1794 | TEST7225: A set of values refuses a value given twice, an empty member, a bare sigil or qualifier among its values, and `!` under a qualifier; a literal `\|` is quoted |
| TEST7226 | tagged-urn/tagged-urn-objc | objc | `test7226_BoundIsExactPerKey` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1810 | TEST7226: The bound of several URNs is exact per key: png and jpeg are bound by ext=jpeg\|png, a value and its absence by ext=v\|!, and a value and any value by ext |
| TEST7227 | tagged-urn/tagged-urn-objc | objc | `test7227_SetScores` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1824 | TEST7227: A set scores by what it allows — two or more values 3, absence and some values 1 — and narrowing never lowers a score, though two on one chain can tie |
| TEST7241 | tagged-urn/tagged-urn-objc | objc | `test7241_UrnsAreOrderedByTheirParts` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1737 | TEST7241: URNs are ordered by their parts, never their text: the prefix, then each tag in key order by key, then by its constraint's form (unconstrained, optionalNot, present, presentNot, exact, absent), then by its value |
| TEST7427 | tagged-urn/tagged-urn-objc | objc | `test7427_UnquotedValueLoweredByUnicode` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:1685 | TEST7427: An unquoted value is lowered by Unicode case mapping, every letter with a lowercase form, and a value lowering would change prints quoted |
| TEST8760 | tagged-urn/tagged-urn-objc | objc | `test8760_BuilderBasicConstruction` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:17 | TEST8760: Builder basic construction |
| TEST8761 | tagged-urn/tagged-urn-objc | objc | `test8761_BuilderJSONOutput` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:51 | TEST8761: Builder j s o n output |
| TEST8762 | tagged-urn/tagged-urn-objc | objc | `test8762_BuilderBuildAllowEmpty` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:111 | TEST8762: Builder build allow empty |
| TEST8763 | tagged-urn/tagged-urn-objc | objc | `test8763_BuilderStaticFactory` | Tests/TaggedUrnTests/CSTaggedUrnBuilderTests.m:194 | TEST8763: Builder static factory |
| TEST8764 | tagged-urn/tagged-urn-objc | objc | `test8764_InvalidTaggedUrn` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:126 | TEST8764: Invalid tagged urn |
| TEST8766 | tagged-urn/tagged-urn-objc | objc | `test8766_InvalidCharacters` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:136 | TEST8766: Invalid characters |
| TEST8767 | tagged-urn/tagged-urn-objc | objc | `test8767_ConvenienceMethods` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:264 | TEST8767: Convenience methods |
| TEST8769 | tagged-urn/tagged-urn-objc | objc | `test8769_WithTag` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:307 | TEST8769: With tag |
| TEST8770 | tagged-urn/tagged-urn-objc | objc | `test8770_WithoutTag` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:321 | TEST8770: Without tag |
| TEST8773 | tagged-urn/tagged-urn-objc | objc | `test8773_Equality` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:385 | TEST8773: Equality |
| TEST8774 | tagged-urn/tagged-urn-objc | objc | `test8774_EqualityDifferentPrefix` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:397 | TEST8774: Equality different prefix |
| TEST8775 | tagged-urn/tagged-urn-objc | objc | `test8775_Coding` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:406 | TEST8775: Coding |
| TEST8776 | tagged-urn/tagged-urn-objc | objc | `test8776_CodingWithCustomPrefix` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:426 | TEST8776: Coding with custom prefix |
| TEST8777 | tagged-urn/tagged-urn-objc | objc | `test8777_Copying` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:447 | TEST8777: Copying a tagged URN gives the same value; it never changes once made, so the copy is the URN itself |
| TEST8778 | tagged-urn/tagged-urn-objc | objc | `test8778_EmptyWithPrefixMethod` | Tests/TaggedUrnTests/CSTaggedUrnTests.m:501 | TEST8778: Empty with prefix method |

