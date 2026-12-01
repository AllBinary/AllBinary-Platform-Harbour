// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS CurrentlyPressedTouchButtonSingletonDebug INHERIT CurrentlyPressedTouchButtonSingleton
   VAR f_string
   VAR f_listString
   VAR f_appendText
   VAR f_PRESSED_AND_FIRED
   VAR f_PRESSED_AND_NOT_FIRED
   VAR f_ASSOCIATED_RELEASED_AND_FIRED
   VAR f_RELEASED_AND_FIRED
   VAR f_RELEASED_AND_FIRED_2
   VAR f_RELEASED_AND_NOT_FIRED
   MESSAGE initFields_CurrentlyPressedTouch_10612e580c METHOD jm1()
   MESSAGE jinit_CurrentlyPressedTouchButto_a4d7d49064 METHOD jm2()
   MESSAGE appendTouchButtonInput_2 METHOD jm3(l_append, l_touchButtonInput)
   METHOD append_1(l_append)
   METHOD clearLog_2(l_x, l_y)
   METHOD releaseAndNotFired_0()
   METHOD releaseAndFired_1(l_touchButtonInput)
   METHOD releaseAndFired2_1(l_touchButtonInput)
   MESSAGE releaseAndFiredAssociated_1 METHOD jm4(l_touchButtonInput)
   METHOD pressedAndFired_1(l_touchButtonInput)
   METHOD pressedAndNotFired_1(l_touchButtonInput)
   METHOD removeAt_1(l_index)
   METHOD remove_1(l_touchButtonInput)
   METHOD add_1(l_touchButtonInput)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CurrentlyPressedTouchButtonSingletonDebug_jstatics
   VAR f_instanceC
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION CurrentlyPressedTouchButtonSingletonDebug_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CurrentlyPressedTouchButtonSingletonDebug_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CurrentlyPressedTouchButtonSingletonDebug_jstatics
    ::f_instanceC := CurrentlyPressedTouchButtonSingletonDebug():jinit_CurrentlyPressedTouchButto_a4d7d49064()
   RETURN Self

METHOD jm1() CLASS CurrentlyPressedTouchButtonSingletonDebug
   CurrentlyPressedTouchButtonSingletonDebug_jcls()
    ::f_string := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_listString := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_appendText := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_PRESSED_AND_FIRED := ( e"pressed " + Chr( 38 ) + e" fired" )
    ::f_PRESSED_AND_NOT_FIRED := e"pressed in button but not fired"
    ::f_ASSOCIATED_RELEASED_AND_FIRED := ( e"assoc. rel " + Chr( 38 ) + e" fired" )
    ::f_RELEASED_AND_FIRED := ( e"rel " + Chr( 38 ) + e" fired 1" )
    ::f_RELEASED_AND_FIRED_2 := ( e"rel " + Chr( 38 ) + e" fired 2" )
    ::f_RELEASED_AND_NOT_FIRED := ( e"rel " + Chr( 38 ) + e" not fired" )
   RETURN Self

METHOD jm2() CLASS CurrentlyPressedTouchButtonSingletonDebug
   ::CurrentlyPressedTouchButtonSingleton:jinit_CurrentlyPressedTouchButtonSingleton_0()
   ::initFields_CurrentlyPressedTouch_10612e580c()
   RETURN Self

    
METHOD jm1() CLASS CurrentlyPressedTouchButtonSingletonDebug_jstatics
        RETURN CurrentlyPressedTouchButtonSingletonDebug_jcls():f_instanceC

    
METHOD jm3(l_append, l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_touchButtonInput:toString_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_append )
        Self:f_appendText := l_stringBuffer:toString_0()
        Self:f_string := StringMaker():jinit_StringMaker_0():append_1( Self:f_listString ):append_1( Self:f_appendText ):toString_0()
    RETURN NIL

    
METHOD append_1(l_append) CLASS CurrentlyPressedTouchButtonSingletonDebug
        Self:f_appendText := StringMaker():jinit_StringMaker_0():append_1( Self:f_appendText ):append_1( l_append ):toString_0()
        Self:f_string := StringMaker():jinit_StringMaker_0():append_1( Self:f_listString ):append_1( Self:f_appendText ):toString_0()
    RETURN NIL

    
METHOD clearLog_2(l_x, l_y) CLASS CurrentlyPressedTouchButtonSingletonDebug
        Self:f_appendText := StringMaker():jinit_StringMaker_0():append_1( GPoint_jcls():toStringStatic_3( l_x, l_y, 0 ) ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):toString_0()
        Self:f_string := StringMaker():jinit_StringMaker_0():append_1( Self:f_listString ):append_1( Self:f_appendText ):toString_0()
    RETURN NIL

    
METHOD releaseAndNotFired_0() CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::append_1( Self:f_RELEASED_AND_NOT_FIRED )
    RETURN NIL

    
METHOD releaseAndFired_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::appendTouchButtonInput_2( Self:f_RELEASED_AND_FIRED, l_touchButtonInput )
    RETURN NIL

    
METHOD releaseAndFired2_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::appendTouchButtonInput_2( Self:f_RELEASED_AND_FIRED_2, l_touchButtonInput )
    RETURN NIL

    
METHOD jm4(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::appendTouchButtonInput_2( Self:f_ASSOCIATED_RELEASED_AND_FIRED, l_touchButtonInput )
    RETURN NIL

    
METHOD pressedAndFired_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::appendTouchButtonInput_2( Self:f_PRESSED_AND_FIRED, l_touchButtonInput )
    RETURN NIL

    
METHOD pressedAndNotFired_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::appendTouchButtonInput_2( Self:f_PRESSED_AND_NOT_FIRED, l_touchButtonInput )
    RETURN NIL

    
METHOD removeAt_1(l_index) CLASS CurrentlyPressedTouchButtonSingletonDebug
   LOCAL l_touchButtonInput
        l_touchButtonInput := ::CurrentlyPressedTouchButtonSingleton:removeAt_1( l_index )
        Self:f_listString := Self:f_list:toString_0()
        Self:f_string := StringMaker():jinit_StringMaker_0():append_1( Self:f_listString ):append_1( Self:f_appendText ):toString_0()
        RETURN l_touchButtonInput

    
METHOD remove_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
   LOCAL l_isRemoved
        l_isRemoved := ::CurrentlyPressedTouchButtonSingleton:remove_1( l_touchButtonInput )
        Self:f_listString := Self:f_list:toString_0()
        Self:f_string := StringMaker():jinit_StringMaker_0():append_1( Self:f_listString ):append_1( Self:f_appendText ):toString_0()
        RETURN l_isRemoved

    
METHOD add_1(l_touchButtonInput) CLASS CurrentlyPressedTouchButtonSingletonDebug
        ::CurrentlyPressedTouchButtonSingleton:add_1( l_touchButtonInput )
        Self:f_listString := Self:f_list:toString_0()
        Self:f_string := StringMaker():jinit_StringMaker_0():append_1( Self:f_listString ):append_1( Self:f_appendText ):toString_0()
    RETURN NIL

    
METHOD toString_0() CLASS CurrentlyPressedTouchButtonSingletonDebug
        RETURN Self:f_string



