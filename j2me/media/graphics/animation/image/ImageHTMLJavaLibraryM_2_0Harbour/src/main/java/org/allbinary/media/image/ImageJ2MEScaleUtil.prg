// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageJ2MEScaleUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ImageJ2MEScaleUtil()
   METHOD jinit_ImageJ2MEScaleUtil_0()
   METHOD scaleArray_3(l_images, l_width, l_height)
   METHOD scale_3(l_image, l_width, l_height)
ENDCLASS

CREATE CLASS ImageJ2MEScaleUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageJ2MEScaleUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageJ2MEScaleUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageJ2MEScaleUtil_jstatics
    ::f_instance := ImageJ2MEScaleUtil():jinit_ImageJ2MEScaleUtil_0()
   RETURN Self

METHOD initFields_ImageJ2MEScaleUtil() CLASS ImageJ2MEScaleUtil
   ImageJ2MEScaleUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageJ2MEScaleUtil_jstatics
        RETURN ImageJ2MEScaleUtil_jcls():f_instance

    
METHOD jinit_ImageJ2MEScaleUtil_0() CLASS ImageJ2MEScaleUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageJ2MEScaleUtil()
   RETURN Self

    
METHOD scaleArray_3(l_images, l_width, l_height) CLASS ImageJ2MEScaleUtil
   LOCAL l_scaledImages, l_index
        l_scaledImages := JR_NewArray( Len( l_images ), NIL )
        l_index := Len( l_images )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_scaledImages[ l_index + 1 ] := ::scale_3( l_images[ l_index + 1 ], l_width, l_height )
        ENDDO
        RETURN l_scaledImages

    
METHOD scale_3(l_image, l_width, l_height) CLASS ImageJ2MEScaleUtil
   LOCAL l_originalPlayNImage, l_originalHTMLImage, l_scaledImage, l_htmlImage, l_scaledPlayNImage, l_canvas
        l_originalPlayNImage := NIL
        IF l_image:isMutable_0()
            l_originalHTMLImage := l_image
            l_originalPlayNImage := l_originalHTMLImage:getImage_0()
        ELSE
            l_originalHTMLImage := l_image
            l_originalPlayNImage := l_originalHTMLImage:getImage_0()
        ENDIF
        l_scaledImage := Image_jcls():createImageWH_2( l_width, l_height )
        l_htmlImage := l_scaledImage
        l_scaledPlayNImage := l_htmlImage:getImage_0()
        l_canvas := (PlayN_jcls():getInstance_0():graphics_0()):get_1( l_scaledPlayNImage )
        l_canvas:drawScale_9( l_originalPlayNImage, 0, 0, l_scaledImage:getWidth_0(), l_scaledImage:getHeight_0(), 0, 0, l_image:getWidth_0(), l_image:getHeight_0() )
        RETURN l_scaledImage



