// Generated Code Do Not Modify
// package org.allbinary.graphics.pipeline
#include "hbclass.ch"

CREATE CLASS BasicGraphicsPipeline INHERIT JObject
   VAR f_pointBasicArrayList
   VAR f_noDecimalTrigTable
   METHOD initFields_BasicGraphicsPipeline()
   METHOD jinit_BasicGraphicsPipeline_1(l_points)
   METHOD setInitMatrix_1(l_points)
   METHOD createMatrix_0()
   METHOD translate_2(l_x, l_y)
   METHOD rotateToAngle_1(l_angle)
   METHOD rotate_1(l_angle)
   METHOD mirror_1(l_width)
   METHOD getMatrix_0()
ENDCLASS

CREATE CLASS BasicGraphicsPipeline_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGraphicsPipeline_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGraphicsPipeline_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGraphicsPipeline_jstatics
   RETURN Self

METHOD initFields_BasicGraphicsPipeline() CLASS BasicGraphicsPipeline
   BasicGraphicsPipeline_jcls()
    ::f_noDecimalTrigTable := NoDecimalTrigTable_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicGraphicsPipeline_1(l_points) CLASS BasicGraphicsPipeline
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGraphicsPipeline()
        Self:f_pointBasicArrayList := l_points
   RETURN Self

    
METHOD setInitMatrix_1(l_points) CLASS BasicGraphicsPipeline
        Self:f_pointBasicArrayList := l_points
    RETURN NIL

    
METHOD createMatrix_0() CLASS BasicGraphicsPipeline
    RETURN NIL

    
METHOD translate_2(l_x, l_y) CLASS BasicGraphicsPipeline
   LOCAL l_newBasicArrayList, l_size, l_pointFactory, l_secondPoint, l_index, jvforN67192
        l_newBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := Self:f_pointBasicArrayList:size_0()
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_secondPoint := NIL
        l_index := 0
        jvforN67192 := .T.
        DO WHILE IIF( jvforN67192, ( jvforN67192 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_secondPoint := Self:f_pointBasicArrayList:f_objectArray[ l_index + 1 ]
            IF ( l_secondPoint:getX_0() != 1000 )
                l_newBasicArrayList:add_1( l_pointFactory:createXY_2( JR_I32( l_secondPoint:getX_0() + l_x ), JR_I32( l_secondPoint:getY_0() + l_y ) ) )
            ELSE
                l_newBasicArrayList:add_1( l_secondPoint )
            ENDIF
        ENDDO
        Self:f_pointBasicArrayList := l_newBasicArrayList
    RETURN NIL

    
METHOD rotateToAngle_1(l_angle) CLASS BasicGraphicsPipeline
        ::rotate_1( l_angle:getValue_0() )
    RETURN NIL

    
METHOD rotate_1(l_angle) CLASS BasicGraphicsPipeline
   LOCAL l_newBasicArrayList, l_secondPoint, l_y, l_secondX, l_secondY, l_point, l_pointFactory, l_size, l_sin, l_cos, l_index, jvforN68040
        l_newBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_secondPoint := NIL
        l_y := 0
        l_secondX := 0
        l_secondY := 0
        l_point := NIL
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_size := Self:f_pointBasicArrayList:size_0()
        l_sin := 0
        l_cos := 0
        l_index := 0
        jvforN68040 := .T.
        DO WHILE IIF( jvforN68040, ( jvforN68040 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_secondPoint := Self:f_pointBasicArrayList:f_objectArray[ l_index + 1 ]
            IF ( l_secondPoint:getX_0() != 1000 )
                l_sin := Self:f_noDecimalTrigTable:sin_1( l_angle )
                l_cos := Self:f_noDecimalTrigTable:cos_1( l_angle )
                l_y := JR_I64( l_secondPoint:getY_0() * l_sin )
                l_secondX := JR_I64( (JR_I64( l_secondPoint:getX_0() * l_cos )) - l_y )
                l_secondY := JR_I64( (JR_I64( l_secondPoint:getX_0() * l_sin )) + (JR_I64( l_secondPoint:getY_0() * l_cos )) )
                l_point := l_pointFactory:createXY_2( JR_IDiv( JR_I32( l_secondX ), 10000 ), JR_IDiv( JR_I32( l_secondY ), 10000 ) )
                l_newBasicArrayList:add_1( l_point )
            ELSE
                l_newBasicArrayList:add_1( l_secondPoint )
            ENDIF
        ENDDO
        Self:f_pointBasicArrayList := l_newBasicArrayList
    RETURN NIL

    
METHOD mirror_1(l_width) CLASS BasicGraphicsPipeline
   LOCAL l_pointFactory, l_halfWidth, l_newBasicArrayList, l_secondPoint, l_newX, l_point, l_size, l_index, jvforN69022
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_halfWidth := (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) ))
        l_newBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_secondPoint := NIL
        l_newX := 0
        l_point := NIL
        l_size := Self:f_pointBasicArrayList:size_0()
        l_index := 0
        jvforN69022 := .T.
        DO WHILE IIF( jvforN69022, ( jvforN69022 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_secondPoint := Self:f_pointBasicArrayList:f_objectArray[ l_index + 1 ]
            IF ( l_secondPoint:getX_0() != 1000 )
                l_newX := 0
                IF ( l_secondPoint:getX_0() > l_halfWidth )
                    l_newX := JR_I32( l_halfWidth - (JR_I32( l_secondPoint:getX_0() - l_halfWidth )) )
                ELSE
                    l_newX := JR_I32( l_halfWidth + (JR_I32( l_halfWidth - l_secondPoint:getX_0() )) )
                ENDIF
                l_point := l_pointFactory:createXY_2( l_newX, l_secondPoint:getY_0() )
                l_newBasicArrayList:add_1( l_point )
            ELSE
                l_newBasicArrayList:add_1( l_secondPoint )
            ENDIF
        ENDDO
        Self:f_pointBasicArrayList := l_newBasicArrayList
    RETURN NIL

    
METHOD getMatrix_0() CLASS BasicGraphicsPipeline
        RETURN Self:f_pointBasicArrayList



