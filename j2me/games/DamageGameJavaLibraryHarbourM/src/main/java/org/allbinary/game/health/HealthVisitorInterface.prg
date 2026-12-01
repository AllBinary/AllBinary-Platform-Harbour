// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthVisitorInterface INHERIT JObject
   METHOD jinit_HealthVisitorInterface_0()
   METHOD visit_1(l_healthInterface)
ENDCLASS

CREATE CLASS HealthVisitorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthVisitorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthVisitorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthVisitorInterface_jstatics
   RETURN Self

METHOD jinit_HealthVisitorInterface_0() CLASS HealthVisitorInterface
   RETURN Self

    
METHOD visit_1(l_healthInterface) CLASS HealthVisitorInterface
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



