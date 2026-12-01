// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include "hbclass.ch"

CREATE CLASS StringValidationJSEUtil INHERIT JObject
   METHOD initFields_StringValidationJSEUtil()
   METHOD jinit_StringValidationJSEUtil_0()
ENDCLASS

CREATE CLASS StringValidationJSEUtil_jstatics
   METHOD jclinit()
   METHOD isBlank_1(l_string)
ENDCLASS

FUNCTION StringValidationJSEUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StringValidationJSEUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StringValidationJSEUtil_jstatics
   RETURN Self

METHOD initFields_StringValidationJSEUtil() CLASS StringValidationJSEUtil
   StringValidationJSEUtil_jcls()
   RETURN Self

    
METHOD jinit_StringValidationJSEUtil_0() CLASS StringValidationJSEUtil
   ::JObject:jinit_JObject_0()
   ::initFields_StringValidationJSEUtil()
   RETURN Self

    
METHOD isBlank_1(l_string) CLASS StringValidationJSEUtil_jstatics
   LOCAL l_len, l_i, jvforN66173, l_c
        l_len := l_string:length_0()
        l_i := 0
        jvforN66173 := .T.
        DO WHILE IIF( jvforN66173, ( jvforN66173 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_len ) )
            l_c := l_string:charAt_1( l_i )
            IF ( JR_Eq( Character_jcls():isWhitespace_1( l_c ), .F. ) )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.



