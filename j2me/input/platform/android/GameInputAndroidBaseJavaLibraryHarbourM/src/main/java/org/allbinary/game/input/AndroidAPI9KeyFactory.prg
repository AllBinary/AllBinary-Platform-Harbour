// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS AndroidAPI9KeyFactory INHERIT AndroidKeyFactory
   METHOD initFields_AndroidAPI9KeyFactory()
   METHOD jinit_AndroidAPI9KeyFactory_0()
ENDCLASS

CREATE CLASS AndroidAPI9KeyFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidAPI9KeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidAPI9KeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidAPI9KeyFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_AndroidAPI9KeyFactory() CLASS AndroidAPI9KeyFactory
   AndroidAPI9KeyFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidAPI9KeyFactory_jstatics
        IF ( JR_Eq( AndroidAPI9KeyFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            AndroidAPI9KeyFactory_jcls():f_instance := AndroidAPI9KeyFactory():jinit_AndroidAPI9KeyFactory_0()
        ENDIF
        RETURN AndroidAPI9KeyFactory_jcls():f_instance

    
METHOD jinit_AndroidAPI9KeyFactory_0() CLASS AndroidAPI9KeyFactory
   ::AndroidKeyFactory:jinit_AndroidKeyFactory_0()
   ::initFields_AndroidAPI9KeyFactory()
        Self:f_KEYCODE_BUTTON_L1 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_L1, e"BUTTON L1" )
        Self:f_KEYCODE_BUTTON_R1 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_R1, e"BUTTON R1" )
        Self:f_KEYCODE_BUTTON_THUMBR := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_THUMBR, e"BUTTON THUMBR" )
        Self:f_KEYCODE_BUTTON_THUMBL := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_THUMBL, e"BUTTON THUMBL" )
        Self:f_KEYCODE_BUTTON_START := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_START, e"BUTTON START" )
        Self:f_KEYCODE_BUTTON_MODE := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_MODE, e"BUTTON MODE" )
        Self:f_KEYCODE_BUTTON_B := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_B, e"BUTTON B" )
        Self:f_KEYCODE_BUTTON_A := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_A, e"BUTTON A" )
        Self:f_KEYCODE_BUTTON_X := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_X, e"BUTTON X" )
        Self:f_KEYCODE_BUTTON_Y := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_Y, e"BUTTON Y" )
        Self:f_KEYCODE_BUTTON_L2 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_L2, e"BUTTON L2" )
        Self:f_KEYCODE_BUTTON_R2 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_R2, e"BUTTON R2" )
        Self:f_KEYCODE_BUTTON_SELECT := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_SELECT, e"BUTTON SELECT" )
        Self:f_KEYCODE_BUTTON_C := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_C, e"BUTTON C" )
        Self:f_KEYCODE_BUTTON_Z := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_Z, e"BUTTON Z" )
   RETURN Self



