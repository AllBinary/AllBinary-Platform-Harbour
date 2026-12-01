// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLImageUtilBase INHERIT JObject
   METHOD initFields_OpenGLImageUtilBase()
   METHOD jinit_OpenGLImageUtilBase_0()
   METHOD paint_3(l_alphaBitmap, l_originalBitmap, l_index)
   METHOD paint_4(l_colorBitmap, l_originalBitmap, l_alpha, l_basicColor)
   METHOD createImage_1(l_name)
   METHOD createImageFromInputStream_1(l_inputStream)
ENDCLASS

CREATE CLASS OpenGLImageUtilBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLImageUtilBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLImageUtilBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLImageUtilBase_jstatics
   RETURN Self

METHOD initFields_OpenGLImageUtilBase() CLASS OpenGLImageUtilBase
   OpenGLImageUtilBase_jcls()
   RETURN Self

METHOD jinit_OpenGLImageUtilBase_0() CLASS OpenGLImageUtilBase
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLImageUtilBase()
   RETURN Self

    
METHOD paint_3(l_alphaBitmap, l_originalBitmap, l_index) CLASS OpenGLImageUtilBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD paint_4(l_colorBitmap, l_originalBitmap, l_alpha, l_basicColor) CLASS OpenGLImageUtilBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD createImage_1(l_name) CLASS OpenGLImageUtilBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD createImageFromInputStream_1(l_inputStream) CLASS OpenGLImageUtilBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



