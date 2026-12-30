CC = gcc
CFLAGS = -Wall -Wextra -O2
BIN = game_of_life

.PHONY: all test check1 check2 check3 check4 clean

all: $(BIN)

$(BIN): task1.c
	$(CC) $(CFLAGS) $< -o $@

# Runs the given test numbers and compares the results with RefData
define run_tests
	@mkdir -p out; for i in $(1); do \
		./$(BIN) InputData/data$$i.in out/data$$i.out; \
		if diff -q -b -B out/data$$i.out RefData/data$$i.ref > /dev/null; \
		then echo "test $$i: OK"; else echo "test $$i: DIFFERENT"; fi; \
	done
endef

test: check1 check2 check3 check4

check1: all
	$(call run_tests,1 2 3 4 5)

check2: all
	$(call run_tests,6 7 8 9 10)

check3: all
	$(call run_tests,11 12 13 14 15)

check4: all
	$(call run_tests,16 17 18 19 20)

clean:
	rm -rf $(BIN) out
