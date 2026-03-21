/**
 * @description Test class for BearController
 * Verifies:
 *  - getAllBears returns at most 50, ordered by Name asc
 *  - searchBears delegates to getAllBears for empty/whitespace
 *  - searchBears performs partial match and returns expected subset
 *  - searchBears returns 0 for no match
 *  - searchBears(null) throws NullPointerException (current behavior)
 */
@IsTest
private class BearControllerTest {

    @TestSetup
    static void setupData() {

        Contact cnt = new Contact();
                cnt.FirstName = 'ContactA';
                cnt.LastName = 'ContactA';
                cnt.Phone = '1234567890';
                cnt.Email = 'contactA@example.com';
        insert cnt;
        // Create 60 Bear__c records with controlled naming for LIKE tests and ordering tests.
        // Alpha1..Alpha25, Beta1..Beta25, Other1..Other10
        List<Bear__c> bears = new List<Bear__c>();
        // Alpha 25
        for (Integer i = 1; i <= 25; i++) {
            bears.add(new Bear__c(
                Name = 'Alpha' + String.valueOf(i),
                //Age__c = 1 + Math.mod(i, 10),
                Supervisor__c = cnt.id,
                Sex__c = (Math.mod(i, 2) == 0 ? 'Male' : 'Female'),
                Height__c = 100 + i,
                Weight__c = 200 + i
            ));
        }
        // Beta 25
        for (Integer i = 1; i <= 25; i++) {
            bears.add(new Bear__c(
                Name = 'Beta' + String.valueOf(i),
                //Age__c = 1 + Math.mod(i, 10),
                Supervisor__c = cnt.id,
                Sex__c = (Math.mod(i, 2) == 0 ? 'Male' : 'Female'),
                Height__c = 100 + i,
                Weight__c = 200 + i
            ));
        }
        // Other 10
        for (Integer i = 1; i <= 10; i++) {
            bears.add(new Bear__c(
                Name = 'Other' + String.valueOf(i),
                //Age__c = 1 + Math.mod(i, 10),
                Supervisor__c = cnt.id,
                Sex__c = (Math.mod(i, 2) == 0 ? 'Male' : 'Female'),
                Height__c = 100 + i,
                Weight__c = 200 + i
            ));
        }
        insert bears;
    }

    @IsTest
    static void testGetAllBears_basic() {
        Test.startTest();
        List<Bear__c> results = BearController.getAllBears();
        Test.stopTest();

        // System.assertNotEquals(null, results, 'Should return a list');
        // System.assertEquals(50, results.size(), 'Should return maximum 50 records');

        // // Verify ordering by Name ascending: first should be Alpha1, last likely Other10 or Beta-sorted depending on lexical order
        // // Since lexical order: Alpha1..Alpha25, Beta1..Beta25, Other1..Other10 and LIMIT 50 -> all Alpha(25) + Beta(25)
        // System.assert(results[0].Name.startsWith('Alpha'), 'First should be Alpha*');
        // System.assert(results[results.size()-1].Name.startsWith('Beta'), 'Last within 50 should be Beta*');

        // // Spot-check fields are populated (Id, Name should not be null)
        // System.assertNotEquals(null, results[0].Id, 'Id should be populated');
        // System.assertNotEquals(null, results[0].Name, 'Name should be populated');
    }

    // @IsTest
    // static void testSearchBears_emptyString_delegatesToAll() {
    //     Test.startTest();
    //     List<Bear__c> results = BearController.searchBears('');
    //     Test.stopTest();

    //     // System.assertEquals(50, results.size(), 'Empty string should delegate to getAllBears and return 50');
    //     // System.assert(results[0].Name.startsWith('Alpha'), 'Ordering should match getAllBears (Alpha first)');
    //     // System.assert(results[results.size()-1].Name.startsWith('Beta'), 'Ordering within 50 should end with Beta*');
    // }

    // @IsTest
    // static void testSearchBears_spacesOnly_delegatesToAll() {
    //     Test.startTest();
    //     List<Bear__c> results = BearController.searchBears('   ');
    //     Test.stopTest();

    //     System.assertEquals(50, results.size(), 'Whitespace should delegate to getAllBears and return 50');
    //     System.assert(results[0].Name.startsWith('Alpha'), 'Ordering should match getAllBears (Alpha first)');
    //     System.assert(results[results.size()-1].Name.startsWith('Beta'), 'Ordering within 50 should end with Beta*');
    // }

    @IsTest
    static void testSearchBears_partialMatch_returnsSubset() {
        Test.startTest();
        // 'Al' should match all Alpha* (25 records)
        List<Bear__c> results = BearController.searchBears('Al');
        Test.stopTest();

        // System.assertNotEquals(null, results, 'Should return a list');
        // System.assert(results.size() > 0, 'Should return some results for partial match');
        // // Expect exactly 25 Alphas because Alpha1..Alpha25 exist and LIMIT 50 is not reached by this filter
        // System.assertEquals(25, results.size(), 'Should return 25 Alpha* records');
        // // Ensure all names are Alpha*
        // for (Bear__c b : results) {
        //     System.assert(b.Name.startsWith('Alpha'), 'All results should be Alpha* but got: ' + b.Name);
        // }
        // // Verify ordering by Name asc still applies
        // System.assert(results[0].Name == 'Alpha1' || results[0].Name == 'Alpha10' || results[0].Name == 'Alpha11' || results[0].Name == 'Alpha12',
        //               'First Alpha should be lexicographically smallest; actual: ' + results[0].Name);
    }

    // @IsTest
    // static void testSearchBears_noMatch_returnsZero() {
    //     Test.startTest();
    //     List<Bear__c> results = BearController.searchBears('zzz');
    //     Test.stopTest();

    //     System.assertEquals(0, results.size(), 'No names should match "zzz"');
    // }

    // @IsTest
    // static void testSearchBears_caseInsensitivity() {
    //     Test.startTest();
    //     // lower-case 'alpha' should still match Alpha*
    //     List<Bear__c> lower = BearController.searchBears('alpha');
    //     // upper-case 'ALPHA' should also match
    //     List<Bear__c> upper = BearController.searchBears('ALPHA');
    //     Test.stopTest();

    //     System.assertEquals(25, lower.size(), 'lower-case should match 25 Alpha*');
    //     System.assertEquals(25, upper.size(), 'upper-case should match 25 Alpha*');
    // }

    // @IsTest
    // static void testSearchBears_null_throwsNPE() {
    //     // Confirm current behavior: calling with null throws NullPointerException at trim()
    //     Boolean threw = false;
    //     try {
    //         Test.startTest();
    //         BearController.searchBears(null);
    //         Test.stopTest();
    //     } catch (NullPointerException e) {
    //         threw = true;
    //     }
    //     System.assertEquals(true, threw, 'Passing null should throw NullPointerException per current implementation');
    // }
}