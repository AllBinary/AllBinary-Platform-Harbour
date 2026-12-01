// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleServiceConsumer INHERIT InputAutomationServiceConsumer
   MESSAGE initFields_InputAutomationModule_c4c19663ef METHOD jm1()
   MESSAGE jinit_InputAutomationModuleServiceConsumer_1 METHOD jm2(l_bundleContext)
ENDCLASS

CREATE CLASS InputAutomationModuleServiceConsumer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleServiceConsumer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleServiceConsumer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleServiceConsumer_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleServiceConsumer
   InputAutomationModuleServiceConsumer_jcls()
   RETURN Self

    
METHOD jm2(l_bundleContext) CLASS InputAutomationModuleServiceConsumer
        ::InputAutomationServiceConsumer:jinit_InputAutomationServiceConsumer_3( JR_ClassOf( "InputAutomationModuleServiceInterface" ):getName_0(), l_bundleContext, InputAutomationModuleOSGIServiceVisitor():jinit_InputAutomationModuleOSGIS_5b39ca18f3() )
        ::initFields_InputAutomationModule_c4c19663ef()
   RETURN Self



