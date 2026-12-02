= Advent of Code 2026 -- Day 1

#let ids = read("input.txt").split("\n")
#let counts = (:)
#for id in ids {
    counts.insert(id, 1 + counts.at(id, default: 0))
}
#let sorted_ids = counts.keys().sorted(key: it => counts.at(it))
#let most_common = sorted_ids.slice(-3)
Part 1: #raw(str(most_common.map(int).product()))

#let least_common = sorted_ids.slice(0, 3)
Part 2: #raw(str(least_common.map(int).product()))