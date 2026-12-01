// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorFactory INHERIT JObject
   VAR f_NULL_COLOR
   VAR f_TAN
   VAR f_SKIN_PINK
   VAR f_RED
   VAR f_LIGHT_RED
   VAR f_DARK_GREEN
   VAR f_GREEN
   VAR f_LIGHT_GREEN
   VAR f_PURPLE
   VAR f_BLUE
   VAR f_LIGHT_BLUE
   VAR f_VERY_LIGHT_BLUE
   VAR f_PUCE
   VAR f_AQUA
   VAR f_YELLOW
   VAR f_PINK
   VAR f_BLACK
   VAR f_GREY
   VAR f_LIGHT_GREY
   VAR f_DARK_GREY
   VAR f_ORANGE
   VAR f_BROWN
   VAR f_WHITE
   VAR f_TRANSPARENT_COLOR
   VAR f_TRANSPARENT_GREY
   VAR f_TRANSPARENT_BLACK
   VAR f_TRANSPARENT_RED
   VAR f_CLEAR_COLOR
   VAR f_BORDER_COLOR
   METHOD initFields_BasicColorFactory()
   METHOD jinit_BasicColorFactory_0()
   METHOD createInstance_1(l_value)
   METHOD createInstanceA_2(l_alphaValue, l_value)
   METHOD createInstanceAN_3(l_alphaValue, l_value, l_name)
   METHOD createInstanceARGB_5(l_alphaValue, l_r, l_g, l_b, l_name)
ENDCLASS

CREATE CLASS BasicColorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicColorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorFactory_jstatics
    ::f_instance := BasicColorFactory():jinit_BasicColorFactory_0()
   RETURN Self

METHOD initFields_BasicColorFactory() CLASS BasicColorFactory
   BasicColorFactory_jcls()
    ::f_NULL_COLOR := ::createInstanceARGB_5( 255, 255, 255, 255, e"null color" )
    ::f_TAN := ::createInstance_1( 0xE9D8B5 )
    ::f_SKIN_PINK := ::createInstance_1( 0xFDCECE )
    ::f_RED := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0xFF0000, e"red" )
    ::f_LIGHT_RED := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0xFFA0A0, e"light red" )
    ::f_DARK_GREEN := ::createInstance_1( 0x00FF00 )
    ::f_GREEN := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0x00DD00, e"green" )
    ::f_LIGHT_GREEN := ::createInstance_1( 0x007700 )
    ::f_PURPLE := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0x400040, e"purple" )
    ::f_BLUE := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0x0000FF, e"blue" )
    ::f_LIGHT_BLUE := ::createInstance_1( 0x00aaff )
    ::f_VERY_LIGHT_BLUE := ::createInstance_1( 0x000033 )
    ::f_PUCE := ::createInstance_1( 0xFF00AA )
    ::f_AQUA := ::createInstance_1( 0x00FFFF )
    ::f_YELLOW := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0xFFFF00, e"yellow" )
    ::f_PINK := ::createInstance_1( 0xFF00FF )
    ::f_BLACK := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0x000000, e"black" )
    ::f_GREY := ::createInstanceAN_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, 0xAAAAAA, e"grey" )
    ::f_LIGHT_GREY := ::createInstance_1( 0xC0C0C0 )
    ::f_DARK_GREY := ::createInstance_1( 0x404040 )
    ::f_ORANGE := ::createInstance_1( 0xe07718 )
    ::f_BROWN := ::createInstance_1( 0x956B00 )
    ::f_WHITE := ::createInstance_1( 0xFFFFFF )
    ::f_TRANSPARENT_COLOR := ::createInstanceAN_3( 0x00000000, 0x000000, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    ::f_TRANSPARENT_GREY := ::createInstanceAN_3( 0x52000000, 0xECECEC, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    ::f_TRANSPARENT_BLACK := ::createInstanceAN_3( 0x52000000, 0x000000, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    ::f_TRANSPARENT_RED := ::createInstanceAN_3( 0x52000000, 0xFF0000, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    ::f_CLEAR_COLOR := Self:f_BLACK
    ::f_BORDER_COLOR := Self:f_WHITE
   RETURN Self

METHOD jinit_BasicColorFactory_0() CLASS BasicColorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicColorFactory_jstatics
        RETURN BasicColorFactory_jcls():f_instance

    
METHOD createInstance_1(l_value) CLASS BasicColorFactory
        RETURN BasicColor():jinit_BasicColor_3( BasicColorUtil_jcls():getInstance_0():f_ALPHA, l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD createInstanceA_2(l_alphaValue, l_value) CLASS BasicColorFactory
        RETURN BasicColor():jinit_BasicColor_3( l_alphaValue, l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD createInstanceAN_3(l_alphaValue, l_value, l_name) CLASS BasicColorFactory
        RETURN BasicColor():jinit_BasicColor_3( l_alphaValue, l_value, l_name )

    
METHOD createInstanceARGB_5(l_alphaValue, l_r, l_g, l_b, l_name) CLASS BasicColorFactory
   LOCAL l_ALPHA_MASK
        l_ALPHA_MASK := JR_I32( 0xFF000000 )
        RETURN BasicColor():jinit_BasicColor_3( l_alphaValue, JR_I32( JR_I32( JR_I32( (hb_bitAnd( (JR_I32( hb_bitShift( l_alphaValue, hb_bitAnd( 24, 31 ) ) )), l_ALPHA_MASK )) + (hb_bitAnd( (JR_I32( hb_bitShift( l_r, hb_bitAnd( 16, 31 ) ) )), 0x00FF0000 )) ) + (hb_bitAnd( (JR_I32( hb_bitShift( l_g, hb_bitAnd( 8, 31 ) ) )), 0x0000FF00 )) ) + (hb_bitAnd( l_b, 0x000000FF )) ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )



