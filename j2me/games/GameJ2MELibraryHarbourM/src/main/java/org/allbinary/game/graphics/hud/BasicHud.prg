// Generated Code Do Not Modify
// package org.allbinary.game.graphics.hud
#include "hbclass.ch"

CREATE CLASS BasicHud INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_canvasStrings
   VAR f_basicSetColorUtil
   VAR f_displayInfo
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_location INIT 0
   VAR f_direction INIT 0
   VAR f_bufferZone INIT 0
   VAR f_bufferZoneY INIT 0
   VAR f_hudGraphicsPosition
   VAR f_x INIT 0
   VAR f_y INIT 0
   VAR f_basicColor
   VAR f_color INIT 0
   VAR f_updateMaxWidth INIT 0
   VAR f_updateMaxHeight INIT 0
   VAR f_offsetY INIT 0
   METHOD initFields_BasicHud()
   METHOD jifaces()
   METHOD jinit_BasicHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD getLocation_0()
   METHOD getDirection_0()
   METHOD getHudGraphicsPositionWH_4(l_width, l_height, l_maxWidth, l_maxHeight)
   METHOD onEvent_1(l_eventObject)
   METHOD onDisplayChangeEvent_1(l_displayChangeEvent)
   METHOD getPoint_2(l_x, l_y)
   METHOD getBufferZone_0()
   METHOD setBufferZone_1(l_bufferZone)
   METHOD setLocation_1(l_location)
   METHOD setDirection_1(l_direction)
   METHOD getHudGraphicsPosition_0()
   METHOD getColor_0()
   METHOD getX_0()
   METHOD setX_1(l_x)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD setY_1(l_y)
   METHOD getY_0()
   METHOD paintSSO_4(l_graphics, l_string, l_string2, l_offset)
   METHOD paintSSOO_5(l_graphics, l_string, l_string2, l_offset, l_offset2)
   METHOD paintDXY_9(l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset, l_xOffset2)
   METHOD paintDX_8(l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset)
   METHOD paintOffsetAndLength_4(l_graphics, l_charArray, l_offset, l_len)
   METHOD paintString_2(l_graphics, l_string)
ENDCLASS

CREATE CLASS BasicHud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicHud_jstatics
   RETURN Self

METHOD initFields_BasicHud() CLASS BasicHud
   BasicHud_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_canvasStrings := CanvasStrings_jcls():getInstance_0()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_hudGraphicsPosition := HudGraphicsPosition_jcls():f_NULL_HUD_GRAPHICS_POSITION
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_BLACK
   RETURN Self

METHOD jifaces() CLASS BasicHud
   RETURN " UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicHud_4(l_location, l_direction, l_bufferZone, l_basicColor) CLASS BasicHud
   ::JObject:jinit_JObject_0()
   ::initFields_BasicHud()
        ::setLocation_1( l_location )
        ::setDirection_1( l_direction )
        ::setBufferZone_1( l_bufferZone )
        ::onDisplayChangeEvent_1( DisplayInfoSingleton_jcls():getInstance_0():f_displayChangeEvent )
        ::setBasicColorP_1( l_basicColor )
        Self:f_color := l_basicColor:intValue_0()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS BasicHud
   LOCAL jvcN71444, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_hudGraphicsPosition := ::getHudGraphicsPositionWH_4( Self:f_displayInfo:getLastWidth_0(), Self:f_displayInfo:getLastHeight_0(), Self:f_updateMaxWidth, Self:f_updateMaxHeight )
            Self:f_x := Self:f_hudGraphicsPosition:getPoint_0():getX_0()
            ::setY_1( Self:f_hudGraphicsPosition:getPoint_0():getY_0() )
        RECOVER USING jvcN71444
            IF ValType( jvcN71444 ) != "C"
                jvcN71444 := JR_Caught( jvcN71444 )
                IF JR_InstanceOf( jvcN71444, "Exception" )
                l_e := jvcN71444
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_ON_DISPLAY_CHANGE_EVENT, l_e )
                ELSE
                    Break( jvcN71444 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD getLocation_0() CLASS BasicHud
        RETURN Self:f_location

    
METHOD getDirection_0() CLASS BasicHud
        RETURN Self:f_direction

    
METHOD getHudGraphicsPositionWH_4(l_width, l_height, l_maxWidth, l_maxHeight) CLASS BasicHud
   LOCAL l_x, l_y, l_anchor, l_basicHudFactory
        l_x := 0
        l_y := 0
        l_anchor := 0
        l_basicHudFactory := BasicHudFactory_jcls():getInstance_0()
        IF ( l_basicHudFactory:f_BOTTOMLEFT == ::getLocation_0() )
            l_x := JR_I32( Self:f_bufferZone + 2 )
            l_y := JR_I32( JR_I32( l_height - l_maxHeight ) - Self:f_bufferZone )
            l_anchor := hb_bitAnd( Graphics_jcls():f_BOTTOM, Graphics_jcls():f_LEFT )
        ELSEIF ( l_basicHudFactory:f_BOTTOMRIGHT == ::getLocation_0() )
            l_x := JR_I32( l_width - l_maxWidth )
            l_y := JR_I32( JR_I32( l_height - l_maxHeight ) - Self:f_bufferZone )
            l_anchor := hb_bitAnd( Graphics_jcls():f_BOTTOM, Graphics_jcls():f_RIGHT )
        ELSEIF ( l_basicHudFactory:f_TOPLEFT == ::getLocation_0() )
            l_x := JR_I32( Self:f_bufferZone + 2 )
            l_y := Self:f_bufferZoneY
            l_anchor := Anchor_jcls():f_TOP_LEFT
        ELSEIF ( l_basicHudFactory:f_TOPRIGHT == ::getLocation_0() )
            l_x := JR_I32( l_width - l_maxWidth )
            l_y := Self:f_bufferZoneY
            l_anchor := hb_bitAnd( Graphics_jcls():f_TOP, Graphics_jcls():f_RIGHT )
        ELSEIF ( l_basicHudFactory:f_TOPCENTER == ::getLocation_0() )
            l_x := (JR_IDiv( (JR_I32( l_width - l_maxWidth )), 2 ))
            l_y := Self:f_bufferZoneY
            l_anchor := hb_bitAnd( Graphics_jcls():f_TOP, Graphics_jcls():f_HCENTER )
        ELSEIF ( l_basicHudFactory:f_BOTTOMCENTER == ::getLocation_0() )
            l_x := (JR_IDiv( (JR_I32( l_width - l_maxWidth )), 2 ))
            l_y := JR_I32( JR_I32( l_height - l_maxHeight ) - Self:f_bufferZone )
            l_anchor := hb_bitAnd( Graphics_jcls():f_BOTTOM, Graphics_jcls():f_HCENTER )
        ELSEIF ( l_basicHudFactory:f_ABSOLUTE == ::getLocation_0() )
            l_x := l_maxHeight
            l_y := l_maxWidth
            l_anchor := 0
        ENDIF
        RETURN HudGraphicsPosition():jinit_HudGraphicsPosition_2( ::getPoint_2( l_x, l_y ), l_anchor )

    
METHOD onEvent_1(l_eventObject) CLASS BasicHud
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onDisplayChangeEvent_1(l_displayChangeEvent) CLASS BasicHud
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD getPoint_2(l_x, l_y) CLASS BasicHud
        RETURN PointFactory_jcls():getInstance_0():createXY_2( l_x, l_y )

    
METHOD getBufferZone_0() CLASS BasicHud
        RETURN Self:f_bufferZone

    
METHOD setBufferZone_1(l_bufferZone) CLASS BasicHud
        Self:f_bufferZone := l_bufferZone
        IF J2MEUtil_jcls():isHTML_0()
            Self:f_bufferZoneY := Self:f_bufferZone
        ELSE
            Self:f_bufferZoneY := JR_I32( Self:f_bufferZone + 5 )
        ENDIF
    RETURN NIL

    
METHOD setLocation_1(l_location) CLASS BasicHud
        Self:f_location := l_location
    RETURN NIL

    
METHOD setDirection_1(l_direction) CLASS BasicHud
        Self:f_direction := l_direction
    RETURN NIL

    
METHOD getHudGraphicsPosition_0() CLASS BasicHud
        RETURN Self:f_hudGraphicsPosition

    
METHOD getColor_0() CLASS BasicHud
        RETURN Self:f_color

    
METHOD getX_0() CLASS BasicHud
        RETURN Self:f_x

    
METHOD setX_1(l_x) CLASS BasicHud
        Self:f_x := l_x
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS BasicHud
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS BasicHud
        RETURN Self:f_basicColor

    
METHOD setY_1(l_y) CLASS BasicHud
        Self:f_y := l_y
    RETURN NIL

    
METHOD getY_0() CLASS BasicHud
        RETURN Self:f_y

    
METHOD paintSSO_4(l_graphics, l_string, l_string2, l_offset) CLASS BasicHud
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, ::getBasicColorP_0() )
        l_graphics:drawString_4( l_string, Self:f_x, ::getY_0(), Self:f_hudGraphicsPosition:getAnchor_0() )
        l_graphics:drawString_4( l_string2, JR_I32( Self:f_x + l_offset ), ::getY_0(), Self:f_hudGraphicsPosition:getAnchor_0() )
    RETURN NIL

    
METHOD paintSSOO_5(l_graphics, l_string, l_string2, l_offset, l_offset2) CLASS BasicHud
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:setColor_1( ::getColor_0() )
        l_graphics:drawString_4( l_string, JR_I32( Self:f_x + l_offset ), ::getY_0(), Self:f_hudGraphicsPosition:getAnchor_0() )
        l_graphics:drawString_4( l_string2, JR_I32( Self:f_x + l_offset2 ), ::getY_0(), Self:f_hudGraphicsPosition:getAnchor_0() )
    RETURN NIL

    
METHOD paintDXY_9(l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset, l_xOffset2) CLASS BasicHud
   LOCAL l_y
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, ::getBasicColorP_0() )
        l_y := ::getY_0()
        l_graphics:drawChars_6( l_charArray, l_offset, l_len, JR_I32( Self:f_x + l_xOffset ), l_y, Self:f_hudGraphicsPosition:getAnchor_0() )
        l_graphics:drawChars_6( l_charArray2, l_offset2, l_len2, JR_I32( Self:f_x + l_xOffset2 ), l_y, Self:f_hudGraphicsPosition:getAnchor_0() )
    RETURN NIL

    
METHOD paintDX_8(l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset) CLASS BasicHud
   LOCAL l_y
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, ::getBasicColorP_0() )
        l_y := ::getY_0()
        l_graphics:drawChars_6( l_charArray, l_offset, l_len, Self:f_x, l_y, Self:f_hudGraphicsPosition:getAnchor_0() )
        l_graphics:drawChars_6( l_charArray2, l_offset2, l_len2, JR_I32( Self:f_x + l_xOffset ), l_y, Self:f_hudGraphicsPosition:getAnchor_0() )
    RETURN NIL

    
METHOD paintOffsetAndLength_4(l_graphics, l_charArray, l_offset, l_len) CLASS BasicHud
   LOCAL l_y
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, ::getBasicColorP_0() )
        l_y := ::getY_0()
        l_graphics:drawChars_6( l_charArray, l_offset, l_len, Self:f_x, l_y, Self:f_hudGraphicsPosition:getAnchor_0() )
    RETURN NIL

    
METHOD paintString_2(l_graphics, l_string) CLASS BasicHud
   LOCAL l_y
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, ::getBasicColorP_0() )
        l_y := JR_I32( ::getY_0() + Self:f_offsetY )
        l_graphics:drawString_4( l_string, Self:f_x, l_y, Self:f_hudGraphicsPosition:getAnchor_0() )
    RETURN NIL



