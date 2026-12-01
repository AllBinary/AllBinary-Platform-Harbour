// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS NullServiceReference INHERIT JObject
   METHOD initFields_NullServiceReference()
   METHOD jinit_NullServiceReference_0()
   METHOD getProperty_1(l_key)
   METHOD getPropertyKeys_0()
   METHOD compareTo_1(l_o)
ENDCLASS

CREATE CLASS NullServiceReference_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullServiceReference_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullServiceReference_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullServiceReference_jstatics
   RETURN Self

METHOD initFields_NullServiceReference() CLASS NullServiceReference
   NullServiceReference_jcls()
   RETURN Self

METHOD jinit_NullServiceReference_0() CLASS NullServiceReference
   ::JObject:jinit_JObject_0()
   ::initFields_NullServiceReference()
   RETURN Self

    
METHOD getProperty_1(l_key) CLASS NullServiceReference
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT

    
METHOD getPropertyKeys_0() CLASS NullServiceReference
        RETURN StringUtil_jcls():getInstance_0():getArrayInstance_0()

    
METHOD compareTo_1(l_o) CLASS NullServiceReference
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



