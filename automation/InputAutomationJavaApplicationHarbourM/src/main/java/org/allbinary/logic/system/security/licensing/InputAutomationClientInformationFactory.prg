// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS InputAutomationClientInformationFactory INHERIT JObject
   MESSAGE initFields_InputAutomationClient_90c466a139 METHOD jm1()
   MESSAGE jinit_InputAutomationClientInfor_9dcc990011 METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationClientInformationFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputAutomationClientInformationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationClientInformationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationClientInformationFactory_jstatics
    ::f_instance := InputAutomationClientInformation():jinit_InputAutomationClientInformation_0()
   RETURN Self

METHOD jm1() CLASS InputAutomationClientInformationFactory
   InputAutomationClientInformationFactory_jcls()
   RETURN Self

METHOD jm2() CLASS InputAutomationClientInformationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationClient_90c466a139()
   RETURN Self

    
METHOD getInstance_0() CLASS InputAutomationClientInformationFactory_jstatics
        RETURN InputAutomationClientInformationFactory_jcls():f_instance



