// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS AndroidNumberKeyToJ2MECanvasNumberKey INHERIT JObject
   MESSAGE initFields_AndroidNumberKeyToJ2M_59c1d16c2b METHOD jm1()
   MESSAGE jinit_AndroidNumberKeyToJ2MECanv_22b3cb0443 METHOD jm2()
ENDCLASS

CREATE CLASS AndroidNumberKeyToJ2MECanvasNumberKey_jstatics
   VAR f_androidtoJavaMicroEditionKeyMap
   METHOD jclinit()
   METHOD init_0()
   METHOD getKey_1(l_key)
ENDCLASS

FUNCTION AndroidNumberKeyToJ2MECanvasNumberKey_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidNumberKeyToJ2MECanvasNumberKey_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidNumberKeyToJ2MECanvasNumberKey_jstatics
    ::f_androidtoJavaMicroEditionKeyMap := JR_NewArray( 17, 0 )
   RETURN Self

METHOD jm1() CLASS AndroidNumberKeyToJ2MECanvasNumberKey
   AndroidNumberKeyToJ2MECanvasNumberKey_jcls()
   RETURN Self

    
METHOD init_0() CLASS AndroidNumberKeyToJ2MECanvasNumberKey_jstatics
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_0 + 1 ] := Canvas_jcls():f_KEY_NUM0
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_1 + 1 ] := Canvas_jcls():f_KEY_NUM1
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_2 + 1 ] := Canvas_jcls():f_KEY_NUM2
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_3 + 1 ] := Canvas_jcls():f_KEY_NUM3
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_4 + 1 ] := Canvas_jcls():f_KEY_NUM4
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_5 + 1 ] := Canvas_jcls():f_KEY_NUM5
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_6 + 1 ] := Canvas_jcls():f_KEY_NUM6
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_7 + 1 ] := Canvas_jcls():f_KEY_NUM7
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_8 + 1 ] := Canvas_jcls():f_KEY_NUM8
        AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ KeyEvent_jcls():f_KEYCODE_9 + 1 ] := Canvas_jcls():f_KEY_NUM9
    RETURN NIL

    
METHOD jm2() CLASS AndroidNumberKeyToJ2MECanvasNumberKey
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidNumberKeyToJ2M_59c1d16c2b()
   RETURN Self

    
METHOD getKey_1(l_key) CLASS AndroidNumberKeyToJ2MECanvasNumberKey_jstatics
   LOCAL l_value
        IF ( l_key < Len( AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap ) )
            l_value := AndroidNumberKeyToJ2MECanvasNumberKey_jcls():f_androidtoJavaMicroEditionKeyMap[ l_key + 1 ]
            IF ( l_value != 0 )
                RETURN l_value
            ENDIF
        ENDIF
        RETURN l_key



