// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptInputInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ProfileActionScriptInputInterface_0 METHOD jm1()
   METHOD setInputRobotInterface_1(l_inputRobotInterface)
   METHOD getInputRobotInterface_0()
   METHOD getTime_0()
   METHOD setTime_1(l_time)
ENDCLASS

CREATE CLASS ProfileActionScriptInputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptInputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptInputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptInputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ProfileActionScriptInputInterface
   RETURN " ProfileActionScriptProcessorInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ProfileActionScriptInputInterface
   RETURN Self

    
METHOD setInputRobotInterface_1(l_inputRobotInterface) CLASS ProfileActionScriptInputInterface
   Break( JR_AbstractMethod( "setInputRobotInterface" ) )
   RETURN NIL

    
METHOD getInputRobotInterface_0() CLASS ProfileActionScriptInputInterface
   Break( JR_AbstractMethod( "getInputRobotInterface" ) )
   RETURN NIL

    
METHOD getTime_0() CLASS ProfileActionScriptInputInterface
   Break( JR_AbstractMethod( "getTime" ) )
   RETURN NIL

    
METHOD setTime_1(l_time) CLASS ProfileActionScriptInputInterface
   Break( JR_AbstractMethod( "setTime" ) )
   RETURN NIL



