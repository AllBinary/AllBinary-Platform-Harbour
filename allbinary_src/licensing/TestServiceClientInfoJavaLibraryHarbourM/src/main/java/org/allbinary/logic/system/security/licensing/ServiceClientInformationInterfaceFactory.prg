// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS ServiceClientInformationInterfaceFactory INHERIT JObject
   MESSAGE initFields_ServiceClientInformat_da54d5338e METHOD jm1()
   MESSAGE jinit_ServiceClientInformationIn_fcd7b88338 METHOD jm2()
ENDCLASS

CREATE CLASS ServiceClientInformationInterfaceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ServiceClientInformationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ServiceClientInformationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ServiceClientInformationInterfaceFactory_jstatics
    ::f_instance := TestClientInformation():jinit_TestClientInformation_0()
   RETURN Self

METHOD jm1() CLASS ServiceClientInformationInterfaceFactory
   ServiceClientInformationInterfaceFactory_jcls()
   RETURN Self

METHOD jm2() CLASS ServiceClientInformationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ServiceClientInformat_da54d5338e()
   RETURN Self

    
METHOD getInstance_0() CLASS ServiceClientInformationInterfaceFactory_jstatics
        RETURN ServiceClientInformationInterfaceFactory_jcls():f_instance



