from collections import Counter
from functools import reduce
from operator import mul

with open("input") as f:
    raw_input = f.read()


def parse(raw_input: str) -> list[int]:
    return [int(line.strip()) for line in raw_input.strip().splitlines()]

data = parse(raw_input)
common_ids = [x for x, y in Counter(data).most_common()[-3:]]
print(reduce(mul, common_ids))

