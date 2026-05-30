= 2699

== Условие

#text(size: 1.2em, weight: "bold")[*Modify Graph Edge Weights*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FF375F"), size: .75em)[Hard]
)

You are given an undirected weighted connected graph with `n` nodes labeled from 0 to n - 1, and an array `edges` where `edges[i] = [ui, vi, wi]`. Some edge weights are $-1$ (you can set them to any positive integer). Given `source`, `destination`, and `target`, modify the graph so that the shortest distance from `source` to `destination` equals `target`. Return the modified edges (with $-1$ replaced) or an empty array if impossible.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    Неориентированный граф, часть рёбер с весом -1 (можно задать любое положительное). Подобрать веса так, чтобы кратчайшее расстояние от source до destination стало равно target.
  ]
)

== Решение

Строим граф из фиксированных рёбер ($w > 0$), $-1$ рёбра игнорируем. Запускаем Дейкстру из source:

- $"dist"["dest"] < "target"$ — решения нет (добавление рёбер лишь уменьшает расстояние, а оно уже меньше target).
- $"dist"["dest"] = "target"$ — назначаем всем $-1$ рёбрам вес $oo$, возвращаем.
- $"dist"["dest"] > "target"$ — нужно подобрать веса $-1$ рёбер.

=== 

#text(size: 0.9em)[
Наивный подход: для каждого $-1$ ребра — добавить в граф с весом $1$, перезапустить Дейкстру с нуля ($O(k (n + m) log n)$).

Оптимизация: массив $"dist"[]$ не сбрасывается между итерациями. При добавлении ребра $(u, v, 1)$:

- Проверяем, улучшает ли оно $"dist"[u]$ или $"dist"[v]$:
  $"dist"[u] + 1 < "dist"[v]$ или $"dist"[v] + 1 < "dist"[u]$
- Если да — обновляем и пушим улучшенную вершину в приоритетную очередь (которая уже содержит записи с предыдущих итераций).
- Продолжаем релаксацию как в обычной Дейкстре; устаревшие записи из очереди отфильтровываются по $d != "dist"[x]$.

Если ребро не улучшает расстояния — перезапуска не происходит (очередь пуста, либо содержит только устаревшие записи).

Когда $"dist"["dest"] <= "target"$ — увеличиваем вес текущего ребра на $"target" - "dist"["dest"]$ (путь через него становится ровно target), все оставшиеся $-1$ рёбра получают $oo$.

Сложность: $O((n + m) log n + k "deg")$ в среднем, где $"deg"$ — степень затронутых вершин. На практике около одной полной Дейкстры.
]

=== Алгоритм

- $1$: Строим граф из фиксированных рёбер, Дейкстра из $"source"$
- $2$: Если $"dist"["dest"] = "target"$: $-1$ рёбрам $oo$, возвращаем
- $3$: Иначе: добавляем $-1$ рёбра по одному с весом $1$, релаксируем
- $4$: Когда $"dist"["dest"] <= "target"$: вес ребра $+= "target" - "dist"["dest"]$
- $5$: Остальным $-1$ рёбрам: $oo$

===
#grid(
  columns: (1fr, 1fr),
  row-gutter: 1em,
  column-gutter: 1em,
  align: center,
  text()[В лоб],
  text()[С сохранением результата],
  image("2699_stupid.png"),
  image("2699.png")
)
