// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLImageFactory INHERIT JObject
   METHOD initFields_OpenGLImageFactory()
   METHOD jinit_OpenGLImageFactory_0()
   METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory)
ENDCLASS

CREATE CLASS OpenGLImageFactory_jstatics
   VAR f_NULL_OPENGL_IMAGE_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLImageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLImageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLImageFactory_jstatics
    ::f_NULL_OPENGL_IMAGE_FACTORY := OpenGLImageFactory():jinit_OpenGLImageFactory_0()
   RETURN Self

METHOD initFields_OpenGLImageFactory() CLASS OpenGLImageFactory
   OpenGLImageFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLImageFactory_0() CLASS OpenGLImageFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLImageFactory()
   RETURN Self

    
METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLImageFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



