= 947

== Условие

#text(size: 1.2em, weight: "bold")[*Most Stones Removed with Same Row or Column*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FAC31D"), size: .75em)[Medium]
)

On a 2D plane, we place n stones at some integer coordinate points. Each coordinate point may have at most one stone.

A stone can be removed if it shares either the same row or the same column as another stone that has not been removed.

Given an array stones of length n where stones[i] = [xi, yi] represents the location of the ith stone, return the largest possible number of stones that can be removed.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    Камни на плоскости. Камень можно удалить, если он делит строку или столбец с другим. Найти максимальное число камней, которое можно убрать.
  ]
)

== Решения

Будем рассматривать каждую строчку и каждый столбец как отдельную вершину. Тогда камень на координатах $(x_i, y_j)$ будет являться ребром между $i$-й строкой и $j$-м столбцом. Тогда ответом будет $t o t a l - c o m p o n e n t \_ c o u n t$, где $t o t a l$ ---  общее количество камней, а $c o m p o n e n t \_ c o u n t$ --- количество компонент связностей.

Задача сводится к нахождению количеств компонент связности. Можно находить их либо при помощи DFS, либо при помощи DSU. 
- Решение с DSU имеет сложность $O(n)$ по времени исполнения и $O(k)$ по памяти, где $k$ --- размерность координатной сетки.
- Решение с DFS имеет сложность $O(n^2)$ по времени исполнения и $O(n)$ памяти.

Количество камней на порядок меньше чем размерность координатной сетки, следовательно не будет существовать универсального решения.

=== Алгоритм

- $1$: Для каждого камня $(x, y)$: $"union"(x, \~y)$
- $2$: Считаем количество различных корней среди строк и столбцов через $"find"$
- $3$: Ответ: $n - c$, где $c$ — число компонент связности

=== DSU

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1em,
  column-gutter: 1em,
  align: center,
  text()[Просто DSU],
  text()[DSU на unordered_map],
  image("947_fast1.png"),
  image("947_fast2.png")
)

=== DFS

#align(center)[
  #image("947_memory.png")
]
