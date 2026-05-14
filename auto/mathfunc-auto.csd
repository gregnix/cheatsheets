# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "mathfunc -- Cheat Sheet"
subtitle "Mathematical functions for Tcl expressions"
sections {
    {title "Synopsis" type code content {
        {package require Tcl 8.5-
::tcl::mathfunc::abs arg
::tcl::mathfunc::acos arg
.VS TIP745
::tcl::mathfunc::acosh arg
::tcl::mathfunc::asin arg
.VS TIP745
::tcl::mathfunc::asin arg
::tcl::mathfunc::atan arg
::tcl::mathfunc::atan2 y x
.VS TIP745
::tcl::mathfunc::atan arg
::tcl::mathfunc::bool arg
.VS TIP745
::tcl::mathfunc::cbrt arg
::tcl::mathfunc::ceil arg
.VS TIP745
::tcl::mathfunc::copysign x y
::tcl::mathfunc::cos arg
::tcl::mathfunc::cosh arg
.VS TIP745
::tcl::mathfunc::dim x y
::tcl::mathfunc::double arg
::tcl::mathfunc::entier arg
.VS TIP745
::tcl::mathfunc::erf arg
::tcl::mathfunc::erfc arg
::tcl::mathfunc::exp arg
.VS TIP745
::tcl::mathfunc::exp2 arg
::tcl::mathfunc::expm1 arg
::tcl::mathfunc::floor arg
.VS TIP745
::tcl::mathfunc::fma x y z
::tcl::mathfunc::fmod x y
::tcl::mathfunc::hypot x y
::tcl::mathfunc::int arg
.VS TIP521
::tcl::mathfunc::isfinite arg
::tcl::mathfunc::isinf arg
::tcl::mathfunc::isnan arg
::tcl::mathfunc::isnormal arg
::tcl::mathfunc::isqrt arg
.VS TIP521
::tcl::mathfunc::issubnormal arg
::tcl::mathfunc::isunordered x y
.VS TIP745
::tcl::mathfunc::lgamma arg
::tcl::mathfunc::log arg
::tcl::mathfunc::log10 arg
.VS TIP745
::tcl::mathfunc::log1p arg
::tcl::mathfunc::log2 arg
::tcl::mathfunc::logb arg
::tcl::mathfunc::max arg ?arg ...?
::tcl::mathfunc::min arg ?arg ...?
.VS TIP745
::tcl::mathfunc::nextafter x y
::tcl::mathfunc::pow x y
::tcl::mathfunc::rand
.VS TIP745
::tcl::mathfunc::remainder x y
::tcl::mathfunc::round arg
.VS TIP745
::tcl::mathfunc::signbit arg
::tcl::mathfunc::sin arg
::tcl::mathfunc::sinh arg
::tcl::mathfunc::sqrt arg
::tcl::mathfunc::srand arg
::tcl::mathfunc::tan arg
::tcl::mathfunc::tanh arg
.VS TIP745
::tcl::mathfunc::gamma arg
::tcl::mathfunc::trunc arg
::tcl::mathfunc::wide arg}
    }}
    {title "Subcommands (1/3)" type table mono 1 content {
        {{abs} {abs arg}}
        {{acos} {acos arg}}
        {{acosh} {acosh arg}}
        {{asin} {asin arg}}
        {{asinh} {asinh arg}}
        {{atan} {atan arg}}
        {{atan2} {atan2 y x}}
        {{atanh} {atanh arg}}
        {{bool} {bool arg}}
        {{cbrt} {cbrt arg}}
        {{ceil} {ceil arg}}
        {{copysign} {copysign x y}}
        {{cos} {cos arg}}
        {{cosh} {cosh arg}}
        {{dim} {dim x y}}
        {{double} {double arg}}
        {{entier} {entier arg}}
        {{erf} {erf arg}}
        {{erfc} {erfc arg}}
        {{exp} {exp arg}}
        {{exp2} {exp2 arg}}
        {{expm1} {expm1 arg}}
        {{floor} {floor arg}}
        {{fma} {fma x y z}}
        {{fmod} {fmod x y}}
    }}
    {title "Subcommands (2/3)" type table mono 1 content {
        {{gamma} {gamma arg}}
        {{hypot} {hypot x y}}
        {{int} {int arg}}
        {{isfinite} {isfinite arg}}
        {{isinf} {isinf arg}}
        {{isnan} {isnan arg}}
        {{isnormal} {isnormal arg}}
        {{isqrt} {isqrt arg}}
        {{issubnormal} {issubnormal arg}}
        {{isunordered} {isunordered x y}}
        {{ldexp} {ldexp x y}}
        {{lgamma} {lgamma arg}}
        {{log} {log arg}}
        {{log10} {log10 arg}}
        {{log1p} {log1p arg}}
        {{log2} {log2 arg}}
        {{logb} {logb arg}}
        {{max} {max arg ...}}
        {{min} {min arg ...}}
        {{nextafter} {nextafter x y}}
        {{pow} {pow x y}}
        {{rand} {rand}}
        {{remainder} {remainder x y}}
        {{round} {round arg}}
        {{signbit} {signbit arg}}
    }}
    {title "Subcommands (3/3)" type table mono 1 content {
        {{sin} {sin arg}}
        {{sinh} {sinh arg}}
        {{sqrt} {sqrt arg}}
        {{srand} {srand arg}}
        {{tan} {tan arg}}
        {{tanh} {tanh arg}}
        {{trunc} {trunc arg}}
        {{wide} {wide arg}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (71x in dieser Page)}
    }}
    {title "See also" type list content {
        {divmod(n)}
        {expr(n)}
        {fpclassify(n)}
        {frexp(n)}
        {mathop(n)}
        {modf(n)}
        {namespace(n)}
        {remquo(n)}
    }}
}
