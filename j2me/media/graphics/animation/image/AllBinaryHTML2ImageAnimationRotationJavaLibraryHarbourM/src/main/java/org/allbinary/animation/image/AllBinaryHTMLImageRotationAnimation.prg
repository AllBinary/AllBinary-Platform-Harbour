// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryHTMLImageRotationAnimation INHERIT ImageBaseRotationAnimation
   VAR f_imageRotationUtil
   VAR f_imageModifierUtil
   VAR f_originalImage
   VAR f_twoImages
   VAR f_canvasSurfaceArray
   VAR f_imageToShow
   VAR f_bufferedImageIndex INIT 0
   VAR f_alphaProcessor
   MESSAGE initFields_AllBinaryHTMLImageRot_4fb1d21f47 METHOD jm1()
   MESSAGE jinit_AllBinaryHTMLImageRotationAnimation_5 METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
   METHOD getCanvasSurface_1(l_image)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD setAlpha_1(l_alpha)
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD updateImage_0()
   METHOD setFrame_1(l_index)
   METHOD swap_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AllBinaryHTMLImageRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryHTMLImageRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryHTMLImageRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryHTMLImageRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryHTMLImageRotationAnimation
   AllBinaryHTMLImageRotationAnimation_jcls()
    ::f_imageRotationUtil := ImageRotationUtil_jcls():getInstance_0()
    ::f_imageModifierUtil := ImageModifierUtil_jcls():getInstanceOrCreate_0()
    ::f_twoImages := JR_NewArray( 2, NIL )
    ::f_canvasSurfaceArray := JR_NewArray( 2, NIL )
    ::f_alphaProcessor := AlphaBaseProcessor_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior) CLASS AllBinaryHTMLImageRotationAnimation
        ::ImageBaseRotationAnimation:jinit_ImageBaseRotationAnimation_4( l_image, l_angleInfo, l_totalAngle, l_animationBehavior )
        ::initFields_AllBinaryHTMLImageRot_4fb1d21f47()
        Self:f_originalImage := l_originalImage
        Self:f_imageToShow := l_image
        Self:f_twoImages[ 1 ] := l_image
        Self:f_twoImages[ 2 ] := ImageCopyUtil_jcls():getInstance_0():createImage_1( l_image )
        Self:f_canvasSurfaceArray[ 1 ] := ::getCanvasSurface_1( Self:f_twoImages[ 1 ] )
        Self:f_canvasSurfaceArray[ 2 ] := ::getCanvasSurface_1( Self:f_twoImages[ 2 ] )
   RETURN Self

    
METHOD getCanvasSurface_1(l_image) CLASS AllBinaryHTMLImageRotationAnimation
   LOCAL l_htmlImage, l_canvasImage, l_playN, l_htmlGraphics, l_canvas
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage:getImage_0()
        l_playN := PlayN_jcls():getInstance_0()
        l_htmlGraphics := l_playN:graphics_0()
        l_canvas := l_htmlGraphics:get_1( l_canvasImage )
        l_canvas:translate_2( JR_IDiv( Self:f_originalImage:getWidth_0(), 2 ), JR_IDiv( Self:f_originalImage:getHeight_0(), 2 ) )
        RETURN l_canvas

    
METHOD setBasicColorP_1(l_basicColor) CLASS AllBinaryHTMLImageRotationAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getBasicColorP_0() == NIL ) .OR. ( ::getBasicColorP_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::ImageBaseRotationAnimation:setBasicColorP_1( l_basicColor )
        IF l_changed
            ::updateImage_0()
        ENDIF
    RETURN NIL

    
METHOD setAlpha_1(l_alpha) CLASS AllBinaryHTMLImageRotationAnimation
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

    
METHOD nextRotation_0() CLASS AllBinaryHTMLImageRotationAnimation
        ::ImageBaseRotationAnimation:nextRotation_0()
        ::updateImage_0()
    RETURN NIL

    
METHOD previousRotation_0() CLASS AllBinaryHTMLImageRotationAnimation
        ::ImageBaseRotationAnimation:previousRotation_0()
        ::updateImage_0()
    RETURN NIL

    
METHOD updateImage_0() CLASS AllBinaryHTMLImageRotationAnimation
   LOCAL l_canvasSurface
        l_canvasSurface := Self:f_canvasSurfaceArray[ Self:f_bufferedImageIndex + 1 ]
        l_canvasSurface:save_0()
        Self:f_imageRotationUtil:rotateImageCanvasSurfaceClear_4( Self:f_originalImage, Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ], l_canvasSurface, JR_I32( Self:f_angleInfo:getAngle_0() + 90 ) )
        Self:f_alphaProcessor:setAlpha_4( Self:f_imageModifierUtil, Self:f_originalImage, Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ], Self:f_alphaP )
        Self:f_imageRotationUtil:drawImage_3( Self:f_originalImage, ::f_imageToShow, l_canvasSurface )
        l_canvasSurface:restore_0()
        ::swap_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS AllBinaryHTMLImageRotationAnimation
        ::ImageBaseRotationAnimation:setFrame_1( l_index )
        ::updateImage_0()
    RETURN NIL

    
METHOD swap_0() CLASS AllBinaryHTMLImageRotationAnimation
        Self:f_imageToShow := Self:f_twoImages[ Self:f_bufferedImageIndex + 1 ]
        IF ( Self:f_bufferedImageIndex == 0 )
            Self:f_bufferedImageIndex := 1
        ELSE
            Self:f_bufferedImageIndex := 0
        ENDIF
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AllBinaryHTMLImageRotationAnimation
        l_graphics:drawImage_4( Self:f_imageToShow, l_x, l_y, Self:f_anchor )
    RETURN NIL



