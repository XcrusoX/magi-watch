CXX ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wextra -Werror

all: magi-watch

magi-watch: main.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

test: magi-watch
	! ./magi-watch >/dev/null 2>&1

clean:
	rm -f magi-watch
