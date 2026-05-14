title    "TWAPI -- Cheat Sheet"
subtitle "Tcl Windows API -- System, Prozesse, Registry, Drucker, WMI"
sections {
    {title "Setup" type code content {
        {package require twapi      ;# vollstaendig (gross)}
        {package require twapi_base ;# nur Basics (kleiner)}
        {puts [twapi::get_os_description]}
        {puts [package version twapi]}
    }}
    {title "Untermodule (Pakete)" type table mono 1 content {
        {{twapi_base}        {Handles, Basics}}
        {{twapi_os}          {OS-Info, Locale}}
        {{twapi_process}     {Prozesse, Threads}}
        {{twapi_registry}    {Windows Registry}}
        {{twapi_printer}     {Drucker, Druckdialog}}
        {{twapi_clipboard}   {Zwischenablage}}
        {{twapi_eventlog}    {Event Log}}
        {{twapi_service}     {Windows Services}}
        {{twapi_wmi}         {WMI -- Win32_*}}
        {{twapi_namedpipe}   {Named Pipes}}
        {{twapi_crypto}      {Crypto, Zertifikate, TLS}}
    }}
    {title "System-Info" type code content {
        {twapi::get_os_description    ;# "Windows 11 Pro"}
        {twapi::get_os_version        ;# {10 0 22631}}
        {twapi::get_computer_name}
        {twapi::get_processor_arch    ;# amd64 / x86 / arm64}
        {twapi::get_memory_info       ;# Dict mit RAM-Status}
        {twapi::get_system_uptime     ;# in Millisekunden}
    }}
    {title "Prozesse" type table mono 1 content {
        {{Liste}             {twapi::get_process_ids}  1}
        {{Name}              {twapi::get_process_name $pid}  1}
        {{Path}              {twapi::get_process_path $pid}  1}
        {{Info}              {twapi::get_process_info $pid}  1}
        {{Start}             {twapi::create_process $exe ?opts?}  1}
        {{Beenden}           {twapi::end_process $pid -force 1}  1}
        {{Existiert?}        {twapi::process_exists $pid}  1}
    }}
    {title "Registry" type code content {
        {# ZWEI getrennte Pakete -- nicht mischen!}
        {# Variante A: built-in 'registry' (Tcl-Core, plattformuebergreifend dokumentiert)}
        {package require registry}
        {set v [registry get {HKEY_LOCAL_MACHINE\SOFTWARE\Foo} Wert]}
        {registry set {HKEY_CURRENT_USER\Software\App} Pfad "C:/x" sz}
        {registry keys HKEY_LOCAL_MACHINE\\SOFTWARE}
        {registry values {HKEY_CURRENT_USER\Software\App}}
        {# Variante B: twapi_registry (mehr Features, andere API)}
        {package require twapi_registry}
        {set h [twapi::reg_open_key HKLM "SOFTWARE\\Foo" -access read]}
        {set v [twapi::reg_get_value $h Wert]}
        {twapi::reg_close_key $h}
    }}
    {title "Drucker" type code content {
        {package require twapi_printer}
        {set printers [twapi::enumerate_printers]}
        "foreach p $printers {"
        {    puts [dict get $p -name]}
        "}"
        {set default [twapi::get_default_printer]}
        {set info    [twapi::get_printer_info $printerName]}
    }}
    {title "WMI -- Win32_*" type code content {
        {package require twapi_wmi}
        {set wmi [twapi::wmi_root]}
        {set query "SELECT * FROM Win32_Process"}
        "$wmi -with [list [list ExecQuery $query]] -iterate proc {"
        {    puts "[$proc Name] PID=[$proc ProcessId]"}
        "}"
    }}
    {title "Hotkeys / Filesystem-Watch" type code content {
        {# Globaler Hotkey}
        {set hk [twapi::register_hotkey "Ctrl-Alt-T" handler]}
        {twapi::unregister_hotkey $hk}
        {# Verzeichnis ueberwachen (subtree, filename, lastwrite)}
        {set h [twapi::begin_filesystem_monitor C:/Temp onChange -subtree 1 -filename 1 -lastwrite 1]}
        {# spaeter:  twapi::cancel_filesystem_monitor $h}
    }}
    {title "Eventlog" type code content {
        {package require twapi_eventlog}
        {set h [twapi::eventlog_open -source Application]}
        {set events [twapi::eventlog_read $h -direction back]}
        "foreach ev $events {"
        {    puts "[dict get $ev -timewritten] [dict get $ev -message]"}
        "}"
        {twapi::eventlog_close $h}
    }}
    {title "Stolperfallen" type hint content {
        {twapi ist NUR Windows -- in plattform-portablen Apps mit if {$tcl_platform(platform) eq "windows"} schuetzen.}
        {Untermodule wie twapi_wmi separat package require -- volle twapi laedt sehr viel.}
        {Hotkeys + filesystem_monitor brauchen Eventloop -- vwait forever oder Tk-App.}
        {Registry-Pfade mit Backslash -- in Tcl entweder {literal} oder \\\\ doppeln.}
        {get_process_path braucht Admin-Rechte fuer fremde Prozesse -- sonst Empty.}
    }}
}
