// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SelectionHudPaintable INHERIT InitUpdatePaintable
   VAR f_y INIT 0
   VAR f_primitiveLongUtil
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_x INIT 0
   VAR f_textX INIT 0
   VAR f_imageX INIT 0
   VAR f_basicColor
   VAR f_color INIT 0
   VAR f_width INIT 0
   VAR f_height INIT 0
   VAR f_name
   VAR f_animationInterface
   VAR f_backgroundColor INIT 0
   METHOD initFields_SelectionHudPaintable()
   METHOD jifaces()
   METHOD jinit_SelectionHudPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD update_0()
   METHOD updateSelectionInfo_0()
   METHOD updateInfo_0()
   METHOD getPrimitiveLongUtil_0()
   METHOD setAnimationInterface_1(l_animationInterface)
   METHOD getAnimationInterface_0()
   METHOD setName_1(l_name)
   METHOD getName_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD setColor_1(l_color)
   METHOD getColor_0()
   METHOD getWidth_0()
   METHOD setHeight_1(l_height)
   METHOD getHeight_0()
   METHOD getX_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS SelectionHudPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectionHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectionHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectionHudPaintable_jstatics
   RETURN Self

METHOD initFields_SelectionHudPaintable() CLASS SelectionHudPaintable
   SelectionHudPaintable_jcls()
    ::f_y := JR_I32( CommonButtons_jcls():getInstance_0():f_STANDARD_BUTTON_SIZE + 17 )
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_BLACK
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    ::f_backgroundColor := BasicColorFactory_jcls():getInstance_0():f_GREY:intValue_0()
   RETURN Self

METHOD jifaces() CLASS SelectionHudPaintable
   RETURN " UpdateMyFontInterface " + ::InitUpdatePaintable:jifaces()

    
METHOD jinit_SelectionHudPaintable_0() CLASS SelectionHudPaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_SelectionHudPaintable()
        ::update_0()
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( 10000 )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS SelectionHudPaintable
   LOCAL l_commonButtons, l_font
        l_commonButtons := CommonButtons_jcls():getInstance_0()
        l_font := l_graphics:getFont_0()
        ::setHeight_1( ( l_commonButtons:f_STANDARD_BUTTON_SIZE + l_font:getHeight_0() ) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD update_0() CLASS SelectionHudPaintable
   LOCAL l_commonButtons, l_touchButtonLocationHelper, l_displayInfoSingleton
        l_commonButtons := CommonButtons_jcls():getInstance_0()
        l_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
        l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
        Self:f_x := JR_I32( l_commonButtons:f_STANDARD_BUTTON_SIZE + l_touchButtonLocationHelper:getColumnsRemainderHalf_0() )
        Self:f_textX := JR_I32( ::getX_0() + 4 )
        Self:f_width := JR_I32( l_displayInfoSingleton:getLastWidth_0() - JR_I32( ::getX_0() * 2 ) )
        Self:f_imageX := JR_I32( JR_I32( ::getWidth_0() + l_touchButtonLocationHelper:getColumnsRemainderHalf_0() ) - 10 )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD updateSelectionInfo_0() CLASS SelectionHudPaintable
    RETURN NIL

    
METHOD updateInfo_0() CLASS SelectionHudPaintable
    RETURN NIL

    
METHOD getPrimitiveLongUtil_0() CLASS SelectionHudPaintable
        RETURN Self:f_primitiveLongUtil

    
METHOD setAnimationInterface_1(l_animationInterface) CLASS SelectionHudPaintable
        Self:f_animationInterface := l_animationInterface
    RETURN NIL

    
METHOD getAnimationInterface_0() CLASS SelectionHudPaintable
        RETURN Self:f_animationInterface

    
METHOD setName_1(l_name) CLASS SelectionHudPaintable
        Self:f_name := l_name
    RETURN NIL

    
METHOD getName_0() CLASS SelectionHudPaintable
        RETURN Self:f_name

    
METHOD setBasicColorP_1(l_basicColor) CLASS SelectionHudPaintable
        Self:f_basicColor := l_basicColor
        ::setColor_1( l_basicColor:intValue_0() )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS SelectionHudPaintable
        RETURN Self:f_basicColor

    
METHOD setColor_1(l_color) CLASS SelectionHudPaintable
        Self:f_color := l_color
    RETURN NIL

    
METHOD getColor_0() CLASS SelectionHudPaintable
        RETURN Self:f_color

    
METHOD getWidth_0() CLASS SelectionHudPaintable
        RETURN Self:f_width

    
METHOD setHeight_1(l_height) CLASS SelectionHudPaintable
        Self:f_height := l_height
    RETURN NIL

    
METHOD getHeight_0() CLASS SelectionHudPaintable
        RETURN Self:f_height

    
METHOD getX_0() CLASS SelectionHudPaintable
        RETURN Self:f_x

    
METHOD paint_1(l_graphics) CLASS SelectionHudPaintable
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:setColor_1( Self:f_backgroundColor )
        l_graphics:drawRect_4( ::getX_0(), Self:f_y, ::getWidth_0(), ::getHeight_0() )
        l_graphics:setColor_1( ::getColor_0() )
        l_graphics:drawString_4( ::getName_0(), Self:f_textX, Self:f_y, 0 )
    RETURN NIL



