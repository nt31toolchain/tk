#
# Ttk widget set: the look of Windows NT 3.x. ttk.tcl reads this file on a
# Windows system before version 4 and makes the theme the default there.
#

namespace eval ttk::theme::winnt3 {

    # The images of the elements that the parent theme draws with borders in
    # three dimensions. A row of a picture is a string: "#" is the frame
    # colour of the system, "." the window colour, "-" the button colour.

    proc Picture {name rows} {
	set colors [dict create]
	foreach {character color} {
	    # SystemWindowFrame . SystemWindow - SystemButtonFace
	} {
	    lassign [winfo rgb . $color] r g b
	    dict set colors $character [format "#%02x%02x%02x" \
		    [expr {$r >> 8}] [expr {$g >> 8}] [expr {$b >> 8}]]
	}
	set data {}
	foreach row $rows {
	    set line {}
	    foreach character [split $row ""] {
		lappend line [dict get $colors $character]
	    }
	    lappend data $line
	}
	set image [image create photo ::ttk::theme::winnt3::$name]
	$image put $data
	return $image
    }

    Picture checkOff {
	############# #...........# #...........# #...........# #...........#
	#...........# #...........# #...........# #...........# #...........#
	#...........# #...........# #############
    }
    Picture checkOn {
	############# ##.........## #.#.......#.# #..#.....#..# #...#...#...#
	#....#.#....# #.....#.....# #....#.#....# #...#...#...# #..#.....#..#
	#.#.......#.# ##.........## #############
    }
    Picture radioOff {
	....#####.... ..##.....##.. .#.........#. .#.........#. #...........#
	#...........# #...........# #...........# #...........# .#.........#.
	.#.........#. ..##.....##.. ....#####....
    }
    Picture radioOn {
	....#####.... ..##.....##.. .#.........#. .#...###...#. #...#####...#
	#...#####...# #...#####...# #...#####...# #...#####...# .#...###...#.
	.#.........#. ..##.....##.. ....#####....
    }
    Picture field {### #.# ###}
    Picture arrow {
	############### #-------------# #-------------# #-------------#
	#-------------# #---#######---# #----#####----# #-----###-----#
	#------#------# #-------------# #---#######---# #-------------#
	#-------------# #-------------# ###############
    }

    ttk::style theme create winnt3 -parent alt -settings {

	ttk::style configure "." \
	    -background 	SystemWindow \
	    -foreground 	SystemWindowText \
	    -troughcolor	SystemScrollbar \
	    -bordercolor	SystemWindowFrame \
	    -selectbackground 	SystemHighlight \
	    -selectforeground 	SystemHighlightText \
	    -fieldbackground	SystemWindow \
	    -font 		TkDefaultFont

	ttk::style map "." -background {} -embossed {}
	ttk::style map "." -foreground [list disabled SystemGrayText]

	ttk::style configure TButton \
	    -anchor center -width -11 -padding "1 1" \
	    -background SystemButtonFace -foreground SystemButtonText \
	    -relief raised -shiftrelief 1 -borderwidth 2 \
	    -highlightthickness 1 -highlightcolor SystemWindowFrame
	ttk::style map TButton -relief {
	    {pressed !disabled} 	sunken
	} -highlightcolor {}

	ttk::style configure TMenubutton \
	    -background SystemButtonFace -foreground SystemButtonText \
	    -width -11 -padding "3 3" -relief raised

	ttk::style element create Checkbutton.indicator image \
	    [list ::ttk::theme::winnt3::checkOff \
		 selected ::ttk::theme::winnt3::checkOn] -sticky w -width 18
	ttk::style element create Radiobutton.indicator image \
	    [list ::ttk::theme::winnt3::radioOff \
		 selected ::ttk::theme::winnt3::radioOn] -sticky w -width 18
	ttk::style configure TCheckbutton -padding 2
	ttk::style configure TRadiobutton -padding 2
	ttk::style layout TCheckbutton {
	    Checkbutton.padding -sticky nswe -children {
		Checkbutton.indicator -side left -sticky {}
		Checkbutton.focus -side left -sticky w -children {
		    Checkbutton.label -sticky nswe
		}
	    }
	}
	ttk::style layout TRadiobutton {
	    Radiobutton.padding -sticky nswe -children {
		Radiobutton.indicator -side left -sticky {}
		Radiobutton.focus -side left -sticky {} -children {
		    Radiobutton.label -sticky nswe
		}
	    }
	}

	# Fields: a frame of one line.
	foreach element {Entry.field Combobox.field Spinbox.field Progressbar.trough} {
	    ttk::style element create $element image \
		::ttk::theme::winnt3::field -border 1 -padding 2 -sticky nswe
	}
	ttk::style element create Combobox.downarrow image \
	    ::ttk::theme::winnt3::arrow -sticky e

	ttk::style configure TEntry -padding 1
	ttk::style map TEntry -fieldbackground {}
	ttk::style configure TCombobox -padding 1
	ttk::style map TCombobox -fieldbackground {} \
	    -arrowcolor [list disabled SystemGrayText]
	ttk::style configure ComboboxPopdownFrame -relief solid -borderwidth 1
	ttk::style configure TSpinbox -padding 1

	ttk::style configure TLabelframe -relief solid -borderwidth 1
	ttk::style configure TNotebook -tabmargins {2 2 2 0} -borderwidth 1
	ttk::style configure TNotebook.Tab -padding {4 2} \
	    -background SystemButtonFace -borderwidth 1
	ttk::style map TNotebook.Tab -background [list selected SystemWindow] \
	    -expand [list selected {2 2 1 0}]

	ttk::style configure Treeview -background SystemWindow
	ttk::style configure Heading -background SystemButtonFace \
	    -relief raised -borderwidth 1
	ttk::style map Treeview \
	    -background [list selected SystemHighlight] \
	    -foreground [list selected SystemHighlightText]

	ttk::style configure TScale -background SystemButtonFace \
	    -groovewidth 4 -troughrelief sunken
	ttk::style configure TProgressbar -background SystemHighlight \
	    -borderwidth 0
	ttk::style configure TScrollbar -background SystemButtonFace
	ttk::style configure Toolbutton -background SystemButtonFace \
	    -relief flat -padding 2
	ttk::style map Toolbutton -relief \
	    {disabled flat selected sunken pressed sunken active raised}
    }
}

package provide ttk::theme::winnt3 1.0
