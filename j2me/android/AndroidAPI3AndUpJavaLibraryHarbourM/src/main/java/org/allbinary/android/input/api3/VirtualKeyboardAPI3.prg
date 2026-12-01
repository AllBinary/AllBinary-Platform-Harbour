// Generated Code Do Not Modify
// package org.allbinary.android.input.api3
#include "hbclass.ch"

CREATE CLASS VirtualKeyboardAPI3 INHERIT VirtualKeyboard
   VAR f_virtualKeyboard INIT .F.
   VAR f_activity
   VAR f_showVirtualKeyboardRunnable
   VAR f_hideVirtualKeyboardRunnable
   METHOD initFields_VirtualKeyboardAPI3()
   METHOD jifaces()
   METHOD jinit_VirtualKeyboardAPI3_1(l_activity)
   METHOD onEvent_1(l_eventObject)
   METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent)
   METHOD forceHide_0()
   METHOD hide_0()
   METHOD showVirtualKeyboard_0()
   METHOD hideVirtualKeyboard_0()
ENDCLASS

CREATE CLASS VirtualKeyboardAPI3_jstatics
   VAR f_MAX_API INIT 0
   VAR f_MIN_API INIT 3
   METHOD jclinit()
ENDCLASS

FUNCTION VirtualKeyboardAPI3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboardAPI3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboardAPI3_jstatics
    ::f_MAX_API := Integer_jcls():f_MAX_VALUE
   RETURN Self

METHOD initFields_VirtualKeyboardAPI3() CLASS VirtualKeyboardAPI3
   VirtualKeyboardAPI3_jcls()
   RETURN Self

METHOD jifaces() CLASS VirtualKeyboardAPI3
   RETURN " VirtualKeyboardEventListenerInterface " + ::VirtualKeyboard:jifaces()

    
METHOD jinit_VirtualKeyboardAPI3_1(l_activity) CLASS VirtualKeyboardAPI3
   LOCAL l_virtualKeyboardEventHandler
        ::VirtualKeyboard:jinit_VirtualKeyboard_0(  )
        ::initFields_VirtualKeyboardAPI3()
        Self:f_activity := l_activity
        Self:f_showVirtualKeyboardRunnable := ShowVirtualKeyboardRunnable():jinit_ShowVirtualKeyboardRunnable_1( Self:f_activity )
        Self:f_hideVirtualKeyboardRunnable := HideVirtualKeyboardRunnable():jinit_HideVirtualKeyboardRunnable_1( Self:f_activity )
        l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler_jcls():getInstance_0()
        l_virtualKeyboardEventHandler:removeAllListeners_0()
        l_virtualKeyboardEventHandler:addListenerInterface_1( Self )
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS VirtualKeyboardAPI3
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) CLASS VirtualKeyboardAPI3
   LOCAL l_isShow
        l_isShow := l_virtualKeyboardEvent:getSource_0()
        IF l_isShow:booleanValue_0()
            ::showVirtualKeyboard_0()
        ELSE
            ::hideVirtualKeyboard_0()
        ENDIF
    RETURN NIL

    
METHOD forceHide_0() CLASS VirtualKeyboardAPI3
        ::hideVirtualKeyboard_0()
    RETURN NIL

    
METHOD hide_0() CLASS VirtualKeyboardAPI3
        IF Self:f_virtualKeyboard
            ::forceHide_0()
        ENDIF
    RETURN NIL

    
METHOD showVirtualKeyboard_0() CLASS VirtualKeyboardAPI3
        Self:f_activity:runOnUiThread_1( Self:f_showVirtualKeyboardRunnable )
        Self:f_virtualKeyboard := .T.
    RETURN NIL

    
METHOD hideVirtualKeyboard_0() CLASS VirtualKeyboardAPI3
        Self:f_activity:runOnUiThread_1( Self:f_hideVirtualKeyboardRunnable )
        Self:f_virtualKeyboard := .F.
    RETURN NIL



