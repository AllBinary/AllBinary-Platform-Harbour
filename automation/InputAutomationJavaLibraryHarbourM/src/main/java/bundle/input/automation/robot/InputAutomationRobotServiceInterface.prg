// Generated Code Do Not Modify
// package bundle.input.automation.robot
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotServiceInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_InputAutomationRobotServiceInterface_0 METHOD jm1()
   MESSAGE getInputRobotInterfaceArray_0 METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationRobotServiceInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotServiceInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotServiceInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotServiceInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS InputAutomationRobotServiceInterface
   RETURN " OSGIServiceInterface " + ::JObject:jifaces()

METHOD jm1() CLASS InputAutomationRobotServiceInterface
   RETURN Self

    
METHOD jm2() CLASS InputAutomationRobotServiceInterface
   Break( JR_AbstractMethod( "getInputRobotInterfaceArray" ) )
   RETURN NIL



