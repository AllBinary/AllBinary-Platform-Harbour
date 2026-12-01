// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include "hbclass.ch"

CREATE CLASS StringValidationUtil INHERIT JObject
   VAR f_stringUtil
   VAR f_tsUtil
   METHOD initFields_StringValidationUtil()
   METHOD jinit_StringValidationUtil_0()
   METHOD containsSpaces_1(l_value)
   METHOD isNumber_1(l_value)
   METHOD isNumberFromChar_1(l_digit)
   METHOD isValidRequired_3(l_value, l_min, l_max)
   METHOD isValidRequiredNumber_3(l_value, l_min, l_max)
   METHOD isValidNotRequired_3(l_value, l_min, l_max)
   METHOD isValidNotRequiredNumber_3(l_value, l_min, l_max)
   METHOD isEmpty_1(l_string)
ENDCLASS

CREATE CLASS StringValidationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StringValidationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StringValidationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StringValidationUtil_jstatics
    ::f_instance := StringValidationUtil():jinit_StringValidationUtil_0()
   RETURN Self

METHOD initFields_StringValidationUtil() CLASS StringValidationUtil
   StringValidationUtil_jcls()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StringValidationUtil_jstatics
        RETURN StringValidationUtil_jcls():f_instance

    
METHOD jinit_StringValidationUtil_0() CLASS StringValidationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_StringValidationUtil()
   RETURN Self

    
METHOD containsSpaces_1(l_value) CLASS StringValidationUtil
        IF ( l_value:indexOf_1( JR_CharString( 32 ) ) >= 0 )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isNumber_1(l_value) CLASS StringValidationUtil
   LOCAL l_numberOfDecimalPoints, l_index, jvforN66533, l_digit
        l_numberOfDecimalPoints := 0
        l_index := 0
        jvforN66533 := .T.
        DO WHILE IIF( jvforN66533, ( jvforN66533 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_value:length_0() ) )
            l_digit := l_value:charAt_1( l_index )
            IF ( ( ! ::isNumberFromChar_1( l_digit ) ) .AND. ( l_digit != 46 ) )
                RETURN .F.
            ENDIF
            IF ( l_digit == 46 )
                l_numberOfDecimalPoints++
                IF ( l_numberOfDecimalPoints > 1 )
                    RETURN .F.
                ENDIF
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD isNumberFromChar_1(l_digit) CLASS StringValidationUtil
        IF ( ( ( ( ( ( ( ( ( ( l_digit != 48 ) .AND. ( l_digit != 49 ) ) .AND. ( l_digit != 50 ) ) .AND. ( l_digit != 51 ) ) .AND. ( l_digit != 52 ) ) .AND. ( l_digit != 53 ) ) .AND. ( l_digit != 54 ) ) .AND. ( l_digit != 55 ) ) .AND. ( l_digit != 56 ) ) .AND. ( l_digit != 57 ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD isValidRequired_3(l_value, l_min, l_max) CLASS StringValidationUtil
        IF ( ( l_value:length_0() < l_min ) .OR. ( l_value:length_0() > l_max ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD isValidRequiredNumber_3(l_value, l_min, l_max) CLASS StringValidationUtil
        IF ( ( ::isEmpty_1( l_value ) .OR. ( l_value:length_0() < l_min ) ) .OR. ( l_value:length_0() > l_max ) )
            RETURN .F.
        ENDIF
        IF ( ! ::isNumber_1( l_value ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD isValidNotRequired_3(l_value, l_min, l_max) CLASS StringValidationUtil
        IF ( l_value:length_0() > 0 )
            IF ( ( l_value:length_0() < l_min ) .OR. ( l_value:length_0() > l_max ) )
                RETURN .F.
            ENDIF
        ENDIF
        RETURN .T.

    
METHOD isValidNotRequiredNumber_3(l_value, l_min, l_max) CLASS StringValidationUtil
        IF ( l_value:length_0() > 0 )
            IF ( ( ( Self:f_tsUtil:compareTo_2( l_value, Self:f_stringUtil:f_NULL_STRING ) == 0 ) .OR. ( l_value:length_0() < l_min ) ) .OR. ( l_value:length_0() > l_max ) )
                RETURN .F.
            ENDIF
            IF ( ! ::isNumber_1( l_value ) )
                RETURN .F.
            ENDIF
        ENDIF
        RETURN .T.

    
METHOD isEmpty_1(l_string) CLASS StringValidationUtil
        IF ( ( Self:f_tsUtil:compareTo_2( l_string, Self:f_stringUtil:f_NULL_STRING ) != 0 ) .AND. ( Self:f_tsUtil:compareTo_2( l_string, Self:f_stringUtil:f_EMPTY_STRING ) != 0 ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL



