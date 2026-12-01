// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS AnimationFactoryImageScaleUtil INHERIT JObject
   VAR f_imageScaleUtil
   MESSAGE initFields_AnimationFactoryImageScaleUtil METHOD jm1()
   MESSAGE jinit_AnimationFactoryImageScaleUtil_0 METHOD jm2()
   METHOD createImage_5(l_image, l_width, l_height, l_scaleWidth, l_scaleHeight)
   METHOD processAdjust_1(l_baseImageAnimationFactory)
ENDCLASS

CREATE CLASS AnimationFactoryImageScaleUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnimationFactoryImageScaleUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationFactoryImageScaleUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationFactoryImageScaleUtil_jstatics
    ::f_instance := AnimationFactoryImageScaleUtil():jinit_AnimationFactoryImageScaleUtil_0()
   RETURN Self

METHOD jm1() CLASS AnimationFactoryImageScaleUtil
   AnimationFactoryImageScaleUtil_jcls()
    ::f_imageScaleUtil := ImageJ2MEScaleUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS AnimationFactoryImageScaleUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationFactoryImageScaleUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AnimationFactoryImageScaleUtil_jstatics
        RETURN AnimationFactoryImageScaleUtil_jcls():f_instance

    
METHOD createImage_5(l_image, l_width, l_height, l_scaleWidth, l_scaleHeight) CLASS AnimationFactoryImageScaleUtil
   LOCAL l_scaledImage, l_scaleX, l_scaleY, l_scaledWidth, l_scaledHeight
        l_scaledImage := NIL
        IF ( ( l_scaleWidth != 0 ) .AND. ( l_scaleHeight != 0 ) )
            l_scaleX := JR_F32( JR_FDiv( (JR_F32( l_scaleWidth )), (JR_F32( l_width )) ) )
            l_scaleY := JR_F32( JR_FDiv( (JR_F32( l_scaleHeight )), (JR_F32( l_height )) ) )
            IF ( (( ( l_scaleX == JR_F32( 1.0 ) ) .AND. ( l_scaleY == JR_F32( 1.0 ) ) )) .OR. (( ( l_scaleX == JR_F32( 0.0 ) ) .OR. ( l_scaleY == JR_F32( 0.0 ) ) )) )
                l_scaledImage := l_image
            ELSE
                l_scaledWidth := JR_D2I( (JR_F32( l_scaleX * JR_F32( l_width ) )) )
                l_scaledHeight := JR_D2I( (JR_F32( l_scaleY * JR_F32( l_height ) )) )
                l_scaledImage := Self:f_imageScaleUtil:scale_3( l_image, l_scaledWidth, l_scaledHeight )
            ENDIF
        ELSE
            l_scaledImage := l_image
        ENDIF
        RETURN l_scaledImage

    
METHOD processAdjust_1(l_baseImageAnimationFactory) CLASS AnimationFactoryImageScaleUtil
   LOCAL l_scaleProperties, l_animationFactoryInitializationVisitor, l_scaleX, l_scaleY
        l_scaleProperties := l_baseImageAnimationFactory:getScalePropertiesP_0()
        IF ( ( l_scaleProperties:f_scaleWidth != 0 ) .AND. ( l_scaleProperties:f_scaleHeight != 0 ) )
            l_animationFactoryInitializationVisitor := l_baseImageAnimationFactory:getAnimationFactoryInitializationVisitorP_0()
            l_scaleX := JR_F32( JR_FDiv( (JR_F32( l_scaleProperties:f_scaleWidth )), (JR_F32( l_animationFactoryInitializationVisitor:f_width )) ) )
            l_scaleY := JR_F32( JR_FDiv( (JR_F32( l_scaleProperties:f_scaleHeight )), (JR_F32( l_animationFactoryInitializationVisitor:f_height )) ) )
            IF ( (( ( l_scaleX == JR_F32( 1.0 ) ) .AND. ( l_scaleY == JR_F32( 1.0 ) ) )) .OR. (( ( l_scaleX == JR_F32( 0.0 ) ) .OR. ( l_scaleY == JR_F32( 0.0 ) ) )) )
            ELSE
                l_animationFactoryInitializationVisitor:f_dx := JR_D2I( (JR_F32( JR_F32( l_animationFactoryInitializationVisitor:f_originalDx ) * l_scaleX )) )
                l_animationFactoryInitializationVisitor:f_dy := JR_D2I( (JR_F32( JR_F32( l_animationFactoryInitializationVisitor:f_originalDy ) * l_scaleY )) )
            ENDIF
        ELSE
        ENDIF
    RETURN NIL



