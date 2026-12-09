from itertools import product, cycle, islice
from collections import Counter
from fnmatch import fnmatch

with open("input.txt") as f:
    puzzle_input = f.read()

A = "roygbv"

def find_program(line: str) -> str:
    for i in range(1, len(line)+1):
        if i < len(Counter(line.replace("?", ""))):
            continue
        for t in product(*[A]*i):
            if fnmatch("".join(islice(cycle(t), 0, len(line))), line):
                return "".join(t)
    
print(len(find_program(puzzle_input.replace("\n", ""))))
