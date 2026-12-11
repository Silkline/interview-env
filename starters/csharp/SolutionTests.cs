using Xunit;

namespace Solution;

public class SolutionTests
{
    [Fact]
    public void AddsTwoNumbers()
    {
        Assert.Equal(5, Calculator.Add(2, 3));
    }
}
