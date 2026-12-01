// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowInterface INHERIT JObject
   METHOD jinit_WorkFlowInterface_0()
   METHOD getName_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS WorkFlowInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowInterface_jstatics
   RETURN Self

METHOD jinit_WorkFlowInterface_0() CLASS WorkFlowInterface
   RETURN Self

    
METHOD getName_0() CLASS WorkFlowInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD process_0() CLASS WorkFlowInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



