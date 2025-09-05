@isTest
public class SampleClassTest {

    @isTest
    static void testAddNumbers() {
        // Arrange
        SampleClass sampleObj = new SampleClass();
        Integer num1 = 5;
        Integer num2 = 10;

        // Act
        Integer result = sampleObj.addNumbers(num1, num2);

        // Assert
        System.assertEquals(15, result, 'Addition did not produce the expected result. for the file changes');
    }


}