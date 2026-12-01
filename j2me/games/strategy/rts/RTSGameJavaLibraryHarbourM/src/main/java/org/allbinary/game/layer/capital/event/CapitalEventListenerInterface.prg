// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
#include "hbclass.ch"

CREATE CLASS CapitalEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_CapitalEventListenerInterface_0 METHOD jm1()
   METHOD onCapitalChangeEvent_1(l_event)
ENDCLASS

CREATE CLASS CapitalEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CapitalEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapitalEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapitalEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CapitalEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS CapitalEventListenerInterface
   RETURN Self

    
METHOD onCapitalChangeEvent_1(l_event) CLASS CapitalEventListenerInterface
   Break( JR_AbstractMethod( "onCapitalChangeEvent" ) )
   RETURN NIL



