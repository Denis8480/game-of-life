# Conway's Game of Life

A Game of Life simulator in standard C, with no external libraries. University project that goes beyond the basic simulation: it stores only what changes between generations, explores a tree of possible evolutions and analyses living cells as a graph.

## Tasks

The first number in the input file selects the task:

| Task | What it does | Data structure |
| --- | --- | --- |
| 1 | Simulates `K` generations with the classic rules | Dynamic matrix |
| 2 | Saves only the cells that change between generations | Stack of sorted linked lists |
| 3 | Builds a binary tree of evolutions, `K` levels deep. Left: a cell with exactly 2 neighbours becomes alive. Right: the classic rules | Binary tree |
| 4 | For every grid in the tree, searches for a long chain of adjacent living cells in each group | Graph (adjacency matrix), DFS |

## Build and run

```
make
./game_of_life InputData/data1.in result.out
make test
```

`make test` compares the results with `RefData`; `make check1` to `make check4` test one task.

**Status:** tests 1-15 (tasks 1-3) pass. Task 4 uses a greedy search, so it does not always find the longest chain, and tests 16-20 do not match the reference yet.

## Input format

```
T
N M
K
+++++
+X+++
+XX++
```

`T` is the task, `N` and `M` the grid size, `K` the number of generations or the depth of the tree. `X` is a living cell, `+` a dead one.

## Animation

Open `Site_animation/index.html` in a browser and load output files from task 1 to watch the generations and compare two results side by side.

## Files

- `task1.c`: all four tasks
- `InputData/`, `RefData/`: test inputs and expected results
- `Site_animation/`: the browser animation

## Author

David Denis Emanoil
