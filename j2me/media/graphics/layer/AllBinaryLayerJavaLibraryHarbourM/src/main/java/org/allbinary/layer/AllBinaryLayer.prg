// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryLayer INHERIT Layer
   VAR f_viewPositionEvent
   VAR f_halfWidth INIT 0
   VAR f_halfHeight INIT 0
   VAR f_name
   VAR f_viewPosition
   METHOD initFields_AllBinaryLayer()
   METHOD jifaces()
   METHOD jinit_AllBinaryLayer_3(l_name, l_rectangle, l_viewPosition)
   METHOD setPosition_3(l_x, l_y, l_z)
   METHOD moveDXYZ_3(l_dx, l_dy, l_dz)
   METHOD getXP_0()
   METHOD getYP_0()
   METHOD getZP_0()
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD setVisible_1(l_visible)
   METHOD isVisible_0()
   METHOD paint_1(l_graphics)
   METHOD onChangeEvent_1(l_layerManagerEvent)
   METHOD paintThreed_1(l_graphics)
   METHOD getX2_0()
   METHOD getY2_0()
   METHOD getZ2_0()
   METHOD getName_0()
   METHOD setHalfWidth_1(l_halfWidth)
   METHOD getHalfWidth_0()
   METHOD setHalfHeight_1(l_halfHeight)
   METHOD getHalfHeight_0()
   METHOD getHalfDepth_0()
   METHOD getViewPosition_0()
   METHOD setViewPosition_1(l_viewPosition)
   METHOD getGroupInterface_0()
   METHOD implmentsTickableInterface_0()
   METHOD implmentsGameInputInterface_0()
   METHOD implmentsArtificialIntelligenceC_16872615ec()
   METHOD implmentsCollidableInterface_0()
   METHOD implementsThreedInterface_0()
   METHOD getType_0()
   METHOD getMultiPlayerType_0()
   METHOD toStringAppend_1(l_stringBuffer)
   METHOD toString_0()
ENDCLASS

CREATE CLASS AllBinaryLayer_jstatics
   VAR f_NULL_ALLBINARY_LAYER
   VAR f_TYPE INIT e"Type: "
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryLayer_jstatics
    ::f_NULL_ALLBINARY_LAYER := AllBinaryLayer():jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, RectangleFactory_jcls():f_SINGLETON, ViewPositionBase_jcls():f_NULL_VIEW_POSITION )
   RETURN Self

METHOD initFields_AllBinaryLayer() CLASS AllBinaryLayer
   AllBinaryLayer_jcls()
    ::f_viewPositionEvent := ViewPositionEvent():jinit_ViewPositionEvent_1( Self )
    ::f_viewPosition := ViewPositionBase_jcls():f_NULL_VIEW_POSITION
   RETURN Self

METHOD jifaces() CLASS AllBinaryLayer
   RETURN " LayerInterface " + ::Layer:jifaces()

    
METHOD jinit_AllBinaryLayer_3(l_name, l_rectangle, l_viewPosition) CLASS AllBinaryLayer
   LOCAL l_localName, l_point
        ::Layer:jinit_Layer_2( l_rectangle:getWidth_0(), l_rectangle:getHeight_0() )
        ::initFields_AllBinaryLayer()
        l_localName := NIL
        l_localName := StringMaker():jinit_StringMaker_0():append_1( l_name ):append_1( CommonSeps_jcls():getInstance_0():f_COLON ):append_1( Integer_jcls():toHexString_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ) ):toString_0()
        Self:f_name := l_localName
        l_point := l_rectangle:getPoint_0()
        ::setPosition_3( l_point:getX_0(), l_point:getY_0(), l_point:getZ_0() )
        ::setHalfWidth_1( (hb_bitShift( ::getWidth_0(), - hb_bitAnd( 1, 31 ) )) )
        ::setHalfHeight_1( (hb_bitShift( ::getHeight_0(), - hb_bitAnd( 1, 31 ) )) )
        Self:f_viewPosition := l_viewPosition
        Self:f_viewPosition:setAllbinaryLayer_1( Self )
   RETURN Self

    
METHOD setPosition_3(l_x, l_y, l_z) CLASS AllBinaryLayer
        ::Layer:setPosition_3( l_x, l_y, l_z )
    RETURN NIL

    
METHOD moveDXYZ_3(l_dx, l_dy, l_dz) CLASS AllBinaryLayer
        ::Layer:moveDXYZ_3( l_dx, l_dy, l_dz )
    RETURN NIL

    
METHOD getXP_0() CLASS AllBinaryLayer
        RETURN ::Layer:getXP_0()

    
METHOD getYP_0() CLASS AllBinaryLayer
        RETURN ::Layer:getYP_0()

    
METHOD getZP_0() CLASS AllBinaryLayer
        RETURN ::Layer:getZP_0()

    
METHOD getWidth_0() CLASS AllBinaryLayer
        RETURN ::Layer:getWidth_0()

    
METHOD getHeight_0() CLASS AllBinaryLayer
        RETURN ::Layer:getHeight_0()

    
METHOD setVisible_1(l_visible) CLASS AllBinaryLayer
        ::Layer:setVisible_1( l_visible )
    RETURN NIL

    
METHOD isVisible_0() CLASS AllBinaryLayer
        RETURN ::Layer:isVisible_0()

    
METHOD paint_1(l_graphics) CLASS AllBinaryLayer
        ::Layer:paint_1( l_graphics )
    RETURN NIL

    
METHOD onChangeEvent_1(l_layerManagerEvent) CLASS AllBinaryLayer
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS AllBinaryLayer
    RETURN NIL

    
METHOD getX2_0() CLASS AllBinaryLayer
        RETURN JR_I32( ::getXP_0() + ::getWidth_0() )

    
METHOD getY2_0() CLASS AllBinaryLayer
        RETURN JR_I32( ::getYP_0() + ::getHeight_0() )

    
METHOD getZ2_0() CLASS AllBinaryLayer
        RETURN JR_I32( (JR_I64( ::getZP_0() + ::getDepth_0() )) )

    
METHOD getName_0() CLASS AllBinaryLayer
        RETURN Self:f_name

    
METHOD setHalfWidth_1(l_halfWidth) CLASS AllBinaryLayer
        Self:f_halfWidth := l_halfWidth
    RETURN NIL

    
METHOD getHalfWidth_0() CLASS AllBinaryLayer
        RETURN Self:f_halfWidth

    
METHOD setHalfHeight_1(l_halfHeight) CLASS AllBinaryLayer
        Self:f_halfHeight := l_halfHeight
    RETURN NIL

    
METHOD getHalfHeight_0() CLASS AllBinaryLayer
        RETURN Self:f_halfHeight

    
METHOD getHalfDepth_0() CLASS AllBinaryLayer
        RETURN JR_IDiv( JR_I32( ::getDepth_0() ), 2 )

    
METHOD getViewPosition_0() CLASS AllBinaryLayer
        RETURN Self:f_viewPosition

    
METHOD setViewPosition_1(l_viewPosition) CLASS AllBinaryLayer
        Self:f_viewPosition := l_viewPosition
    RETURN NIL

    
METHOD getGroupInterface_0() CLASS AllBinaryLayer
        RETURN BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY

    
METHOD implmentsTickableInterface_0() CLASS AllBinaryLayer
        RETURN .F.

    
METHOD implmentsGameInputInterface_0() CLASS AllBinaryLayer
        RETURN .F.

    
METHOD implmentsArtificialIntelligenceC_16872615ec() CLASS AllBinaryLayer
        RETURN .F.

    
METHOD implmentsCollidableInterface_0() CLASS AllBinaryLayer
        RETURN .F.

    
METHOD implementsThreedInterface_0() CLASS AllBinaryLayer
        RETURN OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0()

    
METHOD getType_0() CLASS AllBinaryLayer
        RETURN JR_I32( - ( 1 ) )

    
METHOD getMultiPlayerType_0() CLASS AllBinaryLayer
        RETURN JR_I32( - ( 1 ) )

    
METHOD toStringAppend_1(l_stringBuffer) CLASS AllBinaryLayer
   LOCAL l_commonSeps, l_positionStrings, l_commonLabels
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_positionStrings := PositionStrings_jcls():getInstance_0()
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer:append_1( ::getName_0() )
        l_stringBuffer:append_1( l_commonSeps:f_COLON )
        l_stringBuffer:append_1( AllBinaryLayer_jcls():f_TYPE )
        l_stringBuffer:appendint_1( ::getType_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_X_LABEL )
        l_stringBuffer:appendint_1( ::getXP_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Y_LABEL )
        l_stringBuffer:appendint_1( ::getYP_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Z_LABEL )
        l_stringBuffer:appendint_1( ::getZP_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( ::getWidth_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( ::getHeight_0() )
    RETURN NIL

    
METHOD toString_0() CLASS AllBinaryLayer
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        ::toStringAppend_1( l_stringBuffer )
        RETURN l_stringBuffer:toString_0()



