// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS ServiceReference INHERIT JObject
   METHOD jifaces()
   METHOD jinit_ServiceReference_0()
   METHOD getProperty_1(l_key)
   METHOD getPropertyKeys_0()
ENDCLASS

CREATE CLASS ServiceReference_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ServiceReference_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ServiceReference_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ServiceReference_jstatics
   RETURN Self

METHOD jifaces() CLASS ServiceReference
   RETURN " Comparable " + ::JObject:jifaces()

METHOD jinit_ServiceReference_0() CLASS ServiceReference
   RETURN Self

    
METHOD getProperty_1(l_key) CLASS ServiceReference
   Break( JR_AbstractMethod( "getProperty" ) )
   RETURN NIL

    
METHOD getPropertyKeys_0() CLASS ServiceReference
   Break( JR_AbstractMethod( "getPropertyKeys" ) )
   RETURN NIL



