// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryJ2SEImageRotationAnimation INHERIT ImageBaseRotationAnimation
   VAR f_imageRotationUtil
   VAR f_imageModifierUtil
   VAR f_realOriginalImage
   VAR f_originalImageArray
   VAR f_twoImages
   VAR f_imageToShow
   VAR f_bufferedImageIndex INIT 0
   VAR f_lastScaleX INIT 0.0
   VAR f_lastScaleY INIT 0.0
   VAR f_scaleX INIT 0.0
   VAR f_scaleY INIT 0.0
   VAR f_maxScaleX INIT 0.0
   VAR f_maxScaleY INIT 0.0
   VAR f_alphaProcessor
   VAR f_setColorProcessor
   VAR f_changeColorProcessor
   VAR f_scaleProcessor
   MESSAGE initFields_AllBinaryJ2SEImageRot_3907c8b3d6 METHOD jm1()
   MESSAGE jinit_AllBinaryJ2SEImageRotationAnimation_5 METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD changeBasicColor_1(l_basicColor)
   METHOD setAlpha_1(l_alpha)
   METHOD setScale_2(l_scaleX, l_scaleY)
   METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD updateImage_0()
   METHOD setFrame_1(l_index)
   METHOD swap_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD close_0()
   METHOD finalize_0()
ENDCLASS

CREATE CLASS AllBinaryJ2SEImageRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryJ2SEImageRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryJ2SEImageRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryJ2SEImageRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryJ2SEImageRotationAnimation
   AllBinaryJ2SEImageRotationAnimation_jcls()
    ::f_imageRotationUtil := ImageRotationUtil_jcls():getInstance_0()
    ::f_imageModifierUtil := ImageModifierUtil_jcls():getInstanceOrCreate_0()
    ::f_originalImageArray := JR_NewArray( 1, NIL )
    ::f_twoImages := JR_NewArray( 2, NIL )
    ::f_lastScaleX := JR_F32( 1.0 )
    ::f_lastScaleY := JR_F32( 1.0 )
    ::f_scaleX := JR_F32( 1.0 )
    ::f_scaleY := JR_F32( 1.0 )
    ::f_alphaProcessor := ModifierBaseProcessor_jcls():getInstance_0()
    ::f_setColorProcessor := ModifierBaseProcessor_jcls():getInstance_0()
    ::f_changeColorProcessor := ModifierBaseProcessor_jcls():getInstance_0()
    ::f_scaleProcessor := ScaleProcessor_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior) CLASS AllBinaryJ2SEImageRotationAnimation
        ::ImageBaseRotationAnimation:jinit_ImageBaseRotationAnimation_4( l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AllBinaryJ2SEImageRot_3907c8b3d6()
        Self:f_realOriginalImage := l_originalImage
        Self:f_originalImageArray[ 1 ] := l_originalImage
        Self:f_imageToShow := l_image
        Self:f_twoImages[ 1 ] := l_image
        Self:f_twoImages[ 2 ] := ImageCopyUtil_jcls():getInstance_0():createImageForRotation_1( l_image )
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS AllBinaryJ2SEImageRotationAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getBasicColorP_0() == NIL ) .OR. ( ::getBasicColorP_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::ImageBaseRotationAnimation:setBasicColorP_1( l_basicColor )
        IF l_changed
            Self:f_setColorProcessor := SetColorProcessor_jcls():getInstance_0()
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD changeBasicColor_1(l_basicColor) CLASS AllBinaryJ2SEImageRotationAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getChangeBasicColor_0() == NIL ) .OR. ( ::getChangeBasicColor_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::ImageBaseRotationAnimation:changeBasicColor_1( l_basicColor )
        IF l_changed
            Self:f_changeColorProcessor := ChangeColorProcessor_jcls():getInstance_0()
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD setAlpha_1(l_alpha) CLASS AllBinaryJ2SEImageRotationAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ! JR_Eq( Self:f_alphaP, l_alpha ) )
            l_changed := .T.
        ENDIF
        ::ImageBaseRotationAnimation:setAlpha_1( l_alpha )
        IF l_changed
            Self:f_alphaProcessor := AlphaProcessor_jcls():getInstance_0()
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD setScale_2(l_scaleX, l_scaleY) CLASS AllBinaryJ2SEImageRotationAnimation
        Self:f_scaleX := l_scaleX
        Self:f_scaleY := l_scaleY
        IF ( ( Self:f_scaleX != Self:f_lastScaleX ) .OR. ( Self:f_scaleY != Self:f_lastScaleY ) )
            Self:f_scaleProcessor:update_8( Self:f_realOriginalImage, Self:f_originalImageArray, Self:f_twoImages, Self:f_bufferedImageIndex, Self:f_scaleX, Self:f_scaleY, Self:f_maxScaleX, Self:f_maxScaleY )
            ::updateImage_0()
        ENDIF
        Self:f_lastScaleX := Self:f_scaleX
        Self:f_lastScaleY := Self:f_scaleY
    RETURN NIL

    
METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY) CLASS AllBinaryJ2SEImageRotationAnimation
        Self:f_maxScaleX := l_maxScaleX
        Self:f_maxScaleY := l_maxScaleY
        Self:f_scaleProcessor:update_8( Self:f_realOriginalImage, Self:f_originalImageArray, Self:f_twoImages, Self:f_bufferedImageIndex, Self:f_scaleX, Self:f_scaleY, Self:f_maxScaleX, Self:f_maxScaleY )
        ::updateImage_0()
    RETURN NIL

    
METHOD nextRotation_0() CLASS AllBinaryJ2SEImageRotationAnimation
        ::ImageBaseRotationAnimation:nextRotation_0()
        ::updateImage_0()
    RETURN NIL

    
METHOD previousRotation_0() CLASS AllBinaryJ2SEImageRotationAnimation
        ::ImageBaseRotationAnimation:previousRotation_0()
        ::updateImage_0()
    RETURN NIL

    
METHOD updateImage_0() CLASS AllBinaryJ2SEImageRotationAnimation
        Self:f_imageRotationUtil:rotateImage_3( Self:f_originalImageArray[ 1 ], Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ], JR_I32( Self:f_angleInfo:getAngle_0() + 90 ) )
        Self:f_alphaProcessor:updateAlpha_5( Self:f_imageModifierUtil, NullImage_jcls():f_NULL_IMAGE, Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ], 0, Self:f_alphaP )
        Self:f_setColorProcessor:updateColor_5( Self:f_imageModifierUtil, NullImage_jcls():f_NULL_IMAGE, Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ], 0, Self:f_basicColor )
        Self:f_changeColorProcessor:updateColor_5( Self:f_imageModifierUtil, NullImage_jcls():f_NULL_IMAGE, Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ], 0, Self:f_changeBasicColorP )
        ::swap_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS AllBinaryJ2SEImageRotationAnimation
        ::ImageBaseRotationAnimation:setFrame_1( l_index )
        ::updateImage_0()
    RETURN NIL

    
METHOD swap_0() CLASS AllBinaryJ2SEImageRotationAnimation
        Self:f_imageToShow := Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ]
        IF ( Self:f_bufferedImageIndex == 0 )
            Self:f_bufferedImageIndex := 1
        ELSE
            Self:f_bufferedImageIndex := 0
        ENDIF
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AllBinaryJ2SEImageRotationAnimation
        l_graphics:drawImage_4( Self:f_imageToShow, l_x, l_y, Self:f_anchor )
    RETURN NIL

    
METHOD close_0() CLASS AllBinaryJ2SEImageRotationAnimation
   LOCAL l_disposalUtil, l_size2, l_index, jvforN77884, l_size, jvforN78053
        ::ImageBaseRotationAnimation:close_0()
        l_disposalUtil := DisposalUtil_jcls():getInstance_0()
        l_size2 := Len( Self:f_twoImages )
        l_index := 0
        jvforN77884 := .T.
        DO WHILE IIF( jvforN77884, ( jvforN77884 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_disposalUtil:disposeImage_1( Self:f_twoImages[ l_index + 1 ] )
        ENDDO
        l_size := Len( Self:f_originalImageArray )
        l_index := 0
        jvforN78053 := .T.
        DO WHILE IIF( jvforN78053, ( jvforN78053 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_disposalUtil:disposeImage_1( Self:f_originalImageArray[ l_index + 1 ] )
        ENDDO
        l_disposalUtil:disposeImage_1( Self:f_realOriginalImage )
        l_disposalUtil:disposeImage_1( Self:f_imageToShow )
    RETURN NIL

    
METHOD finalize_0() CLASS AllBinaryJ2SEImageRotationAnimation
   LOCAL l_disposalUtil, l_size2, l_index, jvforN78403, l_size, jvforN78572
        ::ImageBaseRotationAnimation:finalize_0()
        l_disposalUtil := DisposalUtil_jcls():getInstance_0()
        l_size2 := Len( Self:f_twoImages )
        l_index := 0
        jvforN78403 := .T.
        DO WHILE IIF( jvforN78403, ( jvforN78403 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_disposalUtil:disposeImage_1( Self:f_twoImages[ l_index + 1 ] )
        ENDDO
        l_size := Len( Self:f_originalImageArray )
        l_index := 0
        jvforN78572 := .T.
        DO WHILE IIF( jvforN78572, ( jvforN78572 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_disposalUtil:disposeImage_1( Self:f_originalImageArray[ l_index + 1 ] )
        ENDDO
        l_disposalUtil:disposeImage_1( Self:f_realOriginalImage )
        l_disposalUtil:disposeImage_1( Self:f_imageToShow )
    RETURN NIL



