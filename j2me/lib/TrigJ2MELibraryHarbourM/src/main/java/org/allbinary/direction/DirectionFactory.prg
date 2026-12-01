// Generated Code Do Not Modify
// package org.allbinary.direction
#include "hbclass.ch"

CREATE CLASS DirectionFactory INHERIT JObject
   VAR f_NAME
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_DOWN
   VAR f_UP
   VAR f_UP_LEFT
   VAR f_UP_RIGHT
   VAR f_DOWN_LEFT
   VAR f_DOWN_RIGHT
   VAR f_NOT_BORDERED_WITH
   VAR f_NO_DIRECTION
   VAR f_TOP
   VAR f_BOTTOM
   VAR f_ALL_DIRECTION
   METHOD initFields_DirectionFactory()
   METHOD jinit_DirectionFactory_0()
ENDCLASS

CREATE CLASS DirectionFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DirectionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectionFactory_jstatics
    ::f_instance := DirectionFactory():jinit_DirectionFactory_0()
   RETURN Self

METHOD initFields_DirectionFactory() CLASS DirectionFactory
   DirectionFactory_jcls()
    ::f_NAME := e"DIRECTION"
    ::f_LEFT := Direction():jinit_Direction_4( CommonPhoneStrings_jcls():getInstance_0():f_LEFT, e"WEST", 0, 1 )
    ::f_RIGHT := Direction():jinit_Direction_4( CommonPhoneStrings_jcls():getInstance_0():f_RIGHT, e"EAST", 1, 0 )
    ::f_DOWN := Direction():jinit_Direction_4( CommonPhoneStrings_jcls():getInstance_0():f_DOWN, e"SOUTH", 2, 0 )
    ::f_UP := Direction():jinit_Direction_4( CommonPhoneStrings_jcls():getInstance_0():f_UP, e"NORTH", 3, 0 )
    ::f_NOT_BORDERED_WITH := Direction():jinit_Direction_4( e"NOT_BORDERED_WITH", e"NOT_BORDERED_WITH", 8, 0 )
    ::f_NO_DIRECTION := Direction():jinit_Direction_4( e"NO_DIRECTION", e"NO_DIRECTION", 9, 0 )
    ::f_TOP := Direction():jinit_Direction_4( e"TOP", e"TOP", 10, 0 )
    ::f_BOTTOM := Direction():jinit_Direction_4( e"BOTTOM", e"BOTTOM", 11, 0 )
    ::f_ALL_DIRECTION := Direction():jinit_Direction_4( e"ALL_DIRECTION", e"ALL_DIRECTION", 12, 0 )
   RETURN Self

    
METHOD getInstance_0() CLASS DirectionFactory_jstatics
        RETURN DirectionFactory_jcls():f_instance

    
METHOD jinit_DirectionFactory_0() CLASS DirectionFactory
   LOCAL l_stringBuffer, l_commonSeps
   ::JObject:jinit_JObject_0()
   ::initFields_DirectionFactory()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        Self:f_UP_LEFT := Direction():jinit_Direction_4( e"UP LEFT", l_stringBuffer:append_1( Self:f_UP:getOtherName_0() ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_LEFT:getOtherName_0() ):toString_0(), 4, 0 )
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        Self:f_UP_RIGHT := Direction():jinit_Direction_4( e"UP RIGHT", l_stringBuffer:append_1( Self:f_UP:getOtherName_0() ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_RIGHT:getOtherName_0() ):toString_0(), 5, 0 )
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        Self:f_DOWN_LEFT := Direction():jinit_Direction_4( e"DOWN LEFT", l_stringBuffer:append_1( Self:f_DOWN:getOtherName_0() ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_LEFT:getOtherName_0() ):toString_0(), 6, 0 )
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        Self:f_DOWN_RIGHT := Direction():jinit_Direction_4( e"DOWN RIGHT", l_stringBuffer:append_1( Self:f_DOWN:getOtherName_0() ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_RIGHT:getOtherName_0() ):toString_0(), 7, 0 )
   RETURN Self



