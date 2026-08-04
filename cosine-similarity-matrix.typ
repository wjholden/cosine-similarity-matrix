#let norm(a) = {
  let ss = 0
  for ai in a {
    ss += calc.pow(ai, 2)
  }
  calc.sqrt(ss)
}

#let dot(a, b) = {
  assert(a.len() == b.len())
  let total = 0
  for (ai, bi) in a.zip(b) {
    total += ai * bi
  }
  total
}

#let cs(a, b) = {
  dot(a, b) / (norm(a) * norm(b))
}

#let standardize_vector(..x) = {
  let x = x.pos() // change arguments to array of arrays
  let m = x.at(0).len() // number of components in each column
  let n = x.len() // number of columns

  let means = (0,) * m
  for i in range(m) {
    for j in range(n) {
      means.at(i) += x.at(j).at(i) / n
    }
  }

  let stddevs = (0,) * m
  for i in range(m) {
    for j in range(n) {
      stddevs.at(i) += calc.pow(means.at(i) - x.at(j).at(i), 2) / (n - 1)
    }
    stddevs.at(i) = calc.sqrt(stddevs.at(i))
  }

  for i in range(m) {
    for j in range(n) {
      x.at(j).at(i) = (x.at(j).at(i) - means.at(i)) / stddevs.at(i)
    }
  }

  return x
}

#let csmgram(labels, ..x) = {
  let x = x.pos()
  let n = labels.len()

  assert(labels.len() == x.len(), message: "Each input vector must have a corresponding label.")

  let m = x.at(0).len()

  for xi in x {
    assert(xi.len() == m, message: "All vectors must have the same length.")
  }

  let similarities = (grid.cell([]),)
  for label in labels {
    similarities.push(grid.cell(label))
  }
  for i in range(n) {
    similarities.push(grid.cell(labels.at(i)))
    for j in range(n) {
      let val = calc.round(cs(x.at(i), x.at(j)), digits: 4)
      let color = if val > 0 {
        blue
      } else {
        red
      }
      similarities.push(grid.cell(
        fill: color.lighten(100% * (1 - calc.abs(val))),
        [#val],
      ))
    }
  }

  grid(
    columns: n + 1,
    inset: 1em,
    ..similarities
  )
}
