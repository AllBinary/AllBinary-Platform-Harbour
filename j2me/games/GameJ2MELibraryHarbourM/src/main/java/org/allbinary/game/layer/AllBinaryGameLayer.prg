// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryGameLayer INHERIT AllBinaryLayer
   VAR f_commonStrings
   VAR f_basicSetColorUtil
   VAR f_RED
   VAR f_paintable
   VAR f_gameKeyEventList
   METHOD initFields_AllBinaryGameLayer()
   METHOD jifaces()
   METHOD jinit_AllBinaryGameLayer_3(l_name, l_layerInfo, l_viewPosition)
   METHOD set_1(l_gl)
   METHOD move_0()
   METHOD getGameKeyEventList_0()
   METHOD processInput_1(l_allBinaryLayerManager)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD onEvent_1(l_eventObject)
   METHOD onViewPositionChangeEvent_0()
   METHOD onChangeEvent_1(l_layerManagerEvent)
   METHOD paintFirst_1(l_graphics)
   METHOD paintDebug_1(l_graphics)
   METHOD setWidth_1(l_width)
   METHOD setHeight_1(l_height)
ENDCLASS

CREATE CLASS AllBinaryGameLayer_jstatics
   METHOD jclinit()
   METHOD createPaintable_0()
ENDCLASS

FUNCTION AllBinaryGameLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryGameLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryGameLayer_jstatics
   RETURN Self

METHOD initFields_AllBinaryGameLayer() CLASS AllBinaryGameLayer
   AllBinaryGameLayer_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_RED := BasicColorFactory_jcls():getInstance_0():f_RED
    ::f_paintable := AllBinaryGameLayer_jcls():createPaintable_0()
    ::f_gameKeyEventList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS AllBinaryGameLayer
   RETURN " ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface " + ::AllBinaryLayer:jifaces()

    
METHOD createPaintable_0() CLASS AllBinaryGameLayer_jstatics
        IF SWTUtil_jcls():f_isSWT
            RETURN SWTBlackPaintable():jinit_SWTBlackPaintable_0()
        ENDIF
        RETURN NullPaintable_jcls():getInstance_0()

    
METHOD jinit_AllBinaryGameLayer_3(l_name, l_layerInfo, l_viewPosition) CLASS AllBinaryGameLayer
        ::AllBinaryLayer:jinit_AllBinaryLayer_3( l_name, l_layerInfo, l_viewPosition )
        ::initFields_AllBinaryGameLayer()
   RETURN Self

    
METHOD set_1(l_gl) CLASS AllBinaryGameLayer
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD move_0() CLASS AllBinaryGameLayer
    RETURN NIL

    
METHOD getGameKeyEventList_0() CLASS AllBinaryGameLayer
        RETURN Self:f_gameKeyEventList

    
METHOD processInput_1(l_allBinaryLayerManager) CLASS AllBinaryGameLayer
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS AllBinaryGameLayer
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD onEvent_1(l_eventObject) CLASS AllBinaryGameLayer
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onViewPositionChangeEvent_0() CLASS AllBinaryGameLayer
        ::onChangeEvent_1( Self:f_viewPositionEvent )
    RETURN NIL

    
METHOD onChangeEvent_1(l_layerManagerEvent) CLASS AllBinaryGameLayer
        IF GameLayerUtil_jcls():isOnScreen_1( Self )
            ::setVisible_1( .T. )
        ELSE
            ::setVisible_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD paintFirst_1(l_graphics) CLASS AllBinaryGameLayer
        Self:f_paintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintDebug_1(l_graphics) CLASS AllBinaryGameLayer
   LOCAL l_viewPosition, l_viewX, l_viewY
        l_viewPosition := ::getViewPosition_0()
        l_viewX := l_viewPosition:getX_0()
        l_viewY := l_viewPosition:getY_0()
        Self:f_basicSetColorUtil:setBasicColorP_2( l_graphics, Self:f_RED )
        l_graphics:drawRect_4( l_viewX, l_viewY, ::getWidth_0(), ::getHeight_0() )
    RETURN NIL

    
METHOD setWidth_1(l_width) CLASS AllBinaryGameLayer
        ::AllBinaryLayer:setLayerWidth_1( l_width )
        ::setHalfWidth_1( hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) ) )
    RETURN NIL

    
METHOD setHeight_1(l_height) CLASS AllBinaryGameLayer
        ::AllBinaryLayer:setLayerHeight_1( l_height )
        ::setHalfHeight_1( hb_bitShift( l_height, - hb_bitAnd( 1, 31 ) ) )
    RETURN NIL



