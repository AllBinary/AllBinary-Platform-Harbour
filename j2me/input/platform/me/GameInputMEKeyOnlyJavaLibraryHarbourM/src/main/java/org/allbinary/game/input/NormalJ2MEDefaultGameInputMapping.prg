// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS NormalJ2MEDefaultGameInputMapping INHERIT PersistentInputMapping
   MESSAGE initFields_NormalJ2MEDefaultGameInputMapping METHOD jm1()
   MESSAGE jinit_NormalJ2MEDefaultGameInputMapping_0 METHOD jm2()
ENDCLASS

CREATE CLASS NormalJ2MEDefaultGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NormalJ2MEDefaultGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NormalJ2MEDefaultGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NormalJ2MEDefaultGameInputMapping_jstatics
   RETURN Self

METHOD jm1() CLASS NormalJ2MEDefaultGameInputMapping
   NormalJ2MEDefaultGameInputMapping_jcls()
   RETURN Self

    
METHOD jm2() CLASS NormalJ2MEDefaultGameInputMapping
   LOCAL l_inputToGameKeyMapping, l_gameKeyFactory
        ::PersistentInputMapping:jinit_PersistentInputMapping_1( GamePersistanceStrings_jcls():getInstance_0():f_DEFAULT_INPUT_MAPPING_RECORD_ID )
        ::initFields_NormalJ2MEDefaultGameInputMapping()
        l_inputToGameKeyMapping := ::getInputMapping_0()
        l_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_gameKeyFactory:f_KEY_NUM2 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_gameKeyFactory:f_KEY_NUM4 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_gameKeyFactory:f_KEY_NUM6 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_gameKeyFactory:f_KEY_NUM8 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_gameKeyFactory:f_GAME_A )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM3, l_gameKeyFactory:f_GAME_B )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_gameKeyFactory:f_GAME_C )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_gameKeyFactory:f_GAME_D )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEVEL_DOWN, l_gameKeyFactory:f_LEVEL_DOWN )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEVEL_UP, l_gameKeyFactory:f_LEVEL_UP )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_gameKeyFactory:f_UP )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_gameKeyFactory:f_DOWN )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_gameKeyFactory:f_LEFT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_gameKeyFactory:f_RIGHT )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_POUND, l_gameKeyFactory:f_KEY_POUND )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_STAR, l_gameKeyFactory:f_KEY_STAR )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_gameKeyFactory:f_KEY_NUM1 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM3, l_gameKeyFactory:f_KEY_NUM3 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM5, l_gameKeyFactory:f_KEY_NUM5 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM7, l_gameKeyFactory:f_KEY_NUM7 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM9, l_gameKeyFactory:f_KEY_NUM9 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM0, l_gameKeyFactory:f_KEY_NUM0 )
        l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_gameKeyFactory:f_FIRE )
   RETURN Self



