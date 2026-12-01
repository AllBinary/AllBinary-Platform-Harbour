// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleFactoryInterface INHERIT JObject
   MESSAGE initFields_InputAutomationModule_f0b0b5f1ab METHOD jm1()
   MESSAGE jinit_InputAutomationModuleFacto_b97ba429c3 METHOD jm2()
   METHOD getName_0()
   METHOD getConfigurationJPanel_0()
   METHOD getHelpSet_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS InputAutomationModuleFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleFactoryInterface
   InputAutomationModuleFactoryInterface_jcls()
   RETURN Self

METHOD jm2() CLASS InputAutomationModuleFactoryInterface
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_f0b0b5f1ab()
   RETURN Self

    
METHOD getName_0() CLASS InputAutomationModuleFactoryInterface
        RETURN NIL

    
METHOD getConfigurationJPanel_0() CLASS InputAutomationModuleFactoryInterface
        RETURN NIL

    
METHOD getHelpSet_0() CLASS InputAutomationModuleFactoryInterface
        RETURN NIL

    
METHOD getInstance_0() CLASS InputAutomationModuleFactoryInterface
        RETURN NIL



