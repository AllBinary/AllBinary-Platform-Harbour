// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS PrimitiveLongUtil INHERIT JObject
   VAR f_logUtil
   VAR f_powerOfTen INIT 0
   VAR f_maxValue INIT 0
   VAR f_maxDigits INIT 0
   VAR f_charArray
   VAR f_currentTotalDigits INIT 0
   VAR f_primitiveLongSingleton
   METHOD initFields_PrimitiveLongUtil()
   METHOD jinit_PrimitiveLongUtil_2(l_powerOfTen, l_unused)
   METHOD getCharArray_1(l_value)
   METHOD setCurrentTotalDigits_1(l_currentTotalDigits)
   METHOD getCurrentTotalDigits_0()
   METHOD getMaxDigits_0()
ENDCLASS

CREATE CLASS PrimitiveLongUtil_jstatics
   METHOD jclinit()
   METHOD createPowerOfTen_1(l_powerOfTen)
ENDCLASS

FUNCTION PrimitiveLongUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimitiveLongUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimitiveLongUtil_jstatics
   RETURN Self

METHOD initFields_PrimitiveLongUtil() CLASS PrimitiveLongUtil
   PrimitiveLongUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_primitiveLongSingleton := PrimitiveLongSingleton_jcls():getInstance_0()
   RETURN Self

    
METHOD createPowerOfTen_1(l_powerOfTen) CLASS PrimitiveLongUtil_jstatics
   LOCAL l_primitiveLongUtil, l_logUtil, l_commonStrings
        l_primitiveLongUtil := PrimitiveLongUtil():jinit_PrimitiveLongUtil_2( l_powerOfTen, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
        IF ( JR_IRem( l_powerOfTen, 10 ) != 0 )
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_primitiveLongUtil, l_commonStrings:f_CONSTRUCTOR, Exception():jinit_Exception_1( e"Max must be power of 10" ) )
        ENDIF
        RETURN l_primitiveLongUtil

    
METHOD jinit_PrimitiveLongUtil_2(l_powerOfTen, l_unused) CLASS PrimitiveLongUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PrimitiveLongUtil()
        Self:f_maxDigits := MathUtil_jcls():getInstance_0():getTotalDigits_1( l_powerOfTen )
        Self:f_powerOfTen := l_powerOfTen
        Self:f_maxValue := JR_I32( (JR_I32( l_powerOfTen * 10 )) - 1 )
        Self:f_charArray := JR_NewArray( Self:f_maxDigits, 0 )
   RETURN Self

    
METHOD getCharArray_1(l_value) CLASS PrimitiveLongUtil
   LOCAL l_index, l_div, l_lastValue, l_digit
        IF ( l_value < 10 )
            ::setCurrentTotalDigits_1( 1 )
            RETURN Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAYS[ l_value + 1 ]
        ENDIF
        IF ( l_value > Self:f_maxValue )
            ::setCurrentTotalDigits_1( 3 )
            RETURN Self:f_primitiveLongSingleton:f_UNK
        ENDIF
        l_index := 0
        l_div := Self:f_powerOfTen
        l_lastValue := 0
        DO WHILE ( l_div >= 1 )
            l_digit := JR_IDiv( (JR_I32( l_value - l_lastValue )), l_div )
            IF ( ( l_digit >= 0 ) .AND. ( l_digit < 10 ) )
                IF ( ( l_digit == 0 ) .AND. ( l_index == 0 ) )
                ELSE
                    Self:f_charArray[ ( l_index++ ) + 1 ] := Self:f_primitiveLongSingleton:f_NUMBER_CHAR_ARRAY[ l_digit + 1 ]
                ENDIF
                l_lastValue := JR_I32( l_lastValue + JR_I32( l_digit * l_div ) )
            ENDIF
            l_div := JR_IDiv( l_div, 10 )
        ENDDO
        ::setCurrentTotalDigits_1( l_index )
        RETURN Self:f_charArray

    
METHOD setCurrentTotalDigits_1(l_currentTotalDigits) CLASS PrimitiveLongUtil
        Self:f_currentTotalDigits := l_currentTotalDigits
    RETURN NIL

    
METHOD getCurrentTotalDigits_0() CLASS PrimitiveLongUtil
        RETURN Self:f_currentTotalDigits

    
METHOD getMaxDigits_0() CLASS PrimitiveLongUtil
        RETURN Self:f_maxDigits



