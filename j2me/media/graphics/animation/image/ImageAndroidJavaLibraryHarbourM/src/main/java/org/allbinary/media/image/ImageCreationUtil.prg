// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageCreationUtil INHERIT JObject
   METHOD initFields_ImageCreationUtil()
   METHOD jinit_ImageCreationUtil_0()
   METHOD createImageWH_2(l_width, l_height)
   METHOD createImage_4(l_width, l_height, l_maxScaleX, l_maxScaleY)
ENDCLASS

CREATE CLASS ImageCreationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageCreationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCreationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCreationUtil_jstatics
    ::f_instance := ImageCreationUtil():jinit_ImageCreationUtil_0()
   RETURN Self

METHOD initFields_ImageCreationUtil() CLASS ImageCreationUtil
   ImageCreationUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCreationUtil_jstatics
        RETURN ImageCreationUtil_jcls():f_instance

    
METHOD jinit_ImageCreationUtil_0() CLASS ImageCreationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCreationUtil()
   RETURN Self

    
METHOD createImageWH_2(l_width, l_height) CLASS ImageCreationUtil
   LOCAL l_image
        l_image := GameFeatureImageCacheFactory_jcls():getInstance_0():get_3( JR_GetClass( Self ):getName_0(), l_width, l_height )
        RETURN l_image

    
METHOD createImage_4(l_width, l_height, l_maxScaleX, l_maxScaleY) CLASS ImageCreationUtil
   LOCAL l_image
        l_image := GameFeatureImageCacheFactory_jcls():getInstance_0():get_3( JR_GetClass( Self ):getName_0(), JR_I32( JR_D2I( (JR_F32( JR_F32( l_width ) * l_maxScaleX )) ) + 1 ), JR_I32( JR_D2I( (JR_F32( JR_F32( l_height ) * l_maxScaleY )) ) + 1 ) )
        RETURN l_image



