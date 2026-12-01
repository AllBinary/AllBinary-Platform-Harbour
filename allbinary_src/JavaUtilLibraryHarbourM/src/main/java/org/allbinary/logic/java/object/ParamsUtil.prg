// Generated Code Do Not Modify
// package org.allbinary.logic.java.anyType
#include "hbclass.ch"

CREATE CLASS ParamsUtil INHERIT JObject
   METHOD initFields_ParamsUtil()
   METHOD jinit_ParamsUtil_0()
ENDCLASS

CREATE CLASS ParamsUtil_jstatics
   METHOD jclinit()
   METHOD viewParams_1(l_params)
ENDCLASS

FUNCTION ParamsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ParamsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ParamsUtil_jstatics
   RETURN Self

METHOD initFields_ParamsUtil() CLASS ParamsUtil
   ParamsUtil_jcls()
   RETURN Self

    
METHOD jinit_ParamsUtil_0() CLASS ParamsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ParamsUtil()
   RETURN Self

    
METHOD viewParams_1(l_params) CLASS ParamsUtil_jstatics
   LOCAL l_stringBuffer, l_index, jvforN66555
        IF ( l_params != NIL )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_index := 0
            jvforN66555 := .T.
            DO WHILE IIF( jvforN66555, ( jvforN66555 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_params ) ) )
                l_stringBuffer:append_1( e" " )
                l_stringBuffer:append_1( l_params[ l_index + 1 ]:getName_0() )
            ENDDO
            RETURN l_stringBuffer:toString_0()
        ELSE
            RETURN e"Params Null"
        ENDIF
    RETURN NIL



