// Generated Code Do Not Modify
// package bundle.input.automation.robot
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotService INHERIT JObject
   VAR f_inputRobotInterfaceArray
   MESSAGE initFields_InputAutomationRobotService METHOD jm1()
   METHOD jifaces()
   METHOD jinit_InputAutomationRobotService_1(l_inputRobotInterfaceArray)
   METHOD getInputRobotInterfaceArray_0()
   METHOD setInputRobotInterfaceArray_1(l_inputRobotInterfaceArray)
ENDCLASS

CREATE CLASS InputAutomationRobotService_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotService_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotService
   InputAutomationRobotService_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationRobotService
   RETURN " InputAutomationRobotServiceInterface " + ::JObject:jifaces()

    
METHOD jinit_InputAutomationRobotService_1(l_inputRobotInterfaceArray) CLASS InputAutomationRobotService
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationRobotService()
        ::setInputRobotInterfaceArray_1( l_inputRobotInterfaceArray )
   RETURN Self

    
METHOD getInputRobotInterfaceArray_0() CLASS InputAutomationRobotService
        RETURN Self:f_inputRobotInterfaceArray

    
METHOD setInputRobotInterfaceArray_1(l_inputRobotInterfaceArray) CLASS InputAutomationRobotService
        Self:f_inputRobotInterfaceArray := l_inputRobotInterfaceArray
    RETURN NIL



