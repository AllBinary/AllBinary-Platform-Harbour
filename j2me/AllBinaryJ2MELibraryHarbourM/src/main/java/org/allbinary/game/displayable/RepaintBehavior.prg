// Generated Code Do Not Modify
// package org.allbinary.game.displayable
#include "hbclass.ch"

CREATE CLASS RepaintBehavior INHERIT JObject
   VAR f_logUtil
   VAR f_NAME
   METHOD initFields_RepaintBehavior()
   METHOD jinit_RepaintBehavior_0()
   METHOD repaint_1(l_canvas)
   METHOD onChangeRepaint_1(l_canvas)
ENDCLASS

CREATE CLASS RepaintBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RepaintBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RepaintBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RepaintBehavior_jstatics
    ::f_instance := RepaintBehavior():jinit_RepaintBehavior_0()
   RETURN Self

METHOD initFields_RepaintBehavior() CLASS RepaintBehavior
   RepaintBehavior_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_NAME := e"RepaintBehavior"
   RETURN Self

METHOD jinit_RepaintBehavior_0() CLASS RepaintBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_RepaintBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS RepaintBehavior_jstatics
        RETURN RepaintBehavior_jcls():f_instance

    
METHOD repaint_1(l_canvas) CLASS RepaintBehavior
    RETURN NIL

    
METHOD onChangeRepaint_1(l_canvas) CLASS RepaintBehavior
   LOCAL l_features, l_openGLFeatureFactory, l_thread
        l_features := Features_jcls():getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        IF l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL )
            DisplayInfoSingleton_jcls():getInstance_0():process_0()
        ELSE
            l_thread := JThread():jinit_JThread_2( RepaintRunnable():jinit_RepaintRunnable_1( l_canvas ), Self:f_NAME )
            l_thread:start_0()
        ENDIF
    RETURN NIL



