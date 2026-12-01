// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS SwtOpenGLESImageBridge INHERIT JObject
   METHOD initFields_SwtOpenGLESImageBridge()
   METHOD jinit_SwtOpenGLESImageBridge_0()
ENDCLASS

CREATE CLASS SwtOpenGLESImageBridge_jstatics
   METHOD jclinit()
   METHOD addImage_2(l_util, l_image)
   METHOD isCustomScaling_2(l_util, l_image)
   METHOD getOpenGLESImage_1(l_image)
   METHOD getBitmapImage_1(l_image)
   METHOD asImage_1(l_image)
ENDCLASS

FUNCTION SwtOpenGLESImageBridge_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SwtOpenGLESImageBridge_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SwtOpenGLESImageBridge_jstatics
   RETURN Self

METHOD initFields_SwtOpenGLESImageBridge() CLASS SwtOpenGLESImageBridge
   SwtOpenGLESImageBridge_jcls()
   RETURN Self

    
METHOD jinit_SwtOpenGLESImageBridge_0() CLASS SwtOpenGLESImageBridge
   ::JObject:jinit_JObject_0()
   ::initFields_SwtOpenGLESImageBridge()
   RETURN Self

    
METHOD addImage_2(l_util, l_image) CLASS SwtOpenGLESImageBridge_jstatics
        RETURN l_util:addImage_1( l_image )

    
METHOD isCustomScaling_2(l_util, l_image) CLASS SwtOpenGLESImageBridge_jstatics
        RETURN l_util:isCustomScaling_1( l_image )

    
METHOD getOpenGLESImage_1(l_image) CLASS SwtOpenGLESImageBridge_jstatics
        RETURN l_image

    
METHOD getBitmapImage_1(l_image) CLASS SwtOpenGLESImageBridge_jstatics
        RETURN l_image:f_openGLBitmap:getImage_0()

    
METHOD asImage_1(l_image) CLASS SwtOpenGLESImageBridge_jstatics
        RETURN l_image



