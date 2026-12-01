// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleServiceFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_inputAutomationModuleInterfaceArray
   MESSAGE initFields_InputAutomationModule_dd94b4edf1 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationModuleServiceFactory_0 METHOD jm2()
   METHOD getService_2(l_bundle, l_registration)
   METHOD ungetService_3(l_bundle, l_registration, l_service)
   MESSAGE getInputAutomationModuleInterfaceArray_0 METHOD jm3()
   MESSAGE setInputAutomationModuleInterfaceArray_1 METHOD jm4(l_inputAutomationModuleInterfaceArray)
ENDCLASS

CREATE CLASS InputAutomationModuleServiceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleServiceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleServiceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleServiceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleServiceFactory
   InputAutomationModuleServiceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationModuleServiceFactory
   RETURN " ServiceFactory " + ::JObject:jifaces()

    
METHOD jm2() CLASS InputAutomationModuleServiceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_dd94b4edf1()
   RETURN Self

    
METHOD getService_2(l_bundle, l_registration) CLASS InputAutomationModuleServiceFactory
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getService" )
        RETURN InputAutomationModuleService():jinit_InputAutomationModuleService_1( ::getInputAutomationModuleInterfaceArray_0() )

    
METHOD ungetService_3(l_bundle, l_registration, l_service) CLASS InputAutomationModuleServiceFactory
    RETURN NIL

    
METHOD jm3() CLASS InputAutomationModuleServiceFactory
        RETURN Self:f_inputAutomationModuleInterfaceArray

    
METHOD jm4(l_inputAutomationModuleInterfaceArray) CLASS InputAutomationModuleServiceFactory
        Self:f_inputAutomationModuleInterfaceArray := l_inputAutomationModuleInterfaceArray
    RETURN NIL



