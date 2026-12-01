// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotInterfaceWrapper INHERIT JObject
   VAR f_inputRobotInterface
   MESSAGE initFields_InputAutomationRobotI_d82a3ef5d4 METHOD jm1()
   MESSAGE jinit_InputAutomationRobotInterfaceWrapper_1 METHOD jm2(l_inputRobotInterface)
   METHOD getInputRobotInterface_0()
   METHOD setInputRobotInterface_1(l_inputRobotInterface)
ENDCLASS

CREATE CLASS InputAutomationRobotInterfaceWrapper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotInterfaceWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotInterfaceWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotInterfaceWrapper_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotInterfaceWrapper
   InputAutomationRobotInterfaceWrapper_jcls()
   RETURN Self

    
METHOD jm2(l_inputRobotInterface) CLASS InputAutomationRobotInterfaceWrapper
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationRobotI_d82a3ef5d4()
        ::setInputRobotInterface_1( l_inputRobotInterface )
   RETURN Self

    
METHOD getInputRobotInterface_0() CLASS InputAutomationRobotInterfaceWrapper
        RETURN Self:f_inputRobotInterface

    
METHOD setInputRobotInterface_1(l_inputRobotInterface) CLASS InputAutomationRobotInterfaceWrapper
        Self:f_inputRobotInterface := l_inputRobotInterface
    RETURN NIL



