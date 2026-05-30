= 1514

== Условие

#text(size: 1.2em, weight: "bold")[*Path with Maximum Probability*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FAC31D"), size: .75em)[Medium]
)

You are given an undirected weighted graph of n nodes (0-indexed), a list of edges where each edge connects nodes `a` and `b` with success probability `succProb[a]`, a start node and an end node. The probability of a path is the product of the probabilities along its edges. Return the maximum probability of reaching the end from the start, or 0 if no path exists.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    Неориентированный взвешенный граф, рёбра — вероятности успеха. Найти максимальную вероятность пути от start до end.
  ]
)

== Решение

Это вариация Дейкстры на максимум. Вместо расстояния храним максимальную вероятность добраться до вершины. Используем max-heap: на каждом шаге достаём вершину с наибольшей текущей вероятностью. Если она уже лучше, чем сохранённая — пропускаем (стандартная оптимизация). Иначе релаксируем соседей: `newProb = curProb * w`, если `newProb > best[neighbor]`, обновляем и кладём в кучу. При извлечении `end_node` можно сразу вернуть ответ — первый раз он будет максимальным.

При решении так же применялось CSR

Сложность: $O((n + m) log n)$ времени, $O(n + m)$ памяти.

=== Алгоритм

- $1$: $"dist"["start"] = 1$, $"dist"[*] = 0$, max-heap: $(1, "start")$
- $2$: Пока куча не пуста: извлекаем $u$ с макс. $"dist"[u]$
- $3$: Для каждого соседа $v$: если $"dist"[u] \cdot w > "dist"[v]$ — обновляем
- $4$: Ответ: $"dist"["end"]$

===

#align(center)[
  #image("1514.png", height: 19em)
]
