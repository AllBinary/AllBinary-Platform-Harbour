// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS GameAdState INHERIT GameAdStateBase
   METHOD initFields_GameAdState()
   METHOD jifaces()
   METHOD jinit_GameAdState_1(l_adConfiguration)
   METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent)
   METHOD onEvent_1(l_eventObject)
ENDCLASS

CREATE CLASS GameAdState_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameAdState_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameAdState_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameAdState_jstatics
   RETURN Self

METHOD initFields_GameAdState() CLASS GameAdState
   GameAdState_jcls()
   RETURN Self

METHOD jifaces() CLASS GameAdState
   RETURN " VirtualKeyboardEventListenerInterface " + ::GameAdStateBase:jifaces()

    
METHOD jinit_GameAdState_1(l_adConfiguration) CLASS GameAdState
        ::GameAdStateBase:jinit_GameAdStateBase_1( l_adConfiguration )
        ::initFields_GameAdState()
        VirtualKeyboardEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
   RETURN Self

    
METHOD onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) CLASS GameAdState
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS GameAdState
        ::GameAdStateBase:onEvent_1( l_eventObject )
    RETURN NIL



