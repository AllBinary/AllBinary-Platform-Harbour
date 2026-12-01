// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ArrayUtil INHERIT JObject
   VAR f_mathUtil
   METHOD initFields_ArrayUtil()
   METHOD jinit_ArrayUtil_0()
   METHOD copyOf_2(l_original, l_newLength)
   METHOD copyOfType_3(l_original, l_newLength, l_newType)
   METHOD copyOfbyte_2(l_original, l_newLength)
   METHOD copyOfshort_2(l_original, l_newLength)
   METHOD copyOfint_2(l_original, l_newLength)
   METHOD copyOflong_2(l_original, l_newLength)
   METHOD copyOfchar_2(l_original, l_newLength)
   METHOD copyOffloat_2(l_original, l_newLength)
   METHOD copyOfdouble_2(l_original, l_newLength)
   METHOD copyOfboolean_2(l_original, l_newLength)
   METHOD reverse_1(l_intArray)
   METHOD flip_3(l_intArray, l_width, l_height)
   METHOD toStringFromTwoDimensionaArray_1(l_twoDimensionalIntArray)
   METHOD toStringFromObjectArray_1(l_objectArray)
   METHOD toStringFromByteArray_1(l_byteArray)
ENDCLASS

CREATE CLASS ArrayUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ArrayUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArrayUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArrayUtil_jstatics
    ::f_instance := ArrayUtil():jinit_ArrayUtil_0()
   RETURN Self

METHOD initFields_ArrayUtil() CLASS ArrayUtil
   ArrayUtil_jcls()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ArrayUtil_0() CLASS ArrayUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ArrayUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ArrayUtil_jstatics
        RETURN ArrayUtil_jcls():f_instance

    
METHOD copyOf_2(l_original, l_newLength) CLASS ArrayUtil
        RETURN ::copyOfType_3( l_original, l_newLength, JR_GetClass( l_original ) )

    
METHOD copyOfType_3(l_original, l_newLength, l_newType) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, NIL )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOfbyte_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOfshort_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOfint_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOflong_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOfchar_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOffloat_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0.0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOfdouble_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, 0.0 )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD copyOfboolean_2(l_original, l_newLength) CLASS ArrayUtil
   LOCAL l_copy
        l_copy := JR_NewArray( l_newLength, .F. )
        System_jcls():arraycopy_5( l_original, 0, l_copy, 0, Self:f_mathUtil:min_2( Len( l_original ), l_newLength ) )
        RETURN l_copy

    
METHOD reverse_1(l_intArray) CLASS ArrayUtil
   LOCAL l_length, l_temp, l_size, l_index, jvforN70036
        l_length := JR_I32( Len( l_intArray ) - 1 )
        l_temp := 0
        l_size := JR_IDiv( l_length, 2 )
        l_index := 0
        jvforN70036 := .T.
        DO WHILE IIF( jvforN70036, ( jvforN70036 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index <= l_size ) )
            l_temp := l_intArray[ l_index + 1 ]
            l_intArray[ l_index + 1 ] := l_intArray[ JR_I32( l_length - l_index ) + 1 ]
            l_intArray[ JR_I32( l_length - l_index ) + 1 ] := l_temp
        ENDDO
    RETURN NIL

    
METHOD flip_3(l_intArray, l_width, l_height) CLASS ArrayUtil
   LOCAL l_length, l_temp, l_index, l_rowIndex, l_y, jvforN70440, l_x, jvforN70448
        l_length := JR_I32( l_height - 1 )
        l_temp := 0
        l_index := 0
        l_rowIndex := 0
        l_y := 0
        jvforN70440 := .T.
        DO WHILE IIF( jvforN70440, ( jvforN70440 := .F., .T. ), ( l_y++, .T. ) ) .AND. ( ( l_y <= JR_IDiv( l_length, 2 ) ) )
            l_x := 0
            jvforN70448 := .T.
            DO WHILE IIF( jvforN70448, ( jvforN70448 := .F., .T. ), ( l_x++, .T. ) ) .AND. ( ( l_x < l_width ) )
                l_rowIndex := (JR_I32( (JR_I32( l_length - l_y )) * l_width ))
                l_index := JR_I32( l_x + (JR_I32( l_y * l_width )) )
                l_temp := l_intArray[ l_index + 1 ]
                l_intArray[ l_index + 1 ] := l_intArray[ JR_I32( l_rowIndex + l_x ) + 1 ]
                l_intArray[ JR_I32( l_rowIndex + l_x ) + 1 ] := l_temp
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD toStringFromTwoDimensionaArray_1(l_twoDimensionalIntArray) CLASS ArrayUtil
   LOCAL l_stringBuffer, l_commonSeps, l_endIndex, l_endIndex2, l_index, jvforN71161, l_index2, jvforN71208
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_endIndex := Len( l_twoDimensionalIntArray )
        l_endIndex2 := Len( l_twoDimensionalIntArray[ 1 ] )
        l_index := 0
        jvforN71161 := .T.
        DO WHILE IIF( jvforN71161, ( jvforN71161 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_endIndex ) )
            l_stringBuffer:append_1( l_commonSeps:f_BRACE_OPEN )
            l_index2 := 0
            jvforN71208 := .T.
            DO WHILE IIF( jvforN71208, ( jvforN71208 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_endIndex2 ) )
                l_stringBuffer:appendint_1( JR_D2I( l_twoDimensionalIntArray[ l_index + 1 ][ l_index2 + 1 ] ) )
                l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
            ENDDO
            l_stringBuffer:append_1( l_commonSeps:f_BRACE_CLOSE )
            l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD toStringFromObjectArray_1(l_objectArray) CLASS ArrayUtil
   LOCAL l_stringBuffer, l_commonSeps, l_index, jvforN71711
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_index := 0
        jvforN71711 := .T.
        DO WHILE IIF( jvforN71711, ( jvforN71711 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_objectArray ) ) )
            l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_objectArray[ l_index + 1 ] ) )
            l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD toStringFromByteArray_1(l_byteArray) CLASS ArrayUtil
   LOCAL l_stringBuffer, l_commonSeps, l_index, jvforN72092
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_index := 0
        jvforN72092 := .T.
        DO WHILE IIF( jvforN72092, ( jvforN72092 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_byteArray ) ) )
            l_stringBuffer:appendbyte_1( l_byteArray[ l_index + 1 ] )
            l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
        ENDDO
        RETURN l_stringBuffer:toString_0()



