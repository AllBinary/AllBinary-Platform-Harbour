// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotUtil INHERIT JObject
   METHOD initFields_InputAutomationRobotUtil()
   METHOD jinit_InputAutomationRobotUtil_0()
ENDCLASS

CREATE CLASS InputAutomationRobotUtil_jstatics
   METHOD jclinit()
   METHOD getChangeEvent_1(l_inputRobotInterface)
ENDCLASS

FUNCTION InputAutomationRobotUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotUtil_jstatics
   RETURN Self

METHOD initFields_InputAutomationRobotUtil() CLASS InputAutomationRobotUtil
   InputAutomationRobotUtil_jcls()
   RETURN Self

    
METHOD jinit_InputAutomationRobotUtil_0() CLASS InputAutomationRobotUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationRobotUtil()
   RETURN Self

    
METHOD getChangeEvent_1(l_inputRobotInterface) CLASS InputAutomationRobotUtil_jstatics
   LOCAL l_inputAutomationRobotInterfaceWrapper, l_inputAutomationRobotChangeEvent
        l_inputAutomationRobotInterfaceWrapper := InputAutomationRobotInterfaceWrapper():jinit_InputAutomationRobotInterfaceWrapper_1( l_inputRobotInterface )
        l_inputAutomationRobotChangeEvent := InputAutomationRobotChangeEvent():jinit_InputAutomationRobotChangeEvent_1( l_inputAutomationRobotInterfaceWrapper )
        RETURN l_inputAutomationRobotChangeEvent



