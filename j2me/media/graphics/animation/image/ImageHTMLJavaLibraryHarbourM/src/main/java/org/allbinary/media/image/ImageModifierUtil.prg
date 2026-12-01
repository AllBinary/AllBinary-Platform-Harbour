// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageModifierUtil INHERIT JObject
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
   VAR f_instance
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
    ::f_instance := ImageModifierUtil():jinit_ImageModifierUtil_0()
   RETURN Self

METHOD initFields_ImageModifierUtil() CLASS ImageModifierUtil
   ImageModifierUtil_jcls()
   RETURN Self

METHOD jinit_ImageModifierUtil_0() CLASS ImageModifierUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageModifierUtil()
   RETURN Self

    
METHOD getInstanceOrCreate_0() CLASS ImageModifierUtil_jstatics
        RETURN ImageModifierUtil_jcls():f_instance

    
METHOD setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alphaInt) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD getImageArray_1(l_originalImageArray) CLASS ImageModifierUtil
        RETURN l_originalImageArray

    
METHOD handleImage_3(l_imageArray, l_index, l_image) CLASS ImageModifierUtil
    RETURN NIL

    
METHOD reset_0() CLASS ImageModifierUtil
    RETURN NIL



