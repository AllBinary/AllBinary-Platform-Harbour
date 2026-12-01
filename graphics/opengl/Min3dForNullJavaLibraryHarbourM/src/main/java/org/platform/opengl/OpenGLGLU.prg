// Generated Code Do Not Modify
// package org.platform.opengl
#include "hbclass.ch"

CREATE CLASS OpenGLGLU INHERIT JObject
   METHOD initFields_OpenGLGLU()
   METHOD jinit_OpenGLGLU_0()
   METHOD gluLookAt_10(l_gl, l_eyeX, l_eyeY, l_eyeZ, l_centerX, l_centerY, l_centerZ, l_upX, l_upY, l_upZ)
   METHOD gluProject_12(l_gl, l_objX, l_objY, l_objZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_win, l_winOffset)
   METHOD gluUnProject_12(l_gl, l_winX, l_winY, l_winZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_obj, l_objOffset)
   METHOD glFrustumf_7(l_gl, l_lt, l_rt, l_btm, l_top, l_zNear, l_zFar)
ENDCLASS

CREATE CLASS OpenGLGLU_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLGLU_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLGLU_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLGLU_jstatics
    ::f_instance := OpenGLGLU():jinit_OpenGLGLU_0()
   RETURN Self

METHOD initFields_OpenGLGLU() CLASS OpenGLGLU
   OpenGLGLU_jcls()
   RETURN Self

METHOD jinit_OpenGLGLU_0() CLASS OpenGLGLU
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLGLU()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLGLU_jstatics
        RETURN OpenGLGLU_jcls():f_instance

    
METHOD gluLookAt_10(l_gl, l_eyeX, l_eyeY, l_eyeZ, l_centerX, l_centerY, l_centerZ, l_upX, l_upY, l_upZ) CLASS OpenGLGLU
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD gluProject_12(l_gl, l_objX, l_objY, l_objZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_win, l_winOffset) CLASS OpenGLGLU
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD gluUnProject_12(l_gl, l_winX, l_winY, l_winZ, l_model, l_modelOffset, l_project, l_projectOffset, l_view, l_viewOffset, l_obj, l_objOffset) CLASS OpenGLGLU
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD glFrustumf_7(l_gl, l_lt, l_rt, l_btm, l_top, l_zNear, l_zFar) CLASS OpenGLGLU
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



