// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS MotionLaptopDefaultGameInputMapping INHERIT PersistentInputMapping
   MESSAGE initFields_MotionLaptopDefaultGa_dddb7e4d76 METHOD jm1()
   MESSAGE jinit_MotionLaptopDefaultGameInputMapping_0 METHOD jm2()
ENDCLASS

CREATE CLASS MotionLaptopDefaultGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionLaptopDefaultGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionLaptopDefaultGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionLaptopDefaultGameInputMapping_jstatics
   RETURN Self

METHOD jm1() CLASS MotionLaptopDefaultGameInputMapping
   MotionLaptopDefaultGameInputMapping_jcls()
   RETURN Self

    
METHOD jm2() CLASS MotionLaptopDefaultGameInputMapping
   LOCAL l_pcKeyFactory, l_inputToGameKeyMapping, l_gameKeyFactory, l_touchMotionGestureFactory, l_basicTouchInputFactory
        ::PersistentInputMapping:jinit_PersistentInputMapping_1( GamePersistanceStrings_jcls():getInstance_0():f_DEFAULT_INPUT_MAPPING_RECORD_ID )
        ::initFields_MotionLaptopDefaultGa_dddb7e4d76()
        l_pcKeyFactory := PCKeyFactory_jcls():getInstance_0()
        l_inputToGameKeyMapping := ::getInputMapping_0()
        l_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
        l_touchMotionGestureFactory := TouchMotionGestureFactory_jcls():getInstance_0()
        l_basicTouchInputFactory := BasicTouchInputFactory_jcls():getInstance_0()
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_FIRE, l_pcKeyFactory:f_ENTER )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_pcKeyFactory:f_FOUR )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_pcKeyFactory:f__P )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_pcKeyFactory:f_p )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_pcKeyFactory:f_DPAD_UP )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_pcKeyFactory:f_DPAD_DOWN )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_pcKeyFactory:f_DPAD_LEFT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_pcKeyFactory:f_DPAD_RIGHT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_pcKeyFactory:f__Y )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_pcKeyFactory:f__I )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_pcKeyFactory:f__U )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_pcKeyFactory:f__H )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_pcKeyFactory:f__J )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_pcKeyFactory:f__N )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM5, l_pcKeyFactory:f__M )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_pcKeyFactory:f_y )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_pcKeyFactory:f_i )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_pcKeyFactory:f_u )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_pcKeyFactory:f_h )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_pcKeyFactory:f_j )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_pcKeyFactory:f_n )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM5, l_pcKeyFactory:f_m )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_pcKeyFactory:f__Q )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_pcKeyFactory:f__E )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_pcKeyFactory:f__W )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_pcKeyFactory:f__A )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_pcKeyFactory:f__D )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_pcKeyFactory:f__S )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM5, l_pcKeyFactory:f__X )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_pcKeyFactory:f_q )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_pcKeyFactory:f_e )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_pcKeyFactory:f_w )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_pcKeyFactory:f_a )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_pcKeyFactory:f_d )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_pcKeyFactory:f_s )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM5, l_pcKeyFactory:f_x )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_touchMotionGestureFactory:f_UP )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_touchMotionGestureFactory:f_DOWN )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_touchMotionGestureFactory:f_LEFT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_touchMotionGestureFactory:f_RIGHT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_basicTouchInputFactory:f_UP )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_basicTouchInputFactory:f_LEFT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_basicTouchInputFactory:f_RIGHT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_basicTouchInputFactory:f_DOWN )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM0, l_basicTouchInputFactory:f_SPECIAL_BUTTON_FIVE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_basicTouchInputFactory:f_SPECIAL_BUTTON_FOUR )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_basicTouchInputFactory:f_SPECIAL_BUTTON_THREE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_basicTouchInputFactory:f_SPECIAL_BUTTON_TWO )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM3, l_basicTouchInputFactory:f_SPECIAL_BUTTON_ONE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM2, l_basicTouchInputFactory:f_SPECIAL_BUTTON_SIX )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM3, l_pcKeyFactory:f_THREE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM0, l_pcKeyFactory:f_ZERO )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM0, l_pcKeyFactory:f_ONE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM0, l_pcKeyFactory:f_SPACE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_POUND, l_pcKeyFactory:f_DEL )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_POUND, l_pcKeyFactory:f_TWO )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_STAR, l_pcKeyFactory:f_ESCAPE )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_STAR, l_pcKeyFactory:f_STAR )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEVEL_DOWN, l_pcKeyFactory:f_COMMA )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEVEL_UP, l_pcKeyFactory:f_PERIOD )
   RETURN Self



