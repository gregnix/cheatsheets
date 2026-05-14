title    "My Package -- Cheat Sheet"
subtitle "Quick reference"
sections {
    {title "Setup"  type code  content {
        {package require mypkg 1.0}
        {mypkg::init}
    }}
    {title "Commands"  type table  mono 1  content {
        {{cmd1}   {mypkg::cmd1 arg}}
        {{cmd2}   {mypkg::cmd2 ?-opt? arg}}
        {{cmd3}   {mypkg::cmd3 a b  ;# returns value}}
    }}
    {title "Options"  type table  mono 0  content {
        {{-verbose}   {0|1  enable logging}}
        {{-timeout}   {seconds, 0 = none}}
    }}
    {title "Note"  type hint  content {
        {Replace this template with your actual content.}
    }}
    {title "See also"  type list  content {
        {docs/API.md}
        {examples/basic/}
    }}
}
