# winnt3.tcl --
#
# The look of Windows NT 3.x for the classic widgets; tk.tcl reads this file
# on Windows before version 4. The values are defaults of the option
# database.

. configure -background SystemWindow

option add *background			SystemWindow		widgetDefault
option add *highlightBackground		SystemWindow		widgetDefault
option add *activeBackground		SystemWindow		widgetDefault
option add *activeForeground		SystemWindowText	widgetDefault

foreach class {Button Menubutton} {
    option add *$class.background		SystemButtonFace	widgetDefault
    option add *$class.activeBackground		SystemButtonFace	widgetDefault
    option add *$class.activeForeground		SystemButtonText	widgetDefault
    option add *$class.highlightThickness	1			widgetDefault
    option add *$class.highlightBackground	SystemWindowFrame	widgetDefault
    option add *$class.highlightColor		SystemWindowFrame	widgetDefault
    option add *$class.borderWidth		2			widgetDefault
}

foreach class {Entry Spinbox Listbox Text} {
    option add *$class.relief			solid			widgetDefault
    option add *$class.borderWidth		1			widgetDefault
    option add *$class.highlightThickness	0			widgetDefault
}

option add *Labelframe.relief		solid			widgetDefault
option add *Labelframe.borderWidth	1			widgetDefault
option add *Scale.troughColor		SystemScrollbar		widgetDefault
option add *Scale.background		SystemButtonFace	widgetDefault
option add *Scale.highlightThickness	0			widgetDefault
option add *Menu.background		SystemMenu		widgetDefault
option add *Menu.activeBackground	SystemHighlight		widgetDefault
option add *Menu.activeForeground	SystemHighlightText	widgetDefault
