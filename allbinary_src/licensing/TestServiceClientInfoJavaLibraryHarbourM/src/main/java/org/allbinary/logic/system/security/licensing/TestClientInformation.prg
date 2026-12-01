// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS TestClientInformation INHERIT AbeClientInformation
   METHOD initFields_TestClientInformation()
   METHOD jinit_TestClientInformation_0()
ENDCLASS

CREATE CLASS TestClientInformation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestClientInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestClientInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestClientInformation_jstatics
   RETURN Self

METHOD initFields_TestClientInformation() CLASS TestClientInformation
   TestClientInformation_jcls()
   RETURN Self

    
METHOD jinit_TestClientInformation_0() CLASS TestClientInformation
        ::AbeClientInformation:jinit_AbeClientInformation_4( e"Test App Name", e"0.0.1", e"Test App Name 0.0.1", e"TA" )
        ::initFields_TestClientInformation()
   RETURN Self



