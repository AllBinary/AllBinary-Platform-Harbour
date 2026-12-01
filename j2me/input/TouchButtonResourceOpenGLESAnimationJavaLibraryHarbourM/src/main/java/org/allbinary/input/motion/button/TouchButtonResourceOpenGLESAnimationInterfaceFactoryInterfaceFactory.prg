// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonResourceOpenGLESAnima_695412a88f INHERIT TouchButtonResourceAnimationInte_6a130357ac
   MESSAGE initFields_TouchButtonResourceOp_26a4d75b3b METHOD jm1()
   MESSAGE jinit_TouchButtonResourceOpenGLE_fb6165f425 METHOD jm2()
   METHOD init_1(l_level)
   METHOD isFeature_0()
ENDCLASS

CREATE CLASS TouchButtonResourceOpenGLESAnima_695412a88f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonResourceOpenGLESAnima_695412a88f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonResourceOpenGLESAnima_695412a88f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonResourceOpenGLESAnima_695412a88f_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonResourceOpenGLESAnima_695412a88f
   TouchButtonResourceOpenGLESAnima_695412a88f_jcls()
   RETURN Self

    
METHOD jm2() CLASS TouchButtonResourceOpenGLESAnima_695412a88f
        ::TouchButtonResourceAnimationInte_6a130357ac:jinit_TouchButtonResourceAnimati_2fae27c503( e"OpenGL TouchButton Animations" )
        ::initFields_TouchButtonResourceOp_26a4d75b3b()
   RETURN Self

    
METHOD init_1(l_level) CLASS TouchButtonResourceOpenGLESAnima_695412a88f
        ::TouchButtonResourceAnimationInte_6a130357ac:initImageCache_2( OpenGLImageCacheFactory_jcls():getInstance_0(), l_level )
    RETURN NIL

    
METHOD isFeature_0() CLASS TouchButtonResourceOpenGLESAnima_695412a88f
        IF Features_jcls():getInstance_0():isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



