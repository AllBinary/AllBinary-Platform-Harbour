// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy.event
#include "hbclass.ch"

CREATE CLASS DestroyedEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_DestroyedEventListenerInterface_0 METHOD jm1()
   METHOD onDestroyed_1(l_destroyedEvent)
ENDCLASS

CREATE CLASS DestroyedEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DestroyedEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyedEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyedEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DestroyedEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS DestroyedEventListenerInterface
   RETURN Self

    
METHOD onDestroyed_1(l_destroyedEvent) CLASS DestroyedEventListenerInterface
   Break( JR_AbstractMethod( "onDestroyed" ) )
   RETURN NIL



