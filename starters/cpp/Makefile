CXX ?= g++
CXXFLAGS ?= -std=c++20 -Wall -Wextra -g

SRCS := $(filter-out solution_test.cpp,$(wildcard *.cpp))

build/solution_test: solution_test.cpp $(SRCS) $(wildcard *.h)
	mkdir -p build
	$(CXX) $(CXXFLAGS) -o $@ solution_test.cpp $(SRCS)

.PHONY: test clean
test: build/solution_test
	./build/solution_test

clean:
	rm -rf build
