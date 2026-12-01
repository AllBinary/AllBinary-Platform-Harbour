// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS RawKeyEventListener INHERIT JObject
   METHOD jinit_RawKeyEventListener_0()
   METHOD onEventRaw_3(l_keyCode, l_deviceId, l_repeated)
ENDCLASS

CREATE CLASS RawKeyEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RawKeyEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RawKeyEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RawKeyEventListener_jstatics
   RETURN Self

METHOD jinit_RawKeyEventListener_0() CLASS RawKeyEventListener
   RETURN Self

    
METHOD onEventRaw_3(l_keyCode, l_deviceId, l_repeated) CLASS RawKeyEventListener
   Break( JR_AbstractMethod( "onEventRaw" ) )
   RETURN NIL



