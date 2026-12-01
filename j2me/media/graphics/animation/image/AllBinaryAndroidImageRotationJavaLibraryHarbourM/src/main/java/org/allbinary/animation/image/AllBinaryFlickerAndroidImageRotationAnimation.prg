// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryFlickerAndroidImageRota_55e62387ff INHERIT ImageBaseRotationAnimation
   VAR f_imageModifierUtil
   VAR f_androidImageUtil
   VAR f_matrix
   VAR f_halfWidth INIT 0
   VAR f_halfHeight INIT 0
   VAR f_increment INIT 0
   VAR f_originalImage
   MESSAGE initFields_AllBinaryFlickerAndro_ce042f66d3 METHOD jm1()
   MESSAGE jinit_AllBinaryFlickerAndroidIma_5debe6ddf0 METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD changeBasicColor_1(l_basicColor)
   METHOD setAlpha_1(l_alpha)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD updateImage_0()
   METHOD setFrame_1(l_index)
ENDCLASS

CREATE CLASS AllBinaryFlickerAndroidImageRota_55e62387ff_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryFlickerAndroidImageRota_55e62387ff_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryFlickerAndroidImageRota_55e62387ff_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryFlickerAndroidImageRota_55e62387ff_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
   AllBinaryFlickerAndroidImageRota_55e62387ff_jcls()
    ::f_imageModifierUtil := ImageModifierUtil_jcls():getInstanceOrCreate_0()
    ::f_androidImageUtil := AndroidImageUtil_jcls():getInstance_0()
    ::f_matrix := Matrix():jinit_Matrix_0()
   RETURN Self

    
METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior) CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
        ::ImageBaseRotationAnimation:jinit_ImageBaseRotationAnimation_4( l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AllBinaryFlickerAndro_ce042f66d3()
        Self:f_originalImage := l_originalImage
        Self:f_halfWidth := (hb_bitShift( l_image:getWidth_0(), - hb_bitAnd( 1, 31 ) ))
        Self:f_halfHeight := (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 1, 31 ) ))
        Self:f_increment := (Self:f_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0())
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getBasicColorP_0() == NIL ) .OR. ( ::getBasicColorP_0():intValue_0() != l_basicColor:intValue_0() ) )
            Self:f_imageModifierUtil:setColor_4( Self:f_originalImage, ::getImage_0(), 0, l_basicColor )
            l_changed := .T.
        ENDIF
        ::ImageBaseRotationAnimation:setBasicColorP_1( l_basicColor )
        IF l_changed
            Self:f_matrix:setRotate_3( JR_F32( 0.0 ), JR_F32( Self:f_halfWidth ), JR_F32( Self:f_halfHeight ) )
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD changeBasicColor_1(l_basicColor) CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
        ::setBasicColorP_1( l_basicColor )
    RETURN NIL

    
METHOD setAlpha_1(l_alpha) CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
   LOCAL l_changed
        l_changed := .F.
        IF ( ! JR_Eq( Self:f_alphaP, l_alpha ) )
            l_changed := .T.
        ENDIF
        ::ImageBaseRotationAnimation:setAlpha_1( l_alpha )
        Self:f_imageModifierUtil:setAlpha_4( Self:f_originalImage, ::getImage_0(), 0, Self:f_alphaP )
        IF l_changed
            Self:f_matrix:setRotate_3( JR_F32( 0.0 ), JR_F32( Self:f_halfWidth ), JR_F32( Self:f_halfHeight ) )
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD nextRotation_0() CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
        ::ImageBaseRotationAnimation:nextRotation_0()
        Self:f_matrix:setRotate_3( JR_F32( Self:f_increment ), JR_F32( Self:f_halfWidth ), JR_F32( Self:f_halfHeight ) )
        ::updateImage_0()
    RETURN NIL

    
METHOD previousRotation_0() CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
        ::ImageBaseRotationAnimation:previousRotation_0()
        Self:f_matrix:setRotate_3( JR_F32( ( - ( Self:f_increment ) ) ), JR_F32( Self:f_halfWidth ), JR_F32( Self:f_halfHeight ) )
        ::updateImage_0()
    RETURN NIL

    
METHOD updateImage_0() CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
        Self:f_androidImageUtil:rotate_4( ::getImage_0(), ::f_originalImage, ::f_matrix, ::f_imageModifierUtil:f_paint )
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS AllBinaryFlickerAndroidImageRota_55e62387ff
   LOCAL l_currentFrame, l_newFrame
        l_currentFrame := Self:f_circularIndexUtil:getIndex_0()
        Self:f_circularIndexUtil:setIndex_1( l_index )
        l_newFrame := Self:f_circularIndexUtil:getIndex_0()
        Self:f_angleInfo:adjustAngle_1( l_newFrame )
        Self:f_matrix:setRotate_3( JR_F32( JR_F32( (JR_I32( l_newFrame - l_currentFrame )) ) * JR_F32( Self:f_increment ) ), JR_F32( Self:f_halfWidth ), JR_F32( Self:f_halfHeight ) )
        ::updateImage_0()
    RETURN NIL



