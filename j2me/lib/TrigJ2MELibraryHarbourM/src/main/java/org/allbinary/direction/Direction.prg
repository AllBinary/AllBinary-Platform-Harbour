// Generated Code Do Not Modify
// package org.allbinary.direction
#include "hbclass.ch"

CREATE CLASS Direction INHERIT JObject
   VAR f_name
   VAR f_otherName
   VAR f_value INIT 0
   VAR f_frameFactor INIT 0
   METHOD initFields_Direction()
   METHOD jinit_Direction_4(l_name, l_otherName, l_value, l_frameFactor)
   METHOD getValue_0()
   METHOD getFrameFactor_0()
   METHOD getOtherName_0()
   METHOD getName_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS Direction_jstatics
   VAR f_directionArray
   METHOD jclinit()
   METHOD getInstance_1(l_direction)
ENDCLASS

FUNCTION Direction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Direction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Direction_jstatics
    ::f_directionArray := JR_NewArray( 13, NIL )
   RETURN Self

METHOD initFields_Direction() CLASS Direction
   Direction_jcls()
   RETURN Self

    
METHOD jinit_Direction_4(l_name, l_otherName, l_value, l_frameFactor) CLASS Direction
   ::JObject:jinit_JObject_0()
   ::initFields_Direction()
        Self:f_name := l_name
        Self:f_otherName := l_otherName
        Self:f_value := l_value
        Self:f_frameFactor := l_frameFactor
        Direction_jcls():f_directionArray[ l_value + 1 ] := Self
   RETURN Self

    
METHOD getInstance_1(l_direction) CLASS Direction_jstatics
        RETURN Direction_jcls():f_directionArray[ l_direction + 1 ]

    
METHOD getValue_0() CLASS Direction
        RETURN Self:f_value

    
METHOD getFrameFactor_0() CLASS Direction
        RETURN Self:f_frameFactor

    
METHOD getOtherName_0() CLASS Direction
        RETURN Self:f_otherName

    
METHOD getName_0() CLASS Direction
        RETURN Self:f_name

    
METHOD toString_0() CLASS Direction
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Direction: " )
        l_stringBuffer:append_1( ::getName_0() )
        l_stringBuffer:append_1( e" Or: " )
        l_stringBuffer:append_1( ::getOtherName_0() )
        l_stringBuffer:append_1( e" Value: " )
        l_stringBuffer:appendint_1( Self:f_value )
        RETURN l_stringBuffer:toString_0()



