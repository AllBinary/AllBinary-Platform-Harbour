// Generated Code Do Not Modify
// package org.allbinary.logic.string
#include "hbclass.ch"

CREATE CLASS StringMaker INHERIT JObject
   VAR f_charArray
   VAR f_currentLength INIT 0
   METHOD initFields_StringMaker()
   METHOD jinit_StringMaker_0()
   METHOD append_1(l_string)
   METHOD appendchar_1(l_c)
   METHOD appendCharArray_3(l_charArray, l_start, l_end)
   METHOD appendbyte_1(l_b)
   METHOD appendshort_1(l_b)
   METHOD appendint_1(l_i)
   METHOD appendlong_1(l_l)
   METHOD appendfloat_1(l_f)
   METHOD appendboolean_1(l_bool)
   METHOD ensureCapacity_1(l_minSize)
   METHOD min_2(l_value, l_value2)
   METHOD delete_2(l_start, l_end)
   METHOD length_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS StringMaker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StringMaker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StringMaker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StringMaker_jstatics
   RETURN Self

METHOD initFields_StringMaker() CLASS StringMaker
   StringMaker_jcls()
   RETURN Self

    
METHOD jinit_StringMaker_0() CLASS StringMaker
   ::JObject:jinit_JObject_0()
   ::initFields_StringMaker()
        Self:f_charArray := JR_NewArray( 20, 0 )
   RETURN Self

    
METHOD append_1(l_string) CLASS StringMaker
   LOCAL l_stringLength
        l_stringLength := l_string:length_0()
        ::ensureCapacity_1( JR_I32( Self:f_currentLength + l_stringLength ) )
        l_string:getChars_4( 0, l_stringLength, Self:f_charArray, Self:f_currentLength )
        Self:f_currentLength := JR_I32( Self:f_currentLength + l_stringLength )
        RETURN Self

    
METHOD appendchar_1(l_c) CLASS StringMaker
        ::ensureCapacity_1( JR_I32( Self:f_currentLength + 1 ) )
        Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := l_c
        RETURN Self

    
METHOD appendCharArray_3(l_charArray, l_start, l_end) CLASS StringMaker
   LOCAL l_index, jvforN67319
        ::ensureCapacity_1( JR_I32( Self:f_currentLength + (JR_I32( l_end - l_start )) ) )
        l_index := l_start
        jvforN67319 := .T.
        DO WHILE IIF( jvforN67319, ( jvforN67319 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := l_charArray[ l_index + 1 ]
        ENDDO
        RETURN Self

    
METHOD appendbyte_1(l_b) CLASS StringMaker
        ::append_1( Integer_jcls():toString_1( l_b ) )
        RETURN Self

    
METHOD appendshort_1(l_b) CLASS StringMaker
        ::append_1( Integer_jcls():toString_1( l_b ) )
        RETURN Self

    
METHOD appendint_1(l_i) CLASS StringMaker
        ::append_1( Integer_jcls():toString_1( l_i ) )
        RETURN Self

    
METHOD appendlong_1(l_l) CLASS StringMaker
        ::append_1( Long_jcls():toString_1( l_l ) )
        RETURN Self

    
METHOD appendfloat_1(l_f) CLASS StringMaker
        ::append_1( Float_jcls():toString_1( l_f ) )
        RETURN Self

    
METHOD appendboolean_1(l_bool) CLASS StringMaker
        IF l_bool
            ::ensureCapacity_1( JR_I32( Self:f_currentLength + 4 ) )
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 116
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 114
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 117
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 101
        ELSE
            ::ensureCapacity_1( JR_I32( Self:f_currentLength + 5 ) )
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 102
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 97
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 108
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 115
            Self:f_charArray[ ( Self:f_currentLength++ ) + 1 ] := 101
        ENDIF
        RETURN Self

    
METHOD ensureCapacity_1(l_minSize) CLASS StringMaker
   LOCAL l_oldCapacity, l_newCapacity, l_copy, l_min
        l_oldCapacity := Len( Self:f_charArray )
        IF ( l_minSize > l_oldCapacity )
            l_newCapacity := JR_I32( l_oldCapacity * 3 )
            IF ( l_newCapacity < l_minSize )
                l_newCapacity := l_minSize
            ENDIF
            l_copy := JR_NewArray( l_newCapacity, 0 )
            l_min := ::min_2( Len( Self:f_charArray ), l_newCapacity )
            System_jcls():arraycopy_5( Self:f_charArray, 0, l_copy, 0, l_min )
            Self:f_charArray := l_copy
        ENDIF
    RETURN NIL

    
METHOD min_2(l_value, l_value2) CLASS StringMaker
        RETURN IIF( (( l_value <= l_value2 )), l_value, l_value2 )

    
METHOD delete_2(l_start, l_end) CLASS StringMaker
        Self:f_currentLength := JR_I32( Self:f_currentLength - (JR_I32( l_end - l_start )) )
        RETURN Self

    
METHOD length_0() CLASS StringMaker
        RETURN Self:f_currentLength

    
METHOD toString_0() CLASS StringMaker
        RETURN String_jcls():newString_3( Self:f_charArray, 0, Self:f_currentLength )



