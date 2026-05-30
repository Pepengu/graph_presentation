= 2492

== Условие

#text(size: 1.2em, weight: "bold")[*Minimum Score of a Path Between Two Cities*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FAC31D"), size: .75em)[Medium]
)

You are given a positive integer `n`, and an array `roads` where `roads[i] = [ai, bi, distancei]`. The score of a path between two cities is defined as the minimum distance of a road in that path. Return the minimum possible score of a path between city $1$ and city $n$.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    Счёт пути = минимальный вес ребра на нём. Рёбра можно проходить многократно. Найти минимальный счёт пути между 1 и n — это минимальное ребро в их компоненте связности.
  ]
)

== Решение

Ключевое наблюдение: посещать вершины и рёбра можно многократно. Это значит, что если из $1$ достижимо ребро веса $w$, то существует путь $1 -> ... -> (u, v, w) -> ... -> n$, проходящий по этому ребру. Следовательно, минимальный счёт пути между $1$ и $n$ равен минимальному весу ребра в компоненте связности, содержащей обе вершины.

Достаточно запустить BFS из вершины $1$, обновляя минимум на каждом пройденном ребре. 

Сложность: $O(n + m)$ времени, $O(n + m)$ памяти.

=== Алгоритм

- $1$: Запускаем BFS из вершины $1$, обходим все достижимые вершины
- $2$: На каждом ребре обновляем минимум веса
- $3$: Ответ: минимальный вес ребра в компоненте связности $1$ и $n$

==

#align(center)[
   #image("2492.png", height: 19em)
]
