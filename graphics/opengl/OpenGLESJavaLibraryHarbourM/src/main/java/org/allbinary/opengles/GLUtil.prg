// Generated Code Do Not Modify
// package org.allbinary.opengles
#include "hbclass.ch"

CREATE CLASS GLUtil INHERIT JObject
   VAR f_BYTES_PER_FLOAT INIT 0
   VAR f_NULL_FLOAT_BUFFER
   METHOD initFields_GLUtil()
   METHOD jinit_GLUtil_0()
   METHOD makeFloatBuffer3_3(l_p_a, l_p_b, l_p_c)
   METHOD makeFloatBuffer4_4(l_p_a, l_p_b, l_p_c, l_p_d)
   METHOD makeFloatBuffer_1(l_byteBuffer)
   METHOD position_2(l_buffer, l_newPosition)
   METHOD rotateUVs_4(l_uvs, l_angleDegrees, l_pivotU, l_pivotV)
ENDCLASS

CREATE CLASS GLUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GLUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GLUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GLUtil_jstatics
    ::f_instance := GLUtil():jinit_GLUtil_0()
   RETURN Self

METHOD initFields_GLUtil() CLASS GLUtil
   GLUtil_jcls()
    ::f_BYTES_PER_FLOAT := 4
    ::f_NULL_FLOAT_BUFFER := ByteBuffer_jcls():allocateDirect_1( 0 ):asFloatBuffer_0()
   RETURN Self

METHOD jinit_GLUtil_0() CLASS GLUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GLUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS GLUtil_jstatics
        RETURN GLUtil_jcls():f_instance

    
METHOD makeFloatBuffer3_3(l_p_a, l_p_b, l_p_c) CLASS GLUtil
   LOCAL l_b, l_buffer
        l_b := ByteBuffer_jcls():allocateDirect_1( JR_I32( 3 * Self:f_BYTES_PER_FLOAT ) )
        l_b:order_1( ByteOrder_jcls():nativeOrder_0() )
        l_buffer := l_b:asFloatBuffer_0()
        l_buffer:put_1( l_p_a )
        l_buffer:put_1( l_p_b )
        l_buffer:put_1( l_p_c )
        ::position_2( l_buffer, 0 )
        RETURN l_buffer

    
METHOD makeFloatBuffer4_4(l_p_a, l_p_b, l_p_c, l_p_d) CLASS GLUtil
   LOCAL l_b, l_buffer
        l_b := ByteBuffer_jcls():allocateDirect_1( JR_I32( 4 * Self:f_BYTES_PER_FLOAT ) )
        l_b:order_1( ByteOrder_jcls():nativeOrder_0() )
        l_buffer := l_b:asFloatBuffer_0()
        l_buffer:put_1( l_p_a )
        l_buffer:put_1( l_p_b )
        l_buffer:put_1( l_p_c )
        l_buffer:put_1( l_p_d )
        ::position_2( l_buffer, 0 )
        RETURN l_buffer

    
METHOD makeFloatBuffer_1(l_byteBuffer) CLASS GLUtil
   LOCAL l_b, l_buffer, l_unsigned, l_v
        l_b := ByteBuffer_jcls():allocateDirect_1( ( l_byteBuffer:limit_0() * Self:f_BYTES_PER_FLOAT ) )
        l_b:order_1( ByteOrder_jcls():nativeOrder_0() )
        l_buffer := l_b:asFloatBuffer_0()
        l_unsigned := 0
        l_v := 0.0
        DO WHILE l_byteBuffer:hasRemaining_0()
            l_unsigned := hb_bitAnd( (JR_D2I( l_byteBuffer:get_0() )), 0xFF )
            l_v := JR_F32( JR_FDiv( (JR_F32( l_unsigned )), JR_F32( 255.0 ) ) )
            l_buffer:put_1( l_v )
        ENDDO
        ::position_2( l_buffer, 0 )
        RETURN l_buffer

    
METHOD position_2(l_buffer, l_newPosition) CLASS GLUtil
        RETURN l_buffer:position_1( l_newPosition )

    
METHOD rotateUVs_4(l_uvs, l_angleDegrees, l_pivotU, l_pivotV) CLASS GLUtil
   LOCAL l_angleRad, l_cosA, l_sinA, l_i, jvforN67655, l_u, l_v, l_du, l_dv, l_ru, l_rv
        l_angleRad := Math_jcls():toRadians_1( JR_D( l_angleDegrees ) )
        l_cosA := Math_jcls():cos_1( l_angleRad )
        l_sinA := Math_jcls():sin_1( l_angleRad )
        l_i := 0
        jvforN67655 := .T.
        DO WHILE IIF( jvforN67655, ( jvforN67655 := .F., .T. ), ( l_i := JR_I32( l_i + 2 ), .T. ) ) .AND. ( ( l_i < Len( l_uvs ) ) )
            l_u := l_uvs[ l_i + 1 ]
            l_v := l_uvs[ JR_I32( l_i + 1 ) + 1 ]
            l_du := JR_F32( l_u - l_pivotU )
            l_dv := JR_F32( l_v - l_pivotV )
            l_ru := JR_F32( JR_F32( (( ( JR_D( l_du ) * l_cosA ) - ( JR_D( l_dv ) * l_sinA ) )) ) + l_pivotU )
            l_rv := JR_F32( JR_F32( (( ( JR_D( l_du ) * l_sinA ) + ( JR_D( l_dv ) * l_cosA ) )) ) + l_pivotV )
            l_uvs[ l_i + 1 ] := l_ru
            l_uvs[ JR_I32( l_i + 1 ) + 1 ] := l_rv
        ENDDO
    RETURN NIL



