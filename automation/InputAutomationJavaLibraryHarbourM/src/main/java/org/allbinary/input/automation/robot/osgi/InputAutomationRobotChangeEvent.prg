// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotChangeEvent INHERIT JObject
   VAR f_inputAutomationRobotInterfaceWrapper
   MESSAGE initFields_InputAutomationRobotChangeEvent METHOD jm1()
   MESSAGE jinit_InputAutomationRobotChangeEvent_1 METHOD jm2(l_inputAutomationRobotInterfaceWrapper)
   MESSAGE getInputAutomationRobotInterfaceWrapper_0 METHOD jm3()
   MESSAGE setInputAutomationRobotInterfaceWrapper_1 METHOD jm4(l_inputAutomationRobotInterfaceWrapper)
ENDCLASS

CREATE CLASS InputAutomationRobotChangeEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotChangeEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotChangeEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotChangeEvent_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotChangeEvent
   InputAutomationRobotChangeEvent_jcls()
   RETURN Self

    
METHOD jm2(l_inputAutomationRobotInterfaceWrapper) CLASS InputAutomationRobotChangeEvent
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationRobotChangeEvent()
        ::setInputAutomationRobotInterfaceWrapper_1( l_inputAutomationRobotInterfaceWrapper )
   RETURN Self

    
METHOD jm3() CLASS InputAutomationRobotChangeEvent
        RETURN Self:f_inputAutomationRobotInterfaceWrapper

    
METHOD jm4(l_inputAutomationRobotInterfaceWrapper) CLASS InputAutomationRobotChangeEvent
        Self:f_inputAutomationRobotInterfaceWrapper := l_inputAutomationRobotInterfaceWrapper
    RETURN NIL



