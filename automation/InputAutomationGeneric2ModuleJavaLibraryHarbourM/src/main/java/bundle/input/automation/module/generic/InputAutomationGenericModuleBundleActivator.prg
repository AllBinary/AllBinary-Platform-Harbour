// Generated Code Do Not Modify
// package bundle.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS InputAutomationGenericModuleBundleActivator INHERIT InputAutomationModuleBundleActivator
   MESSAGE initFields_InputAutomationGeneri_bcf35c16e0 METHOD jm1()
   MESSAGE jinit_InputAutomationGenericModu_96ce8c9c78 METHOD jm2()
   METHOD init_0()
ENDCLASS

CREATE CLASS InputAutomationGenericModuleBundleActivator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationGenericModuleBundleActivator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationGenericModuleBundleActivator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationGenericModuleBundleActivator_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationGenericModuleBundleActivator
   InputAutomationGenericModuleBundleActivator_jcls()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationGenericModuleBundleActivator
   ::InputAutomationModuleBundleActivator:jinit_InputAutomationModuleBundleActivator_0()
   ::initFields_InputAutomationGeneri_bcf35c16e0()
   RETURN Self

    
METHOD init_0() CLASS InputAutomationGenericModuleBundleActivator
   LOCAL l_inputAutomationGenericModuleServiceFactory
        l_inputAutomationGenericModuleServiceFactory := InputAutomationGenericModuleServiceFactory_jcls():getInstance_0()
        ::setInputAutomationModuleInterface_1( l_inputAutomationGenericModuleServiceFactory:getInputAutomationModuleInterfaceArray_0() )
        ::setServiceFactory_1( l_inputAutomationGenericModuleServiceFactory )
    RETURN NIL



