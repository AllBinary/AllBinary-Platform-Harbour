// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BasicTouchInputFactory INHERIT JObject
   VAR f_logUtil
   VAR f_SPECIAL_BUTTON_SIX
   VAR f_SPECIAL_BUTTON_FIVE
   VAR f_SPECIAL_BUTTON_FOUR
   VAR f_SPECIAL_BUTTON_THREE
   VAR f_SPECIAL_BUTTON_TWO
   VAR f_SPECIAL_BUTTON_ONE
   VAR f_UP
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_DOWN
   VAR f_NONE
   VAR f_initialized INIT .F.
   VAR f_list
   METHOD initFields_BasicTouchInputFactory()
   METHOD jinit_BasicTouchInputFactory_0()
   METHOD init_1(l_inputToGameKeyMapping)
   METHOD updateAll_1(l_inputToGameKeyMapping)
   METHOD updateAllList_2(l_list, l_inputToGameKeyMapping)
   METHOD getList_0()
ENDCLASS

CREATE CLASS BasicTouchInputFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicTouchInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTouchInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTouchInputFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_BasicTouchInputFactory() CLASS BasicTouchInputFactory
   BasicTouchInputFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_SPECIAL_BUTTON_SIX := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 30 ), e"Button 6" )
    ::f_SPECIAL_BUTTON_FIVE := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 31 ), e"Button 5" )
    ::f_SPECIAL_BUTTON_FOUR := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 32 ), e"Button 4" )
    ::f_SPECIAL_BUTTON_THREE := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 33 ), e"Button 3" )
    ::f_SPECIAL_BUTTON_TWO := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 34 ), e"Button 2" )
    ::f_SPECIAL_BUTTON_ONE := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 35 ), e"Button 1" )
    ::f_UP := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 36 ), e"Up Button" )
    ::f_LEFT := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 37 ), e"Left Button" )
    ::f_RIGHT := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 38 ), e"Right Button" )
    ::f_DOWN := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 39 ), e"Down Button" )
    ::f_NONE := TouchButtonInput():jinit_TouchButtonInput_2( JR_I32( InputFactory_jcls():getInstance_0():f_MAX - 40 ), e"No Button" )
    ::f_initialized := .F.
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_BasicTouchInputFactory_0() CLASS BasicTouchInputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTouchInputFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicTouchInputFactory_jstatics
        IF ( JR_Eq( BasicTouchInputFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            BasicTouchInputFactory_jcls():f_instance := BasicTouchInputFactory():jinit_BasicTouchInputFactory_0()
        ENDIF
        RETURN BasicTouchInputFactory_jcls():f_instance

    
METHOD init_1(l_inputToGameKeyMapping) CLASS BasicTouchInputFactory
        IF ( ! Self:f_initialized )
            Self:f_initialized := .T.
            Self:f_list:add_1( Self:f_UP )
            Self:f_list:add_1( Self:f_LEFT )
            Self:f_list:add_1( Self:f_RIGHT )
            Self:f_list:add_1( Self:f_DOWN )
            Self:f_list:add_1( ::f_SPECIAL_BUTTON_TWO )
            Self:f_list:add_1( ::f_SPECIAL_BUTTON_FOUR )
            Self:f_list:add_1( ::f_SPECIAL_BUTTON_THREE )
            Self:f_list:add_1( ::f_SPECIAL_BUTTON_ONE )
            Self:f_list:add_1( ::f_SPECIAL_BUTTON_FIVE )
            Self:f_list:add_1( ::f_SPECIAL_BUTTON_SIX )
            ::updateAllList_2( Self:f_list, l_inputToGameKeyMapping )
        ENDIF
    RETURN NIL

    
METHOD updateAll_1(l_inputToGameKeyMapping) CLASS BasicTouchInputFactory
        ::updateAllList_2( ::getList_0(), l_inputToGameKeyMapping )
    RETURN NIL

    
METHOD updateAllList_2(l_list, l_inputToGameKeyMapping) CLASS BasicTouchInputFactory
   LOCAL l_index, jvforN71166, l_touchButtonInput
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START ):appendint_1( l_list:size_0() ):toString_0(), Self, e"updateAll" )
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN71166 := .T.
        DO WHILE IIF( jvforN71166, ( jvforN71166 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_touchButtonInput := l_list:get_1( l_index )
            l_touchButtonInput:update_1( l_inputToGameKeyMapping )
        ENDDO
    RETURN NIL

    
METHOD getList_0() CLASS BasicTouchInputFactory
        RETURN Self:f_list



