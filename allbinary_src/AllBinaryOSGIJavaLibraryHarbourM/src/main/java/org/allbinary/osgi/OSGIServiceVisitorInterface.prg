// Generated Code Do Not Modify
// package org.allbinary.osgi
#include "hbclass.ch"

CREATE CLASS OSGIServiceVisitorInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_OSGIServiceVisitorInterface_0()
   METHOD visit_1(l_osgiServiceInterface)
ENDCLASS

CREATE CLASS OSGIServiceVisitorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OSGIServiceVisitorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OSGIServiceVisitorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OSGIServiceVisitorInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS OSGIServiceVisitorInterface
   RETURN " VisitorInterface " + ::JObject:jifaces()

METHOD jinit_OSGIServiceVisitorInterface_0() CLASS OSGIServiceVisitorInterface
   RETURN Self

    
METHOD visit_1(l_osgiServiceInterface) CLASS OSGIServiceVisitorInterface
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



