// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS TimeIntervalActionScriptConditionInterface INHERIT JObject
   MESSAGE jinit_TimeIntervalActionScriptCo_586881e60c METHOD jm1()
   METHOD getTimeDelayHelper_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS TimeIntervalActionScriptConditionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeIntervalActionScriptConditionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeIntervalActionScriptConditionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeIntervalActionScriptConditionInterface_jstatics
   RETURN Self

METHOD jm1() CLASS TimeIntervalActionScriptConditionInterface
   RETURN Self

    
METHOD getTimeDelayHelper_0() CLASS TimeIntervalActionScriptConditionInterface
   Break( JR_AbstractMethod( "getTimeDelayHelper" ) )
   RETURN NIL

    
METHOD log_0() CLASS TimeIntervalActionScriptConditionInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



