// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS ServiceRegistration INHERIT JObject
   METHOD jinit_ServiceRegistration_0()
   METHOD getReference_0()
ENDCLASS

CREATE CLASS ServiceRegistration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ServiceRegistration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ServiceRegistration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ServiceRegistration_jstatics
   RETURN Self

METHOD jinit_ServiceRegistration_0() CLASS ServiceRegistration
   RETURN Self

    
METHOD getReference_0() CLASS ServiceRegistration
   Break( JR_AbstractMethod( "getReference" ) )
   RETURN NIL



