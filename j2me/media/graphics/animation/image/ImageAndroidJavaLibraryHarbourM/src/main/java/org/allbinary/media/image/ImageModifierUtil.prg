// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageModifierUtil INHERIT JObject
   VAR f_paint
   METHOD initFields_ImageModifierUtil()
   METHOD jinit_ImageModifierUtil_0()
   METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor)
   METHOD setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alphaInt)
   METHOD getImageArray_1(l_originalImageArray)
   METHOD handleImage_3(l_imageArray, l_index, l_image)
   METHOD reset_0()
ENDCLASS

CREATE CLASS ImageModifierUtil_jstatics
   METHOD jclinit()
   METHOD getInstanceOrCreate_0()
ENDCLASS

FUNCTION ImageModifierUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageModifierUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageModifierUtil_jstatics
   RETURN Self

METHOD initFields_ImageModifierUtil() CLASS ImageModifierUtil
   ImageModifierUtil_jcls()
    ::f_paint := Paint():jinit_Paint_1( Paint_jcls():f_ANTI_ALIAS_FLAG )
   RETURN Self

METHOD jinit_ImageModifierUtil_0() CLASS ImageModifierUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageModifierUtil()
   RETURN Self

    
METHOD getInstanceOrCreate_0() CLASS ImageModifierUtil_jstatics
        RETURN ImageModifierUtil():jinit_ImageModifierUtil_0()

    
METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
        Self:f_paint:setColorFilter_1( PorterDuffColorFilter():jinit_PorterDuffColorFilter_2( l_basicColor:intValue_0(), PorterDuff_jcls():f_Mode:f_SRC_IN ) )
    RETURN NIL

    
METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
        Self:f_paint:setColorFilter_1( PorterDuffColorFilter():jinit_PorterDuffColorFilter_2( l_basicColor:intValue_0(), PorterDuff_jcls():f_Mode:f_SRC_IN ) )
    RETURN NIL

    
METHOD setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alphaInt) CLASS ImageModifierUtil
        IF ( l_alphaInt != Self:f_paint:getAlpha_0() )
            Self:f_paint:setAlpha_1( l_alphaInt )
        ENDIF
    RETURN NIL

    
METHOD getImageArray_1(l_originalImageArray) CLASS ImageModifierUtil
        RETURN l_originalImageArray

    
METHOD handleImage_3(l_imageArray, l_index, l_image) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD reset_0() CLASS ImageModifierUtil
    RETURN NIL



