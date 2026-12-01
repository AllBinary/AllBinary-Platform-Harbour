// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include "hbclass.ch"

CREATE CLASS StringUtil INHERIT JObject
   VAR f_INIT_STRING
   VAR f_NULL_STRING
   VAR f_EMPTY_STRING
   VAR f_ONE_EMPTY_STRING_ARRAY
   VAR f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS
   VAR f_stringArray
   METHOD initFields_StringUtil()
   METHOD jinit_StringUtil_0()
   METHOD getNonNull_1(l_string)
   METHOD getArrayInstance_0()
   METHOD count_2(l_string, l_aChar)
   METHOD toString_1(l_anyType)
ENDCLASS

CREATE CLASS StringUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StringUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StringUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StringUtil_jstatics
    ::f_instance := StringUtil():jinit_StringUtil_0()
   RETURN Self

METHOD initFields_StringUtil() CLASS StringUtil
   StringUtil_jcls()
    ::f_INIT_STRING := String_jcls():newString_1( e"" )
    ::f_NULL_STRING := e"null"
    ::f_EMPTY_STRING := e""
    ::f_ONE_EMPTY_STRING_ARRAY := { Self:f_EMPTY_STRING }
    ::f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS := JR_NewArray2( 0, 0, NIL )
    ::f_stringArray := JR_NewArray( 0, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS StringUtil_jstatics
        RETURN StringUtil_jcls():f_instance

    
METHOD jinit_StringUtil_0() CLASS StringUtil
   ::JObject:jinit_JObject_0()
   ::initFields_StringUtil()
   RETURN Self

    
METHOD getNonNull_1(l_string) CLASS StringUtil
        RETURN l_string

    
METHOD getArrayInstance_0() CLASS StringUtil
        RETURN Self:f_stringArray

    
METHOD count_2(l_string, l_aChar) CLASS StringUtil
   LOCAL l_count, l_size, l_index, jvforN66899
        l_count := 0
        l_size := l_string:length_0()
        l_index := 0
        jvforN66899 := .T.
        DO WHILE IIF( jvforN66899, ( jvforN66899 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( l_string:charAt_1( l_index ) == l_aChar )
                l_count++
            ENDIF
        ENDDO
        RETURN l_count

    
METHOD toString_1(l_anyType) CLASS StringUtil
        IF ( l_anyType != NIL )
            RETURN l_anyType:toString_0()
        ELSE
            RETURN Self:f_NULL_STRING
        ENDIF
    RETURN NIL



