// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS InputAutomationClientInformation INHERIT AbeClientInformation
   MESSAGE initFields_InputAutomationClientInformation METHOD jm1()
   MESSAGE jinit_InputAutomationClientInformation_0 METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationClientInformation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationClientInformation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationClientInformation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationClientInformation_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationClientInformation
   InputAutomationClientInformation_jcls()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationClientInformation
        ::AbeClientInformation:jinit_AbeClientInformation_4( e"InputAutomationTool", e"0.0.1", e"InputAutomationTool 0.0.1", e"IA" )
        ::initFields_InputAutomationClientInformation()
   RETURN Self



