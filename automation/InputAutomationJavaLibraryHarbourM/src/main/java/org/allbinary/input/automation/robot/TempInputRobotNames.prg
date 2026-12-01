// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot
#include "hbclass.ch"

CREATE CLASS TempInputRobotNames INHERIT JObject
   METHOD initFields_TempInputRobotNames()
   METHOD jinit_TempInputRobotNames_0()
ENDCLASS

CREATE CLASS TempInputRobotNames_jstatics
   VAR f_LOW_NAME INIT e"Low Level"
   VAR f_SYS_NAME INIT e"System Drivers"
   VAR f_DX_NAME INIT e"DirectX"
   METHOD jclinit()
ENDCLASS

FUNCTION TempInputRobotNames_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TempInputRobotNames_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TempInputRobotNames_jstatics
   RETURN Self

METHOD initFields_TempInputRobotNames() CLASS TempInputRobotNames
   TempInputRobotNames_jcls()
   RETURN Self

    
METHOD jinit_TempInputRobotNames_0() CLASS TempInputRobotNames
   ::JObject:jinit_JObject_0()
   ::initFields_TempInputRobotNames()
   RETURN Self



