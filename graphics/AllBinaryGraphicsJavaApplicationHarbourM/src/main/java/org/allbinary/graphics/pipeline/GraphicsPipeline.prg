// Generated Code Do Not Modify
// package org.allbinary.graphics.pipeline
#include "hbclass.ch"

CREATE CLASS GraphicsPipeline INHERIT BasicGraphicsPipeline
   METHOD initFields_GraphicsPipeline()
   METHOD jinit_GraphicsPipeline_1(l_points)
   METHOD rotateTheta_1(l_aTheta)
ENDCLASS

CREATE CLASS GraphicsPipeline_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GraphicsPipeline_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsPipeline_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsPipeline_jstatics
   RETURN Self

METHOD initFields_GraphicsPipeline() CLASS GraphicsPipeline
   GraphicsPipeline_jcls()
   RETURN Self

    
METHOD jinit_GraphicsPipeline_1(l_points) CLASS GraphicsPipeline
        ::BasicGraphicsPipeline:jinit_BasicGraphicsPipeline_1( l_points )
        ::initFields_GraphicsPipeline()
   RETURN Self

    
METHOD rotateTheta_1(l_aTheta) CLASS GraphicsPipeline
   LOCAL l_newVector, l_size, l_index, jvforN67015, l_secondPoint, l_secondX, l_secondY, l_point
        l_newVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := Self:f_pointBasicArrayList:size_0()
        l_index := 0
        jvforN67015 := .T.
        DO WHILE IIF( jvforN67015, ( jvforN67015 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_secondPoint := ::f_pointBasicArrayList:get_1( l_index )
            l_secondX := ( (( JR_D( l_secondPoint:getX_0() ) * Math_jcls():cos_1( l_aTheta ) )) - (( JR_D( l_secondPoint:getY_0() ) * Math_jcls():sin_1( l_aTheta ) )) )
            l_secondY := ( (( JR_D( l_secondPoint:getX_0() ) * Math_jcls():sin_1( l_aTheta ) )) + (( JR_D( l_secondPoint:getY_0() ) * Math_jcls():cos_1( l_aTheta ) )) )
            l_point := PointFactory_jcls():getInstance_0():createXY_2( (JR_D2I( l_secondX )), (JR_D2I( l_secondY )) )
            l_newVector:add_1( l_point )
        ENDDO
        Self:f_pointBasicArrayList := l_newVector
    RETURN NIL



