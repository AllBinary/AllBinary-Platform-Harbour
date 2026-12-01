// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS AndroidImageUtil INHERIT JObject
   METHOD initFields_AndroidImageUtil()
   METHOD jinit_AndroidImageUtil_0()
   METHOD paintBitmap_3(l_bitmap, l_originalBitmap, l_paint)
   METHOD paint_3(l_image, l_originalImage, l_paint)
   METHOD rotate_4(l_image, l_originalImage, l_matrix, l_paint)
ENDCLASS

CREATE CLASS AndroidImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidImageUtil_jstatics
    ::f_instance := AndroidImageUtil():jinit_AndroidImageUtil_0()
   RETURN Self

METHOD initFields_AndroidImageUtil() CLASS AndroidImageUtil
   AndroidImageUtil_jcls()
   RETURN Self

METHOD jinit_AndroidImageUtil_0() CLASS AndroidImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidImageUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidImageUtil_jstatics
        RETURN AndroidImageUtil_jcls():f_instance

    
METHOD paintBitmap_3(l_bitmap, l_originalBitmap, l_paint) CLASS AndroidImageUtil
   LOCAL l_canvas
        l_bitmap:eraseColor_1( Color_jcls():f_TRANSPARENT )
        l_canvas := Canvas():jinit_Canvas_0()
        l_canvas:setBitmap_1( l_bitmap )
        l_canvas:drawBitmap_4( l_originalBitmap, JR_F32( 0.0 ), JR_F32( 0.0 ), l_paint )
    RETURN NIL

    
METHOD paint_3(l_image, l_originalImage, l_paint) CLASS AndroidImageUtil
   LOCAL l_androidImage, l_canvas, l_originalAndroidImage
        l_androidImage := l_image
        l_androidImage:getBitmap_0():eraseColor_1( Color_jcls():f_TRANSPARENT )
        l_canvas := l_androidImage:getCanvas_0()
        l_originalAndroidImage := l_originalImage
        l_canvas:drawBitmap_4( l_originalAndroidImage:getBitmap_0(), JR_F32( 0.0 ), JR_F32( 0.0 ), l_paint )
    RETURN NIL

    
METHOD rotate_4(l_image, l_originalImage, l_matrix, l_paint) CLASS AndroidImageUtil
   LOCAL l_androidImage, l_canvas, l_originalAndroidImage
        l_androidImage := l_image
        l_androidImage:getBitmap_0():eraseColor_1( Color_jcls():f_TRANSPARENT )
        l_canvas := l_androidImage:getCanvas_0()
        l_canvas:concat_1( l_matrix )
        l_originalAndroidImage := l_originalImage
        l_canvas:drawBitmap_4( l_originalAndroidImage:getBitmap_0(), JR_F32( 0.0 ), JR_F32( 0.0 ), l_paint )
    RETURN NIL



