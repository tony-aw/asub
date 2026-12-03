

#' @keywords internal
#' @noRd
.ci_margin <- function(
    x.dim, x.dimnames, slice, margin, use, chkdup, uniquely_named, .abortcall
  ) {
  
  if(is.null(x.dim)) {
    stop(simpleError("`x` has no dimensions", call = .abortcall))
  }
  
  n.slice <- length(slice)
  
  
  if(n.slice == 0L) {
    return(tci_zerolen(x.dim[margin], use))
  }
  
  if(is.formula(slice)) {
    slice <- tci_formula(slice, margin, x.dim[margin], x.dimnames[[margin]], NULL, .abortcall)
  }
  
  if(is.atomic(slice)) {
    dlen <- x.dim[margin]
    dnames <- x.dimnames[[margin]]
    return(tci_atomic(slice, dlen, dnames, use, chkdup, uniquely_named, .abortcall))
  }
  
  .indx_stop(.abortcall)
}

#' @keywords internal
#' @noRd
.ci_ss.atomic <- function(
    x.dim, x.dimnames, s, d, use, chkdup, uniquely_named, .abortcall
) {
  
  if(is.list(s)) {
    s <- s[[1]]
  }
  
  if(length(x.dim) == 1L) {
    lst <- list(.ci_margin(
      x.dim, x.dimnames, s, 1L, use, chkdup, uniquely_named = FALSE, .abortcall
    ))
  }
  else {
    lst <- lapply(x.dim, \(y) seq_len(y) ) # create list of ALTREP compact integers
    for(i in seq_along(d)) {
      iD <- d[i]
      lst[[iD]] <- .ci_margin(
        x.dim, x.dimnames, s, iD, use[i], chkdup, uniquely_named = FALSE, .abortcall
      )
    }
    
  }
  
  return(lst)
}



#' @keywords internal
#' @noRd
.ci_ss0 <- function(
    x.dim, x.dimnames, s, d, use, chkdup, uniquely_named, .abortcall
) {
  
  s <- .ci_ss_make_sub(s, d)
  
  lst <- lapply(x.dim, \(y) seq_len(y) ) # create list of ALTREP compact integers
  for(i in seq_along(d)) {
    iD <- d[i]
    lst[[iD]] <- as.integer(.ci_margin(
      x.dim, x.dimnames, s[[i]], iD, use[i], chkdup, uniquely_named = FALSE, .abortcall
    ))
  }
  
  return(lst)
}




#' @keywords internal
#' @noRd
.ci_ss_make_sub <- function(s, d) {
  if(is.list(s) && length(s) == 1L && length(d) != 1L) {
    s <- rep(s, length(d))
  }
  return(s)
}



#' @keywords internal
#' @noRd
.ci_ss_check <- function(x.dim, x.dimnames, s, d, ndim, .abortcall) {
  
  # check `use`:
  if(length(d) == 0L) {
    stop(simpleError("length(use) == 0L has not been captured", call = .abortcall))
  }
  if(!is.numeric(d)) {
    stop(simpleError("`use` must be a integer vector", call = .abortcall))
  }
  if(.any_badindx(as.integer(d), ndim)) {
    stop(simpleError("`use` out of range", call = .abortcall))
  }
  if(anyDuplicated(d)) {
    stop(simpleError("`use` cannot have duplicate values", call = .abortcall))
  }
  
  # check `s`:
  if(is.list(s)) {
    badlen <- length(s) != 1L && length(s) != length(d)
    if(badlen) {
      stop(simpleError("if `s` is a list, `length(s)` must be 1 or equal to `length(use)`", call = .abortcall))
    }
  }
  
  
}

