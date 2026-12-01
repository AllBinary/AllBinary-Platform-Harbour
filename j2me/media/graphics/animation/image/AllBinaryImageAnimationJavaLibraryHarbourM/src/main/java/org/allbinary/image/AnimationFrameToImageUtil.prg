// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS AnimationFrameToImageUtil INHERIT JObject
   METHOD initFields_AnimationFrameToImageUtil()
   METHOD jinit_AnimationFrameToImageUtil_0()
   METHOD getInstanceTranslate_3(l_width, l_height, l_animationInterface)
   METHOD getInstanceWH_3(l_width, l_height, l_animationInterface)
ENDCLASS

CREATE CLASS AnimationFrameToImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnimationFrameToImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationFrameToImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationFrameToImageUtil_jstatics
    ::f_instance := AnimationFrameToImageUtil():jinit_AnimationFrameToImageUtil_0()
   RETURN Self

METHOD initFields_AnimationFrameToImageUtil() CLASS AnimationFrameToImageUtil
   AnimationFrameToImageUtil_jcls()
   RETURN Self

METHOD jinit_AnimationFrameToImageUtil_0() CLASS AnimationFrameToImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationFrameToImageUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AnimationFrameToImageUtil_jstatics
        RETURN AnimationFrameToImageUtil_jcls():f_instance

    
METHOD getInstanceTranslate_3(l_width, l_height, l_animationInterface) CLASS AnimationFrameToImageUtil
   LOCAL l_image, l_graphics, l_tranlateX, l_tranlateY
        l_image := GameFeatureImageCacheFactory_jcls():getInstance_0():get_3( JR_GetClass( AnimationFrameToImageUtil_jcls():f_instance ):getName_0(), (hb_bitShift( (JR_I32( l_width * 3 )), - hb_bitAnd( 1, 31 ) )), (hb_bitShift( (JR_I32( l_height * 3 )), - hb_bitAnd( 1, 31 ) )) )
        l_graphics := l_image:getGraphics_0()
        l_tranlateX := (hb_bitShift( l_width, - hb_bitAnd( 2, 31 ) ))
        l_tranlateY := (hb_bitShift( l_height, - hb_bitAnd( 2, 31 ) ))
        l_graphics:translate_2( l_tranlateX, l_tranlateY )
        l_animationInterface:paintXY_3( l_graphics, 0, 0 )
        l_graphics:translate_2( JR_I32( - ( l_tranlateX ) ), JR_I32( - ( l_tranlateY ) ) )
        RETURN l_image

    
METHOD getInstanceWH_3(l_width, l_height, l_animationInterface) CLASS AnimationFrameToImageUtil
   LOCAL l_image, l_graphics
        l_image := GameFeatureImageCacheFactory_jcls():getInstance_0():get_3( JR_GetClass( AnimationFrameToImageUtil_jcls():f_instance ):getName_0(), l_width, l_height )
        l_graphics := l_image:getGraphics_0()
        l_animationInterface:paintXY_3( l_graphics, 0, 0 )
        RETURN l_image



