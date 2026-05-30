= 2374

== Условие

#text(size: 1.2em, weight: "bold")[*Node With Highest Edge Score*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FAC31D"), size: .75em)[Medium]
)

You are given a graph with `n` nodes labeled from 0 to `n - 1`, represented by an array `edges` where `edges[i]` is the destination node of the directed edge from node `i`. The edge score of a node is defined as the sum of the labels of all nodes that have an edge pointing to it. Return the node with the highest edge score. If there is a tie, return the node with the smallest index.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    Функциональный граф. Ребро $i -> t$ добавляет $i$ к счёту $t$. Найти вершину с максимальным счётом, при равенстве — с минимальным индексом.
  ]
)

== Решение

Граф функциональный — каждая вершина имеет ровно одно исходящее ребро. Задача сводится к подсчёту взвешенной полустепени захода: каждое ребро $i -> t$ добавляет вес $i$ в счёт вершины $t$.

Алгоритм за один проход аккумулирует веса в массив размера $n$ (32-битного int — достаточно, так как максимальная сумма $n(n-1)/2$ при $n <= 10^5$ не превышает лимита 32-битного знакового типа). Вторым проходом находим максимум — линейный поиск с выбором наименьшего индекса при равных значениях.

Сложность: $O(n)$ времени, $O(n)$ памяти.

=== Алгоритм

- $1$: $"score"[t] += i$ для каждого ребра $i -> t$
- $2$: Находим вершину с макс. $"score"$ (при равенстве — меньший индекс)
- $3$: Ответ: вершина с максимальным счётом

===

#align(center)[
  #image("2374.png", height: 19em)
]
