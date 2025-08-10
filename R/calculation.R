#' assignment1
#'
#' Calculates mean and variance in C++ and R, printing all results.
#'
#' @param x A numeric vector of values. Must have at least 2 elements.
#' @return Invisibly returns a list with four calculated results:
#' \itemize{
#'   \item variance_cpp: variance from C++ function A
#'   \item mean_cpp: mean from C++ function B
#'   \item variance_r: variance from R
#'   \item mean_r: mean from R
#' }
#' @importFrom stats var
#' @export
#'
#' @examples
#' \dontrun{
#' analyze_data(c(0.1,0.2,0.3))
#' }
analyze_data <- function(x) {

    # C++ function A (variance)
    valA <- my_function_A(x)

    # C++ function B (mean)
    valB <- my_function_B(x)

    meanR <- mean(x)
    varR <- var(x)

    # Create Output
    print(paste("Function A Results: ",  valA))
    print(paste("Function B Results: ",  valB))
    print(paste("Mean: ",  meanR))
    print(paste("Variance: ",  varR))
    invisible(list(
        variance_cpp = valA,
        mean_cpp = valB,
        mean_r = meanR,
        variance_r = varR
    ))

}
