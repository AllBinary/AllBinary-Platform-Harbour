// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColor INHERIT JObject
   VAR f_name
   VAR f_value INIT 0
   VAR f_redComponent INIT 0.0
   VAR f_greenComponent INIT 0.0
   VAR f_blueComponent INIT 0.0
   VAR f_alphaComponent INIT 0.0
   VAR f_red INIT 0
   VAR f_green INIT 0
   VAR f_blue INIT 0
   VAR f_alpha INIT 0
   METHOD initFields_BasicColor()
   METHOD jinit_BasicColor_3(l_alphaValue, l_value, l_name)
   METHOD intValue_0()
   METHOD toInt_0()
   METHOD toString_0()
   METHOD getName_0()
   METHOD getRedComponent_0()
   METHOD getGreenComponent_0()
   METHOD getBlueComponent_0()
   METHOD getAlphaComponent_0()
ENDCLASS

CREATE CLASS BasicColor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicColor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColor_jstatics
   RETURN Self

METHOD initFields_BasicColor() CLASS BasicColor
   BasicColor_jcls()
   RETURN Self

    
METHOD jinit_BasicColor_3(l_alphaValue, l_value, l_name) CLASS BasicColor
   LOCAL l_tempValue, l_basicColorUtil, l_alphaInt, l_redInt, l_greenInt, l_blueInt
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColor()
        Self:f_name := l_name
        l_tempValue := 0
        l_basicColorUtil := BasicColorUtil_jcls():getInstance_0()
        IF l_basicColorUtil:f_isAlpha
            IF l_basicColorUtil:f_ffOpaque
                l_tempValue := JR_I32( hb_bitOr( l_alphaValue, l_value ) )
            ELSE
                l_tempValue := JR_I32( hb_bitOr( 0x00000000, l_value ) )
            ENDIF
        ELSE
            l_tempValue := l_value
        ENDIF
        l_alphaInt := (hb_bitAnd( (hb_bitShift( l_tempValue, - hb_bitAnd( 24, 31 ) )), 255 ))
        Self:f_alpha := JR_I16( l_alphaInt )
        Self:f_alphaComponent := JR_F32( JR_FDiv( (JR_F32( l_alphaInt )), 255.0 ) )
        l_redInt := (hb_bitAnd( (hb_bitShift( l_tempValue, - hb_bitAnd( 16, 31 ) )), 255 ))
        Self:f_red := JR_I16( l_redInt )
        Self:f_redComponent := JR_F32( JR_FDiv( (JR_F32( l_redInt )), 255.0 ) )
        l_greenInt := (hb_bitAnd( (hb_bitShift( l_tempValue, - hb_bitAnd( 8, 31 ) )), 255 ))
        Self:f_green := JR_I16( l_greenInt )
        Self:f_greenComponent := JR_F32( JR_FDiv( (JR_F32( l_greenInt )), 255.0 ) )
        l_blueInt := (hb_bitAnd( (l_tempValue), 255 ))
        Self:f_blue := JR_I16( l_blueInt )
        Self:f_blueComponent := JR_F32( JR_FDiv( (JR_F32( l_blueInt )), 255.0 ) )
        Self:f_value := l_tempValue
   RETURN Self

    
METHOD intValue_0() CLASS BasicColor
        RETURN Self:f_value

    
METHOD toInt_0() CLASS BasicColor
        RETURN Self:f_value

    
METHOD toString_0() CLASS BasicColor
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"BasicColor: " )
        l_stringBuffer:append_1( e"Alpha: " )
        l_stringBuffer:appendshort_1( Self:f_alpha )
        l_stringBuffer:append_1( e" Red: " )
        l_stringBuffer:appendshort_1( Self:f_red )
        l_stringBuffer:append_1( e" Green: " )
        l_stringBuffer:appendshort_1( Self:f_green )
        l_stringBuffer:append_1( e" Blue: " )
        l_stringBuffer:appendshort_1( Self:f_blue )
        l_stringBuffer:append_1( e" Value: " )
        l_stringBuffer:appendint_1( Self:f_value )
        RETURN l_stringBuffer:toString_0()

    
METHOD getName_0() CLASS BasicColor
        RETURN Self:f_name

    
METHOD getRedComponent_0() CLASS BasicColor
        RETURN Self:f_redComponent

    
METHOD getGreenComponent_0() CLASS BasicColor
        RETURN Self:f_greenComponent

    
METHOD getBlueComponent_0() CLASS BasicColor
        RETURN Self:f_blueComponent

    
METHOD getAlphaComponent_0() CLASS BasicColor
        RETURN Self:f_alphaComponent



