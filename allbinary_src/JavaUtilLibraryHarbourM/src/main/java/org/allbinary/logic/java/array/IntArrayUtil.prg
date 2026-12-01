// Generated Code Do Not Modify
// package org.allbinary.logic.java.array
#include "hbclass.ch"

CREATE CLASS IntArrayUtil INHERIT JObject
   METHOD initFields_IntArrayUtil()
   METHOD jinit_IntArrayUtil_0()
ENDCLASS

CREATE CLASS IntArrayUtil_jstatics
   METHOD jclinit()
   METHOD toString_1_intA(l_array)
   METHOD toString_1_intAA(l_array)
   METHOD toString_1_intAAA(l_array)
   METHOD toString_1(a1)
ENDCLASS

FUNCTION IntArrayUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IntArrayUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IntArrayUtil_jstatics
   RETURN Self

METHOD initFields_IntArrayUtil() CLASS IntArrayUtil
   IntArrayUtil_jcls()
   RETURN Self

    
METHOD jinit_IntArrayUtil_0() CLASS IntArrayUtil
   ::JObject:jinit_JObject_0()
   ::initFields_IntArrayUtil()
   RETURN Self

    
METHOD toString_1_intA(l_array) CLASS IntArrayUtil_jstatics
   LOCAL l_stringBuffer, l_index, jvforN66104
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := 0
        jvforN66104 := .T.
        DO WHILE IIF( jvforN66104, ( jvforN66104 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_array ) ) )
            l_stringBuffer:appendint_1( l_array[ l_index + 1 ] )
            IF ( l_index < Len( l_array ) )
                l_stringBuffer:append_1( e", " )
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD toString_1_intAA(l_array) CLASS IntArrayUtil_jstatics
   LOCAL l_stringBuffer, l_index, jvforN66411, l_index2, jvforN66446
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := 0
        jvforN66411 := .T.
        DO WHILE IIF( jvforN66411, ( jvforN66411 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_array ) ) )
            l_stringBuffer:append_1( e"{" )
            l_index2 := 0
            jvforN66446 := .T.
            DO WHILE IIF( jvforN66446, ( jvforN66446 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < Len( l_array[ l_index + 1 ] ) ) )
                l_stringBuffer:appendint_1( JR_D2I( l_array[ l_index + 1 ][ l_index2 + 1 ] ) )
                IF ( l_index2 < JR_I32( Len( l_array[ l_index + 1 ] ) - 1 ) )
                    l_stringBuffer:append_1( e", " )
                ENDIF
            ENDDO
            l_stringBuffer:append_1( e"}" )
            IF ( l_index < JR_I32( Len( l_array ) - 1 ) )
                l_stringBuffer:append_1( e", \n" )
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD toString_1_intAAA(l_array) CLASS IntArrayUtil_jstatics
   LOCAL l_stringBuffer, l_index, jvforN66980, l_index2, jvforN67015, l_index3, jvforN67050
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := 0
        jvforN66980 := .T.
        DO WHILE IIF( jvforN66980, ( jvforN66980 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_array ) ) )
            l_stringBuffer:append_1( e"{" )
            l_index2 := 0
            jvforN67015 := .T.
            DO WHILE IIF( jvforN67015, ( jvforN67015 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < Len( l_array[ l_index + 1 ] ) ) )
                l_stringBuffer:append_1( e"{" )
                l_index3 := 0
                jvforN67050 := .T.
                DO WHILE IIF( jvforN67050, ( jvforN67050 := .F., .T. ), ( l_index3++, .T. ) ) .AND. ( ( l_index3 < Len( l_array[ l_index + 1 ][ l_index2 + 1 ] ) ) )
                    l_stringBuffer:appendint_1( JR_D2I( l_array[ l_index + 1 ][ l_index2 + 1 ][ l_index3 + 1 ] ) )
                    IF ( l_index3 < JR_I32( Len( l_array[ l_index + 1 ][ l_index2 + 1 ] ) - 1 ) )
                        l_stringBuffer:append_1( e", " )
                    ENDIF
                ENDDO
                l_stringBuffer:append_1( e"}" )
                IF ( l_index2 < JR_I32( Len( l_array[ l_index + 1 ] ) - 1 ) )
                    l_stringBuffer:append_1( e", " )
                ENDIF
            ENDDO
            l_stringBuffer:append_1( e"}" )
            IF ( l_index < JR_I32( Len( l_array ) - 1 ) )
                l_stringBuffer:append_1( e", \n" )
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()


METHOD toString_1(a1) CLASS IntArrayUtil_jstatics
    IF JR_IsArr(a1)
        RETURN ::toString_1_intA(a1)
    ENDIF
    IF JR_IsArr(a1)
        RETURN ::toString_1_intAA(a1)
    ENDIF
    IF JR_IsArr(a1)
        RETURN ::toString_1_intAAA(a1)
    ENDIF
    RETURN ::toString_1_intA(a1)


