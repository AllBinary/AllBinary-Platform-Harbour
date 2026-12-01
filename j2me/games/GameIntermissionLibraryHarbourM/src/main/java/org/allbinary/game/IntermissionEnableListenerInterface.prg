// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS IntermissionEnableListenerInterface INHERIT JObject
   MESSAGE jinit_IntermissionEnableListenerInterface_0 METHOD jm1()
   METHOD notifyIntermission_1(l_enable)
ENDCLASS

CREATE CLASS IntermissionEnableListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IntermissionEnableListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntermissionEnableListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntermissionEnableListenerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS IntermissionEnableListenerInterface
   RETURN Self

    
METHOD notifyIntermission_1(l_enable) CLASS IntermissionEnableListenerInterface
   Break( JR_AbstractMethod( "notifyIntermission" ) )
   RETURN NIL



