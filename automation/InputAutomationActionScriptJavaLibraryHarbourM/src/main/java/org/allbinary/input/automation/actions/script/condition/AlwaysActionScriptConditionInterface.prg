// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS AlwaysActionScriptConditionInterface INHERIT JObject
   MESSAGE jinit_AlwaysActionScriptConditionInterface_0 METHOD jm1()
   METHOD setIsOn_1(l_isOn)
   METHOD isIsOn_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS AlwaysActionScriptConditionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AlwaysActionScriptConditionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysActionScriptConditionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysActionScriptConditionInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AlwaysActionScriptConditionInterface
   RETURN Self

    
METHOD setIsOn_1(l_isOn) CLASS AlwaysActionScriptConditionInterface
   Break( JR_AbstractMethod( "setIsOn" ) )
   RETURN NIL

    
METHOD isIsOn_0() CLASS AlwaysActionScriptConditionInterface
   Break( JR_AbstractMethod( "isIsOn" ) )
   RETURN NIL

    
METHOD log_0() CLASS AlwaysActionScriptConditionInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



