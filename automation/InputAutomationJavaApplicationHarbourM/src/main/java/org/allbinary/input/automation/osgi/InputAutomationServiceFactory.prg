// Generated Code Do Not Modify
// package org.allbinary.input.automation.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationServiceFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_InputAutomationServiceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationServiceFactory_0 METHOD jm2()
   METHOD getService_2(l_bundle, l_registration)
   METHOD ungetService_3(l_bundle, l_registration, l_service)
ENDCLASS

CREATE CLASS InputAutomationServiceFactory_jstatics
   VAR f_inputAutomationServiceFactory
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputAutomationServiceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationServiceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationServiceFactory_jstatics
    ::f_inputAutomationServiceFactory := InputAutomationServiceFactory():jinit_InputAutomationServiceFactory_0()
   RETURN Self

METHOD jm1() CLASS InputAutomationServiceFactory
   InputAutomationServiceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationServiceFactory
   RETURN " ServiceFactory " + ::JObject:jifaces()

    
METHOD jm2() CLASS InputAutomationServiceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationServiceFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS InputAutomationServiceFactory_jstatics
        RETURN InputAutomationServiceFactory_jcls():f_inputAutomationServiceFactory

    
METHOD getService_2(l_bundle, l_registration) CLASS InputAutomationServiceFactory
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getService" )
        RETURN InputAutomationJFrame_jcls():getInstance_0()

    
METHOD ungetService_3(l_bundle, l_registration, l_service) CLASS InputAutomationServiceFactory
    RETURN NIL



