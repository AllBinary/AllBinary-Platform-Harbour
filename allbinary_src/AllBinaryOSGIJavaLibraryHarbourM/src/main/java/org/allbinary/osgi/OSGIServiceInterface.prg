// Generated Code Do Not Modify
// package org.allbinary.osgi
#include "hbclass.ch"

CREATE CLASS OSGIServiceInterface INHERIT JObject
   METHOD jinit_OSGIServiceInterface_0()
ENDCLASS

CREATE CLASS OSGIServiceInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OSGIServiceInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OSGIServiceInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OSGIServiceInterface_jstatics
   RETURN Self

METHOD jinit_OSGIServiceInterface_0() CLASS OSGIServiceInterface
   RETURN Self



