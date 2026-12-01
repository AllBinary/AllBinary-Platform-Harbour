// Generated Code Do Not Modify
// package org.allbinary.debug
#include "hbclass.ch"

CREATE CLASS DebugInterface INHERIT JObject
   METHOD jinit_DebugInterface_0()
   METHOD start_0()
   METHOD stop_0()
   METHOD getStartTime_0()
   METHOD getMaxTime_0()
   METHOD isRunning_0()
ENDCLASS

CREATE CLASS DebugInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DebugInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DebugInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DebugInterface_jstatics
   RETURN Self

METHOD jinit_DebugInterface_0() CLASS DebugInterface
   RETURN Self

    
METHOD start_0() CLASS DebugInterface
   Break( JR_AbstractMethod( "start" ) )
   RETURN NIL

    
METHOD stop_0() CLASS DebugInterface
   Break( JR_AbstractMethod( "stop" ) )
   RETURN NIL

    
METHOD getStartTime_0() CLASS DebugInterface
   Break( JR_AbstractMethod( "getStartTime" ) )
   RETURN NIL

    
METHOD getMaxTime_0() CLASS DebugInterface
   Break( JR_AbstractMethod( "getMaxTime" ) )
   RETURN NIL

    
METHOD isRunning_0() CLASS DebugInterface
   Break( JR_AbstractMethod( "isRunning" ) )
   RETURN NIL



