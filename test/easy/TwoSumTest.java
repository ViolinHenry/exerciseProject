package easy;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertArrayEquals;

public class TwoSumTest {

    @Test
    public void testTwoSum() {
        twoSum solver = new twoSum();
        int[] numbers = {2, 7, 11, 15};
        int target = 9;
        int[] expected = {1, 2};
        int[] result = solver.twoSum(numbers, target);
        assertArrayEquals(expected, result);
    }
    
    @Test
    public void testTwoSumNoSolution() {
        twoSum solver = new twoSum();
        int[] numbers = {2, 7, 11, 15};
        int target = 100;
        int[] result = solver.twoSum(numbers, target);
        // Based on code reading: returns null if not found
        // However, Assertions.assertNull(result) would be better
        // but let's just check if it is null or handle it.
        // The code returns null.
        if (result != null) {
            throw new AssertionError("Expected null but got " + java.util.Arrays.toString(result));
        }
    }
}
