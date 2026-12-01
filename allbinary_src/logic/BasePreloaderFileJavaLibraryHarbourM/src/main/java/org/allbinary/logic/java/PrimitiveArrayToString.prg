// Generated Code Do Not Modify
// package org.allbinary.logic.java
#include "hbclass.ch"

CREATE CLASS PrimitiveArrayToString INHERIT JObject
   METHOD initFields_PrimitiveArrayToString()
   METHOD jinit_PrimitiveArrayToString_0()
ENDCLASS

CREATE CLASS PrimitiveArrayToString_jstatics
   METHOD jclinit()
   METHOD toString_1(l_floats)
ENDCLASS

FUNCTION PrimitiveArrayToString_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimitiveArrayToString_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimitiveArrayToString_jstatics
   RETURN Self

METHOD initFields_PrimitiveArrayToString() CLASS PrimitiveArrayToString
   PrimitiveArrayToString_jcls()
   RETURN Self

METHOD jinit_PrimitiveArrayToString_0() CLASS PrimitiveArrayToString
   ::JObject:jinit_JObject_0()
   ::initFields_PrimitiveArrayToString()
   RETURN Self

    
METHOD toString_1(l_floats) CLASS PrimitiveArrayToString_jstatics
   LOCAL l_stringBuffer, l_index, jvforN66072
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := 0
        jvforN66072 := .T.
        DO WHILE IIF( jvforN66072, ( jvforN66072 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_floats ) ) )
            l_stringBuffer:appendfloat_1( l_floats[ l_index + 1 ] )
        ENDDO
        RETURN l_stringBuffer:toString_0()



