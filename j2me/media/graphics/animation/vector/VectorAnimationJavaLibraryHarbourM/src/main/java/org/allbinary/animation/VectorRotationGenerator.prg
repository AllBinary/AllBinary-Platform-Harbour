// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorRotationGenerator INHERIT JObject
   VAR f_logUtil
   VAR f_vectorAnimationUtil
   VAR f_angleFactory
   METHOD initFields_VectorRotationGenerator()
   METHOD jinit_VectorRotationGenerator_0()
   METHOD getInstance_1(l_vectorRotationInfo)
   METHOD getInstanceFrames_4(l_width, l_height, l_points, l_frames)
   METHOD getListAtAngle_4(l_width, l_height, l_pointBasicArrayList, l_angle)
ENDCLASS

CREATE CLASS VectorRotationGenerator_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VectorRotationGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorRotationGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorRotationGenerator_jstatics
    ::f_instance := VectorRotationGenerator():jinit_VectorRotationGenerator_0()
   RETURN Self

METHOD initFields_VectorRotationGenerator() CLASS VectorRotationGenerator
   VectorRotationGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_vectorAnimationUtil := VectorAnimationUtil_jcls():getInstance_0()
    ::f_angleFactory := AngleFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS VectorRotationGenerator_jstatics
        RETURN VectorRotationGenerator_jcls():f_instance

    
METHOD jinit_VectorRotationGenerator_0() CLASS VectorRotationGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_VectorRotationGenerator()
   RETURN Self

    
METHOD getInstance_1(l_vectorRotationInfo) CLASS VectorRotationGenerator
        RETURN ::getInstanceFrames_4( l_vectorRotationInfo:getWidth_0(), l_vectorRotationInfo:getHeight_0(), l_vectorRotationInfo:getPoints_0(), l_vectorRotationInfo:getTotalFrames_0() )

    
METHOD getInstanceFrames_4(l_width, l_height, l_points, l_frames) CLASS VectorRotationGenerator
   LOCAL l_totalAngle, l_angleIncrement, l_pointsBasicArrayList, l_pointBasicArrayList, l_pointFactory, l_size, l_index, jvforN69318, l_newPoints, jvrv, jvx := "", jvcN69021, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_totalAngle := Self:f_angleFactory:f_TOTAL_ANGLE
            l_angleIncrement := JR_IDiv( l_totalAngle, l_frames )
            l_pointsBasicArrayList := BasicArrayListS():jinit_BasicArrayListS_1( JR_IDiv( l_totalAngle, l_angleIncrement ) )
            l_pointBasicArrayList := BasicArrayListS():jinit_BasicArrayListS_1( Len( l_points ) )
            l_pointFactory := PointFactory_jcls():getInstance_0()
            l_size := Len( l_points )
            l_index := 0
            jvforN69318 := .T.
            DO WHILE IIF( jvforN69318, ( jvforN69318 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_pointBasicArrayList:add_1( l_pointFactory:createXY_2( l_points[ l_index + 1 ][ 1 ], l_points[ l_index + 1 ][ 2 ] ) )
            ENDDO
            l_index := 0
            DO WHILE ( l_index < l_totalAngle )
                l_pointsBasicArrayList:add_1( ::getListAtAngle_4( l_width, l_height, l_pointBasicArrayList, Self:f_angleFactory:getAt_1( l_index ) ) )
                l_index := JR_I32( l_index + l_angleIncrement )
            ENDDO
            l_newPoints := Self:f_vectorAnimationUtil:toAnimationArrayFromListOfPointL_4778025046( l_pointsBasicArrayList, l_pointBasicArrayList:size_0() )
            jvrv := l_newPoints
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69021
            IF ValType( jvcN69021 ) != "C"
                jvcN69021 := JR_Caught( jvcN69021 )
                IF JR_InstanceOf( jvcN69021, "Exception" )
                l_e := jvcN69021
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY_ARRAY
                ELSE
                    Break( jvcN69021 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getListAtAngle_4(l_width, l_height, l_pointBasicArrayList, l_angle) CLASS VectorRotationGenerator
   LOCAL l_graphicsPipe
        l_graphicsPipe := BasicGraphicsPipeline():jinit_BasicGraphicsPipeline_1( l_pointBasicArrayList )
        l_graphicsPipe:createMatrix_0()
        l_graphicsPipe:translate_2( JR_I32( - ( (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )) ) ), JR_I32( - ( (hb_bitShift( l_height, - hb_bitAnd( 1, 31 ) )) ) ) )
        l_graphicsPipe:rotateToAngle_1( l_angle )
        l_graphicsPipe:translate_2( (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )), (hb_bitShift( l_height, - hb_bitAnd( 1, 31 ) )) )
        RETURN l_graphicsPipe:getMatrix_0()



