// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESGL11VBOImageFactory INHERIT OpenGLImageFactory
   MESSAGE initFields_OpenGLESGL11VBOImageFactory METHOD jm1()
   METHOD jinit_OpenGLESGL11VBOImageFactory_0()
   METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory)
ENDCLASS

CREATE CLASS OpenGLESGL11VBOImageFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL11VBOImageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL11VBOImageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL11VBOImageFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OpenGLESGL11VBOImageFactory
   OpenGLESGL11VBOImageFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLESGL11VBOImageFactory_0() CLASS OpenGLESGL11VBOImageFactory
   ::OpenGLImageFactory:jinit_OpenGLImageFactory_0()
   ::initFields_OpenGLESGL11VBOImageFactory()
   RETURN Self

    
METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESGL11VBOImageFactory
        RETURN OpenGLESGL10Image():jinit_OpenGLESGL10Image_3( l_image, l_bitmapFactory, l_textureFactory )



