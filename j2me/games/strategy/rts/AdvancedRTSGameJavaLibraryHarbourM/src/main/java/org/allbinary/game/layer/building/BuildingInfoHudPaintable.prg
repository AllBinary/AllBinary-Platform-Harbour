// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
#include "hbclass.ch"

CREATE CLASS BuildingInfoHudPaintable INHERIT SelectionHudPaintable
   VAR f_logUtil
   VAR f_HEALTH
   VAR f_productivityHud
   VAR f_efficiencyHud
   VAR f_healthHud
   VAR f_maxHealthHud
   VAR f_rtsLayer
   VAR f_currentHealth INIT 0
   METHOD initFields_BuildingInfoHudPaintable()
   METHOD jinit_BuildingInfoHudPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD paint_1(l_graphics)
   METHOD updateSelectionInfo_0()
   METHOD setRtsLayer_1(l_rtsLayer)
ENDCLASS

CREATE CLASS BuildingInfoHudPaintable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BuildingInfoHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingInfoHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingInfoHudPaintable_jstatics
    ::f_instance := BuildingInfoHudPaintable():jinit_BuildingInfoHudPaintable_0()
   RETURN Self

METHOD initFields_BuildingInfoHudPaintable() CLASS BuildingInfoHudPaintable
   BuildingInfoHudPaintable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_HEALTH := e"Health:"
    ::f_rtsLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
    ::f_currentHealth := 0
   RETURN Self

    
METHOD getInstance_0() CLASS BuildingInfoHudPaintable_jstatics
        RETURN BuildingInfoHudPaintable_jcls():f_instance

    
METHOD jinit_BuildingInfoHudPaintable_0() CLASS BuildingInfoHudPaintable
   LOCAL l_numberStringHudFactory, l_productivityHud, l_efficiencyHud, l_healthHud, l_maxHealthHud, l_basicHudFactory, l_basicColor, l_textX, l_y, jvcN79824, l_e, l_commonStrings
   ::SelectionHudPaintable:jinit_SelectionHudPaintable_0()
   ::initFields_BuildingInfoHudPaintable()
        l_numberStringHudFactory := NumberStringHudFactory_jcls():getInstance_0()
        l_productivityHud := l_numberStringHudFactory:f_NULL_NUMBER_STRING_HUD
        l_efficiencyHud := l_numberStringHudFactory:f_NULL_NUMBER_STRING_HUD
        l_healthHud := l_numberStringHudFactory:f_NULL_NUMBER_STRING_HUD
        l_maxHealthHud := l_numberStringHudFactory:f_NULL_NUMBER_STRING_HUD
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_basicHudFactory := BasicHudFactory_jcls():getInstance_0()
            l_basicColor := ::getBasicColorP_0()
            l_textX := Self:f_textX
            l_y := Self:f_y
            l_productivityHud := BuildingInfoHudPaintable_BuildingNumberHud():jinit_BuildingInfoHudPaintable_B_ae124cca02( e"Productivity:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 1, 0, .T. )
            l_efficiencyHud := BuildingInfoHudPaintable_BuildingNumberHud():jinit_BuildingInfoHudPaintable_B_ae124cca02( e"Efficiency:", 999, l_basicHudFactory, l_basicColor, l_textX, l_y, 2, 0, .F. )
            l_healthHud := BuildingInfoHudPaintable_BuildingNumberHud():jinit_BuildingInfoHudPaintable_B_ae124cca02( Self:f_HEALTH, 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, 0, .T. )
            l_maxHealthHud := BuildingInfoHudPaintable_BuildingNumberHud():jinit_BuildingInfoHudPaintable_B_ae124cca02( e"/ ", 99999, l_basicHudFactory, l_basicColor, l_textX, l_y, 3, JR_I32( Self:f_HEALTH:length_0() + 1 ), .F. )
        RECOVER USING jvcN79824
            IF ValType( jvcN79824 ) != "C"
                jvcN79824 := JR_Caught( jvcN79824 )
                IF JR_InstanceOf( jvcN79824, "Exception" )
                l_e := jvcN79824
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN79824 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_productivityHud := l_productivityHud
        Self:f_efficiencyHud := l_efficiencyHud
        Self:f_healthHud := l_healthHud
        Self:f_maxHealthHud := l_maxHealthHud
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS BuildingInfoHudPaintable
   LOCAL l_font, l_totalLength
        l_font := l_graphics:getFont_0()
        l_totalLength := JR_I32( Self:f_HEALTH:length_0() + MathUtil_jcls():getInstance_0():getTotalDigits_1( Self:f_currentHealth ) )
        Self:f_maxHealthHud:setX_1( ( Self:f_textX + MyFontProcessor_jcls():defaultStringWidth_2( l_font, l_totalLength ) ) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS BuildingInfoHudPaintable
        ::SelectionHudPaintable:setBasicColorP_1( l_basicColor )
        Self:f_productivityHud:setBasicColorP_1( l_basicColor )
        Self:f_efficiencyHud:setBasicColorP_1( l_basicColor )
        Self:f_healthHud:setBasicColorP_1( l_basicColor )
        Self:f_maxHealthHud:setBasicColorP_1( l_basicColor )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS BuildingInfoHudPaintable
        ::SelectionHudPaintable:paint_1( l_graphics )
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_productivityHud:paint_1( l_graphics )
        Self:f_efficiencyHud:paint_1( l_graphics )
        Self:f_healthHud:paint_1( l_graphics )
        Self:f_maxHealthHud:paint_1( l_graphics )
        ::getAnimationInterface_0():paintXY_3( l_graphics, Self:f_imageX, Self:f_y )
    RETURN NIL

    
METHOD updateSelectionInfo_0() CLASS BuildingInfoHudPaintable
   LOCAL l_buildingLayer
        l_buildingLayer := Self:f_rtsLayer
        ::setName_1( l_buildingLayer:getName_0() )
        ::setAnimationInterface_1( l_buildingLayer:getVerticleBuildAnimationInterface_0() )
        Self:f_productivityHud:set_1( l_buildingLayer:getProductivity_0() )
        Self:f_efficiencyHud:set_1( JR_IDiv( l_buildingLayer:getEfficiency_0(), 100 ) )
        Self:f_currentHealth := l_buildingLayer:getHealthInterface_0():getHealth_0()
        Self:f_healthHud:set_1( Self:f_currentHealth )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
        Self:f_maxHealthHud:set_1( l_buildingLayer:getHealthInterface_0():getMaxHealth_0() )
    RETURN NIL

    
METHOD setRtsLayer_1(l_rtsLayer) CLASS BuildingInfoHudPaintable
        Self:f_rtsLayer := l_rtsLayer
    RETURN NIL


CREATE CLASS BuildingInfoHudPaintable_BuildingNumberHud INHERIT NumberStringHud
   VAR f_baseTextX INIT 0
   VAR f_baseY INIT 0
   VAR f_row INIT 0
   VAR f_prefixLength INIT 0
   VAR f_positionBeforeMeasurement INIT .F.
   MESSAGE initFields_BuildingInfoHudPainta_282e15c0cf METHOD jm1()
   MESSAGE jinit_BuildingInfoHudPaintable_B_ae124cca02 METHOD jm2(l_label, l_maximum, l_basicHudFactory, l_basicColor, l_baseTextX, l_baseY, l_row, l_prefixLength, l_positionBeforeMeasurement)
   METHOD updateMeasurement_1(l_graphics)
ENDCLASS

CREATE CLASS BuildingInfoHudPaintable_BuildingNumberHud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BuildingInfoHudPaintable_BuildingNumberHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingInfoHudPaintable_BuildingNumberHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingInfoHudPaintable_BuildingNumberHud_jstatics
   RETURN Self

METHOD jm1() CLASS BuildingInfoHudPaintable_BuildingNumberHud
   BuildingInfoHudPaintable_BuildingNumberHud_jcls()
   RETURN Self

        
METHOD jm2(l_label, l_maximum, l_basicHudFactory, l_basicColor, l_baseTextX, l_baseY, l_row, l_prefixLength, l_positionBeforeMeasurement) CLASS BuildingInfoHudPaintable_BuildingNumberHud
            ::NumberStringHud:jinit_NumberStringHud_6( l_label, l_maximum, l_basicHudFactory:f_ABSOLUTE, l_basicHudFactory:f_HORIZONTAL, 0, l_basicColor )
            ::initFields_BuildingInfoHudPainta_282e15c0cf()
            Self:f_baseTextX := l_baseTextX
            Self:f_baseY := l_baseY
            Self:f_row := l_row
            Self:f_prefixLength := l_prefixLength
            Self:f_positionBeforeMeasurement := l_positionBeforeMeasurement
   RETURN Self

        
METHOD updateMeasurement_1(l_graphics) CLASS BuildingInfoHudPaintable_BuildingNumberHud
   LOCAL l_font
            IF ( ! Self:f_positionBeforeMeasurement )
                ::NumberStringHud:updateMeasurement_1( l_graphics )
            ENDIF
            l_font := l_graphics:getFont_0()
            Self:f_updateMaxWidth := JR_I32( Self:f_baseTextX + JR_I32( Self:f_prefixLength * l_font:getHeight_0() ) )
            Self:f_updateMaxHeight := JR_I32( Self:f_baseY + JR_I32( Self:f_row * l_font:getHeight_0() ) )
            IF Self:f_positionBeforeMeasurement
                ::NumberStringHud:updateMeasurement_1( l_graphics )
            ENDIF
        RETURN NIL



