// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayBaseRotationAnimation INHERIT RotationAnimation
   VAR f_imageModifierUtil
   VAR f_originalImageArray
   VAR f_imageArray
   VAR f_currentImage
   VAR f_totalFrames INIT 0
   VAR f_anchor INIT 0
   MESSAGE initFields_ImageArrayBaseRotationAnimation METHOD jm1()
   MESSAGE jinit_ImageArrayBaseRotationAnimation_3 METHOD jm2(l_originalImageArray, l_angleInfo, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD setAlpha_1(l_alpha)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD setFrame_1(l_index2)
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD setImageArray_1(l_imageArray)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD close_0()
   METHOD finalize_0()
ENDCLASS

CREATE CLASS ImageArrayBaseRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArrayBaseRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayBaseRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayBaseRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArrayBaseRotationAnimation
   ImageArrayBaseRotationAnimation_jcls()
    ::f_imageModifierUtil := ImageModifierUtil_jcls():getInstanceOrCreate_0()
    ::f_imageArray := NullImage_jcls():f_NULL_IMAGE_ARRAY
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jm2(l_originalImageArray, l_angleInfo, l_animationBehavior) CLASS ImageArrayBaseRotationAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( l_angleInfo, CircularIndexUtil_jcls():createInstance_1( JR_IDiv( 360, l_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) ), l_animationBehavior )
        ::initFields_ImageArrayBaseRotationAnimation()
        Self:f_originalImageArray := l_originalImageArray
        ::setImageArray_1( Self:f_imageModifierUtil:getImageArray_1( l_originalImageArray ) )
        Self:f_currentImage := Self:f_imageArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
   RETURN Self

    
METHOD getAnimationSize_0() CLASS ImageArrayBaseRotationAnimation
        RETURN ::getSize_0()

    
METHOD setAlpha_1(l_alpha) CLASS ImageArrayBaseRotationAnimation
   LOCAL l_index
        IF ( ! JR_Eq( Self:f_alphaP, l_alpha ) )
            ::RotationAnimation:setAlpha_1( l_alpha )
            Self:f_imageModifierUtil:reset_0()
            l_index := Self:f_circularIndexUtil:getIndex_0()
            Self:f_imageModifierUtil:setAlpha_4( Self:f_originalImageArray[ l_index + 1 ], Self:f_imageArray[ l_index + 1 ], l_index, Self:f_alphaP )
        ENDIF
    RETURN NIL

    
METHOD nextRotation_0() CLASS ImageArrayBaseRotationAnimation
   LOCAL l_index
        ::RotationAnimation:nextRotation_0()
        l_index := Self:f_circularIndexUtil:getIndex_0()
        Self:f_imageModifierUtil:setAlpha_4( Self:f_originalImageArray[ l_index + 1 ], Self:f_imageArray[ l_index + 1 ], l_index, Self:f_alphaP )
        Self:f_currentImage := Self:f_imageArray[ l_index + 1 ]
    RETURN NIL

    
METHOD previousRotation_0() CLASS ImageArrayBaseRotationAnimation
   LOCAL l_index
        ::RotationAnimation:previousRotation_0()
        l_index := Self:f_circularIndexUtil:getIndex_0()
        Self:f_imageModifierUtil:setAlpha_4( Self:f_originalImageArray[ l_index + 1 ], Self:f_imageArray[ l_index + 1 ], l_index, Self:f_alphaP )
        Self:f_currentImage := Self:f_imageArray[ l_index + 1 ]
    RETURN NIL

    
METHOD setFrame_1(l_index2) CLASS ImageArrayBaseRotationAnimation
   LOCAL l_index
        ::RotationAnimation:setFrame_1( l_index2 )
        l_index := Self:f_circularIndexUtil:getIndex_0()
        Self:f_imageModifierUtil:setAlpha_4( Self:f_originalImageArray[ l_index + 1 ], Self:f_imageArray[ l_index + 1 ], l_index, Self:f_alphaP )
        Self:f_currentImage := Self:f_imageArray[ l_index + 1 ]
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS ImageArrayBaseRotationAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS ImageArrayBaseRotationAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD setImageArray_1(l_imageArray) CLASS ImageArrayBaseRotationAnimation
        Self:f_imageArray := l_imageArray
        Self:f_totalFrames := Len( l_imageArray )
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Self:f_totalFrames )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ImageArrayBaseRotationAnimation
        l_graphics:drawImage_4( Self:f_currentImage, l_x, l_y, Self:f_anchor )
    RETURN NIL

    
METHOD close_0() CLASS ImageArrayBaseRotationAnimation
   LOCAL l_disposalUtil, l_size2, l_index, jvforN75169, l_size, jvforN75338
        l_disposalUtil := DisposalUtil_jcls():getInstance_0()
        l_size2 := Len( Self:f_imageArray )
        l_index := 0
        jvforN75169 := .T.
        DO WHILE IIF( jvforN75169, ( jvforN75169 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_disposalUtil:disposeImage_1( Self:f_imageArray[ l_index + 1 ] )
        ENDDO
        l_size := Len( Self:f_originalImageArray )
        l_index := 0
        jvforN75338 := .T.
        DO WHILE IIF( jvforN75338, ( jvforN75338 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_disposalUtil:disposeImage_1( Self:f_originalImageArray[ l_index + 1 ] )
        ENDDO
        l_disposalUtil:disposeImage_1( Self:f_currentImage )
    RETURN NIL

    
METHOD finalize_0() CLASS ImageArrayBaseRotationAnimation
   LOCAL l_disposalUtil, l_size2, l_index, jvforN75628, l_size, jvforN75797
        l_disposalUtil := DisposalUtil_jcls():getInstance_0()
        l_size2 := Len( Self:f_imageArray )
        l_index := 0
        jvforN75628 := .T.
        DO WHILE IIF( jvforN75628, ( jvforN75628 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_disposalUtil:disposeImage_1( Self:f_imageArray[ l_index + 1 ] )
        ENDDO
        l_size := Len( Self:f_originalImageArray )
        l_index := 0
        jvforN75797 := .T.
        DO WHILE IIF( jvforN75797, ( jvforN75797 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_disposalUtil:disposeImage_1( Self:f_originalImageArray[ l_index + 1 ] )
        ENDDO
        l_disposalUtil:disposeImage_1( Self:f_currentImage )
    RETURN NIL



