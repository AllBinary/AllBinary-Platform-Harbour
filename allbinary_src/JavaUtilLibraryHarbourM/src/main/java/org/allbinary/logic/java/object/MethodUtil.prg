// Generated Code Do Not Modify
// package org.allbinary.logic.java.anyType
#include "hbclass.ch"

CREATE CLASS MethodUtil INHERIT JObject
   METHOD initFields_MethodUtil()
   METHOD jinit_MethodUtil_0()
ENDCLASS

CREATE CLASS MethodUtil_jstatics
   METHOD jclinit()
   METHOD viewAll_2(l_myClass, l_lineBreak)
ENDCLASS

FUNCTION MethodUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MethodUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MethodUtil_jstatics
   RETURN Self

METHOD initFields_MethodUtil() CLASS MethodUtil
   MethodUtil_jcls()
   RETURN Self

    
METHOD jinit_MethodUtil_0() CLASS MethodUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MethodUtil()
   RETURN Self

    
METHOD viewAll_2(l_myClass, l_lineBreak) CLASS MethodUtil_jstatics
   LOCAL l_stringBuffer, l_method, l_index, jvforN67157
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_method := l_myClass:getMethods_0()
        l_stringBuffer:append_1( e"Methods: " )
        l_stringBuffer:append_1( l_lineBreak )
        l_index := 0
        jvforN67157 := .T.
        DO WHILE IIF( jvforN67157, ( jvforN67157 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_method ) ) )
            l_stringBuffer:append_1( l_method[ l_index + 1 ]:getReturnType_0():getName_0() )
            l_stringBuffer:append_1( e" " )
            l_stringBuffer:append_1( l_method[ l_index + 1 ]:getName_0() )
            l_stringBuffer:append_1( e"(" )
            ParamsUtil_jcls():viewParams_1( l_method[ l_index + 1 ]:getParameterTypes_0() )
            l_stringBuffer:append_1( e")" )
            l_stringBuffer:append_1( l_lineBreak )
        ENDDO
        RETURN l_stringBuffer:toString_0()



