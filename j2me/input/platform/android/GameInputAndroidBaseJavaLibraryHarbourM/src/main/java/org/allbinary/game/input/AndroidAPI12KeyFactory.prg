// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS AndroidAPI12KeyFactory INHERIT AndroidAPI9KeyFactory
   METHOD initFields_AndroidAPI12KeyFactory()
   METHOD jinit_AndroidAPI12KeyFactory_0()
ENDCLASS

CREATE CLASS AndroidAPI12KeyFactory_jstatics
   VAR f_instance12
   METHOD jclinit()
   METHOD getAPI12Instance_0()
ENDCLASS

FUNCTION AndroidAPI12KeyFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidAPI12KeyFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidAPI12KeyFactory_jstatics
    ::f_instance12 := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_AndroidAPI12KeyFactory() CLASS AndroidAPI12KeyFactory
   AndroidAPI12KeyFactory_jcls()
   RETURN Self

    
METHOD getAPI12Instance_0() CLASS AndroidAPI12KeyFactory_jstatics
        IF ( JR_Eq( AndroidAPI12KeyFactory_jcls():f_instance12, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            AndroidAPI12KeyFactory_jcls():f_instance12 := AndroidAPI12KeyFactory():jinit_AndroidAPI12KeyFactory_0()
        ENDIF
        RETURN AndroidAPI12KeyFactory_jcls():f_instance12

    
METHOD jinit_AndroidAPI12KeyFactory_0() CLASS AndroidAPI12KeyFactory
   ::AndroidAPI9KeyFactory:jinit_AndroidAPI9KeyFactory_0()
   ::initFields_AndroidAPI12KeyFactory()
        Self:f_KEYCODE_BUTTON_1 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_1, e"BUTTON 1" )
        Self:f_KEYCODE_BUTTON_10 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_10, e"BUTTON 10" )
        Self:f_KEYCODE_BUTTON_11 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_11, e"BUTTON 11" )
        Self:f_KEYCODE_BUTTON_12 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_12, e"BUTTON 12" )
        Self:f_KEYCODE_BUTTON_13 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_13, e"BUTTON 13" )
        Self:f_KEYCODE_BUTTON_14 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_14, e"BUTTON 14" )
        Self:f_KEYCODE_BUTTON_15 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_15, e"BUTTON 15" )
        Self:f_KEYCODE_BUTTON_16 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_16, e"BUTTON 16" )
        Self:f_KEYCODE_BUTTON_2 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_2, e"BUTTON 2" )
        Self:f_KEYCODE_BUTTON_3 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_3, e"BUTTON 3" )
        Self:f_KEYCODE_BUTTON_4 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_4, e"BUTTON 4" )
        Self:f_KEYCODE_BUTTON_5 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_5, e"BUTTON 5" )
        Self:f_KEYCODE_BUTTON_6 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_6, e"BUTTON 6" )
        Self:f_KEYCODE_BUTTON_7 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_7, e"BUTTON 7" )
        Self:f_KEYCODE_BUTTON_8 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_8, e"BUTTON 8" )
        Self:f_KEYCODE_BUTTON_9 := AndroidGameKey():jinit_AndroidGameKey_2( KeyEvent_jcls():f_KEYCODE_BUTTON_9, e"BUTTON 9" )
   RETURN Self



