// Generated Code Do Not Modify
// package org.allbinary.logic.java.byteutil
#include "hbclass.ch"

CREATE CLASS ByteUtil INHERIT JObject
   METHOD initFields_ByteUtil()
   METHOD jinit_ByteUtil_0()
   METHOD xor_2(l_array, l_mask)
   METHOD not_1(l_array)
   METHOD xorByte_2(l_array, l_index)
   METHOD compare_2(l_newByteArray, l_oldByteArray)
   METHOD compareWithStats_4(l_newByteArray, l_newSize, l_oldByteArray, l_stats)
ENDCLASS

CREATE CLASS ByteUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ByteUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ByteUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ByteUtil_jstatics
    ::f_instance := ByteUtil():jinit_ByteUtil_0()
   RETURN Self

METHOD initFields_ByteUtil() CLASS ByteUtil
   ByteUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ByteUtil_jstatics
        RETURN ByteUtil_jcls():f_instance

    
METHOD jinit_ByteUtil_0() CLASS ByteUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ByteUtil()
   RETURN Self

    
METHOD xor_2(l_array, l_mask) CLASS ByteUtil
   LOCAL l_bytes, l_size, l_index, l_currentByte
        l_bytes := JR_NewArray( Len( l_array ), 0 )
        l_size := Len( l_array )
        l_index := 0
        l_currentByte := 0
        DO WHILE ( l_index < l_size )
            l_currentByte := l_array[ l_index + 1 ]
            l_bytes[ l_index + 1 ] := JR_I8( (JR_I32( hb_bitXor( l_currentByte, l_mask ) )) )
            l_index++
        ENDDO
        RETURN l_bytes

    
METHOD not_1(l_array) CLASS ByteUtil
   LOCAL l_bytes, l_size, l_index
        l_bytes := JR_NewArray( Len( l_array ), 0 )
        l_size := Len( l_array )
        l_index := 0
        DO WHILE ( l_index < l_size )
            l_bytes[ l_index + 1 ] := JR_I8( hb_bitNot( l_array[ l_index + 1 ] ) )
            l_index++
        ENDDO
        RETURN l_bytes

    
METHOD xorByte_2(l_array, l_index) CLASS ByteUtil
   LOCAL l_mask
        l_mask := 0
        IF ( l_index == 0 )
            l_mask := 1
        ENDIF
        IF ( l_index == 1 )
            l_mask := 2
        ENDIF
        IF ( l_index == 2 )
            l_mask := 4
        ENDIF
        IF ( l_index == 3 )
            l_mask := 8
        ENDIF
        IF ( l_index == 4 )
            l_mask := 16
        ENDIF
        IF ( l_index == 5 )
            l_mask := 32
        ENDIF
        IF ( l_index == 6 )
            l_mask := 64
        ENDIF
        IF ( l_index == 7 )
            l_mask := JR_I8( JR_I32( - ( 127 ) ) )
        ENDIF
        RETURN ::xor_2( l_array, l_mask )

    
METHOD compare_2(l_newByteArray, l_oldByteArray) CLASS ByteUtil
   LOCAL l_size, l_index, jvforN67097
        IF ( Len( l_newByteArray ) != Len( l_oldByteArray ) )
            RETURN .F.
        ELSE
        ENDIF
        l_size := Len( l_newByteArray )
        l_index := 0
        jvforN67097 := .T.
        DO WHILE IIF( jvforN67097, ( jvforN67097 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( l_newByteArray[ l_index + 1 ] != l_oldByteArray[ l_index + 1 ] )
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD compareWithStats_4(l_newByteArray, l_newSize, l_oldByteArray, l_stats) CLASS ByteUtil
   LOCAL l_size, l_index, jvforN67586
        IF ( l_newSize != Len( l_oldByteArray ) )
            l_stats[ 1 ] := JR_I32( - ( 1 ) )
            l_stats[ 3 ] := l_newSize
            l_stats[ 4 ] := Len( l_oldByteArray )
            RETURN .F.
        ELSE
            l_stats[ 1 ] := l_newSize
        ENDIF
        l_stats[ 2 ] := 0
        l_size := l_newSize
        l_index := 0
        jvforN67586 := .T.
        DO WHILE IIF( jvforN67586, ( jvforN67586 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( l_newByteArray[ l_index + 1 ] != l_oldByteArray[ l_index + 1 ] )
                RETURN .F.
            ENDIF
            l_stats[ 2 ]++
        ENDDO
        RETURN .T.



