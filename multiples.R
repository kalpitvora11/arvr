#Define a Function in a Script, source() It, and Print Multiples
print_multiples <- function(num, count = 10) {
  for (i in 1:count) {
    cat(num, "x", i, "=", num * i, "\n")
  }
}
