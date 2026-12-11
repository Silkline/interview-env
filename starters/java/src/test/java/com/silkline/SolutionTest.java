package com.silkline;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class SolutionTest {
    @Test
    void addsTwoNumbers() {
        assertEquals(5, Solution.add(2, 3));
    }
}
