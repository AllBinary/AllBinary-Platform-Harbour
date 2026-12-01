// Generated Code Do Not Modify
// package org.allbinary.game.displayable
#include "hbclass.ch"

CREATE CLASS AlwaysRepaintBehavior INHERIT RepaintBehavior
   VAR f_NAME
   METHOD initFields_AlwaysRepaintBehavior()
   METHOD jinit_AlwaysRepaintBehavior_0()
   METHOD repaint_1(l_canvas)
   METHOD onChangeRepaint_1(l_canvas)
ENDCLASS

CREATE CLASS AlwaysRepaintBehavior_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AlwaysRepaintBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysRepaintBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysRepaintBehavior_jstatics
    ::f_instanceC := AlwaysRepaintBehavior():jinit_AlwaysRepaintBehavior_0()
   RETURN Self

METHOD initFields_AlwaysRepaintBehavior() CLASS AlwaysRepaintBehavior
   AlwaysRepaintBehavior_jcls()
    ::f_NAME := e"AlwaysRepaintBehavior"
   RETURN Self

METHOD jinit_AlwaysRepaintBehavior_0() CLASS AlwaysRepaintBehavior
   ::RepaintBehavior:jinit_RepaintBehavior_0()
   ::initFields_AlwaysRepaintBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS AlwaysRepaintBehavior_jstatics
        RETURN AlwaysRepaintBehavior_jcls():f_instanceC

    
METHOD repaint_1(l_canvas) CLASS AlwaysRepaintBehavior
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

    
METHOD onChangeRepaint_1(l_canvas) CLASS AlwaysRepaintBehavior
    RETURN NIL



