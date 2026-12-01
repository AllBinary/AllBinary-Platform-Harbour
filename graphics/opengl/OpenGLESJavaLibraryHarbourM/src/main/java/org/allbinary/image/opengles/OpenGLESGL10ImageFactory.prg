// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESGL10ImageFactory INHERIT OpenGLImageFactory
   METHOD initFields_OpenGLESGL10ImageFactory()
   METHOD jinit_OpenGLESGL10ImageFactory_0()
   METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory)
ENDCLASS

CREATE CLASS OpenGLESGL10ImageFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL10ImageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL10ImageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL10ImageFactory_jstatics
   RETURN Self

METHOD initFields_OpenGLESGL10ImageFactory() CLASS OpenGLESGL10ImageFactory
   OpenGLESGL10ImageFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLESGL10ImageFactory_0() CLASS OpenGLESGL10ImageFactory
   ::OpenGLImageFactory:jinit_OpenGLImageFactory_0()
   ::initFields_OpenGLESGL10ImageFactory()
   RETURN Self

    
METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESGL10ImageFactory
        RETURN OpenGLESGL10Image():jinit_OpenGLESGL10Image_3( l_image, l_bitmapFactory, l_textureFactory )



