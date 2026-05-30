= 3243

== Условие

#text(size: 1.2em, weight: "bold")[*Shortest Distance After Road Addition Queries I*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FAC31D"), size: .75em)[Medium]
)

There are n cities numbered from 0 to n - 1. Initially, there is a directed road from city i to city i + 1 for all 0 <= i < n - 1.

You are given an array queries where queries[i] = [u_i, v_i] represents adding a directed road from city u_i to city v_i.

After each query, find the length of the shortest path from city 0 to city n - 1. Return an array answer where answer[i] is the answer to the i-th query.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    DAG: базовые рёбра i → i+1, добавляются запросы u → v. После каждого запроса найти кратчайший путь от 0 до n-1.
  ]
)

== Решение

Граф является DAG (все рёбра направлены от меньшего номера к большему). Поддерживаем массив $"dist"[i]$ --- кратчайшее расстояние от $0$ до $i$. Изначально $"dist"[i] = i$, так как базовые рёбра $i -> i+1$ образуют путь длины $i$.

При добавлении ребра $(u, v)$: если $"dist"[u] + 1 < "dist"[v]$, то ребро даёт сокращение пути. Обновляем $"dist"[v]$ и распространяем улучшение вперёд через очередь. Для каждого узла $i$ из очереди проверяем базовое ребро $i -> i+1$ и все добавленные ранее рёбра из $i$. Если какое-то из них даёт более короткий путь, обновляем $"dist"["target"]$ и добавляем цель в очередь.

Распространение через очередь обрабатывает только те узлы, расстояние до которых реально уменьшилось, что на практике значительно ускоряет работу.

Сложность: $O(q dot (n + q))$, $O(n)$ памяти.

=== Алгоритм

- $1$: Изначально $"dist"[i] = i$ (путь $0 -> 1 -> ... -> i$)
- $2$: При добавлении ребра $(u, v)$: если $"dist"[u] + 1 < "dist"[v]$ — обновляем
- $3$: Распространяем улучшение через очередь по всем исходящим рёбрам
- $4$: Ответ: $"dist"[n-1]$

==
#align(center)[
  #image("3243.png", height: 19em)
]
