// Generated Code Do Not Modify
// package org.allbinary.game.layer.item
#include "hbclass.ch"

CREATE CLASS RTSLayerCostAnimation INHERIT Animation
   VAR f_logUtil
   VAR f_primitiveLongUtil
   VAR f_DOLLAR
   VAR f_image
   VAR f_layerInterfaceFactoryInterface
   VAR f_myFontProcessor
   VAR f_costString
   VAR f_len INIT 0
   VAR f_adjustedCostX INIT 0
   VAR f_fontHeight INIT 0
   METHOD initFields_RTSLayerCostAnimation()
   METHOD jifaces()
   METHOD jinit_RTSLayerCostAnimation_2(l_image, l_layerInterfaceFactoryInterface)
   METHOD updateMeasurement_1(l_graphics)
   METHOD onEvent_1(l_event)
   METHOD onTechEvent_1(l_event)
   METHOD update_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS RTSLayerCostAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerCostAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerCostAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerCostAnimation_jstatics
   RETURN Self

METHOD initFields_RTSLayerCostAnimation() CLASS RTSLayerCostAnimation
   RTSLayerCostAnimation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( 10000 )
    ::f_DOLLAR := e"$"
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_costString := NullUtil_jcls():getInstance_0():f_NULL_CHAR_ARRAY
    ::f_fontHeight := 0
   RETURN Self

METHOD jifaces() CLASS RTSLayerCostAnimation
   RETURN " TechEventListenerInterface UpdateMyFontInterface " + ::Animation:jifaces()

    
METHOD jinit_RTSLayerCostAnimation_2(l_image, l_layerInterfaceFactoryInterface) CLASS RTSLayerCostAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_RTSLayerCostAnimation()
        Self:f_image := l_image
        Self:f_layerInterfaceFactoryInterface := l_layerInterfaceFactoryInterface
        ::update_0()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS RTSLayerCostAnimation
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_adjustedCostX := l_font:stringWidth_1( Self:f_DOLLAR )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD onEvent_1(l_event) CLASS RTSLayerCostAnimation
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onTechEvent_1(l_event) CLASS RTSLayerCostAnimation
   LOCAL jvcN75022, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::update_0()
        RECOVER USING jvcN75022
            IF ValType( jvcN75022 ) != "C"
                jvcN75022 := JR_Caught( jvcN75022 )
                IF JR_InstanceOf( jvcN75022, "Exception" )
                l_e := jvcN75022
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"onTechEvent", l_e )
                ELSE
                    Break( jvcN75022 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_0() CLASS RTSLayerCostAnimation
        Self:f_len := 0
        Self:f_costString := Self:f_primitiveLongUtil:getCharArray_1( Self:f_layerInterfaceFactoryInterface:getCost_0() )
        Self:f_len := Self:f_primitiveLongUtil:getCurrentTotalDigits_0()
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RTSLayerCostAnimation
   LOCAL l_adjustedCostY, l_xa
        Self:f_myFontProcessor:process_1( l_graphics )
        ::Animation:paintXY_3( l_graphics, l_x, l_y )
        l_adjustedCostY := JR_I32( Self:f_image:getHeight_0() - Self:f_fontHeight )
        l_xa := JR_I32( l_x + 2 )
        l_graphics:drawString_4( Self:f_DOLLAR, l_xa, JR_I32( l_y + l_adjustedCostY ), 0 )
        l_graphics:drawChars_6( Self:f_costString, 0, Self:f_len, JR_I32( l_x + Self:f_adjustedCostX ), JR_I32( l_y + l_adjustedCostY ), 0 )
    RETURN NIL



