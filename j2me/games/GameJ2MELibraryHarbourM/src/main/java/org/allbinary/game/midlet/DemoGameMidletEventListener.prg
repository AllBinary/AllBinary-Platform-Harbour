// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidletEventListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_DemoGameMidletEventListener_0()
   METHOD onDemoStart_0()
   METHOD onGameStart_0()
   METHOD onDemoGameMidletEvent_1(l_demoGameMidletEvent)
ENDCLASS

CREATE CLASS DemoGameMidletEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameMidletEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidletEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidletEventListener_jstatics
   RETURN Self

METHOD jifaces() CLASS DemoGameMidletEventListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_DemoGameMidletEventListener_0() CLASS DemoGameMidletEventListener
   RETURN Self

    
METHOD onDemoStart_0() CLASS DemoGameMidletEventListener
   Break( JR_AbstractMethod( "onDemoStart" ) )
   RETURN NIL

    
METHOD onGameStart_0() CLASS DemoGameMidletEventListener
   Break( JR_AbstractMethod( "onGameStart" ) )
   RETURN NIL

    
METHOD onDemoGameMidletEvent_1(l_demoGameMidletEvent) CLASS DemoGameMidletEventListener
   Break( JR_AbstractMethod( "onDemoGameMidletEvent" ) )
   RETURN NIL



