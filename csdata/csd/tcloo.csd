title    "TclOO -- Cheat Sheet"
subtitle "oo::class, method, variable, mixin, next, self"
sections {
    {title "class definition" type code content {
        {oo::class create Animal {}}
        "oo::class create Dog {"
        {    superclass Animal}
        {    variable name breed}
        {    constructor {n b} { set name $n; set breed $b }}
        {    method bark {} { puts "Woof! I am $name" }}
        {    method name {} { return $name }}
        "}"
    }}
    {title "class & object" type table mono 1 content {
        {{create class}      {oo::class create MyClass {}}}
        {{instantiate}       {set obj [MyClass new arg1]}}
        {{create named}      {MyClass create myobj arg1}}
        {{destroy obj}       {$obj destroy}}
        {{destroy class}     {MyClass destroy  ;# + all instances}}
        {{info class}        {info object class $obj}}
    }}
    {title "method types" type table mono 1 content {
        {{method}            {method name {args} {body}}}
        {{constructor}       {constructor {args} {body}}}
        {{destructor}        {destructor {body}}}
        {{unexport}          {unexport methodName}}
        {{export}            {export methodName}}
        {{self method}       {self method name {args} {body}}}
        {{forward}           {forward mymethod other::proc}}
    }}
    {title "variable / self" type table mono 1 content {
        {{variable}          {variable x y z  ;# declare instance vars}}
        {{self}              {self  -> object name}}
        {{self class}        {self class  -> class name}}
        {{self ns}           {self namespace  -> object namespace}}
        {{my}                {my methodName  ;# call own method}}
    }}
    {title "inheritance" type table mono 1 content {
        {{superclass}        {superclass Base1 Base2}}
        {{next}              {next {*}$args  ;# call superclass method}}
        {{mixin}             {mixin Logging Serializable}}
        {{isa}               {info object isa typeof $obj MyClass}}
        {{info supers}       {info class superclasses MyClass}}
        {{info mixins}       {info class mixins MyClass}}
    }}
    {title "introspection" type table mono 1 content {
        {{methods}           {info class methods MyClass}}
        {{all methods}       {info class methods MyClass -all}}
        {{instances}         {info class instances MyClass}}
        {{is object}         {info object isa object $x}}
        {{is class}          {info object isa class $x}}
        {{vars}              {info object vars $obj}}
    }}
    {title "patterns" type table mono 1 content {
        {{callback}          {oo::objdefine $obj method cb {a} {body}}}
        {{configure}         {method configure args { my variable cfg; foreach {k v} $args { dict set cfg $k $v }}}}
        {{copy}              {oo::copy $obj ?newName?}}
        {{namespace}         {namespace eval [self namespace] { ... }}}
    }}
}
