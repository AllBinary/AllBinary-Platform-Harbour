// Generated Code Do Not Modify
// package org.allbinary.android.input
#include "hbclass.ch"

CREATE CLASS VirtualKeyboard INHERIT JObject
   METHOD initFields_VirtualKeyboard()
   METHOD jinit_VirtualKeyboard_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent)
   METHOD forceHide_0()
   METHOD hide_0()
ENDCLASS

CREATE CLASS VirtualKeyboard_jstatics
   VAR f_NULL_VIRTUAL_KEYBOARD
   METHOD jclinit()
ENDCLASS

FUNCTION VirtualKeyboard_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboard_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboard_jstatics
    ::f_NULL_VIRTUAL_KEYBOARD := VirtualKeyboard():jinit_VirtualKeyboard_0()
   RETURN Self

METHOD initFields_VirtualKeyboard() CLASS VirtualKeyboard
   VirtualKeyboard_jcls()
   RETURN Self

METHOD jinit_VirtualKeyboard_0() CLASS VirtualKeyboard
   ::JObject:jinit_JObject_0()
   ::initFields_VirtualKeyboard()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS VirtualKeyboard
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) CLASS VirtualKeyboard
    RETURN NIL

    
METHOD forceHide_0() CLASS VirtualKeyboard
    RETURN NIL

    
METHOD hide_0() CLASS VirtualKeyboard
    RETURN NIL



