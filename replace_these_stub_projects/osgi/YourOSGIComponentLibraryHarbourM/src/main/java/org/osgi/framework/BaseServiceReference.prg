// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS BaseServiceReference INHERIT JObject
   METHOD initFields_BaseServiceReference()
   METHOD jifaces()
   METHOD jinit_BaseServiceReference_0()
   METHOD getProperty_1(l_key)
   METHOD getPropertyKeys_0()
   METHOD compareTo_1(l_o)
ENDCLASS

CREATE CLASS BaseServiceReference_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseServiceReference_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseServiceReference_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseServiceReference_jstatics
   RETURN Self

METHOD initFields_BaseServiceReference() CLASS BaseServiceReference
   BaseServiceReference_jcls()
   RETURN Self

METHOD jifaces() CLASS BaseServiceReference
   RETURN " ServiceReference " + ::JObject:jifaces()

METHOD jinit_BaseServiceReference_0() CLASS BaseServiceReference
   ::JObject:jinit_JObject_0()
   ::initFields_BaseServiceReference()
   RETURN Self

    
METHOD getProperty_1(l_key) CLASS BaseServiceReference
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPropertyKeys_0() CLASS BaseServiceReference
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD compareTo_1(l_o) CLASS BaseServiceReference
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



