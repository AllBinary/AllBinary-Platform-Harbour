// Generated Code Do Not Modify
// package org.allbinary.game.part
#include "hbclass.ch"

CREATE CLASS CountedLayersHudPaintable INHERIT JObject
   VAR f_displayInfoSingleton
   VAR f_partInterfaceArray
   VAR f_countedTotalStringColor INIT 0
   VAR f_countedPartsBorder INIT 0
   VAR f_startIndex INIT 0
   VAR f_dropSize INIT 0
   VAR f_myFontProcessor
   VAR f_height INIT 0
   METHOD initFields_CountedLayersHudPaintable()
   METHOD jifaces()
   METHOD jinit_CountedLayersHudPaintable_5(l_partInterfaceArray, l_dropSize, l_startIndex, l_countedTotalStringColor, l_countedPartsBorder)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS CountedLayersHudPaintable_jstatics
   VAR f_XXStringWidth INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION CountedLayersHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CountedLayersHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CountedLayersHudPaintable_jstatics
   RETURN Self

METHOD initFields_CountedLayersHudPaintable() CLASS CountedLayersHudPaintable
   CountedLayersHudPaintable_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
   RETURN Self

METHOD jifaces() CLASS CountedLayersHudPaintable
   RETURN " PaintableInterface UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jinit_CountedLayersHudPaintable_5(l_partInterfaceArray, l_dropSize, l_startIndex, l_countedTotalStringColor, l_countedPartsBorder) CLASS CountedLayersHudPaintable
   ::JObject:jinit_JObject_0()
   ::initFields_CountedLayersHudPaintable()
        Self:f_partInterfaceArray := l_partInterfaceArray
        Self:f_startIndex := l_startIndex
        Self:f_countedTotalStringColor := l_countedTotalStringColor
        Self:f_countedPartsBorder := l_countedPartsBorder
        Self:f_dropSize := l_dropSize
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS CountedLayersHudPaintable
   LOCAL l_font, l_XXString
        l_font := l_graphics:getFont_0()
        Self:f_height := l_font:getHeight_0()
        IF ( Self:f_dropSize > l_font:getHeight_0() )
            Self:f_height := Self:f_dropSize
        ENDIF
        IF ( CountedLayersHudPaintable_jcls():f_XXStringWidth == 0 )
            l_XXString := e"XX"
            CountedLayersHudPaintable_jcls():f_XXStringWidth := l_font:stringWidth_1( l_XXString )
        ENDIF
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS CountedLayersHudPaintable
   LOCAL l_lastWidth, l_widthEdge, l_size, l_count, l_y, l_countedLayerInterfaceFactory, l_pickedUpLayerInterfaceFactoryInterface, l_layerInterface, l_charArray, l_index, jvforN73076
        Self:f_myFontProcessor:process_1( l_graphics )
        l_lastWidth := Self:f_displayInfoSingleton:getLastWidth_0()
        l_widthEdge := JR_I32( l_lastWidth - Self:f_dropSize )
        l_size := Len( Self:f_partInterfaceArray )
        l_count := 0
        l_y := 0
        l_countedLayerInterfaceFactory := NIL
        l_pickedUpLayerInterfaceFactoryInterface := NIL
        l_layerInterface := NIL
        l_charArray := NIL
        l_index := Self:f_startIndex
        jvforN73076 := .T.
        DO WHILE IIF( jvforN73076, ( jvforN73076 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_countedLayerInterfaceFactory := Self:f_partInterfaceArray[ l_index + 1 ]
            IF ( l_countedLayerInterfaceFactory:getTotal_0() > 0 )
                l_pickedUpLayerInterfaceFactoryInterface := l_countedLayerInterfaceFactory:getCountedPickedUpLayerInterfaceFactory_0()
                l_layerInterface := l_pickedUpLayerInterfaceFactoryInterface:getIconLayer_0()
                l_y := JR_I32( 40 + (JR_I32( l_count * Self:f_height )) )
                l_layerInterface:setPosition_3( l_widthEdge, l_y, l_layerInterface:getZP_0() )
                l_layerInterface:paint_1( l_graphics )
                l_graphics:setColor_1( Self:f_countedTotalStringColor )
                l_countedLayerInterfaceFactory:paint_1( l_graphics )
                l_charArray := l_countedLayerInterfaceFactory:getTotalString_0()
                l_graphics:drawChars_6( l_charArray, 0, Len( l_charArray ), JR_I32( l_widthEdge - l_countedLayerInterfaceFactory:getXOffset_0() ), l_y, 0 )
                l_count++
            ENDIF
        ENDDO
        IF ( l_count > 0 )
            l_graphics:setColor_1( Self:f_countedPartsBorder )
            l_graphics:drawRect_4( JR_I32( l_lastWidth - (JR_I32( CountedLayersHudPaintable_jcls():f_XXStringWidth + Self:f_dropSize )) ), 40, JR_I32( CountedLayersHudPaintable_jcls():f_XXStringWidth + Self:f_dropSize ), JR_I32( (JR_I32( l_count * Self:f_height )) + 3 ) )
        ENDIF
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS CountedLayersHudPaintable
    RETURN NIL



