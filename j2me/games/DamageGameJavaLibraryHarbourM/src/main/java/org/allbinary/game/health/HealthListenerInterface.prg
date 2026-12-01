// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthListenerInterface INHERIT JObject
   METHOD jinit_HealthListenerInterface_0()
   METHOD onHealthChange_0()
ENDCLASS

CREATE CLASS HealthListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthListenerInterface_jstatics
   RETURN Self

METHOD jinit_HealthListenerInterface_0() CLASS HealthListenerInterface
   RETURN Self

    
METHOD onHealthChange_0() CLASS HealthListenerInterface
   Break( JR_AbstractMethod( "onHealthChange" ) )
   RETURN NIL



