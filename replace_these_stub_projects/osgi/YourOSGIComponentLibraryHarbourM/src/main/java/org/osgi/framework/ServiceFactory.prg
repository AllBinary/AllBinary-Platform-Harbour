// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS ServiceFactory INHERIT JObject
   METHOD jinit_ServiceFactory_0()
ENDCLASS

CREATE CLASS ServiceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ServiceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ServiceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ServiceFactory_jstatics
   RETURN Self

METHOD jinit_ServiceFactory_0() CLASS ServiceFactory
   RETURN Self



