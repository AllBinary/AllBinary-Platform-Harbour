// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorMirrorGenerator INHERIT JObject
   VAR f_logUtil
   VAR f_vectorAnimationUtil
   METHOD initFields_VectorMirrorGenerator()
   METHOD jinit_VectorMirrorGenerator_0()
   METHOD getInstance_2_intAAA_int(l_points, l_width)
   METHOD getInstance_2_BasicArrayList_int(l_pointBasicArrayList, l_width)
   METHOD getInstance_2(a1, a2)
ENDCLASS

CREATE CLASS VectorMirrorGenerator_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VectorMirrorGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorMirrorGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorMirrorGenerator_jstatics
    ::f_instance := VectorMirrorGenerator():jinit_VectorMirrorGenerator_0()
   RETURN Self

METHOD initFields_VectorMirrorGenerator() CLASS VectorMirrorGenerator
   VectorMirrorGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_vectorAnimationUtil := VectorAnimationUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS VectorMirrorGenerator_jstatics
        RETURN VectorMirrorGenerator_jcls():f_instance

    
METHOD jinit_VectorMirrorGenerator_0() CLASS VectorMirrorGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_VectorMirrorGenerator()
   RETURN Self

    
METHOD getInstance_2_intAAA_int(l_points, l_width) CLASS VectorMirrorGenerator
   LOCAL l_pointFactory, l_pointBasicArrayList, l_nextPoints, l_size2, l_size, l_pointsBasicArrayList, l_frame, jvforN68716, l_index, jvforN68834, jvforN69103, l_newPoints, jvrv, jvx := "", jvcN68472, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_pointFactory := PointFactory_jcls():getInstance_0()
            l_pointBasicArrayList := NIL
            l_nextPoints := NIL
            l_size2 := 0
            l_size := Len( l_points )
            l_pointsBasicArrayList := BasicArrayListS():jinit_BasicArrayListS_1( l_size )
            l_frame := 0
            jvforN68716 := .T.
            DO WHILE IIF( jvforN68716, ( jvforN68716 := .F., .T. ), ( l_frame++, .T. ) ) .AND. ( ( l_frame < l_size ) )
                l_nextPoints := l_points[ l_frame + 1 ]
                l_size2 := Len( l_nextPoints )
                l_pointBasicArrayList := BasicArrayListS():jinit_BasicArrayListS_1( l_size2 )
                l_index := 0
                jvforN68834 := .T.
                DO WHILE IIF( jvforN68834, ( jvforN68834 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
                    l_pointBasicArrayList:add_1( l_pointFactory:createXY_2( l_nextPoints[ l_index + 1 ][ 1 ], l_nextPoints[ l_index + 1 ][ 2 ] ) )
                ENDDO
                l_pointsBasicArrayList:add_1( l_pointBasicArrayList )
            ENDDO
            l_index := 0
            jvforN69103 := .T.
            DO WHILE IIF( jvforN69103, ( jvforN69103 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_points ) ) )
                l_pointsBasicArrayList:add_1( ::getInstance_2( l_pointsBasicArrayList:f_objectArray[ l_index + 1 ], l_width ) )
            ENDDO
            l_newPoints := Self:f_vectorAnimationUtil:toAnimationArrayFromListOfPointList_1( l_pointsBasicArrayList )
            jvrv := l_newPoints
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68472
            IF ValType( jvcN68472 ) != "C"
                jvcN68472 := JR_Caught( jvcN68472 )
                IF JR_InstanceOf( jvcN68472, "Exception" )
                l_e := jvcN68472
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY_ARRAY
                ELSE
                    Break( jvcN68472 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2_BasicArrayList_int(l_pointBasicArrayList, l_width) CLASS VectorMirrorGenerator
   LOCAL l_graphicsPipe
        l_graphicsPipe := BasicGraphicsPipeline():jinit_BasicGraphicsPipeline_1( l_pointBasicArrayList )
        l_graphicsPipe:createMatrix_0()
        l_graphicsPipe:mirror_1( l_width )
        RETURN l_graphicsPipe:getMatrix_0()


METHOD getInstance_2(a1, a2) CLASS VectorMirrorGenerator
    IF JR_IsArr(a1) .AND. JR_IsInt(a2)
        RETURN ::getInstance_2_intAAA_int(a1, a2)
    ENDIF
    IF JR_IsA(a1, "BasicArrayList") .AND. JR_IsInt(a2)
        RETURN ::getInstance_2_BasicArrayList_int(a1, a2)
    ENDIF
    RETURN ::getInstance_2_intAAA_int(a1, a2)


