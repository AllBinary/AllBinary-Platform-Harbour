// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerHudPaintable INHERIT SelectionHudPaintable
   VAR f_weaponProperties
   VAR f_rtsLayer
   VAR f_costY INIT 0
   VAR f_costY1 INIT 0
   VAR f_fontHeight INIT 0
   METHOD initFields_RTSLayerHudPaintable()
   METHOD jifaces()
   METHOD jinit_RTSLayerHudPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD updateSelectionInfo_0()
   METHOD paint_1(l_graphics)
   METHOD setRtsLayer_1(l_rtsLayer)
   METHOD getRtsLayer_0()
ENDCLASS

CREATE CLASS RTSLayerHudPaintable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSLayerHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerHudPaintable_jstatics
    ::f_instance := RTSLayerHudPaintable():jinit_RTSLayerHudPaintable_0()
   RETURN Self

METHOD initFields_RTSLayerHudPaintable() CLASS RTSLayerHudPaintable
   RTSLayerHudPaintable_jcls()
    ::f_weaponProperties := StringUtil_jcls():getInstance_0():getArrayInstance_0()
    ::f_rtsLayer := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
   RETURN Self

METHOD jifaces() CLASS RTSLayerHudPaintable
   RETURN " UpdateMyFontInterface " + ::SelectionHudPaintable:jifaces()

    
METHOD getInstance_0() CLASS RTSLayerHudPaintable_jstatics
        RETURN RTSLayerHudPaintable_jcls():f_instance

    
METHOD jinit_RTSLayerHudPaintable_0() CLASS RTSLayerHudPaintable
   ::SelectionHudPaintable:jinit_SelectionHudPaintable_0()
   ::initFields_RTSLayerHudPaintable()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS RTSLayerHudPaintable
   LOCAL l_font
        ::SelectionHudPaintable:updateMeasurement_1( l_graphics )
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_costY1 := (( Self:f_y + (JR_I32( (JR_I32( Len( Self:f_weaponProperties ) + 1 )) * Self:f_fontHeight )) ))
        IF ( ! AndroidUtil_jcls():isAndroid_0() )
            Self:f_costY := Self:f_costY1
        ELSE
            Self:f_costY := (( Self:f_y + (JR_I32( (JR_I32( Len( Self:f_weaponProperties ) + 2 )) * Self:f_fontHeight )) ))
        ENDIF
    RETURN NIL

    
METHOD updateSelectionInfo_0() CLASS RTSLayerHudPaintable
   LOCAL l_partInterface
        ::setName_1( ::getRtsLayer_0():getName_0() )
        l_partInterface := ::getRtsLayer_0():getPartInterfaceArray_0()[ 1 ]
        Self:f_weaponProperties := l_partInterface:getWeaponProperties_0():toStringArray_0()
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS RTSLayerHudPaintable
   LOCAL l_size, l_index, jvforN77866
        ::SelectionHudPaintable:paint_1( l_graphics )
        l_size := Len( Self:f_weaponProperties )
        l_index := 0
        jvforN77866 := .T.
        DO WHILE IIF( jvforN77866, ( jvforN77866 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_graphics:drawString_4( Self:f_weaponProperties[ l_index + 1 ], Self:f_textX, ( Self:f_y + (JR_I32( (JR_I32( l_index + 1 )) * Self:f_fontHeight )) ), 0 )
        ENDDO
    RETURN NIL

    
METHOD setRtsLayer_1(l_rtsLayer) CLASS RTSLayerHudPaintable
        Self:f_rtsLayer := l_rtsLayer
    RETURN NIL

    
METHOD getRtsLayer_0() CLASS RTSLayerHudPaintable
        RETURN Self:f_rtsLayer



