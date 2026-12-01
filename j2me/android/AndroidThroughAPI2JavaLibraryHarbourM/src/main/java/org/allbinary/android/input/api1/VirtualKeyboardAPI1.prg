// Generated Code Do Not Modify
// package org.allbinary.android.input.api1
#include "hbclass.ch"

CREATE CLASS VirtualKeyboardAPI1 INHERIT VirtualKeyboard
   METHOD initFields_VirtualKeyboardAPI1()
   METHOD jifaces()
   METHOD jinit_VirtualKeyboardAPI1_1(l_activity)
   METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent)
   METHOD onEvent_1(l_eventObject)
ENDCLASS

CREATE CLASS VirtualKeyboardAPI1_jstatics
   VAR f_MIN_API INIT 1
   VAR f_MAX_API INIT 2
   METHOD jclinit()
ENDCLASS

FUNCTION VirtualKeyboardAPI1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboardAPI1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboardAPI1_jstatics
   RETURN Self

METHOD initFields_VirtualKeyboardAPI1() CLASS VirtualKeyboardAPI1
   VirtualKeyboardAPI1_jcls()
   RETURN Self

METHOD jifaces() CLASS VirtualKeyboardAPI1
   RETURN " VirtualKeyboardEventListenerInterface " + ::VirtualKeyboard:jifaces()

    
METHOD jinit_VirtualKeyboardAPI1_1(l_activity) CLASS VirtualKeyboardAPI1
   ::VirtualKeyboard:jinit_VirtualKeyboard_0()
   ::initFields_VirtualKeyboardAPI1()
   RETURN Self

    
METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) CLASS VirtualKeyboardAPI1
        ::VirtualKeyboard:onVirtualKeyboardEvent_1( l_virtualKeyboardEvent )
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS VirtualKeyboardAPI1
        ::VirtualKeyboard:onEvent_1( l_eventObject )
    RETURN NIL



