#import "@preview/pepentation:0.2.0": *
#import "@preview/codly:1.3.0": *

#show: setup-presentation.with(
  title-slide: (
    enable: true,
    title: "Задачи Теории Графов",
    authors: ("Плотников Даниил 23.Б12-пу", ),
    institute: "Санкт-Петербургский Государственный Университет",
  ),
  footer: (
    enable: true,
    title: "Задачи ТГ",
    institute: "СПбГУ",
    authors: ("Плотников",),
  ),
  table-of-contents: "detailed",
  header: true,
  locale: "RU"
)

#show: codly-init.with()

#set image(height: 15em)
#show link: set text(blue)
#show link: underline

#include "947/947.typ"

#include "1042/1042.typ"

#include "1514/1514.typ"

#include "1584/1584.typ"

#include "2374/2374.typ"

#include "2492/2492.typ"

#include "3243/3243.typ"

#include "2097/2097.typ"

#include "2421/2421.typ"

#include "2699/2699.typ"
