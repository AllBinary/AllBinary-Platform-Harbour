// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESGL11ExtImageFactory INHERIT OpenGLImageFactory
   MESSAGE initFields_OpenGLESGL11ExtImageFactory METHOD jm1()
   METHOD jinit_OpenGLESGL11ExtImageFactory_0()
   METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory)
ENDCLASS

CREATE CLASS OpenGLESGL11ExtImageFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL11ExtImageFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL11ExtImageFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL11ExtImageFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OpenGLESGL11ExtImageFactory
   OpenGLESGL11ExtImageFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLESGL11ExtImageFactory_0() CLASS OpenGLESGL11ExtImageFactory
   ::OpenGLImageFactory:jinit_OpenGLImageFactory_0()
   ::initFields_OpenGLESGL11ExtImageFactory()
   RETURN Self

    
METHOD getInstance_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESGL11ExtImageFactory
        RETURN OpenGLESGL11ExtImage():jinit_OpenGLESGL11ExtImage_3( l_image, l_bitmapFactory, l_textureFactory )



