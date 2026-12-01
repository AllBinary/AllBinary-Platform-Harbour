// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotServiceConsumer INHERIT InputAutomationServiceConsumer
   MESSAGE initFields_InputAutomationRobotS_30292241d1 METHOD jm1()
   MESSAGE jinit_InputAutomationRobotServiceConsumer_1 METHOD jm2(l_bundleContext)
ENDCLASS

CREATE CLASS InputAutomationRobotServiceConsumer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotServiceConsumer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotServiceConsumer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotServiceConsumer_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotServiceConsumer
   InputAutomationRobotServiceConsumer_jcls()
   RETURN Self

    
METHOD jm2(l_bundleContext) CLASS InputAutomationRobotServiceConsumer
        ::InputAutomationServiceConsumer:jinit_InputAutomationServiceConsumer_3( JR_ClassOf( "InputAutomationRobotServiceInterface" ):getName_0(), l_bundleContext, InputAutomationRobotOSGIServiceVisitor():jinit_InputAutomationRobotOSGISe_89de4b54a3() )
        ::initFields_InputAutomationRobotS_30292241d1()
   RETURN Self



