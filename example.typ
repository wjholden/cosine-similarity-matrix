#import "cosine-similarity-matrix.typ": cs, csmgram, dot, norm, standardize_vector

= Cosine Similarity Matrix

Norm of $vec(1, 2, 3)$ is #norm((1, 2, 3)).

Dot product of $vec(1, 2, 3)$ and $vec(4, 5, 6)$ is #dot((1, 2, 3), (4, 5, 6)).

$cos(Theta)$ between $vec(1, 2, 3)$ and $vec(4, 5, 6)$ is #cs((1, 2, 3), (4, 5, 6)).

Cosine similarity matrix for $bold(a) = vec(1, 2, 3)$, $bold(b) = vec(4, 5, 6)$, and $bold(c) = vec(-7, 8, -9)$, $bold(d) = vec(1, -4, 1)$, and $bold(e) = vec(1, 2, -3)$ is:

#let labels = ($bold(a)$, $bold(b)$, $bold(c)$, $bold(d)$, $bold(e)$)
#let vectors = ((1, 2, 3), (4, 5, 6), (-7, 8, -9), (1, -4, 1), (1, 2, -3))

#figure(
  csmgram(
    ($bold(a)$, $bold(b)$, $bold(c)$, $bold(d)$, $bold(e)$),
    (1, 2, 3),
    (4, 5, 6),
    (-7, 8, -9),
    (1, -4, 1),
    (1, 2, -3),
  ),
)<fig:cosine-similarity>

#figure(
  csmgram(
    labels,
    ..vectors,
  ),
  caption: [Blue shows similarity, red shows distance.],
)

What happens when you standardize the values?

#figure(
  csmgram(labels, ..standardize_vector(..vectors)),
  caption: [The result is very different when we standardize the vectors.
    This is same operation as `scale` in R, where we subtract the mean and divide by the standard deviation.],
)
