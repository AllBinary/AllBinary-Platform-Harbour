// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS PrimitiveLongSingleton INHERIT JObject
   VAR f_UNK
   VAR f_NUMBER_ARRAY
   VAR f_NUMBER_CHAR_ARRAY
   VAR f_NUMBER_CHAR_ARRAYS
   VAR f_ZERO
   METHOD initFields_PrimitiveLongSingleton()
   METHOD jinit_PrimitiveLongSingleton_0()
   METHOD getNumberFromChar_1(l_numberAsChar)
ENDCLASS

CREATE CLASS PrimitiveLongSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PrimitiveLongSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimitiveLongSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimitiveLongSingleton_jstatics
    ::f_instance := PrimitiveLongSingleton():jinit_PrimitiveLongSingleton_0()
   RETURN Self

METHOD initFields_PrimitiveLongSingleton() CLASS PrimitiveLongSingleton
   PrimitiveLongSingleton_jcls()
    ::f_UNK := { 85, 110, 107 }
    ::f_NUMBER_ARRAY := { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 }
    ::f_NUMBER_CHAR_ARRAY := { 48, 49, 50, 51, 52, 53, 54, 55, 56, 57 }
    ::f_NUMBER_CHAR_ARRAYS := { { 48 }, { 49 }, { 50 }, { 51 }, { 52 }, { 53 }, { 54 }, { 55 }, { 56 }, { 57 } }
    ::f_ZERO := { Self:f_NUMBER_CHAR_ARRAY[ 1 ] }
   RETURN Self

METHOD jinit_PrimitiveLongSingleton_0() CLASS PrimitiveLongSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_PrimitiveLongSingleton()
   RETURN Self

    
METHOD getInstance_0() CLASS PrimitiveLongSingleton_jstatics
        RETURN PrimitiveLongSingleton_jcls():f_instance

    
METHOD getNumberFromChar_1(l_numberAsChar) CLASS PrimitiveLongSingleton
   LOCAL l_size, l_index, jvforN66722
        l_size := Len( Self:f_NUMBER_CHAR_ARRAY )
        l_index := 0
        jvforN66722 := .T.
        DO WHILE IIF( jvforN66722, ( jvforN66722 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( Self:f_NUMBER_CHAR_ARRAY[ l_index + 1 ] == l_numberAsChar )
                RETURN Self:f_NUMBER_ARRAY[ l_index + 1 ]
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"numberAsChar was not in array: " ):appendchar_1( l_numberAsChar ):toString_0() ) ) )



