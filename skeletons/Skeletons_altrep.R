################################################################################
# SET-UP ====

library(stringi)

types <- c("raw", "logical", "integer", "real", "complex", "string", "list")
Rtypes <- c("raw", "logical", "integer", "double", "complex", "character", "list")
typescalars <- c("Rbyte", "int", "int", "double", "Rcomplex", "SEXP", "SEXP")
typereturns <- c("(Rbyte) 0", "NA_LOGICAL", "NA_INTEGER", "NA_REAL", "{ .r = NA_REAL, .i = NA_REAL }", "NA_STRING", "R_NilValue")

################################################################################
# DEFINE ALTREPS ====


declare_classes <- stri_replace_all(
  rep("static R_altrep_class_t arrayshadow_alt<type>_class;", length(types)),
  types, fixed = "<type>"
) |> paste0(collapse = "\n")

cat(declare_classes)


template_elt <- "
static <typescalar> arrayshadow_alt<type>_elt(SEXP x, R_xlen_t i) {
  Rf_error(\"cannot read array shadows\");
  <typescalar> out = <typereturn>;
  return out;
}

"
elt_methods <- stri_replace_all(
  rep(template_elt, length(types)),
  types, fixed = "<type>"
)
elt_methods <- stri_replace_all(
  elt_methods,
  typescalars, fixed = "<typescalar>"
)
elt_methods <- stri_replace_all(
  elt_methods,
  typereturns, fixed = "<typereturn>"
)
elt_methods <- paste0(elt_methods, collapse = "\n")
cat(elt_methods)


template_initialize <- "
  // <type>
  arrayshadow_alt<type>_class = R_make_alt<type>_class(\"arrayshadow_alt<type>_class\", \"asub\", dll);
  R_set_altrep_Length_method(arrayshadow_alt<type>_class, shared_length);
  R_set_altvec_Dataptr_method(arrayshadow_alt<type>_class, shared_dataptr);
  R_set_altvec_Dataptr_or_null_method(arrayshadow_alt<type>_class, shared_dataptr_or_null);
  R_set_alt<type>_Elt_method(arrayshadow_alt<type>_class, arrayshadow_alt<type>_elt);

"

initializations <-  stri_replace_all(
  rep(template_initialize, length(types)),
  types, fixed = "<type>"
)
initializations <- paste0(initializations, collapse = "\n")
initializations <- stri_replace_all(
  initializations, rep("// no dataptr method", 2),
  fixed = c("R_set_altvec_Dataptr_method(arrayshadow_altlist_class, shared_dataptr);",
            "R_set_altvec_Dataptr_or_null_method(arrayshadow_altlist_class, shared_dataptr_or_null);"),
  vectorize_all = FALSE
)
cat(initializations)



template_constructor <- "
SEXP C_arrayshadow_<type>(SEXP n) {
  return R_new_altrep(arrayshadow_alt<type>_class,n, R_NilValue);
}

"

constructors <- stri_replace_all(
  template_constructor, types, fixed = "<type>"
) |> paste0(collapse =  "\n")
cat(constructors)

template_code <- "


#include <R.h>
#include <Rinternals.h>
#include <R_ext/Altrep.h>



// declare arrayshadow classes:
<declare_classes>



// make shared methods
static R_xlen_t shared_length(SEXP x) {
  return (R_xlen_t) REAL(R_altrep_data1(x))[0];
}

static void* shared_dataptr(SEXP x, Rboolean writeable) {
  Rf_error(\"array shadows cannot be materialized!\");
  return NULL; // Unreachable, silences compiler warnings
}

static const void* shared_dataptr_or_null(SEXP x) {
  return NULL; // Tells R there is no contiguous array in memory
}



// elt methods that produce missing values (these are type-specific :-(...)
<elt_methods>



void init_all_altrep_classes(DllInfo *dll) {
  
  <initializations>
  
}

<constructors>

"

code <- stri_replace_all(
  template_code,
  c(declare_classes, elt_methods, initializations, constructors),
  fixed = c("<declare_classes>", "<elt_methods>", "<initializations>", "<constructors>"),
  vectorize_all = FALSE
)

cat(code)

setwd("..")
readr::write_lines(code, file.path(getwd(), "src", "C_altrep_classes.c"))


################################################################################
# MAKE RCPP BRIDGE ====


externs <- stri_replace_all(
  "\t SEXP C_arrayshadow_<type>(SEXP n);",
  types, fixed = "<type>"
) |> paste0(collapse = "\n")

cat(externs)

template_wrapper <- "
//' @keywords internal
//' @noRd
// [[Rcpp::export(.wrapper_C_arrayshadow_<type>)]]
SEXP wrapper_C_arrayshadow_<type>(SEXP n) {
  return C_arrayshadow_<type>(n);
}
"
wrappers <- stri_replace_all(
  template_wrapper,
  types, fixed = "<type>"
) |> paste0(collapse = "\n")

cat(wrappers)


template_code <- "

#include <Rcpp.h>

extern \"C\" {
  void init_all_altrep_classes(DllInfo *dll);
<externs>
}

// [[Rcpp::init]]
void wrappper_init_all_altrep_classes(DllInfo *dll) {
  init_all_altrep_classes(dll);
}

<wrappers>

"

code <- stri_replace_all(
  template_code,
  c(externs, wrappers),
  fixed = c("<externs>", "<wrappers>"),
  vectorize_all = FALSE
)

cat(code)

setwd("..")
readr::write_lines(code, file.path(getwd(), "src", "wrappers_altrep.cpp"))



################################################################################
# R CODE TO COPY-PASTE ====


template_R <- "if(type == \"<Rtype>\") out <- .wrapper_C_arrayshadow_<type>(length)"
template_R <- stri_replace_all(
  template_R, Rtypes, fixed = "<Rtype>"
)
template_R <- stri_replace_all(
  template_R, types, fixed = "<type>"
)
Rcode <- paste0(template_R, collapse = "\n")
cat(Rcode)
