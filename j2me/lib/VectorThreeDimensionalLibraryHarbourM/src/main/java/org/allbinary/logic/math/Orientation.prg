// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS Orientation INHERIT JObject
   VAR f_yaw
   VAR f_pitch
   VAR f_roll
   METHOD initFields_Orientation()
   METHOD jinit_Orientation_3(l_yaw, l_pitch, l_roll)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Orientation_jstatics
   VAR f_NONE
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_3(l_yaw, l_pitch, l_roll)
ENDCLASS

FUNCTION Orientation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Orientation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Orientation_jstatics
    ::f_NONE := Orientation():jinit_Orientation_3( 0, 0, 0 )
    ::f_SINGLETON := Orientation():jinit_Orientation_3( 0, 0, 0 )
   RETURN Self

METHOD initFields_Orientation() CLASS Orientation
   Orientation_jcls()
    ::f_yaw := BasicDecimal():jinit_BasicDecimal_1( 0 )
    ::f_pitch := BasicDecimal():jinit_BasicDecimal_1( 0 )
    ::f_roll := BasicDecimal():jinit_BasicDecimal_1( 0 )
   RETURN Self

    
METHOD getInstance_3(l_yaw, l_pitch, l_roll) CLASS Orientation_jstatics
        Orientation_jcls():f_SINGLETON:f_yaw:setint_1( l_yaw )
        Orientation_jcls():f_SINGLETON:f_pitch:setint_1( l_pitch )
        Orientation_jcls():f_SINGLETON:f_roll:setint_1( l_roll )
        RETURN Orientation_jcls():f_SINGLETON

    
METHOD jinit_Orientation_3(l_yaw, l_pitch, l_roll) CLASS Orientation
   ::JObject:jinit_JObject_0()
   ::initFields_Orientation()
        Self:f_yaw:setint_1( l_yaw )
        Self:f_pitch:setint_1( l_pitch )
        Self:f_roll:setint_1( l_roll )
   RETURN Self

    
METHOD toString_0() CLASS Orientation
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Y: " )
        l_stringBuffer:append_1( Self:f_yaw:toString_0() )
        l_stringBuffer:append_1( e" P: " )
        l_stringBuffer:append_1( Self:f_pitch:toString_0() )
        l_stringBuffer:append_1( e" R: " )
        l_stringBuffer:append_1( Self:f_roll:toString_0() )
        RETURN l_stringBuffer:toString_0()



