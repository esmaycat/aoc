# AOC Day 3 – expect input on stdin

from collections import defaultdict

grid = defaultdict(
    str, 
    {(x, y): c for y, ln in enumerate(open(0)) for x, c in enumerate(ln)}
)

width, height = [*grid][-1] # rely on trailing newline :)

p1 = p2 = 0

for (x, y), c in [*grid.items()]:
    if c != "#":
        continue
    
    for dx in range(1, width - x):
        for dy in range(height - y):
            if (
                grid[x + dx, y + dy]
                == grid[x - dy, y + dx]
                == grid[x - dy + dx, y + dx + dy]
                == "#"
            ):
                p1 += dy == 0
                p2 += 1

print(p1) # Part 1 
print(p2) # Part 2