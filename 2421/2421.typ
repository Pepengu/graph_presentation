= 2421

== Условие

#text(size: 1.2em, weight: "bold")[*Number of Good Paths*]
#h(1fr)
#box(
  fill: rgb("#3C3C3C"),
  inset: (x: 10pt, y: 4pt),
  radius: 5pt,
  text(weight: "bold", fill: rgb("#FF375F"), size: .75em)[Hard]
)

You are given a tree with `n` nodes labeled from `0` to `n-1`, and an array `vals` where `vals[i]` is the value of node `i`. A path is good if the maximum value along the path equals the values of its two endpoints. Count the number of distinct good paths.

#place(
  bottom + left,
  box(width: 100%)[
    #place(dx: -2.5cm, line(length: 100% + 5cm))
    #v(0.5em)
    Дано дерево с n вершинами. Хороший путь — максимум на пути равен значениям обоих концов. Найти количество хороших путей.
  ]
)

== Решение

Обрабатываем вершины в порядке возрастания значений. Для каждого значения $v$ добавляем все рёбра, у которых оба конца $<= v$, объединяя компоненты. Вершины со значением $v$ в одной компоненте образуют хорошие пути.

Основные приёмы:

- *CSR* для графа: степени → префиксная сумма → плоский массив соседей
- *DSU* с одним массивом: $p[x] < 0$ для корней ( $-"size"$ ), иначе родитель
- *Сортировка вершин* по значению вместо `map<int, vector<int>>`
- *Переиспользуемый `vector` + sort* вместо `unordered_map` для подсчёта

=== Алгоритм

- $1$: Сортируем вершины по возрастанию $"val"$
- $2$: Для каждого $v$: добавляем рёбра с концами $<= v$, объединяем DSU
- $3$: В каждой компоненте считаем вершины со значением $v$: $c$, ответ $+= (c(c-1))/2 + c$
- $4$: Переходим к следующему значению

==

#align(center)[#image("2421.png", height: 18em)]
