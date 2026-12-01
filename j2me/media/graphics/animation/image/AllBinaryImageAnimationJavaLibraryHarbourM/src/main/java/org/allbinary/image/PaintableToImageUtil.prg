// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS PaintableToImageUtil INHERIT JObject
   METHOD initFields_PaintableToImageUtil()
   METHOD jinit_PaintableToImageUtil_0()
ENDCLASS

CREATE CLASS PaintableToImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getImage_3(l_paintableInterface, l_width, l_height)
ENDCLASS

FUNCTION PaintableToImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaintableToImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaintableToImageUtil_jstatics
    ::f_instance := PaintableToImageUtil():jinit_PaintableToImageUtil_0()
   RETURN Self

METHOD initFields_PaintableToImageUtil() CLASS PaintableToImageUtil
   PaintableToImageUtil_jcls()
   RETURN Self

METHOD jinit_PaintableToImageUtil_0() CLASS PaintableToImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PaintableToImageUtil()
   RETURN Self

    
METHOD getImage_3(l_paintableInterface, l_width, l_height) CLASS PaintableToImageUtil_jstatics
   LOCAL l_image, l_graphics
        l_image := GameFeatureImageCacheFactory_jcls():getInstance_0():get_3( JR_GetClass( PaintableToImageUtil_jcls():f_instance ):getName_0(), l_width, l_height )
        l_graphics := l_image:getGraphics_0()
        l_paintableInterface:paint_1( l_graphics )
        RETURN l_image



