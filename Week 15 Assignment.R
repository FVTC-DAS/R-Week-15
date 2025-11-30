# Week 15 Assignment: Shadow Prices & Optimization with lpSolve
# Student: [Your Name Here]
#
# Scenario:
# FunToys must produce Cars, Animals, and Robots for Christmas orders.
# It can operate three factories: A, B, and C.
#
# Let:
#   x1 = number of days Factory A operates
#   x2 = number of days Factory B operates
#   x3 = number of days Factory C operates
#
# Your tasks:
#   - Formulate the objective.in vector
#   - Build the const.mat matrix (3 constraints for part b; 4 constraints for part c)
#   - Define const.dir and const.rhs
#   - Solve using lp()
#   - Print the optimal solution, objective value, binding constraints, and shadow prices
#
# NOTE:
# Replace ? with the appropriate numeric values from the scenario.
# Do NOT change variable names x1, x2, x3.

library(lpSolve)

# --------------------------------------------------------------------
# Part (b) – Base Model
# --------------------------------------------------------------------
# TODO: Define objective.in
# Minimize total cost: ?*x1 + ?*x2 + ?*x3
objective.in <- c(
  # cost of Factory A,
  # cost of Factory B,
  # cost of Factory C
)

# TODO: Build const.mat for meeting product requirements
# Each row is a constraint; columns are x1, x2, x3.
# Constraint 1: Cars produced >= required amount
# Constraint 2: Animals produced >= required amount
# Constraint 3: Robots produced >= required amount

const.mat <- matrix(
  c(
    # Constraint 1: car production coefficients
    # ? , ? , ? ,
    
    # Constraint 2: animals
    # ? , ? , ? ,
    
    # Constraint 3: robots
    # ? , ? , ?
  ),
  nrow = 3,
  byrow = TRUE
)

# TODO: Directions
const.dir <- c(
  # ">=", ">=", ">="
)

# TODO: RHS (cars, animals, robots)
const.rhs <- c(
  # ?, ?, ?
)

# Solve base model
solution_b <- lp(
  direction   = "min",
  objective.in = objective.in,
  const.mat    = const.mat,
  const.dir    = const.dir,
  const.rhs    = const.rhs,
  compute.sens = TRUE
)

# Print outputs
solution_b
solution_b$solution
solution_b$objval


# --------------------------------------------------------------------
# Part (c) – Add total calendar day constraint
# --------------------------------------------------------------------
# TODO: Extend const.mat, const.dir, const.rhs
# New constraint:
# x1 + x2 + x3 <= 60

const.mat_c <- rbind(
  const.mat,
  c(
    # ?, ?, ?
  )
)

const.dir_c <- c(
  const.dir,
  # "<="
)

const.rhs_c <- c(
  const.rhs,
  # 60
)

solution_c <- lp(
  direction   = "min",
  objective.in = objective.in,
  const.mat    = const.mat_c,
  const.dir    = const.dir_c,
  const.rhs    = const.rhs_c,
  compute.sens = TRUE
)

# Print outputs
solution_c
solution_c$solution
solution_c$objval

# Shadow prices
solution_c$duals
solution_c$duals.from
solution_c$duals.to
