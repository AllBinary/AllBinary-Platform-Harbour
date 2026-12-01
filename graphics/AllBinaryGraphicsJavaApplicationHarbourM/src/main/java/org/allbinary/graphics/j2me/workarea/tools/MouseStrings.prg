// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS MouseStrings INHERIT JObject
   VAR f_MOUSE_PRESSED
   VAR f_MOUSE_RELEASED
   VAR f_MOUSE_CLICKED
   VAR f_MOUSE_DRAGGED
   VAR f_MOUSE_MOVED
   VAR f_MOUSE_PRESSED_LABEL
   VAR f_MOUSE_RELEASED_LABEL
   VAR f_MOUSE_CLICKED_LABEL
   VAR f_MOUSE_DRAGGED_LABEL
   VAR f_MOUSE_MOVED_LABEL
   METHOD initFields_MouseStrings()
   METHOD jinit_MouseStrings_0()
ENDCLASS

CREATE CLASS MouseStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MouseStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseStrings_jstatics
    ::f_instance := MouseStrings():jinit_MouseStrings_0()
   RETURN Self

METHOD initFields_MouseStrings() CLASS MouseStrings
   MouseStrings_jcls()
    ::f_MOUSE_PRESSED := e"mousePressed"
    ::f_MOUSE_RELEASED := e"mouseReleased"
    ::f_MOUSE_CLICKED := e"mouseClicked"
    ::f_MOUSE_DRAGGED := e"mouseDragged"
    ::f_MOUSE_MOVED := e"mouseMoved"
    ::f_MOUSE_PRESSED_LABEL := ( e"MousePressed" + CommonSeps_jcls():getInstance_0():f_COLON_SEP )
    ::f_MOUSE_RELEASED_LABEL := ( e"MouseReleased" + CommonSeps_jcls():getInstance_0():f_COLON_SEP )
    ::f_MOUSE_CLICKED_LABEL := ( e"MouseClicked" + CommonSeps_jcls():getInstance_0():f_COLON_SEP )
    ::f_MOUSE_DRAGGED_LABEL := ( e"MouseDragged" + CommonSeps_jcls():getInstance_0():f_COLON_SEP )
    ::f_MOUSE_MOVED_LABEL := ( e"MouseMoved" + CommonSeps_jcls():getInstance_0():f_COLON_SEP )
   RETURN Self

METHOD jinit_MouseStrings_0() CLASS MouseStrings
   ::JObject:jinit_JObject_0()
   ::initFields_MouseStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS MouseStrings_jstatics
        RETURN MouseStrings_jcls():f_instance



