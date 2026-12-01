// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthBarThreedAnimation INHERIT HealthBarAnimation
   VAR f_rectangle
   VAR f_basicColorFactory
   VAR f_object3dProcessor
   METHOD initFields_HealthBarThreedAnimation()
   METHOD jinit_HealthBarThreedAnimation_2(l_layerInterface, l_location)
   METHOD updateColor_0()
   METHOD updateSize_0()
   METHOD onHealthChange_1(l_newX2)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS HealthBarThreedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthBarThreedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthBarThreedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthBarThreedAnimation_jstatics
   RETURN Self

METHOD initFields_HealthBarThreedAnimation() CLASS HealthBarThreedAnimation
   HealthBarThreedAnimation_jcls()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_object3dProcessor := Object3dProcessorUtil_jcls():getInstance_0():getInstanceObject3dProcessor_0()
   RETURN Self

    
METHOD jinit_HealthBarThreedAnimation_2(l_layerInterface, l_location) CLASS HealthBarThreedAnimation
        ::HealthBarAnimation:jinit_HealthBarAnimation_2( l_layerInterface, l_location )
        ::initFields_HealthBarThreedAnimation()
        Self:f_basicColor := Self:f_basicColorFactory:f_GREEN
        Self:f_colorP := Self:f_basicColor:intValue_0()
        Self:f_rectangle := Rectangle():jinit_Rectangle_5( 0, 0, 1, 1, Self:f_basicColor )
        Self:f_rectangle:setDoubleSidedEnabled_1( .T. )
        Self:f_rectangle:setNormalsEnabled_1( .F. )
        Self:f_rectangle:setTexturesEnabled_1( .F. )
   RETURN Self

    
METHOD updateColor_0() CLASS HealthBarThreedAnimation
   LOCAL l_colorBufferList, l_size, l_index
        l_colorBufferList := Self:f_rectangle:getVertices_0():getColor4BufferList_0()
        l_size := l_colorBufferList:size_0()
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_colorBufferList:set_2( l_index, Self:f_basicColor )
        ENDDO
    RETURN NIL

    
METHOD updateSize_0() CLASS HealthBarThreedAnimation
   LOCAL l_number3dBufferList, l_width, l_height, l_segsH, l_segsW, l_row, l_col, l_w, l_h, l_width5, l_height5, l_index, jvforN74052, jvforN74060
        l_number3dBufferList := Self:f_rectangle:getVertices_0():getPointsOnFacesNumber3dBufferList_0()
        l_width := Self:f_x2
        l_height := ( Self:f_thickness * 2 )
        l_segsH := 1
        l_segsW := 1
        l_row := 0
        l_col := 0
        l_w := JR_F32( JR_IDiv( l_width, l_segsW ) )
        l_h := JR_F32( JR_IDiv( l_height, l_segsH ) )
        l_width5 := JR_F32( JR_FDiv( JR_F32( l_width ), JR_F32( 2.0 ) ) )
        l_height5 := JR_F32( JR_FDiv( JR_F32( l_height ), JR_F32( 2.0 ) ) )
        l_index := 0
        l_row := 0
        jvforN74052 := .T.
        DO WHILE IIF( jvforN74052, ( jvforN74052 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row <= l_segsH ) )
            l_col := 0
            jvforN74060 := .T.
            DO WHILE IIF( jvforN74060, ( jvforN74060 := .F., .T. ), ( l_col++, .T. ) ) .AND. ( ( l_col <= l_segsW ) )
                l_number3dBufferList:set_4( ( l_index++ ), JR_F32( JR_F32( JR_F32( l_col ) * l_w ) - l_width5 ), JR_F32( JR_F32( JR_F32( l_row ) * l_h ) - l_height5 ), JR_F32( 0.0 ) )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD onHealthChange_1(l_newX2) CLASS HealthBarThreedAnimation
        ::HealthBarAnimation:onHealthChange_1( l_newX2 )
        ::updateColor_0()
        ::updateSize_0()
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS HealthBarThreedAnimation
   LOCAL l_openGLESGraphics, l_gl, l_viewPosition, l_positionNumber3d
        l_openGLESGraphics := l_graphics
        l_gl := l_openGLESGraphics:getGl10_0()
        l_viewPosition := Self:f_allbinaryLayer:getViewPosition_0()
        l_positionNumber3d := Self:f_rectangle:getPosition_0()
        l_positionNumber3d:f_x := ( - ( (JR_F32( l_viewPosition:getX_0() )) ) )
        l_positionNumber3d:f_z := ( - ( (JR_F32( l_viewPosition:getY_0() )) ) )
        l_positionNumber3d:f_y := JR_F32( JR_I32( l_viewPosition:getZ_0() + Self:f_allbinaryLayer:getHeight_0() ) )
        Self:f_object3dProcessor:drawObject_2( l_gl, Self:f_rectangle )
    RETURN NIL



