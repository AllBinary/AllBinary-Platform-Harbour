// Generated Code Do Not Modify
// package org.allbinary.game.part
#include "hbclass.ch"

CREATE CLASS CountedLayerInterfaceFactoryPart INHERIT JObject
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_animationInterface
   VAR f_total INIT 0
   VAR f_totalString
   VAR f_xOffset INIT 0
   VAR f_countedPickedUpLayerInterfaceFactory
   VAR f_primitiveLongUtil
   MESSAGE initFields_CountedLayerInterfaceFactoryPart METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CountedLayerInterfaceFactoryPart_2 METHOD jm2(l_total, l_countedPickedUpLayerInterfaceFactory)
   METHOD updateMeasurement_1(l_graphics)
   METHOD init_2(l_total, l_countedPickedUpLayerInterfaceFactory)
   METHOD getInstance_4(l_hashtable, l_x, l_y, l_z)
   METHOD getTotal_0()
   METHOD setTotal_1(l_total)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getAnimationInterface_0()
   METHOD setAnimationInterface_1(l_animationInterface)
   METHOD getXOffset_0()
   METHOD setXOffset_1(l_totalStringWidth)
   METHOD getTotalString_0()
   MESSAGE getCountedPickedUpLayerInterfaceFactory_0 METHOD jm3()
   MESSAGE setCountedPickedUpLayerInterfaceFactory_1 METHOD jm4(l_countedPickedUpLayerInterfaceFactory)
ENDCLASS

CREATE CLASS CountedLayerInterfaceFactoryPart_jstatics
   VAR f_NULL_COUNTED_LAYER_INTERFACE_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION CountedLayerInterfaceFactoryPart_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CountedLayerInterfaceFactoryPart_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CountedLayerInterfaceFactoryPart_jstatics
    ::f_NULL_COUNTED_LAYER_INTERFACE_FACTORY := CountedLayerInterfaceFactoryPart():jinit_CountedLayerInterfaceFactoryPart_2( 0, CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY )
   RETURN Self

METHOD jm1() CLASS CountedLayerInterfaceFactoryPart
   CountedLayerInterfaceFactoryPart_jcls()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    ::f_totalString := NullUtil_jcls():getInstance_0():f_NULL_CHAR_ARRAY
    ::f_countedPickedUpLayerInterfaceFactory := CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY
   RETURN Self

METHOD jifaces() CLASS CountedLayerInterfaceFactoryPart
   RETURN " PartInterface UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jm2(l_total, l_countedPickedUpLayerInterfaceFactory) CLASS CountedLayerInterfaceFactoryPart
   ::JObject:jinit_JObject_0()
   ::initFields_CountedLayerInterfaceFactoryPart()
        Self:f_primitiveLongUtil := PrimitiveLongUtil_jcls():createPowerOfTen_1( 1000 )
        ::init_2( l_total, l_countedPickedUpLayerInterfaceFactory )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS CountedLayerInterfaceFactoryPart
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        ::setXOffset_1( JR_I32( l_font:charsWidth_3( Self:f_totalString, 0, Self:f_primitiveLongUtil:getCurrentTotalDigits_0() ) + (hb_bitShift( l_font:getSize_0(), - hb_bitAnd( 1, 31 ) )) ) )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD init_2(l_total, l_countedPickedUpLayerInterfaceFactory) CLASS CountedLayerInterfaceFactoryPart
        ::setCountedPickedUpLayerInterfaceFactory_1( l_countedPickedUpLayerInterfaceFactory )
        Self:f_total := l_total
    RETURN NIL

    
METHOD getInstance_4(l_hashtable, l_x, l_y, l_z) CLASS CountedLayerInterfaceFactoryPart
        IF ( Self:f_total > 0 )
            ::setTotal_1( JR_I32( Self:f_total - 1 ) )
            RETURN ::getCountedPickedUpLayerInterfaceFactory_0():getNextInstance_4( l_hashtable, l_x, l_y, l_z )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No more left. Could use a listener to automatically remove" ) ) )
        ENDIF
    RETURN NIL

    
METHOD getTotal_0() CLASS CountedLayerInterfaceFactoryPart
        RETURN Self:f_total

    
METHOD setTotal_1(l_total) CLASS CountedLayerInterfaceFactoryPart
        Self:f_total := l_total
        Self:f_totalString := Self:f_primitiveLongUtil:getCharArray_1( l_total )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS CountedLayerInterfaceFactoryPart
        Self:f_myFontProcessor:process_1( l_graphics )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS CountedLayerInterfaceFactoryPart
    RETURN NIL

    
METHOD getAnimationInterface_0() CLASS CountedLayerInterfaceFactoryPart
        RETURN Self:f_animationInterface

    
METHOD setAnimationInterface_1(l_animationInterface) CLASS CountedLayerInterfaceFactoryPart
        Self:f_animationInterface := l_animationInterface
    RETURN NIL

    
METHOD getXOffset_0() CLASS CountedLayerInterfaceFactoryPart
        RETURN Self:f_xOffset

    
METHOD setXOffset_1(l_totalStringWidth) CLASS CountedLayerInterfaceFactoryPart
        Self:f_xOffset := l_totalStringWidth
    RETURN NIL

    
METHOD getTotalString_0() CLASS CountedLayerInterfaceFactoryPart
        RETURN Self:f_totalString

    
METHOD jm3() CLASS CountedLayerInterfaceFactoryPart
        RETURN Self:f_countedPickedUpLayerInterfaceFactory

    
METHOD jm4(l_countedPickedUpLayerInterfaceFactory) CLASS CountedLayerInterfaceFactoryPart
        Self:f_countedPickedUpLayerInterfaceFactory := l_countedPickedUpLayerInterfaceFactory
    RETURN NIL



