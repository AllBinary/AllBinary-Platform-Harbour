// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorUtil INHERIT JObject
   VAR f_ZERO_ARRAY
   VAR f_ALPHA INIT 0
   VAR f_isAlpha INIT .F.
   VAR f_ffOpaque INIT .F.
   METHOD initFields_BasicColorUtil()
   METHOD jinit_BasicColorUtil_0()
   METHOD getRGB_3(l_red, l_green, l_blue)
   METHOD getARGB_4(l_alphaValue, l_r, l_g, l_b)
   METHOD get_2(l_alphaValue, l_color)
   METHOD invert_1(l_color)
ENDCLASS

CREATE CLASS BasicColorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicColorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorUtil_jstatics
    ::f_instance := BasicColorUtil():jinit_BasicColorUtil_0()
   RETURN Self

METHOD initFields_BasicColorUtil() CLASS BasicColorUtil
   BasicColorUtil_jcls()
    ::f_ZERO_ARRAY := JR_NewArray( 0, NIL )
    ::f_ALPHA := JR_I32( 0xFF000000 )
    ::f_isAlpha := .T.
    ::f_ffOpaque := .T.
   RETURN Self

METHOD jinit_BasicColorUtil_0() CLASS BasicColorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColorUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicColorUtil_jstatics
        RETURN BasicColorUtil_jcls():f_instance

    
METHOD getRGB_3(l_red, l_green, l_blue) CLASS BasicColorUtil
   LOCAL l_value
        l_value := 0
        IF Self:f_isAlpha
            IF Self:f_ffOpaque
                l_value := Self:f_ALPHA
            ENDIF
        ENDIF
        l_value := JR_I32( hb_bitOr( (JR_I32( hb_bitShift( l_red, hb_bitAnd( 16, 31 ) ) )), l_value ) )
        l_value := JR_I32( hb_bitOr( (JR_I32( hb_bitShift( l_green, hb_bitAnd( 8, 31 ) ) )), l_value ) )
        l_value := JR_I32( hb_bitOr( l_blue, l_value ) )
        RETURN l_value

    
METHOD getARGB_4(l_alphaValue, l_r, l_g, l_b) CLASS BasicColorUtil
        RETURN JR_I32( JR_I32( JR_I32( (hb_bitAnd( (JR_I32( hb_bitShift( l_alphaValue, hb_bitAnd( 24, 31 ) ) )), Self:f_ALPHA )) + (hb_bitAnd( (JR_I32( hb_bitShift( l_r, hb_bitAnd( 16, 31 ) ) )), 0x00FF0000 )) ) + (hb_bitAnd( (JR_I32( hb_bitShift( l_g, hb_bitAnd( 8, 31 ) ) )), 0x0000FF00 )) ) + (hb_bitAnd( l_b, 0x000000FF )) )

    
METHOD get_2(l_alphaValue, l_color) CLASS BasicColorUtil
        RETURN JR_I32( (hb_bitAnd( (JR_I32( hb_bitShift( l_alphaValue, hb_bitAnd( 24, 31 ) ) )), Self:f_ALPHA )) + l_color )

    
METHOD invert_1(l_color) CLASS BasicColorUtil
        RETURN JR_I32( hb_bitOr( (JR_I32( 0xFFFFFF - l_color )), Self:f_ALPHA ) )



