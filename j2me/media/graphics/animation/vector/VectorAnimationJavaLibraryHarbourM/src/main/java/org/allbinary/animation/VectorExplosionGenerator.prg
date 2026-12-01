// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorExplosionGenerator INHERIT JObject
   VAR f_RANDOM
   VAR f_ROTATION
   VAR f_vectorAnimationUtil
   VAR f_randomRotationFactory
   METHOD initFields_VectorExplosionGenerator()
   METHOD jinit_VectorExplosionGenerator_0()
   METHOD createList_3(l_list, l_howMuch, l_type)
   METHOD getInstance_3(l_points, l_howMuch, l_type)
   METHOD getInstanceStartFrame_4(l_points, l_howMuch, l_type, l_startFrame)
   METHOD createListFromPoints_4(l_tempBasicArrayList, l_points, l_howMuch, l_type)
   METHOD createPointsBasicArrayList_1(l_points)
ENDCLASS

CREATE CLASS VectorExplosionGenerator_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VectorExplosionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorExplosionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorExplosionGenerator_jstatics
    ::f_instance := VectorExplosionGenerator():jinit_VectorExplosionGenerator_0()
   RETURN Self

METHOD initFields_VectorExplosionGenerator() CLASS VectorExplosionGenerator
   VectorExplosionGenerator_jcls()
    ::f_RANDOM := VectorExplosionType():jinit_VectorExplosionType_0()
    ::f_ROTATION := VectorExplosionType():jinit_VectorExplosionType_0()
    ::f_vectorAnimationUtil := VectorAnimationUtil_jcls():getInstance_0()
    ::f_randomRotationFactory := RandomRotationFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS VectorExplosionGenerator_jstatics
        RETURN VectorExplosionGenerator_jcls():f_instance

    
METHOD jinit_VectorExplosionGenerator_0() CLASS VectorExplosionGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_VectorExplosionGenerator()
   RETURN Self

    
METHOD createList_3(l_list, l_howMuch, l_type) CLASS VectorExplosionGenerator
   LOCAL l_point, l_size, l_points, l_index, jvforN67418
        l_point := NIL
        l_size := l_list:size_0()
        l_points := JR_NewArray2( l_size, 2, 0 )
        l_index := 0
        jvforN67418 := .T.
        DO WHILE IIF( jvforN67418, ( jvforN67418 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_point := l_list:f_objectArray[ l_index + 1 ]
            l_points[ l_index + 1 ][ 1 ] := l_point:getX_0()
            l_points[ l_index + 1 ][ 2 ] := l_point:getY_0()
        ENDDO
        RETURN ::createListFromPoints_4( l_list, l_points, l_howMuch, l_type )

    
METHOD getInstance_3(l_points, l_howMuch, l_type) CLASS VectorExplosionGenerator
   LOCAL l_pointsBasicArrayList, l_tempBasicArrayList, l_newPoints
        l_pointsBasicArrayList := ::getInstanceStartFrame_4( l_points, l_howMuch, l_type, .T. )
        l_tempBasicArrayList := l_pointsBasicArrayList:f_objectArray[ 1 ]
        l_newPoints := Self:f_vectorAnimationUtil:toAnimationArrayFromListOfPointL_4778025046( l_pointsBasicArrayList, l_tempBasicArrayList:size_0() )
        RETURN l_newPoints

    
METHOD getInstanceStartFrame_4(l_points, l_howMuch, l_type, l_startFrame) CLASS VectorExplosionGenerator
   LOCAL l_pointsBasicArrayList, l_frameIndex, l_tempBasicArrayList, l_pointBasicArrayList, jvrv, jvx := "", jvcN68197, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_pointsBasicArrayList := BasicArrayListS():jinit_BasicArrayListS_1( l_howMuch )
            l_pointsBasicArrayList:add_1( ::createPointsBasicArrayList_1( l_points ) )
            l_frameIndex := 0
            l_tempBasicArrayList := NIL
            l_pointBasicArrayList := NIL
            DO WHILE ( l_frameIndex < l_howMuch )
                l_tempBasicArrayList := l_pointsBasicArrayList:f_objectArray[ l_frameIndex + 1 ]
                l_pointBasicArrayList := ::createListFromPoints_4( l_tempBasicArrayList, l_points, l_howMuch, l_type )
                l_pointsBasicArrayList:add_1( l_pointBasicArrayList )
                l_frameIndex++
            ENDDO
            IF ( ! l_startFrame )
                l_pointsBasicArrayList:removeAt_1( 0 )
            ENDIF
            jvrv := l_pointsBasicArrayList
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68197
            IF ValType( jvcN68197 ) != "C"
                jvcN68197 := JR_Caught( jvcN68197 )
                IF JR_InstanceOf( jvcN68197, "Exception" )
                l_e := jvcN68197
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68197 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createListFromPoints_4(l_tempBasicArrayList, l_points, l_howMuch, l_type) CLASS VectorExplosionGenerator
   LOCAL l_index, l_pointBasicArrayList, l_sectionBasicArrayList, l_size, l_index2, jvforN69383
        l_index := 0
        l_pointBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_sectionBasicArrayList := NIL
        DO WHILE ( l_index < Len( l_points ) )
            l_sectionBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
            DO WHILE ( ! JR_Eq( l_points[ l_index + 1 ][ 1 ], 1000 ) )
                l_sectionBasicArrayList:add_1( l_tempBasicArrayList:f_objectArray[ l_index + 1 ] )
                l_index++
                IF ( l_index >= Len( l_points ) )
                    EXIT
                ENDIF
            ENDDO
            l_sectionBasicArrayList := RandomTranslation_jcls():getInstance_2( l_sectionBasicArrayList, l_howMuch )
            IF ( JR_Eq( l_type, Self:f_ROTATION ) )
                l_sectionBasicArrayList := Self:f_randomRotationFactory:getInstanceList_2( l_sectionBasicArrayList, l_howMuch )
            ENDIF
            l_size := l_sectionBasicArrayList:size_0()
            l_index2 := 0
            jvforN69383 := .T.
            DO WHILE IIF( jvforN69383, ( jvforN69383 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
                l_pointBasicArrayList:add_1( l_sectionBasicArrayList:f_objectArray[ l_index2 + 1 ] )
            ENDDO
            IF ( l_index >= Len( l_points ) )
                EXIT
            ELSEIF ( JR_Eq( l_points[ l_index + 1 ][ 1 ], 1000 ) )
                l_pointBasicArrayList:add_1( l_tempBasicArrayList:f_objectArray[ l_index + 1 ] )
                l_index++
            ENDIF
        ENDDO
        RETURN l_pointBasicArrayList

    
METHOD createPointsBasicArrayList_1(l_points) CLASS VectorExplosionGenerator
   LOCAL l_firstPointBasicArrayList, l_pointFactory, l_index, jvforN70032
        IF ( Len( l_points ) == 0 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Points Provided" ) ) )
        ENDIF
        l_firstPointBasicArrayList := BasicArrayListS():jinit_BasicArrayListS_1( Len( l_points ) )
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_index := 0
        jvforN70032 := .T.
        DO WHILE IIF( jvforN70032, ( jvforN70032 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_points ) ) )
            l_firstPointBasicArrayList:add_1( l_pointFactory:createXY_2( l_points[ l_index + 1 ][ 1 ], l_points[ l_index + 1 ][ 2 ] ) )
        ENDDO
        RETURN l_firstPointBasicArrayList



