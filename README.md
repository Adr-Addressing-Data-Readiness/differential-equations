# Differential Equations

Living textbook for MATH 311 and MATH 321, Trinity Western University.
Site: https://datamath.ca/differential-equations

- `chapters/`: one page per chapter (Quarto Markdown)
- `calculators/base.html`: the base calculator, one offline file
- `examples/`: pieces from the class
- `contribute/`: how to send something in
- `_extensions/calc/`: puts a calculator in a page, for example `{{< calc tool="slope" f="y^2" ic="0,1" >}}`

Every change merged into `main` rebuilds and publishes the site. To build it on your own computer, install Quarto 1.11.10 or later and run `quarto preview`.
