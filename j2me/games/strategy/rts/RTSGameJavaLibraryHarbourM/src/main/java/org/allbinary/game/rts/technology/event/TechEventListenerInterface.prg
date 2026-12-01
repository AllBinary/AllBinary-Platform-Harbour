// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology.event
#include "hbclass.ch"

CREATE CLASS TechEventListenerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TechEventListenerInterface_0()
   METHOD onTechEvent_1(l_event)
ENDCLASS

CREATE CLASS TechEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TechEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TechEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TechEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TechEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_TechEventListenerInterface_0() CLASS TechEventListenerInterface
   RETURN Self

    
METHOD onTechEvent_1(l_event) CLASS TechEventListenerInterface
   Break( JR_AbstractMethod( "onTechEvent" ) )
   RETURN NIL



