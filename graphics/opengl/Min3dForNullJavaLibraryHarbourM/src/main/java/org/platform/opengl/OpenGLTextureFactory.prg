// Generated Code Do Not Modify
// package org.platform.opengl
#include "hbclass.ch"

CREATE CLASS OpenGLTextureFactory INHERIT PlatformTextureBaseFactory
   VAR f_gluUtils
   METHOD initFields_OpenGLTextureFactory()
   METHOD jinit_OpenGLTextureFactory_0()
   METHOD load_6(l_gl, l_target, l_level, l_image, l_border, l_flip)
ENDCLASS

CREATE CLASS OpenGLTextureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLTextureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLTextureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLTextureFactory_jstatics
    ::f_instance := OpenGLTextureFactory():jinit_OpenGLTextureFactory_0()
   RETURN Self

METHOD initFields_OpenGLTextureFactory() CLASS OpenGLTextureFactory
   OpenGLTextureFactory_jcls()
    ::f_gluUtils := OpenGLGLUUtils_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLTextureFactory_jstatics
        RETURN OpenGLTextureFactory_jcls():f_instance

    
METHOD jinit_OpenGLTextureFactory_0() CLASS OpenGLTextureFactory
   ::PlatformTextureBaseFactory:jinit_PlatformTextureBaseFactory_0()
   ::initFields_OpenGLTextureFactory()
   RETURN Self

    
METHOD load_6(l_gl, l_target, l_level, l_image, l_border, l_flip) CLASS OpenGLTextureFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



