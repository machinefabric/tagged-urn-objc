//
//  CSTaggedUrnTests.m
//  Tests for CSTaggedUrn tag-based system
//
//  NOTE: The `action` tag has been replaced with `op` in the new format.
//

#import <XCTest/XCTest.h>
@import TaggedUrn;

@interface CSTaggedUrnTests : XCTestCase
@end

@implementation CSTaggedUrnTests

// TEST0501: Tagged urn creation
- (void)test0501_TaggedUrnCreation {
    NSError *error;
    CSTaggedUrn *taggedUrn = [CSTaggedUrn fromString:@"cap:transform;format=json;data-processing" error:&error];

    XCTAssertNotNil(taggedUrn);
    XCTAssertNil(error);

    XCTAssertEqualObjects(taggedUrn.prefix, @"cap");
    // data-processing is a valueless tag, stored as present (must-have-any)
    XCTAssertEqualObjects([taggedUrn getTag:@"data-processing"], [CSTagConstraint present]);
    XCTAssertTrue([taggedUrn hasMarkerTag:@"transform"]);
    XCTAssertEqualObjects([taggedUrn getTag:@"format"], [CSTagConstraint exact:@"json"]);
}

// TEST0502: Custom prefix
- (void)test0502_CustomPrefix {
    NSError *error;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"myapp:generate;ext=pdf" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);

    XCTAssertEqualObjects(urn.prefix, @"myapp");
    XCTAssertTrue([urn hasMarkerTag:@"generate"]);
    XCTAssertEqualObjects([urn toString], @"myapp:ext=pdf;generate");
}

// TEST0503: Prefix case insensitive
- (void)test0503_PrefixCaseInsensitive {
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"CAP:test" error:&error];
    XCTAssertNotNil(urn1);
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:test" error:&error];
    XCTAssertNotNil(urn2);
    CSTaggedUrn *urn3 = [CSTaggedUrn fromString:@"Cap:test" error:&error];
    XCTAssertNotNil(urn3);

    XCTAssertEqualObjects(urn1.prefix, @"cap");
    XCTAssertEqualObjects(urn2.prefix, @"cap");
    XCTAssertEqualObjects(urn3.prefix, @"cap");
    XCTAssertEqualObjects(urn1, urn2);
    XCTAssertEqualObjects(urn2, urn3);
}

// TEST0519: Canonical string format
- (void)test0519_CanonicalStringFormat {
    NSError *error;
    CSTaggedUrn *taggedUrn = [CSTaggedUrn fromString:@"cap:generate;target=thumbnail;ext=pdf" error:&error];

    XCTAssertNotNil(taggedUrn);
    XCTAssertNil(error);

    // Should be sorted alphabetically: ext, op, target
    XCTAssertEqualObjects([taggedUrn toString], @"cap:ext=pdf;generate;target=thumbnail");
}

// TEST0517: Prefix required
- (void)test0517_PrefixRequired {
    NSError *error;
    // Missing prefix should fail
    CSTaggedUrn *taggedUrn = [CSTaggedUrn fromString:@"generate;ext=pdf" error:&error];
    XCTAssertNil(taggedUrn);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorMissingPrefix);

    // Empty prefix should fail
    error = nil;
    taggedUrn = [CSTaggedUrn fromString:@":generate" error:&error];
    XCTAssertNil(taggedUrn);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorEmptyPrefix);

    // Valid prefix should work
    error = nil;
    taggedUrn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(taggedUrn);
    XCTAssertNil(error);
    XCTAssertTrue([taggedUrn hasMarkerTag:@"generate"]);
}

// TEST0518: Trailing semicolon equivalence
- (void)test0518_TrailingSemicolonEquivalence {
    NSError *error;
    // Both with and without trailing semicolon should be equivalent
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(urn1);

    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:generate;ext=pdf;" error:&error];
    XCTAssertNotNil(urn2);

    // They should be equal
    XCTAssertEqualObjects(urn1, urn2);

    // They should have same hash
    XCTAssertEqual([urn1 hash], [urn2 hash]);

    // They should have same string representation (canonical form)
    XCTAssertEqualObjects([urn1 toString], [urn2 toString]);

    // They should match each other
    BOOL matches1 = [urn1 conformsTo:urn2 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches1);

    BOOL matches2 = [urn2 conformsTo:urn1 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches2);
}

// TEST8764: Invalid tagged urn
- (void)test8764_InvalidTaggedUrn {
    NSError *error;
    CSTaggedUrn *taggedUrn = [CSTaggedUrn fromString:@"" error:&error];

    XCTAssertNil(taggedUrn);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidFormat);
}

// TEST8765: Valueless tag parsing
- (void)test8765_ValuelessTagParsing {
    // Value-less tag is now valid and treated as wildcard
    NSError *error;
    CSTaggedUrn *taggedUrn = [CSTaggedUrn fromString:@"cap:optimize" error:&error];

    XCTAssertNotNil(taggedUrn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([taggedUrn getTag:@"optimize"], [CSTagConstraint present]);
    XCTAssertEqualObjects([taggedUrn toString], @"cap:optimize");
}

// TEST8766: Invalid characters
- (void)test8766_InvalidCharacters {
    NSError *error;
    CSTaggedUrn *taggedUrn = [CSTaggedUrn fromString:@"cap:type@invalid=value" error:&error];

    XCTAssertNil(taggedUrn);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
}

// TEST0520: Tag matching
- (void)test0520_TagMatching {
    NSError *error;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf;target=thumbnail;" error:&error];

    // Exact match
    CSTaggedUrn *request1 = [CSTaggedUrn fromString:@"cap:generate;ext=pdf;target=thumbnail;" error:&error];
    BOOL matches = [urn conformsTo:request1 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches);

    // Subset match
    CSTaggedUrn *request2 = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    matches = [urn conformsTo:request2 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches);

    // Wildcard request should match specific urn
    CSTaggedUrn *request3 = [CSTaggedUrn fromString:@"cap:ext=*" error:&error];
    matches = [urn conformsTo:request3 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches);

    // No match - conflicting value
    CSTaggedUrn *request4 = [CSTaggedUrn fromString:@"cap:extract" error:&error];
    matches = [urn conformsTo:request4 error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches);
}

// TEST0504: Prefix mismatch error
- (void)test0504_PrefixMismatchError {
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:test" error:&error];
    XCTAssertNotNil(urn1);
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"myapp:test" error:&error];
    XCTAssertNotNil(urn2);

    error = nil;
    [urn1 conformsTo:urn2 error:&error];
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorPrefixMismatch);
}

// TEST0522: Missing tag handling
- (void)test0522_MissingTagHandling {
    // NEW SEMANTICS: Missing tag in instance means the tag doesn't exist.
    // Pattern constraints must be satisfied by instance.
    NSError *error;
    CSTaggedUrn *instance = [CSTaggedUrn fromString:@"cap:generate" error:&error];

    // Pattern with tag that instance doesn't have: NO MATCH
    CSTaggedUrn *pattern1 = [CSTaggedUrn fromString:@"cap:ext=pdf" error:&error];
    BOOL matches = [instance conformsTo:pattern1 error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches); // Instance missing ext, pattern wants ext=pdf

    // Pattern missing tag = no constraint: MATCH
    CSTaggedUrn *instance2 = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    CSTaggedUrn *pattern2 = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    matches = [instance2 conformsTo:pattern2 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches); // Instance has ext=pdf, pattern doesn't constrain ext
}

// TEST0523: Specificity
- (void)test0523_Specificity {
    // Six-form ladder:
    //   ?x        : 0  (no constraint)
    //   x?=v      : 1  (absent OR not v)
    //   x (=x=*)  : 2  (must-have-any)
    //   x!=v      : 3  (present and not v)
    //   x=v       : 4  (must-have-this-value)
    //   !x        : 5  (must-not-have)
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:op" error:&error];          // marker -> 2
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:ext=pdf" error:&error];     // exact -> 4
    CSTaggedUrn *urn3 = [CSTaggedUrn fromString:@"cap:op;ext=pdf" error:&error];  // 2 + 4 = 6

    XCTAssertEqual([urn1 specificity], 2);
    XCTAssertEqual([urn2 specificity], 4);
    XCTAssertEqual([urn3 specificity], 6);

    BOOL moreSpecific = [urn2 isMoreSpecificThan:urn1 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(moreSpecific); // exact(4) > marker(2)
}

// TEST0526: Directional accepts
- (void)test0526_DirectionalAccepts {
    NSError *error;
    // General pattern accepts specific instance
    CSTaggedUrn *general = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    XCTAssertNotNil(general);
    CSTaggedUrn *specific = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(specific);

    BOOL result = [general accepts:specific error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(result); // General pattern accepts specific instance

    // Specific does NOT accept general (missing ext in general)
    result = [specific accepts:general error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(result); // Specific pattern requires ext=pdf, general doesn't have it

    // Different values never accept each other
    CSTaggedUrn *urn3 = [CSTaggedUrn fromString:@"cap:extract;ext=pdf" error:&error];
    XCTAssertNotNil(urn3);
    result = [specific accepts:urn3 error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(result); // op mismatch

    result = [urn3 accepts:specific error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(result); // op mismatch
}

// TEST8767: Convenience methods
- (void)test8767_ConvenienceMethods {
    NSError *error;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf;output=binary;target=thumbnail" error:&error];

    XCTAssertTrue([urn hasMarkerTag:@"generate"]);
    XCTAssertEqualObjects([urn getTag:@"target"], [CSTagConstraint exact:@"thumbnail"]);
    XCTAssertEqualObjects([urn getTag:@"ext"], [CSTagConstraint exact:@"pdf"]);
    XCTAssertEqualObjects([urn getTag:@"output"], [CSTagConstraint exact:@"binary"]);

    XCTAssertEqualObjects([urn getTag:@"output"], [CSTagConstraint exact:@"binary"]);
}

// TEST0524: Builder
- (void)test0524_Builder {
    NSError *error;
    CSTaggedUrnBuilder *builder = [CSTaggedUrnBuilder builderWithPrefix:@"cap"];
    [builder marker:@"generate"];
    [builder tag:@"target" value:@"thumbnail"];
    [builder tag:@"ext" value:@"pdf"];
    [builder tag:@"output" value:@"binary"];
    CSTaggedUrn *urn = [builder build:&error];

    XCTAssertNotNil(urn);
    XCTAssertNil(error);

    XCTAssertTrue([urn hasMarkerTag:@"generate"]);
    XCTAssertEqualObjects([urn getTag:@"output"], [CSTagConstraint exact:@"binary"]);
}

// TEST8768: Builder with custom prefix
- (void)test8768_BuilderWithCustomPrefix {
    NSError *error;
    CSTaggedUrnBuilder *builder = [CSTaggedUrnBuilder builderWithPrefix:@"custom"];
    [builder tag:@"key" value:@"value"];
    CSTaggedUrn *urn = [builder build:&error];

    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects(urn.prefix, @"custom");
    XCTAssertEqualObjects([urn toString], @"custom:key=value");
}

// TEST8769: With tag
- (void)test8769_WithTag {
    NSError *error;
    CSTaggedUrn *original = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    CSTaggedUrn *modified = [original withTag:@"ext" constraint:[CSTagConstraint exact:@"pdf"] error:&error];
    XCTAssertNotNil(modified, @"%@", error);

    // Alphabetical order: ext, op
    XCTAssertEqualObjects([modified toString], @"cap:ext=pdf;generate");

    // Original should be unchanged
    XCTAssertEqualObjects([original toString], @"cap:generate");
}

// TEST8770: Without tag
- (void)test8770_WithoutTag {
    NSError *error;
    CSTaggedUrn *original = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    CSTaggedUrn *modified = [original withoutTag:@"ext"];

    XCTAssertEqualObjects([modified toString], @"cap:generate");

    // Original should be unchanged - alphabetical order: ext, op
    XCTAssertEqualObjects([original toString], @"cap:ext=pdf;generate");
}

// TEST0530: Wildcard tag
- (void)test0530_WildcardTag {
    NSError *error;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:ext=pdf" error:&error];
    CSTaggedUrn *wildcarded = [urn withWildcardTag:@"ext"];

    // Wildcard serializes as value-less tag
    XCTAssertEqualObjects([wildcarded toString], @"cap:ext");

    // Test that wildcarded urn can match more requests
    CSTaggedUrn *request = [CSTaggedUrn fromString:@"cap:ext=jpg" error:&error];
    BOOL matches = [urn conformsTo:request error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches);

    CSTaggedUrn *wildcardRequest = [CSTaggedUrn fromString:@"cap:ext" error:&error];
    matches = [wildcarded conformsTo:wildcardRequest error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches);
}

// TEST8771: Subset
- (void)test8771_Subset {
    NSError *error;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf;output=binary;target=thumbnail" error:&error];
    CSTaggedUrn *subset = [urn subset:@[@"type", @"ext"]];

    XCTAssertEqualObjects([subset toString], @"cap:ext=pdf");
}

// TEST8772: Merge
- (void)test8772_Merge {
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:ext=pdf;output=binary" error:&error];
    CSTaggedUrn *merged = [urn1 merge:urn2 error:&error];

    XCTAssertNotNil(merged);
    XCTAssertNil(error);

    // Alphabetical order: ext, op, output
    XCTAssertEqualObjects([merged toString], @"cap:ext=pdf;generate;output=binary");
}

// TEST0529: Merge prefix mismatch
- (void)test0529_MergePrefixMismatch {
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"myapp:ext=pdf" error:&error];

    error = nil;
    CSTaggedUrn *merged = [urn1 merge:urn2 error:&error];
    XCTAssertNil(merged);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorPrefixMismatch);
}

// TEST8773: Equality
- (void)test8773_Equality {
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:generate" error:&error]; // different order
    CSTaggedUrn *urn3 = [CSTaggedUrn fromString:@"cap:generate;image" error:&error];

    XCTAssertEqualObjects(urn1, urn2); // order doesn't matter
    XCTAssertNotEqualObjects(urn1, urn3);
    XCTAssertEqual([urn1 hash], [urn2 hash]);
}

// TEST8774: Equality different prefix
- (void)test8774_EqualityDifferentPrefix {
    NSError *error;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"myapp:generate" error:&error];

    XCTAssertNotEqualObjects(urn1, urn2);
}

// TEST8775: Coding
- (void)test8775_Coding {
    NSError *error;
    CSTaggedUrn *original = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    XCTAssertNotNil(original);
    XCTAssertNil(error);

    // Test NSCoding
    NSError *archiveError = nil;
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:original requiringSecureCoding:YES error:&archiveError];
    XCTAssertNil(archiveError, @"Archive should succeed");
    XCTAssertNotNil(data);

    NSError *unarchiveError = nil;
    CSTaggedUrn *decoded = [NSKeyedUnarchiver unarchivedObjectOfClass:[CSTaggedUrn class] fromData:data error:&unarchiveError];
    XCTAssertNil(unarchiveError, @"Unarchive should succeed");
    XCTAssertNotNil(decoded);
    XCTAssertEqualObjects(original, decoded);
}

// TEST8776: Coding with custom prefix
- (void)test8776_CodingWithCustomPrefix {
    NSError *error;
    CSTaggedUrn *original = [CSTaggedUrn fromString:@"myapp:key=value" error:&error];
    XCTAssertNotNil(original);
    XCTAssertNil(error);

    NSError *archiveError = nil;
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:original requiringSecureCoding:YES error:&archiveError];
    XCTAssertNil(archiveError);
    XCTAssertNotNil(data);

    NSError *unarchiveError = nil;
    CSTaggedUrn *decoded = [NSKeyedUnarchiver unarchivedObjectOfClass:[CSTaggedUrn class] fromData:data error:&unarchiveError];
    XCTAssertNil(unarchiveError);
    XCTAssertNotNil(decoded);
    XCTAssertEqualObjects(original, decoded);
    XCTAssertEqualObjects(decoded.prefix, @"myapp");
}

// TEST8777: Copying a tagged URN gives the same value; it never changes once made, so the copy is
// the URN itself
- (void)test8777_Copying {
    NSError *error;
    CSTaggedUrn *original = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    CSTaggedUrn *copy = [original copy];

    XCTAssertEqualObjects(original, copy);
    XCTAssertEqual(original, copy);
}

#pragma mark - New Rule Tests

// TEST0531: Empty tagged urn
- (void)test0531_EmptyTaggedUrn {
    // Empty tagged URN is valid
    NSError *error = nil;
    CSTaggedUrn *empty = [CSTaggedUrn fromString:@"cap:" error:&error];
    XCTAssertNotNil(empty);
    XCTAssertNil(error);
    XCTAssertEqual(empty.tags.count, 0);
    XCTAssertEqualObjects([empty toString], @"cap:");

    // NEW SEMANTICS:
    // Empty PATTERN matches any INSTANCE (pattern has no constraints)
    // Empty INSTANCE only matches patterns that have no required tags
    error = nil;
    CSTaggedUrn *specific = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];

    // Empty instance vs specific pattern: NO MATCH
    BOOL matches = [empty conformsTo:specific error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches); // Empty instance doesn't match pattern with requirements

    // Specific instance vs empty pattern: MATCH
    matches = [specific conformsTo:empty error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches); // Instance matches empty pattern

    // Empty instance vs empty pattern: MATCH
    matches = [empty conformsTo:empty error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches);
}

// TEST0532: Empty with custom prefix
- (void)test0532_EmptyWithCustomPrefix {
    NSError *error = nil;
    CSTaggedUrn *empty = [CSTaggedUrn fromString:@"myapp:" error:&error];
    XCTAssertNotNil(empty);
    XCTAssertNil(error);
    XCTAssertEqualObjects(empty.prefix, @"myapp");
    XCTAssertEqualObjects([empty toString], @"myapp:");
}

// TEST8778: Empty with prefix method
- (void)test8778_EmptyWithPrefixMethod {
    NSError *error = nil;
    CSTaggedUrn *empty = [CSTaggedUrn emptyWithPrefix:@"custom" error:&error];
    XCTAssertNotNil(empty, @"%@", error);
    XCTAssertEqualObjects(empty.prefix, @"custom");
    XCTAssertEqual(empty.tags.count, 0);
    XCTAssertEqualObjects([empty toString], @"custom:");
}

// TEST0533: Extended character support
- (void)test0533_ExtendedCharacterSupport {
    NSError *error = nil;
    // Test forward slashes and colons in tag components
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:url=https://example_org/api;path=/some/file" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"url"], [CSTagConstraint exact:@"https://example_org/api"]);
    XCTAssertEqualObjects([urn getTag:@"path"], [CSTagConstraint exact:@"/some/file"]);
}

// TEST0534: Wildcard restrictions
- (void)test0534_WildcardRestrictions {
    NSError *error = nil;
    // Wildcard should be rejected in keys
    CSTaggedUrn *invalidKey = [CSTaggedUrn fromString:@"cap:*=value" error:&error];
    XCTAssertNil(invalidKey);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);

    // Reset error for next test
    error = nil;

    // Wildcard should be accepted in values
    CSTaggedUrn *validValue = [CSTaggedUrn fromString:@"cap:key=*" error:&error];
    XCTAssertNotNil(validValue);
    XCTAssertNil(error);
    XCTAssertEqualObjects([validValue getTag:@"key"], [CSTagConstraint present]);
}

// TEST0535: Duplicate key rejection
- (void)test0535_DuplicateKeyRejection {
    NSError *error = nil;
    // Duplicate keys should be rejected
    CSTaggedUrn *duplicate = [CSTaggedUrn fromString:@"cap:key=value1;key=value2" error:&error];
    XCTAssertNil(duplicate);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorDuplicateKey);
}

// TEST0536: Numeric key restriction
- (void)test0536_NumericKeyRestriction {
    NSError *error = nil;

    // A key begins with a letter, so neither a numeric key nor one that starts
    // with a digit is an identifier
    CSTaggedUrn *numericKey = [CSTaggedUrn fromString:@"cap:123=value" error:&error];
    XCTAssertNil(numericKey);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);

    error = nil;
    CSTaggedUrn *digitFirst = [CSTaggedUrn fromString:@"cap:123key=value" error:&error];
    XCTAssertNil(digitFirst);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);

    // Digits after the first letter are allowed
    error = nil;
    CSTaggedUrn *mixedKey1 = [CSTaggedUrn fromString:@"cap:key123=value" error:&error];
    XCTAssertNotNil(mixedKey1);
    XCTAssertNil(error);

    error = nil;
    // Pure numeric values should be allowed
    CSTaggedUrn *numericValue = [CSTaggedUrn fromString:@"cap:key=123" error:&error];
    XCTAssertNotNil(numericValue);
    XCTAssertNil(error);
    XCTAssertEqualObjects([numericValue getTag:@"key"], [CSTagConstraint exact:@"123"]);
}

#pragma mark - Quoted Value Tests

// TEST0506: Unquoted values lowercased
- (void)test0506_UnquotedValuesLowercased {
    NSError *error = nil;
    // Unquoted values are normalized to lowercase
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:ext=pdf;generate;target=thumbnail;" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);

    // Keys are always lowercase
    XCTAssertTrue([urn hasMarkerTag:@"generate"]);
    XCTAssertEqualObjects([urn getTag:@"ext"], [CSTagConstraint exact:@"pdf"]);
    XCTAssertEqualObjects([urn getTag:@"target"], [CSTagConstraint exact:@"thumbnail"]);

    // Key lookup is case-insensitive (uppercase variants of an existing key resolve correctly).
    XCTAssertEqualObjects([urn getTag:@"EXT"], [CSTagConstraint exact:@"pdf"]);
    XCTAssertEqualObjects([urn getTag:@"Ext"], [CSTagConstraint exact:@"pdf"]);

    // The same URN written with different case parses to the same canonical form.
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:Ext=PDF;Generate;Target=Thumbnail;" error:&error];
    XCTAssertEqualObjects([urn toString], [urn2 toString]);
    XCTAssertEqualObjects(urn, urn2);
}

// TEST0507: Quoted values preserve case
- (void)test0507_QuotedValuesPreserveCase {
    NSError *error = nil;
    // Quoted values preserve their case
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=\"Value With Spaces\"" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"key"], [CSTagConstraint exact:@"Value With Spaces"]);

    // Key is still lowercase
    error = nil;
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:KEY=\"Value With Spaces\"" error:&error];
    XCTAssertNotNil(urn2);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn2 getTag:@"key"], [CSTagConstraint exact:@"Value With Spaces"]);

    // Unquoted vs quoted case difference
    error = nil;
    CSTaggedUrn *unquoted = [CSTaggedUrn fromString:@"cap:key=UPPERCASE" error:&error];
    XCTAssertNotNil(unquoted);
    error = nil;
    CSTaggedUrn *quoted = [CSTaggedUrn fromString:@"cap:key=\"UPPERCASE\"" error:&error];
    XCTAssertNotNil(quoted);

    XCTAssertEqualObjects([unquoted getTag:@"key"], [CSTagConstraint exact:@"uppercase"]); // lowercase
    XCTAssertEqualObjects([quoted getTag:@"key"], [CSTagConstraint exact:@"UPPERCASE"]); // preserved
    XCTAssertNotEqualObjects(unquoted, quoted); // NOT equal
}

// TEST0508: Quoted value special chars
- (void)test0508_QuotedValueSpecialChars {
    NSError *error = nil;
    // Semicolons in quoted values
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=\"value;with;semicolons\"" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"key"], [CSTagConstraint exact:@"value;with;semicolons"]);

    // Equals in quoted values
    error = nil;
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:key=\"value=with=equals\"" error:&error];
    XCTAssertNotNil(urn2);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn2 getTag:@"key"], [CSTagConstraint exact:@"value=with=equals"]);

    // Spaces in quoted values
    error = nil;
    CSTaggedUrn *urn3 = [CSTaggedUrn fromString:@"cap:key=\"hello world\"" error:&error];
    XCTAssertNotNil(urn3);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn3 getTag:@"key"], [CSTagConstraint exact:@"hello world"]);
}

// TEST0509: Quoted value escape sequences
- (void)test0509_QuotedValueEscapeSequences {
    NSError *error = nil;
    // Escaped quotes
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=\"value\\\"quoted\\\"\"" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"key"], [CSTagConstraint exact:@"value\"quoted\""]);

    // Escaped backslashes
    error = nil;
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:key=\"path\\\\file\"" error:&error];
    XCTAssertNotNil(urn2);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn2 getTag:@"key"], [CSTagConstraint exact:@"path\\file"]);
}

// TEST0510: Mixed quoted unquoted
- (void)test0510_MixedQuotedUnquoted {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:a=\"Quoted\";b=simple" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"a"], [CSTagConstraint exact:@"Quoted"]);
    XCTAssertEqualObjects([urn getTag:@"b"], [CSTagConstraint exact:@"simple"]);
}

// TEST0511: Unterminated quote error
- (void)test0511_UnterminatedQuoteError {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=\"unterminated" error:&error];
    XCTAssertNil(urn);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorUnterminatedQuote);
}

// TEST0512: Invalid escape sequence error
- (void)test0512_InvalidEscapeSequenceError {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=\"bad\\n\"" error:&error];
    XCTAssertNil(urn);
    XCTAssertNotNil(error);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidEscapeSequence);
}

// TEST0513: Serialization smart quoting
- (void)test0513_SerializationSmartQuoting {
    NSError *error = nil;
    // Simple lowercase value - no quoting needed
    CSTaggedUrnBuilder *builder = [CSTaggedUrnBuilder builderWithPrefix:@"cap"];
    [builder tag:@"key" value:@"simple"];
    CSTaggedUrn *urn = [builder build:&error];
    XCTAssertNotNil(urn);
    XCTAssertEqualObjects([urn toString], @"cap:key=simple");

    // Value with spaces - needs quoting
    builder = [CSTaggedUrnBuilder builderWithPrefix:@"cap"];
    [builder tag:@"key" value:@"has spaces"];
    CSTaggedUrn *urn2 = [builder build:&error];
    XCTAssertNotNil(urn2);
    XCTAssertEqualObjects([urn2 toString], @"cap:key=\"has spaces\"");

    // Value with uppercase - needs quoting to preserve
    builder = [CSTaggedUrnBuilder builderWithPrefix:@"cap"];
    [builder tag:@"key" value:@"HasUpper"];
    CSTaggedUrn *urn3 = [builder build:&error];
    XCTAssertNotNil(urn3);
    XCTAssertEqualObjects([urn3 toString], @"cap:key=\"HasUpper\"");

    // Value with quotes - needs quoting and escaping
    builder = [CSTaggedUrnBuilder builderWithPrefix:@"cap"];
    [builder tag:@"key" value:@"has\"quote"];
    CSTaggedUrn *urn4 = [builder build:&error];
    XCTAssertNotNil(urn4);
    XCTAssertEqualObjects([urn4 toString], @"cap:key=\"has\\\"quote\"");
}

// TEST0514: Round trip simple
- (void)test0514_RoundTripSimple {
    NSError *error = nil;
    NSString *original = @"cap:generate;ext=pdf";
    CSTaggedUrn *urn = [CSTaggedUrn fromString:original error:&error];
    XCTAssertNotNil(urn);
    NSString *serialized = [urn toString];
    CSTaggedUrn *reparsed = [CSTaggedUrn fromString:serialized error:&error];
    XCTAssertNotNil(reparsed);
    XCTAssertEqualObjects(urn, reparsed);
}

// TEST0515: Round trip quoted
- (void)test0515_RoundTripQuoted {
    NSError *error = nil;
    NSString *original = @"cap:key=\"Value With Spaces\"";
    CSTaggedUrn *urn = [CSTaggedUrn fromString:original error:&error];
    XCTAssertNotNil(urn);
    NSString *serialized = [urn toString];
    CSTaggedUrn *reparsed = [CSTaggedUrn fromString:serialized error:&error];
    XCTAssertNotNil(reparsed);
    XCTAssertEqualObjects(urn, reparsed);
    XCTAssertEqualObjects([reparsed getTag:@"key"], [CSTagConstraint exact:@"Value With Spaces"]);
}

// TEST0538: Has tag case sensitive
- (void)test0538_HasTagCaseSensitive {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=\"Value\"" error:&error];
    XCTAssertNotNil(urn);

    // Exact case match works
    XCTAssertTrue([urn hasTag:@"key" withValue:@"Value"]);

    // Different case does not match
    XCTAssertFalse([urn hasTag:@"key" withValue:@"value"]);
    XCTAssertFalse([urn hasTag:@"key" withValue:@"VALUE"]);

    // Key lookup is case-insensitive
    XCTAssertTrue([urn hasTag:@"KEY" withValue:@"Value"]);
    XCTAssertTrue([urn hasTag:@"Key" withValue:@"Value"]);
}

// TEST8779: Builder preserves case
- (void)test8779_BuilderPreservesCase {
    NSError *error = nil;
    CSTaggedUrnBuilder *builder = [CSTaggedUrnBuilder builderWithPrefix:@"cap"];
    [builder tag:@"KEY" value:@"ValueWithCase"];
    CSTaggedUrn *urn = [builder build:&error];
    XCTAssertNotNil(urn);

    // Key is lowercase
    XCTAssertEqualObjects([urn getTag:@"key"], [CSTagConstraint exact:@"ValueWithCase"]);

    // Value case preserved, so needs quoting
    XCTAssertEqualObjects([urn toString], @"cap:key=\"ValueWithCase\"");
}

// TEST0542: Semantic equivalence
- (void)test0542_SemanticEquivalence {
    NSError *error = nil;
    // Unquoted and quoted simple lowercase values are equivalent
    CSTaggedUrn *unquoted = [CSTaggedUrn fromString:@"cap:key=simple" error:&error];
    XCTAssertNotNil(unquoted);
    CSTaggedUrn *quoted = [CSTaggedUrn fromString:@"cap:key=\"simple\"" error:&error];
    XCTAssertNotNil(quoted);
    XCTAssertEqualObjects(unquoted, quoted);

    // Both serialize the same way (unquoted)
    XCTAssertEqualObjects([unquoted toString], @"cap:key=simple");
    XCTAssertEqualObjects([quoted toString], @"cap:key=simple");
}

// TEST0552: Matching different prefixes error
- (void)test0552_MatchingDifferentPrefixesError {
    NSError *error = nil;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:test" error:&error];
    XCTAssertNotNil(urn1);
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"other:test" error:&error];
    XCTAssertNotNil(urn2);

    error = nil;
    [urn1 conformsTo:urn2 error:&error];
    XCTAssertNotNil(error);

    error = nil;
    [urn1 accepts:urn2 error:&error];
    XCTAssertNotNil(error);

    error = nil;
    [urn1 isMoreSpecificThan:urn2 error:&error];
    XCTAssertNotNil(error);
}

#pragma mark - Matching Semantics Specification Tests

// ============================================================================
// These 9 tests verify the exact matching semantics from RULES.md Sections 12-17
// All implementations (Rust, Go, JS, ObjC) must pass these identically
// ============================================================================

- (void)test0543_MatchingSemantics_Test1_ExactMatch {
    // Test 1: Exact match
    // URN:     cap:generate;ext=pdf
    // Request: cap:generate;ext=pdf
    // Result:  MATCH
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(urn);

    CSTaggedUrn *request = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(request);

    BOOL matches = [urn conformsTo:request error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"Test 1: Exact match should succeed");
}

// TEST0544: Matching semantics  test2  instance missing tag
- (void)test0544_MatchingSemantics_Test2_InstanceMissingTag {
    // Test 2: Instance missing tag
    // Instance: cap:generate;in=media:;out=media:
    // Pattern:  cap:generate;ext=pdf
    // Result:   NO MATCH (pattern requires ext=pdf, instance doesn't have ext)
    //
    // NEW SEMANTICS: Missing tag in instance means it doesn't exist.
    NSError *error = nil;
    CSTaggedUrn *instance = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    XCTAssertNotNil(instance);

    CSTaggedUrn *pattern = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(pattern);

    BOOL matches = [instance conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"Test 2: Instance missing tag should NOT match when pattern requires it");

    // To accept any ext (or missing), use pattern with ext=?
    CSTaggedUrn *patternOptional = [CSTaggedUrn fromString:@"cap:generate;ext=?" error:&error];
    XCTAssertNotNil(patternOptional);
    matches = [instance conformsTo:patternOptional error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"Pattern with ext=? should match instance without ext");
}

// TEST0545: Matching semantics  test3  urn has extra tag
- (void)test0545_MatchingSemantics_Test3_UrnHasExtraTag {
    // Test 3: URN has extra tag
    // URN:     cap:generate;ext=pdf;version=2
    // Request: cap:generate;ext=pdf
    // Result:  MATCH (request doesn't constrain version)
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf;version=2" error:&error];
    XCTAssertNotNil(urn);

    CSTaggedUrn *request = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(request);

    BOOL matches = [urn conformsTo:request error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"Test 3: URN with extra tag should match");
}

// TEST0546: Matching semantics  test4  request has wildcard
- (void)test0546_MatchingSemantics_Test4_RequestHasWildcard {
    // Test 4: Request has wildcard
    // URN:     cap:generate;ext=pdf
    // Request: cap:generate;ext=*
    // Result:  MATCH (request accepts any ext)
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(urn);

    CSTaggedUrn *request = [CSTaggedUrn fromString:@"cap:generate;ext=*" error:&error];
    XCTAssertNotNil(request);

    BOOL matches = [urn conformsTo:request error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"Test 4: Request wildcard should match");
}

// TEST0547: Matching semantics  test5  urn has wildcard
- (void)test0547_MatchingSemantics_Test5_UrnHasWildcard {
    // An instance's wildcard promises presence, not the value asked for:
    // "some ext" does not satisfy ext=pdf, and a pdf satisfies "some ext".
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=*" error:&error];
    XCTAssertNotNil(urn);

    CSTaggedUrn *request = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(request);

    BOOL matches = [urn conformsTo:request error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"some ext does not satisfy ext=pdf");
    matches = [request conformsTo:urn error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"ext=pdf satisfies some ext");
}

// TEST0548: Matching semantics  test6  value mismatch
- (void)test0548_MatchingSemantics_Test6_ValueMismatch {
    // Test 6: Value mismatch
    // URN:     cap:generate;ext=pdf
    // Request: cap:generate;ext=docx
    // Result:  NO MATCH
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(urn);

    CSTaggedUrn *request = [CSTaggedUrn fromString:@"cap:generate;ext=docx" error:&error];
    XCTAssertNotNil(request);

    BOOL matches = [urn conformsTo:request error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"Test 6: Value mismatch should not match");
}

// TEST0549: Matching semantics  test7  pattern has extra tag
- (void)test0549_MatchingSemantics_Test7_PatternHasExtraTag {
    // Test 7: Pattern has extra tag that instance doesn't have
    // Instance: cap:generate-thumbnail;out="media:binary"
    // Pattern:  cap:ext=wav;generate-thumbnail;out="media:binary"
    // Result:   NO MATCH (pattern requires ext=wav, instance doesn't have ext)
    //
    // NEW SEMANTICS: Pattern K=v requires instance to have K=v
    NSError *error = nil;
    CSTaggedUrn *instance = [CSTaggedUrn fromString:@"cap:generate-thumbnail;out=\"media:binary\"" error:&error];
    XCTAssertNotNil(instance);

    CSTaggedUrn *pattern = [CSTaggedUrn fromString:@"cap:ext=wav;generate-thumbnail;out=\"media:binary\"" error:&error];
    XCTAssertNotNil(pattern);

    BOOL matches = [instance conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"Test 7: Instance missing ext should NOT match when pattern requires ext=wav");
}

// TEST0550: Matching semantics  test8  empty pattern matches anything
- (void)test0550_MatchingSemantics_Test8_EmptyPatternMatchesAnything {
    // Test 8: Empty PATTERN matches any INSTANCE
    // Instance: cap:generate;ext=pdf
    // Pattern:  cap:
    // Result:   MATCH (pattern has no constraints)
    //
    // NEW SEMANTICS: Empty pattern = no constraints = matches any instance
    NSError *error = nil;
    CSTaggedUrn *instance = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(instance);

    CSTaggedUrn *emptyPattern = [CSTaggedUrn fromString:@"cap:" error:&error];
    XCTAssertNotNil(emptyPattern);

    BOOL matches = [instance conformsTo:emptyPattern error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"Test 8: Any instance should match empty pattern");

    // Empty instance vs pattern with requirements: NO MATCH
    CSTaggedUrn *emptyInstance = [CSTaggedUrn fromString:@"cap:" error:&error];
    CSTaggedUrn *pattern = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    matches = [emptyInstance conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"Empty instance should NOT match pattern with requirements");
}

// TEST0551: Matching semantics  test9  cross dimension constraints
- (void)test0551_MatchingSemantics_Test9_CrossDimensionConstraints {
    // Test 9: Cross-dimension constraints
    // Instance: cap:generate;in=media:;out=media:
    // Pattern:  cap:ext=pdf
    // Result:   NO MATCH (pattern requires ext=pdf, instance doesn't have ext)
    //
    // NEW SEMANTICS: Pattern K=v requires instance to have K=v
    NSError *error = nil;
    CSTaggedUrn *instance = [CSTaggedUrn fromString:@"cap:generate" error:&error];
    XCTAssertNotNil(instance);

    CSTaggedUrn *pattern = [CSTaggedUrn fromString:@"cap:ext=pdf" error:&error];
    XCTAssertNotNil(pattern);

    BOOL matches = [instance conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"Test 9: Instance without ext should NOT match pattern requiring ext");

    // Instance with ext vs pattern with different tag only: MATCH
    CSTaggedUrn *instance2 = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    CSTaggedUrn *pattern2 = [CSTaggedUrn fromString:@"cap:ext=pdf" error:&error];
    matches = [instance2 conformsTo:pattern2 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"Instance with ext=pdf should match pattern requiring ext=pdf");
}

#pragma mark - Value-less Tag Tests

// ============================================================================
// VALUE-LESS TAG TESTS
// Value-less tags are equivalent to wildcard tags (key=*)
// ============================================================================

- (void)test0553_ValuelessTagParsingSingle {
    // Single value-less tag
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:optimize" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"optimize"], [CSTagConstraint present]);
    // Serializes as value-less (no =*)
    XCTAssertEqualObjects([urn toString], @"cap:optimize");
}

// TEST0554: Valueless tag parsing multiple
- (void)test0554_ValuelessTagParsingMultiple {
    // Multiple value-less tags
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:fast;optimize;secure" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"fast"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn getTag:@"optimize"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn getTag:@"secure"], [CSTagConstraint present]);
    // Serializes alphabetically as value-less
    XCTAssertEqualObjects([urn toString], @"cap:fast;optimize;secure");
}

// TEST0555: Valueless tag mixed with valued
- (void)test0555_ValuelessTagMixedWithValued {
    // Mix of value-less and valued tags
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;optimize;ext=pdf;secure" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertTrue([urn hasMarkerTag:@"generate"]);
    XCTAssertEqualObjects([urn getTag:@"optimize"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn getTag:@"ext"], [CSTagConstraint exact:@"pdf"]);
    XCTAssertEqualObjects([urn getTag:@"secure"], [CSTagConstraint present]);
    // Serializes alphabetically
    XCTAssertEqualObjects([urn toString], @"cap:ext=pdf;generate;optimize;secure");
}

// TEST0556: Valueless tag at end
- (void)test0556_ValuelessTagAtEnd {
    // Value-less tag at the end (no trailing semicolon)
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;optimize" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertTrue([urn hasMarkerTag:@"generate"]);
    XCTAssertEqualObjects([urn getTag:@"optimize"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn toString], @"cap:generate;optimize");
}

// TEST0557: Valueless tag equivalence to wildcard
- (void)test0557_ValuelessTagEquivalenceToWildcard {
    // Value-less tag is equivalent to explicit wildcard
    NSError *error = nil;
    CSTaggedUrn *valueless = [CSTaggedUrn fromString:@"cap:ext" error:&error];
    XCTAssertNotNil(valueless);
    CSTaggedUrn *wildcard = [CSTaggedUrn fromString:@"cap:ext=*" error:&error];
    XCTAssertNotNil(wildcard);
    XCTAssertEqualObjects(valueless, wildcard);
    // Both serialize to value-less form
    XCTAssertEqualObjects([valueless toString], @"cap:ext");
    XCTAssertEqualObjects([wildcard toString], @"cap:ext");
}

// TEST0558: Valueless tag matching
- (void)test0558_ValuelessTagMatching {
    // A valueless tag promises presence, not a value. Reading `ext` as
    // "whatever the pattern wants" made `ext` and `ext=pdf` equivalent and
    // refinement non-transitive; refinement is inclusion of what each form
    // allows (tagged-urn formal, `tagMatch_iff_allows`).
    //
    // It is kept so this path is not taken again: with `ext` equivalent to both
    // `ext=pdf` and `ext=docx`, equivalence was not transitive, and alias lookup and
    // stream matching, which use it as "the same tag set", matched one for the other
    // (tagged-urn formal, marker_is_not_exact).
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:generate;ext" error:&error];
    XCTAssertNotNil(urn);

    CSTaggedUrn *requestPdf = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    CSTaggedUrn *requestDocx = [CSTaggedUrn fromString:@"cap:generate;ext=docx" error:&error];

    BOOL matches;
    matches = [urn conformsTo:requestPdf error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"some ext is not a promise of pdf");

    matches = [urn conformsTo:requestDocx error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches, @"some ext is not a promise of docx");

    matches = [requestPdf conformsTo:urn error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches, @"a pdf is some ext");

    XCTAssertFalse([urn isEquivalentTo:requestPdf error:&error], @"ext and ext=pdf are different tag sets");
    XCTAssertNil(error);
}

// TEST0559: Valueless tag in pattern
- (void)test0559_ValuelessTagInPattern {
    // Pattern with value-less tag (K=*) requires instance to have the tag
    NSError *error = nil;
    CSTaggedUrn *pattern = [CSTaggedUrn fromString:@"cap:generate;ext" error:&error];
    XCTAssertNotNil(pattern);

    CSTaggedUrn *instancePdf = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    CSTaggedUrn *instanceDocx = [CSTaggedUrn fromString:@"cap:generate;ext=docx" error:&error];
    CSTaggedUrn *instanceMissing = [CSTaggedUrn fromString:@"cap:generate" error:&error];

    BOOL matches;
    // NEW SEMANTICS: K=* (valueless tag) means must-have-any
    matches = [instancePdf conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches); // Has ext=pdf

    matches = [instanceDocx conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches); // Has ext=docx

    matches = [instanceMissing conformsTo:pattern error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(matches); // Missing ext, pattern requires it

    // To accept missing ext, use ? instead
    CSTaggedUrn *patternOptional = [CSTaggedUrn fromString:@"cap:generate;ext=?" error:&error];
    XCTAssertNotNil(patternOptional);
    matches = [instanceMissing conformsTo:patternOptional error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(matches);
}

// TEST0560: Valueless tag specificity
- (void)test0560_ValuelessTagSpecificity {
    // Six-form ladder: ?x=0, x?=v=1, x=*=2, x!=v=3, x=v=4, !x=5.
    NSError *error = nil;
    CSTaggedUrn *urn1 = [CSTaggedUrn fromString:@"cap:generate" error:&error];          // 1 marker
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:generate;optimize" error:&error]; // 2 markers
    CSTaggedUrn *urn3 = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];  // 1 marker + 1 exact

    XCTAssertEqual([urn1 specificity], 2);  // 1 marker = 2
    XCTAssertEqual([urn2 specificity], 4);  // 2 markers = 2 + 2 = 4
    XCTAssertEqual([urn3 specificity], 6);  // 1 marker + 1 exact = 2 + 4 = 6
}

// TEST0561: Valueless tag roundtrip
- (void)test0561_ValuelessTagRoundtrip {
    // Round-trip parsing and serialization
    NSError *error = nil;
    NSString *original = @"cap:ext=pdf;generate;optimize;secure";
    CSTaggedUrn *urn = [CSTaggedUrn fromString:original error:&error];
    XCTAssertNotNil(urn);
    NSString *serialized = [urn toString];
    CSTaggedUrn *reparsed = [CSTaggedUrn fromString:serialized error:&error];
    XCTAssertNotNil(reparsed);
    XCTAssertEqualObjects(urn, reparsed);
    XCTAssertEqualObjects(serialized, original);
}

// TEST0562: Valueless tag case normalization
- (void)test0562_ValuelessTagCaseNormalization {
    // Value-less tags are normalized to lowercase like other keys
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:OPTIMIZE;Fast;SECURE" error:&error];
    XCTAssertNotNil(urn);
    XCTAssertNil(error);
    XCTAssertEqualObjects([urn getTag:@"optimize"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn getTag:@"fast"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn getTag:@"secure"], [CSTagConstraint present]);
    XCTAssertEqualObjects([urn toString], @"cap:fast;optimize;secure");
}

// TEST0563: Empty value still error
- (void)test0563_EmptyValueStillError {
    // Empty value with = is still an error (different from value-less)
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:key=" error:&error];
    XCTAssertNil(urn);
    XCTAssertNotNil(error);

    error = nil;
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:key=;other=value" error:&error];
    XCTAssertNil(urn2);
    XCTAssertNotNil(error);
}

// TEST0564: Valueless tag directional accepts
- (void)test0564_ValuelessTagDirectionalAccepts {
    // Value-less tag (wildcard pattern) accepts any value
    NSError *error = nil;
    CSTaggedUrn *pattern = [CSTaggedUrn fromString:@"cap:generate;ext" error:&error];
    XCTAssertNotNil(pattern);
    CSTaggedUrn *instancePdf = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(instancePdf);
    CSTaggedUrn *instanceDocx = [CSTaggedUrn fromString:@"cap:generate;ext=docx" error:&error];
    XCTAssertNotNil(instanceDocx);

    BOOL result;
    // Wildcard pattern accepts specific instances
    result = [pattern accepts:instancePdf error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(result);

    result = [pattern accepts:instanceDocx error:&error];
    XCTAssertNil(error);
    XCTAssertTrue(result);

    // Specific instance does NOT accept different specific instance
    result = [instancePdf accepts:instanceDocx error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(result); // ext=pdf does not accept ext=docx

    result = [instanceDocx accepts:instancePdf error:&error];
    XCTAssertNil(error);
    XCTAssertFalse(result); // ext=docx does not accept ext=pdf
}

// TEST0565: Valueless numeric key still rejected
- (void)test0565_ValuelessNumericKeyStillRejected {
    // A value-less tag's key is an identifier too, so it begins with a letter
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"cap:123" error:&error];
    XCTAssertNil(urn);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);

    error = nil;
    CSTaggedUrn *urn2 = [CSTaggedUrn fromString:@"cap:generate;456" error:&error];
    XCTAssertNil(urn2);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
}

#pragma mark - Order-Theoretic Relations Tests

// TEST578: Equivalent URNs with identical tag sets
- (void)test578_equivalentIdenticalTags {
    NSError *error = nil;
    CSTaggedUrn *a = [CSTaggedUrn fromString:@"cap:generate;ext=pdf" error:&error];
    XCTAssertNotNil(a);
    CSTaggedUrn *b = [CSTaggedUrn fromString:@"cap:ext=pdf;generate" error:&error]; // same tags, different order
    XCTAssertNotNil(b);

    XCTAssertTrue([a isEquivalentTo:b error:&error]);
    XCTAssertNil(error);
    XCTAssertTrue([b isEquivalentTo:a error:&error]); // symmetric
    XCTAssertNil(error);
}

// TEST579: Non-equivalent URNs where one is more specific
- (void)test579_notEquivalentWhenOneMoreSpecific {
    NSError *error = nil;
    CSTaggedUrn *general = [CSTaggedUrn fromString:@"media:" error:&error];
    XCTAssertNotNil(general);
    CSTaggedUrn *specific = [CSTaggedUrn fromString:@"media:pdf" error:&error];
    XCTAssertNotNil(specific);

    XCTAssertFalse([general isEquivalentTo:specific error:&error]);
    XCTAssertNil(error);
    XCTAssertFalse([specific isEquivalentTo:general error:&error]);
    XCTAssertNil(error);
}

// TEST580: Comparable URNs on the same specialization chain
- (void)test580_comparableSpecializationChain {
    NSError *error = nil;
    CSTaggedUrn *general = [CSTaggedUrn fromString:@"media:" error:&error];
    XCTAssertNotNil(general);
    CSTaggedUrn *specific = [CSTaggedUrn fromString:@"media:pdf" error:&error];
    XCTAssertNotNil(specific);

    // general.accepts(specific) = true (wildcard ⊆ pdf)
    // specific.accepts(general) = false (pdf missing from general)
    // OR → true
    XCTAssertTrue([general isComparableTo:specific error:&error]);
    XCTAssertNil(error);
    XCTAssertTrue([specific isComparableTo:general error:&error]); // symmetric
    XCTAssertNil(error);
}

// TEST581: Incomparable URNs in different branches of the lattice
- (void)test581_incomparableDifferentBranches {
    NSError *error = nil;
    CSTaggedUrn *pdf = [CSTaggedUrn fromString:@"media:pdf" error:&error];
    XCTAssertNotNil(pdf);
    CSTaggedUrn *txt = [CSTaggedUrn fromString:@"media:txt;textable" error:&error];
    XCTAssertNotNil(txt);

    // pdf.accepts(txt) = false (pdf missing from txt)
    // txt.accepts(pdf) = false (txt missing from pdf)
    // OR → false
    XCTAssertFalse([pdf isComparableTo:txt error:&error]);
    XCTAssertNil(error);
    XCTAssertFalse([txt isComparableTo:pdf error:&error]);
    XCTAssertNil(error);
}

// TEST582: Equivalent implies comparable but not vice versa
- (void)test582_equivalentImpliesComparable {
    NSError *error = nil;
    CSTaggedUrn *a = [CSTaggedUrn fromString:@"cap:test;ext=pdf" error:&error];
    XCTAssertNotNil(a);
    CSTaggedUrn *b = [CSTaggedUrn fromString:@"cap:test;ext=pdf" error:&error];
    XCTAssertNotNil(b);

    // equivalent → comparable (AND implies OR)
    XCTAssertTrue([a isEquivalentTo:b error:&error]);
    XCTAssertNil(error);
    XCTAssertTrue([a isComparableTo:b error:&error]);
    XCTAssertNil(error);

    // comparable but NOT equivalent
    CSTaggedUrn *general = [CSTaggedUrn fromString:@"cap:test" error:&error];
    XCTAssertNotNil(general);
    CSTaggedUrn *specific = [CSTaggedUrn fromString:@"cap:test;ext=pdf" error:&error];
    XCTAssertNotNil(specific);

    XCTAssertFalse([general isEquivalentTo:specific error:&error]);
    XCTAssertNil(error);
    XCTAssertTrue([general isComparableTo:specific error:&error]);
    XCTAssertNil(error);
}

// TEST583: Prefix mismatch returns error for both relations
- (void)test583_prefixMismatchErrors {
    NSError *error = nil;
    CSTaggedUrn *cap = [CSTaggedUrn fromString:@"cap:test" error:&error];
    XCTAssertNotNil(cap);
    CSTaggedUrn *media = [CSTaggedUrn fromString:@"media:" error:&error];
    XCTAssertNotNil(media);

    error = nil;
    [cap isEquivalentTo:media error:&error];
    XCTAssertNotNil(error);

    error = nil;
    [cap isComparableTo:media error:&error];
    XCTAssertNotNil(error);
}

// TEST584: Empty tag set is comparable to everything with same prefix
- (void)test584_emptyTagsComparableToAll {
    NSError *error = nil;
    CSTaggedUrn *empty = [CSTaggedUrn fromString:@"media:" error:&error];
    XCTAssertNotNil(empty);
    CSTaggedUrn *specific = [CSTaggedUrn fromString:@"media:pdf;thumbnail" error:&error];
    XCTAssertNotNil(specific);

    // empty.accepts(specific) = true (empty has no constraints)
    XCTAssertTrue([empty isComparableTo:specific error:&error]);
    XCTAssertNil(error);
    // but NOT equivalent (specific has tags empty doesn't)
    XCTAssertFalse([empty isEquivalentTo:specific error:&error]);
    XCTAssertNil(error);
    // empty is equivalent to itself
    CSTaggedUrn *empty2 = [CSTaggedUrn fromString:@"media:" error:&error];
    XCTAssertNotNil(empty2);
    XCTAssertTrue([empty isEquivalentTo:empty2 error:&error]);
    XCTAssertNil(error);
}

// TEST586: Special values (*, !, ?) with isEquivalent and isComparable
- (void)test586_specialValues {
    NSError *error = nil;
    CSTaggedUrn *mustHave = [CSTaggedUrn fromString:@"cap:ext" error:&error]; // ext=*
    XCTAssertNotNil(mustHave);
    CSTaggedUrn *exact = [CSTaggedUrn fromString:@"cap:ext=pdf" error:&error]; // ext=pdf
    XCTAssertNotNil(exact);
    CSTaggedUrn *mustNot = [CSTaggedUrn fromString:@"cap:ext=!" error:&error]; // ext=!
    XCTAssertNotNil(mustNot);
    CSTaggedUrn *unspecified = [CSTaggedUrn fromString:@"cap:ext=?" error:&error]; // ext=?
    XCTAssertNotNil(unspecified);

    // must_have (*) and exact (pdf): comparable — a pdf is some ext — and
    // NOT equivalent: equivalence is "the same tag set" (tagged-urn formal,
    // `equivalent_iff_same_forms`).
    XCTAssertFalse([mustHave isEquivalentTo:exact error:&error]);
    XCTAssertNil(error);
    XCTAssertTrue([mustHave isComparableTo:exact error:&error]);
    XCTAssertNil(error);

    // must_not (!) and exact (pdf): incomparable (conflict both directions)
    XCTAssertFalse([mustNot isComparableTo:exact error:&error]);
    XCTAssertNil(error);
    XCTAssertFalse([mustNot isEquivalentTo:exact error:&error]);
    XCTAssertNil(error);

    // must_not (!) and must_have (*): incomparable (conflict both directions)
    XCTAssertFalse([mustNot isComparableTo:mustHave error:&error]);
    XCTAssertNil(error);
    XCTAssertFalse([mustNot isEquivalentTo:mustHave error:&error]);
    XCTAssertNil(error);

    // unspecified (?) accepts everything, and is equivalent only to what
    // also constrains nothing.
    XCTAssertFalse([unspecified isEquivalentTo:exact error:&error]);
    XCTAssertNil(error);
    XCTAssertFalse([unspecified isEquivalentTo:mustHave error:&error]);
    XCTAssertNil(error);
    XCTAssertFalse([unspecified isEquivalentTo:mustNot error:&error]);
    XCTAssertNil(error);
    XCTAssertTrue([unspecified isComparableTo:exact error:&error]);
    XCTAssertNil(error);
    CSTaggedUrn *empty = [CSTaggedUrn fromString:@"cap:" error:&error];
    XCTAssertTrue([unspecified isEquivalentTo:empty error:&error]);
    XCTAssertNil(error);
}

// TEST599: every row of the proved model's table.
//
// The rules are proved in ../formal (Lean); this is what ties them to this
// mirror: every row of ../formal/conformance.json (written by the model,
// `lake exe conformance`) is parsed by this parser and must get the model's
// verdict — for the guarantee (conformsTo), the possibility (meets), and the
// complete reading of the instance (satisfies, maySatisfy) — and every set of
// URNs in it must get the model's bound (leastUpperBound). The same table runs
// in every mirror.
- (void)test599_everyRowOfTheModelsTable {
    NSString *here = [NSString stringWithUTF8String:__FILE__];
    NSString *path = here;
    for (int i = 0; i < 4; i++) path = [path stringByDeletingLastPathComponent];
    path = [[path stringByAppendingPathComponent:@"formal"] stringByAppendingPathComponent:@"conformance.json"];
    NSData *raw = [NSData dataWithContentsOfFile:path];
    XCTAssertNotNil(raw, @"the model's table at %@", path);
    NSDictionary *table = [NSJSONSerialization JSONObjectWithData:raw options:0 error:nil];
    NSArray *refines = table[@"refines"];
    NSArray *scores = table[@"scores"];
    NSMutableArray *wrong = [NSMutableArray array];
    NSError *error = nil;
    for (NSDictionary *row in refines) {
        CSTaggedUrn *a = [CSTaggedUrn fromString:row[@"instance"] error:&error];
        CSTaggedUrn *b = [CSTaggedUrn fromString:row[@"pattern"] error:&error];
        XCTAssertNotNil(a);
        XCTAssertNotNil(b);
        if ([a conformsTo:b error:&error] != [row[@"refines"] boolValue]) {
            [wrong addObject:[NSString stringWithFormat:@"%@ ⪯ %@: model %@", row[@"instance"], row[@"pattern"], row[@"refines"]]];
        }
        if ([a isEquivalentTo:b error:&error] != [row[@"equivalent"] boolValue]) {
            [wrong addObject:[NSString stringWithFormat:@"%@ ≡ %@: model %@", row[@"instance"], row[@"pattern"], row[@"equivalent"]]];
        }
        if ([a meets:b error:&error] != [row[@"meets"] boolValue]) {
            [wrong addObject:[NSString stringWithFormat:@"%@ meets %@: model %@", row[@"instance"], row[@"pattern"], row[@"meets"]]];
        }
        if ([a satisfies:b error:&error] != [row[@"satisfies"] boolValue]) {
            [wrong addObject:[NSString stringWithFormat:@"%@ satisfies %@: model %@", row[@"instance"], row[@"pattern"], row[@"satisfies"]]];
        }
        if ([a maySatisfy:b error:&error] != [row[@"may_satisfy"] boolValue]) {
            [wrong addObject:[NSString stringWithFormat:@"%@ may satisfy %@: model %@", row[@"instance"], row[@"pattern"], row[@"may_satisfy"]]];
        }
    }
    for (NSDictionary *row in scores) {
        CSTaggedUrn *u = [CSTaggedUrn fromString:row[@"urn"] error:&error];
        if ((NSInteger)[u specificity] != [row[@"score"] integerValue]) {
            [wrong addObject:[NSString stringWithFormat:@"specificity %@: model %@", row[@"urn"], row[@"score"]]];
        }
    }
    NSArray *bounds = table[@"bounds"];
    for (NSDictionary *row in bounds) {
        NSMutableArray<CSTaggedUrn *> *urns = [NSMutableArray array];
        for (NSString *s in row[@"urns"]) {
            CSTaggedUrn *u = [CSTaggedUrn fromString:s error:&error];
            XCTAssertNotNil(u);
            [urns addObject:u];
        }
        CSTaggedUrn *expected = [CSTaggedUrn fromString:row[@"bound"] error:&error];
        CSTaggedUrn *bound = [CSTaggedUrn leastUpperBoundWithPrefix:@"media" urns:urns error:&error];
        XCTAssertNotNil(bound);
        if (![bound isEqual:expected]) {
            [wrong addObject:[NSString stringWithFormat:@"bound of %@: %@, model %@", row[@"urns"], [bound toString], row[@"bound"]]];
        }
    }
    XCTAssertTrue(refines.count > 4000 && scores.count > 60 && bounds.count > 5000, @"the table is the full one");
    XCTAssertEqual(wrong.count, 0u, @"%lu answer(s) differ from the model, e.g. %@",
                   (unsigned long)wrong.count,
                   [wrong subarrayWithRange:NSMakeRange(0, MIN(8u, wrong.count))]);
}

// TEST392: the bound of several URNs: the values they share, a key every one sets to differing values as the set of those values, the coarser of two comparable URNs, nothing for none, and another prefix refused
- (void)test392_leastUpperBound {
    NSError *error = nil;
    CSTaggedUrn *(^p)(NSString *) = ^CSTaggedUrn *(NSString *s) { return [CSTaggedUrn fromString:s error:nil]; };
    NSString *(^bound)(NSArray<NSString *> *) = ^NSString *(NSArray<NSString *> *strings) {
        NSMutableArray<CSTaggedUrn *> *urns = [NSMutableArray array];
        for (NSString *s in strings) [urns addObject:p(s)];
        return [[CSTaggedUrn leastUpperBoundWithPrefix:@"media" urns:urns error:nil] toString];
    };

    XCTAssertEqualObjects(bound(@[@"media:ext=png;image", @"media:ext=jpeg;image"]), [p(@"media:ext=jpeg|png;image") toString]);
    // One input already holds the other: the bound is that input, not the wider `ext`.
    XCTAssertEqualObjects(bound(@[@"media:ext=png", @"media:ext!=pdf"]), [p(@"media:ext!=pdf") toString]);
    // A key one input omits says nothing there, so the bound says nothing either.
    XCTAssertEqualObjects(bound(@[@"media:ext=png;image", @"media:image"]), [p(@"media:image") toString]);
    XCTAssertEqualObjects(bound(@[]), @"media:");

    CSTaggedUrn *refused = [CSTaggedUrn leastUpperBoundWithPrefix:@"media" urns:@[p(@"media:image"), p(@"cap:image")] error:&error];
    XCTAssertNil(refused);
    XCTAssertEqual(error.code, CSTaggedUrnErrorPrefixMismatch);
}

// TEST7223: A URN read back from its model handle is the URN: its prefix and every tag, each form and a quoted value included
- (void)test7223_urnReadBackFromItsHandle {
    for (NSString *text in @[@"media:!a;?b;c?=v;d;e=v;f!=v;g=\"x y\"", @"cap:", @"media:pdf"]) {
        NSError *error = nil;
        CSTaggedUrn *urn = [CSTaggedUrn fromString:text error:&error];
        XCTAssertNotNil(urn, @"%@: %@", text, error);
        CSTaggedUrn *back = [CSTaggedUrn fromFormal:urn.formalValue error:&error];
        XCTAssertNotNil(back, @"%@: %@", text, error);
        XCTAssertEqualObjects(back.prefix, urn.prefix, @"%@", text);
        XCTAssertEqualObjects(back.tags, urn.tags, @"%@", text);
        XCTAssertEqualObjects(back, urn, @"%@", text);
    }
}

// TEST7210: A written tag lets its key be absent exactly when it is !k, ?k or k?=v; a key the URN does not mention says nothing of it, so it allows absence too
- (void)test7210_admitsAbsenceByForm {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:@"media:!a;?b;c?=v;d;e=v;f!=v" error:&error];
    XCTAssertNotNil(urn, @"%@", error);
    XCTAssertTrue([urn admitsAbsence:@"a"]);
    XCTAssertTrue([urn admitsAbsence:@"b"]);
    XCTAssertTrue([urn admitsAbsence:@"c"]);
    XCTAssertFalse([urn admitsAbsence:@"d"]);
    XCTAssertFalse([urn admitsAbsence:@"e"]);
    XCTAssertFalse([urn admitsAbsence:@"f"]);
    XCTAssertTrue([urn admitsAbsence:@"g"]);
    // Keys are read as the URN stores them: lowercase.
    XCTAssertTrue([urn admitsAbsence:@"A"]);
}

#pragma mark - Text grammar

static CSTaggedUrn *Parse(NSString *s) {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:s error:&error];
    if (urn == nil) {
        [NSException raise:NSInvalidArgumentException format:@"%@ does not parse: %@", s, error];
    }
    return urn;
}

static NSInteger ErrorCodeOf(NSString *s) {
    NSError *error = nil;
    CSTaggedUrn *urn = [CSTaggedUrn fromString:s error:&error];
    return urn == nil ? error.code : 0;
}

// TEST6752: An unquoted value that begins with ? or ! is that qualifier (x=?v is x?=v, x=!v is x!=v); a quoted one is literal
- (void)test6752_QualifierValueAlias {
    XCTAssertEqualObjects(Parse(@"t:x=?v"), Parse(@"t:x?=v"));
    XCTAssertEqualObjects([Parse(@"t:x=?v") toString], @"t:x?=v");
    XCTAssertEqualObjects([Parse(@"t:x=?v") getTag:@"x"], [CSTagConstraint optionalNot:@"v"]);
    XCTAssertEqualObjects(Parse(@"t:x=!v"), Parse(@"t:x!=v"));
    XCTAssertEqualObjects([Parse(@"t:x=!v") toString], @"t:x!=v");
    XCTAssertEqualObjects([Parse(@"t:x=!v") getTag:@"x"], [CSTagConstraint presentNot:@"v"]);

    for (NSString *refused in @[@"t:x=?*", @"t:x=!?", @"t:x=??", @"t:x=?!", @"t:x=!*", @"t:?x=?v", @"t:x!=!v"]) {
        XCTAssertEqual(ErrorCodeOf(refused), CSTaggedUrnErrorInvalidCharacter, @"%@", refused);
    }

    XCTAssertEqualObjects([Parse(@"t:x=?") toString], @"t:?x");
    XCTAssertEqualObjects([Parse(@"t:x=!") toString], @"t:!x");

    CSTaggedUrn *literal = Parse(@"t:x=\"?v\"");
    XCTAssertEqualObjects([literal getTag:@"x"], [CSTagConstraint exact:@"?v"]);
    XCTAssertEqualObjects([literal toString], @"t:x=\"?v\"");
    XCTAssertEqualObjects(Parse([literal toString]), literal);
    XCTAssertNotEqualObjects(literal, Parse(@"t:x?=v"));
}

// TEST6753: The prefix and every key are identifiers (an ASCII letter, then ASCII letters, digits and -), lowered, in parsing and in every constructor
- (void)test6753_PrefixAndKeyAreIdentifiers {
    for (NSString *refused in @[@"t:a_b=1", @"t:a.b=1", @"t:a/b=1", @"t:a:b=1", @"t:1a=1", @"t:é=1", @"my_app:x", @"1t:x", @"é:x"]) {
        XCTAssertEqual(ErrorCodeOf(refused), CSTaggedUrnErrorInvalidCharacter, @"%@", refused);
    }

    CSTaggedUrn *urn = Parse(@"T:A-b1=v");
    XCTAssertEqualObjects(urn.prefix, @"t");
    XCTAssertEqualObjects([urn getTag:@"a-b1"], [CSTagConstraint exact:@"v"]);

    NSError *error = nil;
    XCTAssertNil([CSTaggedUrn fromPrefix:@"t" tags:@{@"a_b": [CSTagConstraint exact:@"v"]} error:&error]);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
    error = nil;
    XCTAssertNil([CSTaggedUrn emptyWithPrefix:@"my_app" error:&error]);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
    error = nil;
    XCTAssertNil([[[CSTaggedUrnBuilder builderWithPrefix:@"1t"] tag:@"x" value:@"v"] build:&error]);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
    error = nil;
    XCTAssertNil([[[CSTaggedUrnBuilder builderWithPrefix:@"t"] tag:@"a.b" value:@"v"] build:&error]);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
    error = nil;
    XCTAssertNil([Parse(@"t:") withTag:@"a/b" constraint:[CSTagConstraint exact:@"v"] error:&error]);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);
    error = nil;
    XCTAssertNil([CSTaggedUrn leastUpperBoundWithPrefix:@"a:b" urns:@[] error:&error]);
    XCTAssertEqual(error.code, CSTaggedUrnErrorInvalidCharacter);

    error = nil;
    CSTaggedUrn *built = [[[CSTaggedUrnBuilder builderWithPrefix:@"T"] tag:@"Key-2" value:@"v"] build:&error];
    XCTAssertEqualObjects(built, Parse(@"t:key-2=v"), @"%@", error);
}

/// `value` written as a quoted literal: `"`, with `"` and `\` escaped.
static NSString *QuotedLiteral(NSString *value) {
    NSMutableString *out = [NSMutableString stringWithString:@"\""];
    for (NSUInteger i = 0; i < value.length; i++) {
        unichar c = [value characterAtIndex:i];
        if (c == '"' || c == '\\') [out appendString:@"\\"];
        [out appendFormat:@"%C", c];
    }
    [out appendString:@"\""];
    return out;
}

// TEST6754: Every value a URN holds prints so that it reads back as itself
- (void)test6754_EveryValueReadsBack {
    for (NSString *value in @[@"a,b", @"a(b)", @"x@y#z", @"a\tb", @"Été", @"a b", @"a;b", @"a=b", @"q\"q", @"b\\s",
                              @"plain", @"?v", @"!v", @"*", @"?", @"!", @"*v"]) {
        CSTaggedUrn *urn = Parse([@"t:k=" stringByAppendingString:QuotedLiteral(value)]);
        XCTAssertEqualObjects([urn getTag:@"k"], [CSTagConstraint exact:value], @"stored value of %@", value);
        NSString *printed = [urn toString];
        NSError *error = nil;
        CSTaggedUrn *reparsed = [CSTaggedUrn fromString:printed error:&error];
        XCTAssertNotNil(reparsed, @"%@ printed as %@ does not read back: %@", value, printed, error);
        XCTAssertEqualObjects(reparsed, urn, @"%@ printed as %@", value, printed);
        XCTAssertEqualObjects([reparsed getTag:@"k"], [CSTagConstraint exact:value]);
        // writeValue writes the value as the URN prints it.
        XCTAssertEqualObjects(printed, [@"t:k=" stringByAppendingString:[CSTaggedUrn writeValue:value]], @"writeValue of %@", value);
    }
}

// TEST6755: An unquoted value takes any character but ; = | " \ and whitespace
- (void)test6755_UnquotedValueTakesAnyNonSeparator {
    CSTaggedUrn *urn = Parse(@"t:k=a,b(c)");
    XCTAssertEqualObjects([urn getTag:@"k"], [CSTagConstraint exact:@"a,b(c)"]);

    CSTaggedUrn *symbols = Parse(@"t:k=x@y#z+%&~'[]{}<>^$");
    XCTAssertEqualObjects([symbols getTag:@"k"], [CSTagConstraint exact:@"x@y#z+%&~'[]{}<>^$"]);
    // `|` separates the values of a set.
    XCTAssertEqualObjects([Parse(@"t:k=a|b") getTag:@"k"], ([CSTagConstraint oneOf:@[@"a", @"b"] orAbsent:NO]));

    XCTAssertEqualObjects([Parse(@"t:k=A,B") getTag:@"k"], [CSTagConstraint exact:@"a,b"]);

    XCTAssertEqual(ErrorCodeOf(@"t:k=a\tb"), CSTaggedUrnErrorInvalidCharacter);

    for (CSTaggedUrn *u in @[urn, symbols]) {
        XCTAssertEqualObjects(Parse([u toString]), u);
    }
}

// TEST7427: An unquoted value is lowered by Unicode case mapping, every letter with a lowercase form, and a value lowering would change prints quoted
- (void)test7427_UnquotedValueLoweredByUnicode {
    XCTAssertEqualObjects([Parse(@"t:k=ÉTÉ") getTag:@"k"], [CSTagConstraint exact:@"été"]);
    // Final_Sigma: a capital sigma ending a word lowers to `ς`.
    XCTAssertEqualObjects([Parse(@"t:k=ΣΑΣ") getTag:@"k"], [CSTagConstraint exact:@"σας"]);
    XCTAssertEqualObjects([Parse(@"t:k=İ") getTag:@"k"], [CSTagConstraint exact:@"i̇"]);

    CSTaggedUrn *quoted = Parse(@"t:k=\"ÉTÉ\"");
    XCTAssertEqualObjects([quoted getTag:@"k"], [CSTagConstraint exact:@"ÉTÉ"]);
    XCTAssertEqualObjects([quoted toString], @"t:k=\"ÉTÉ\"");

    XCTAssertEqualObjects(Parse(@"t:k=été"), Parse(@"t:k=\"été\""));

    // A titlecase letter is changed by lowering, so it is quoted.
    CSTaggedUrn *titlecase = Parse(@"t:k=\"ǅ\"");
    XCTAssertEqualObjects([titlecase getTag:@"k"], [CSTagConstraint exact:@"ǅ"]);
    XCTAssertEqualObjects([titlecase toString], @"t:k=\"ǅ\"");

    for (CSTaggedUrn *u in @[Parse(@"t:k=ÉTÉ"), Parse(@"t:k=ΣΑΣ"), Parse(@"t:k=İ"), quoted, titlecase]) {
        XCTAssertEqualObjects(Parse([u toString]), u);
    }
}

// TEST6756: A quoted value is the literal value: a quoted *, ? or ! is never a sigil, and a quoted ?=v is never a qualifier
- (void)test6756_QuotedValueIsLiteral {
    NSError *error = nil;
    CSTaggedUrn *star = Parse(@"t:x=\"*\"");
    XCTAssertEqualObjects([star getTag:@"x"], [CSTagConstraint exact:@"*"]);
    XCTAssertNotEqualObjects(star, Parse(@"t:x"));
    XCTAssertEqualObjects([star toString], @"t:x=\"*\"");
    XCTAssertEqualObjects(Parse([star toString]), star);
    XCTAssertTrue([star conformsTo:Parse(@"t:x") error:&error]);
    XCTAssertFalse([Parse(@"t:x") conformsTo:star error:&error]);

    CSTaggedUrn *question = Parse(@"t:x=\"?\"");
    XCTAssertEqualObjects([question getTag:@"x"], [CSTagConstraint exact:@"?"]);
    XCTAssertFalse([question isEquivalentTo:Parse(@"t:?x") error:&error]);

    XCTAssertEqualObjects([Parse(@"t:x=\"!\"") getTag:@"x"], [CSTagConstraint exact:@"!"]);
    XCTAssertEqualObjects([Parse(@"t:x=\"?=v\"") getTag:@"x"], [CSTagConstraint exact:@"?=v"]);

    CSTaggedUrn *optional = Parse(@"t:?x=\"*\"");
    XCTAssertEqualObjects([optional getTag:@"x"], [CSTagConstraint optionalNot:@"*"]);
    XCTAssertEqualObjects([optional toString], @"t:x?=\"*\"");
    XCTAssertEqualObjects(Parse([optional toString]), optional);

    // The builder's exact value is literal too
    CSTaggedUrn *built = [[[CSTaggedUrnBuilder builderWithPrefix:@"t"] tag:@"x" value:@"*"] build:&error];
    XCTAssertEqualObjects(built, star);
}


// TEST7241: URNs are ordered by their parts, never their text: the prefix, then each tag in key order by key, then by its constraint's form (unconstrained, optionalNot, present, presentNot, exact, absent), then by its value
- (void)test7241_UrnsAreOrderedByTheirParts {
    void (^before)(NSString *, NSString *) = ^(NSString *a, NSString *b) {
        XCTAssertEqual([Parse(a) compare:Parse(b)], NSOrderedAscending, @"%@ stands before %@", a, b);
        XCTAssertEqual([Parse(b) compare:Parse(a)], NSOrderedDescending, @"%@ stands after %@", b, a);
    };

    // The text orders file-path first; the parts order file first.
    XCTAssertEqual([[Parse(@"t:file-path") toString] compare:[Parse(@"t:file;sample") toString]], NSOrderedAscending);
    before(@"t:file;sample", @"t:file-path");
    // The prefix decides first.
    before(@"b:z", @"c:a");
    // A URN whose tags are the beginning of another's stands first.
    before(@"t:file", @"t:file;sample");
    // One key, each form in the truth table's order.
    NSArray<NSString *> *forms = @[@"t:?x", @"t:x?=v", @"t:x", @"t:x!=v", @"t:x=v", @"t:!x"];
    for (NSUInteger i = 0; i + 1 < forms.count; i++) {
        before(forms[i], forms[i + 1]);
    }
    // One form, values in their own order; a quoted value is a value.
    before(@"t:x=ascii", @"t:x=utf8");
    before(@"t:x=\"*\"", @"t:x=a");
    before(@"t:x?=a", @"t:x?=b");
    // Writing order is no part of it.
    XCTAssertEqual([Parse(@"t:b;a") compare:Parse(@"t:a;b")], NSOrderedSame);
}

#pragma mark - Sets of values

// TEST7224: Each set form parses to the set it writes and prints canonically — values once, in increasing order, `!` last — reading back as itself; the qualifier aliases write the same sets
- (void)test7224_SetFormsParseAndPrint {
    NSArray<NSArray *> *cases = @[
        @[@"t:x=b|a", [CSTagConstraint oneOf:@[@"a", @"b"] orAbsent:NO], @"t:x=a|b"],
        @[@"t:x!=b|a", [CSTagConstraint noneOf:@[@"a", @"b"] orAbsent:NO], @"t:x!=a|b"],
        @[@"t:x?=b|a", [CSTagConstraint noneOf:@[@"a", @"b"] orAbsent:YES], @"t:x?=a|b"],
        @[@"t:x=b|!|a", [CSTagConstraint oneOf:@[@"a", @"b"] orAbsent:YES], @"t:x=a|b|!"],
        @[@"t:x=a|!", [CSTagConstraint oneOf:@[@"a"] orAbsent:YES], @"t:x=a|!"],
        @[@"t:x=\"a|b\"|c", [CSTagConstraint oneOf:@[@"a|b", @"c"] orAbsent:NO], @"t:x=\"a|b\"|c"],
        @[@"t:!x=a|b", [CSTagConstraint noneOf:@[@"a", @"b"] orAbsent:NO], @"t:x!=a|b"],
        @[@"t:?x=a|b", [CSTagConstraint noneOf:@[@"a", @"b"] orAbsent:YES], @"t:x?=a|b"],
    ];
    for (NSArray *c in cases) {
        CSTaggedUrn *urn = Parse(c[0]);
        XCTAssertEqualObjects([urn getTag:@"x"], c[1], @"%@", c[0]);
        XCTAssertEqualObjects([urn toString], c[2], @"%@", c[0]);
        XCTAssertEqualObjects(Parse(c[2]), urn, @"%@", c[2]);
    }
    // A set is the model's own value: whether the key may be absent, and its values in order.
    CSTagConstraint *set = [Parse(@"t:x=b|!|a") getTag:@"x"];
    XCTAssertEqual(set.kind, CSTagConstraintKindWritten);
    XCTAssertTrue(set.absent);
    XCTAssertEqual(set.valuesKind, CSTagValuesKindOneOf);
    XCTAssertEqualObjects(set.values, (@[@"a", @"b"]));
    // One value is the single form it always was.
    XCTAssertEqualObjects([Parse(@"t:x=a") getTag:@"x"], [CSTagConstraint exact:@"a"]);
}

// TEST7225: A set of values refuses a value given twice, an empty member, a bare sigil or qualifier among its values, and `!` under a qualifier; a literal `|` is quoted
- (void)test7225_SetFormsRefused {
    for (NSString *text in @[@"t:x=a|a", @"t:x=a|!|!", @"t:x!=a|a"]) {
        XCTAssertEqual(ErrorCodeOf(text), CSTaggedUrnErrorDuplicateValue, @"%@", text);
    }
    for (NSString *text in @[@"t:x=a|*", @"t:x=a|?", @"t:x=?a|b", @"t:x=a|!b", @"t:x!=a|!", @"t:x?=a|!"]) {
        XCTAssertEqual(ErrorCodeOf(text), CSTaggedUrnErrorInvalidCharacter, @"%@", text);
    }
    for (NSString *text in @[@"t:x=a|", @"t:x=a||b", @"t:x=|a", @"t:x=!|!"]) {
        XCTAssertNotEqual(ErrorCodeOf(text), 0, @"%@ must be refused", text);
    }
    CSTaggedUrn *quoted = Parse(@"t:x=\"a|b\"");
    XCTAssertEqualObjects([quoted getTag:@"x"], [CSTagConstraint exact:@"a|b"]);
    XCTAssertEqualObjects([quoted toString], @"t:x=\"a|b\"");
}

// TEST7226: The bound of several URNs is exact per key: png and jpeg are bound by ext=jpeg|png, a value and its absence by ext=v|!, and a value and any value by ext
- (void)test7226_BoundIsExactPerKey {
    NSString *(^bound)(NSArray<NSString *> *) = ^NSString *(NSArray<NSString *> *strings) {
        NSMutableArray<CSTaggedUrn *> *urns = [NSMutableArray array];
        for (NSString *s in strings) [urns addObject:Parse(s)];
        return [[CSTaggedUrn leastUpperBoundWithPrefix:@"media" urns:urns error:nil] toString];
    };
    XCTAssertEqualObjects(bound(@[@"media:ext=png", @"media:ext=jpeg"]), @"media:ext=jpeg|png");
    XCTAssertEqualObjects(bound(@[@"media:ext=png", @"media:!ext"]), @"media:ext=png|!");
    XCTAssertEqualObjects(bound(@[@"media:ext=png", @"media:ext"]), @"media:ext");
    XCTAssertEqualObjects(bound(@[@"media:ext=a|b", @"media:ext=b|c"]), @"media:ext=a|b|c");
    XCTAssertEqualObjects(bound(@[@"media:ext!=a", @"media:ext=a"]), @"media:ext");
}

// TEST7227: A set scores by what it allows — two or more values 3, absence and some values 1 — and narrowing never lowers a score, though two on one chain can tie
- (void)test7227_SetScores {
    XCTAssertEqual([Parse(@"t:x=a|b") specificity], 3);
    XCTAssertEqual([Parse(@"t:x!=a|b") specificity], 3);
    XCTAssertEqual([Parse(@"t:x?=a|b") specificity], 1);
    XCTAssertEqual([Parse(@"t:x=a|!") specificity], 1);
    XCTAssertEqual([Parse(@"t:x=a|b|c") specificity], 3);
    XCTAssertGreaterThanOrEqual([Parse(@"t:x=a|b") specificity], [Parse(@"t:x") specificity]);

    NSUInteger absent = 0, exact = 0, presentNot = 0, present = 0, optionalNot = 0;
    [Parse(@"t:x=a|b;y=a|!;z") specificityTupleMustNotHave:&absent
                                                       exact:&exact
                                             presentNotValue:&presentNot
                                                 mustHaveAny:&present
                                            absentOrNotValue:&optionalNot];
    XCTAssertEqual(absent, 0);
    XCTAssertEqual(exact, 0);
    XCTAssertEqual(presentNot, 1);
    XCTAssertEqual(present, 1);
    XCTAssertEqual(optionalNot, 1);
}

@end
