// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS TechnologyRTSInterfaceImageItem INHERIT ABCustomImageItem
   VAR f_rtsInterface
   VAR f_primitiveLongUtil
   VAR f_LEVEL
   VAR f_COST
   VAR f_DOLLAR
   VAR f_myFontProcessor
   VAR f_costString
   VAR f_costLength INIT 0
   VAR f_levelString
   VAR f_levelLength INIT 0
   VAR f_adjustedCostLabelY INIT 0
   VAR f_adjustedCostX INIT 0
   VAR f_adjustedCostY INIT 0
   VAR f_adjustedLevelX INIT 0
   VAR f_adjustedLevelY INIT 0
   MESSAGE initFields_TechnologyRTSInterfaceImageItem METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TechnologyRTSInterfaceImageItem_6 METHOD jm2(l_label, l_img, l_layout, l_altText, l_basicColor, l_rtsInterface)
   METHOD updateMeasurement_1(l_graphics)
   METHOD getRtsInterface_0()
   METHOD update_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS TechnologyRTSInterfaceImageItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TechnologyRTSInterfaceImageItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TechnologyRTSInterfaceImageItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TechnologyRTSInterfaceImageItem_jstatics
   RETURN Self

METHOD jm1() CLASS TechnologyRTSInterfaceImageItem
   TechnologyRTSInterfaceImageItem_jcls()
    ::f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( 10000 )
    ::f_LEVEL := e"Level"
    ::f_COST := e"Cost"
    ::f_DOLLAR := e"$"
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_costString := CharArrayFactory_jcls():getInstance_0():getZeroCharArray_0()
    ::f_levelString := CharArrayFactory_jcls():getInstance_0():getZeroCharArray_0()
   RETURN Self

METHOD jifaces() CLASS TechnologyRTSInterfaceImageItem
   RETURN " UpdateMyFontInterface " + ::ABCustomImageItem:jifaces()

    
METHOD jm2(l_label, l_img, l_layout, l_altText, l_basicColor, l_rtsInterface) CLASS TechnologyRTSInterfaceImageItem
        ::ABCustomImageItem:jinit_ABCustomImageItem_6( l_label, l_img, l_layout, l_altText, l_basicColor, 0 )
        ::initFields_TechnologyRTSInterfaceImageItem()
        Self:f_rtsInterface := l_rtsInterface
        ::update_0()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS TechnologyRTSInterfaceImageItem
   LOCAL l_font, l_fontHeight, l_imageHeight, l_image
        l_font := l_graphics:getFont_0()
        l_fontHeight := l_font:getHeight_0()
        l_imageHeight := 0
        l_image := ::getImage_0()
        IF ( ! JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
            l_imageHeight := l_image:getHeight_0()
        ENDIF
        Self:f_adjustedCostLabelY := ( ( ( - ( Self:f_yOffset ) ) + l_imageHeight ) - (JR_I32( 3 * l_fontHeight )) )
        Self:f_adjustedCostY := ( ( ( - ( Self:f_yOffset ) ) + l_imageHeight ) - (JR_I32( 2 * l_fontHeight )) )
        Self:f_adjustedCostX := JR_I32( 2 + (JR_I32( Self:f_DOLLAR:length_0() * (JR_I32( l_fontHeight - 1 )) )) )
        Self:f_adjustedLevelY := ( ( ( - ( Self:f_yOffset ) ) + l_imageHeight ) - l_fontHeight )
        Self:f_adjustedLevelX := JR_I32( 2 + (JR_I32( Self:f_LEVEL:length_0() * (JR_I32( l_fontHeight - 1 )) )) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD getRtsInterface_0() CLASS TechnologyRTSInterfaceImageItem
        RETURN Self:f_rtsInterface

    
METHOD update_0() CLASS TechnologyRTSInterfaceImageItem
        Self:f_costString := Self:f_primitiveLongUtil:getCharArray_1( ::getRtsInterface_0():getUpgradeCost_0() )
        Self:f_levelString := Self:f_primitiveLongUtil:getCharArray_1( ::getRtsInterface_0():getLevel_0() )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS TechnologyRTSInterfaceImageItem
   LOCAL l_xa
        Self:f_myFontProcessor:process_1( l_graphics )
        ::ABCustomImageItem:paintXY_3( l_graphics, l_x, l_y )
        l_xa := JR_I32( l_x + 2 )
        l_graphics:drawString_4( Self:f_COST, l_xa, JR_I32( l_y + Self:f_adjustedCostLabelY ), 0 )
        l_graphics:drawString_4( Self:f_DOLLAR, l_xa, JR_I32( l_y + Self:f_adjustedCostY ), 0 )
        l_graphics:drawChars_6( Self:f_costString, 0, Self:f_costLength, JR_I32( l_x + Self:f_adjustedCostX ), JR_I32( l_y + Self:f_adjustedCostY ), 0 )
        l_graphics:drawString_4( Self:f_LEVEL, l_xa, JR_I32( l_y + Self:f_adjustedLevelY ), 0 )
        l_graphics:drawChars_6( Self:f_levelString, 0, Self:f_levelLength, JR_I32( l_x + Self:f_adjustedLevelX ), JR_I32( l_y + Self:f_adjustedLevelY ), 0 )
    RETURN NIL



