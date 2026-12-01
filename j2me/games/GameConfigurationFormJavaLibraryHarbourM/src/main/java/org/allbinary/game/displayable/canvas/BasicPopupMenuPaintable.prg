// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS BasicPopupMenuPaintable INHERIT Paintable
   VAR f_basicSetColorUtil
   VAR f_drawStringUtil
   VAR f_label
   VAR f_foregroundBasicColor
   VAR f_myFontProcessor
   VAR f_rectangle
   VAR f_BORDER INIT 0
   VAR f_heightOffset INIT 0
   VAR f_offset INIT 0
   VAR f_animationInterface
   METHOD initFields_BasicPopupMenuPaintable()
   METHOD jifaces()
   METHOD jinit_BasicPopupMenuPaintable_3(l_rectangle, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD init_1(l_rectangle)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS BasicPopupMenuPaintable_jstatics
   VAR f_NAME INIT e"MENU"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicPopupMenuPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPopupMenuPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPopupMenuPaintable_jstatics
   RETURN Self

METHOD initFields_BasicPopupMenuPaintable() CLASS BasicPopupMenuPaintable
   BasicPopupMenuPaintable_jcls()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_drawStringUtil := DrawVerticalStringUtil_jcls():getInstance_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
   RETURN Self

METHOD jifaces() CLASS BasicPopupMenuPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD jinit_BasicPopupMenuPaintable_3(l_rectangle, l_backgroundBasicColor, l_foregroundBasicColor) CLASS BasicPopupMenuPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_BasicPopupMenuPaintable()
        Self:f_foregroundBasicColor := l_foregroundBasicColor
        Self:f_label := BasicPopupMenuPaintable_jcls():f_NAME
        Self:f_rectangle := l_rectangle
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
            Self:f_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        ELSE
            Self:f_animationInterface := RectangleFilledAnimation():jinit_RectangleFilledAnimation_3( Self:f_rectangle:getWidth_0(), Self:f_rectangle:getHeight_0(), BasicColorFactory_jcls():getInstance_0():f_TRANSPARENT_GREY )
        ENDIF
        ::init_1( l_rectangle )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS BasicPopupMenuPaintable
   LOCAL l_font, l_features, l_isOpenGL, l_BORDER
        l_font := l_graphics:getFont_0()
        l_features := Features_jcls():getInstance_0()
        l_isOpenGL := l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
        Self:f_drawStringUtil:updateMeasurement_2( l_graphics, Self:f_label )
        l_BORDER := 0
        IF ( J2MEUtil_jcls():isHTML_0() .OR. l_isOpenGL )
            l_BORDER := JR_IDiv( MyFontProcessor_jcls():defaultCharWidth_1( l_font ), 2 )
        ELSEIF ( ( AndroidUtil_jcls():isAndroid_0() .OR. J2MEUtil_jcls():isJ2SE_0() ) .OR. SWTUtil_jcls():f_isSWT )
            l_BORDER := MyFontProcessor_jcls():defaultCharWidth_1( l_font )
        ELSE
            l_BORDER := JR_I32( MyFontProcessor_jcls():defaultCharWidth_1( l_font ) * 2 )
        ENDIF
        Self:f_BORDER := l_BORDER
        Self:f_heightOffset := JR_I32( Self:f_rectangle:getHeight_0() - (JR_I32( l_font:getHeight_0() * BasicPopupMenuPaintable_jcls():f_NAME:length_0() )) )
        IF OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0()
            Self:f_heightOffset := JR_I32( Self:f_heightOffset - JR_I32( l_font:getHeight_0() + 2 ) )
            IF AndroidUtil_jcls():isAndroid_0()
                Self:f_heightOffset := l_font:getHeight_0()
            ELSE
                Self:f_heightOffset := JR_I32( Self:f_heightOffset - JR_I32( l_font:getHeight_0() + 2 ) )
            ENDIF
        ENDIF
        Self:f_offset := JR_I32( (hb_bitShift( Self:f_heightOffset, - hb_bitAnd( 1, 31 ) )) + (IIF( SWTJOGLProcessor_jcls():getInstance_0():isJOGL_0(), 4, 0 )) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD init_1(l_rectangle) CLASS BasicPopupMenuPaintable
   LOCAL l_width, l_height, l_rectangleFilledAnimation
        Self:f_rectangle := l_rectangle
        l_width := Self:f_rectangle:getWidth_0()
        l_height := Self:f_rectangle:getHeight_0()
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
        ELSE
            l_rectangleFilledAnimation := Self:f_animationInterface
            l_rectangleFilledAnimation:setWidth_1( l_width )
            l_rectangleFilledAnimation:setHeight_1( l_height )
        ENDIF
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS BasicPopupMenuPaintable
   LOCAL l_point, l_x, l_y, l_width, l_height
        Self:f_myFontProcessor:process_1( l_graphics )
        l_point := Self:f_rectangle:getPoint_0()
        l_x := l_point:getX_0()
        l_y := l_point:getY_0()
        l_width := Self:f_rectangle:getWidth_0()
        l_height := Self:f_rectangle:getHeight_0()
        Self:f_animationInterface:paintXY_3( l_graphics, l_x, l_y )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_foregroundBasicColor )
        Self:f_drawStringUtil:paintVerticle_5( l_graphics, Self:f_label, JR_I32( l_x + Self:f_BORDER ), JR_I32( l_y + Self:f_offset ), 0 )
        l_graphics:drawRect_4( l_x, l_y, l_width, l_height )
    RETURN NIL



