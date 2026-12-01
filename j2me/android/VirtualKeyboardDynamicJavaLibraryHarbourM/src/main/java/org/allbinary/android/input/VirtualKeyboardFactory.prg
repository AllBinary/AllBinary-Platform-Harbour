// Generated Code Do Not Modify
// package org.allbinary.android.input
#include "hbclass.ch"

CREATE CLASS VirtualKeyboardFactory INHERIT JObject
   METHOD initFields_VirtualKeyboardFactory()
   METHOD jinit_VirtualKeyboardFactory_0()
ENDCLASS

CREATE CLASS VirtualKeyboardFactory_jstatics
   VAR f_virtualKeyboard
   METHOD jclinit()
   METHOD init_1(l_activity)
   METHOD getInstance_0()
ENDCLASS

FUNCTION VirtualKeyboardFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboardFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboardFactory_jstatics
    ::f_virtualKeyboard := VirtualKeyboard_jcls():f_NULL_VIRTUAL_KEYBOARD
   RETURN Self

METHOD initFields_VirtualKeyboardFactory() CLASS VirtualKeyboardFactory
   VirtualKeyboardFactory_jcls()
   RETURN Self

METHOD jinit_VirtualKeyboardFactory_0() CLASS VirtualKeyboardFactory
   ::JObject:jinit_JObject_0()
   ::initFields_VirtualKeyboardFactory()
   RETURN Self

    
METHOD init_1(l_activity) CLASS VirtualKeyboardFactory_jstatics
   LOCAL l_SDK_VERSION
        l_SDK_VERSION := AndroidInfoFactory_jcls():getInstance_0():getVersion_0()
        IF ( l_SDK_VERSION <= 2 )
            VirtualKeyboardFactory_jcls():f_virtualKeyboard := VirtualKeyboardAPI1():jinit_VirtualKeyboardAPI1_1( l_activity )
        ELSE
            VirtualKeyboardFactory_jcls():f_virtualKeyboard := VirtualKeyboardAPI3():jinit_VirtualKeyboardAPI3_1( l_activity )
        ENDIF
    RETURN NIL

    
METHOD getInstance_0() CLASS VirtualKeyboardFactory_jstatics
        RETURN VirtualKeyboardFactory_jcls():f_virtualKeyboard



