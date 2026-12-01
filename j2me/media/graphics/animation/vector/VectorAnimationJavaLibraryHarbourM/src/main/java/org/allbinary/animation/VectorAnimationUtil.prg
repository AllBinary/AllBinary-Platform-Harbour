// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorAnimationUtil INHERIT JObject
   METHOD initFields_VectorAnimationUtil()
   METHOD jinit_VectorAnimationUtil_0()
   METHOD toAnimationArrayFromListOfPointL_4778025046(l_vector, l_pointsPerFrame)
   METHOD toAnimationArrayFromListOfPointList_1(l_vector)
   METHOD toFrameArrayFromPointBasicArrayList_1(l_list)
ENDCLASS

CREATE CLASS VectorAnimationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VectorAnimationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorAnimationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorAnimationUtil_jstatics
    ::f_instance := VectorAnimationUtil():jinit_VectorAnimationUtil_0()
   RETURN Self

METHOD initFields_VectorAnimationUtil() CLASS VectorAnimationUtil
   VectorAnimationUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS VectorAnimationUtil_jstatics
        RETURN VectorAnimationUtil_jcls():f_instance

    
METHOD jinit_VectorAnimationUtil_0() CLASS VectorAnimationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_VectorAnimationUtil()
   RETURN Self

    
METHOD toAnimationArrayFromListOfPointL_4778025046(l_vector, l_pointsPerFrame) CLASS VectorAnimationUtil
   LOCAL l_size, l_points, l_nextBasicArrayList, l_framePoints, l_index, jvforN66686, l_pointIndex, jvforN66790
        l_size := l_vector:size_0()
        l_points := JR_NewArray3( l_size, l_pointsPerFrame, 2, 0 )
        l_nextBasicArrayList := NIL
        l_framePoints := NIL
        l_index := 0
        jvforN66686 := .T.
        DO WHILE IIF( jvforN66686, ( jvforN66686 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextBasicArrayList := l_vector:f_objectArray[ l_index + 1 ]
            l_framePoints := ::toFrameArrayFromPointBasicArrayList_1( l_nextBasicArrayList )
            l_pointIndex := 0
            jvforN66790 := .T.
            DO WHILE IIF( jvforN66790, ( jvforN66790 := .F., .T. ), ( l_pointIndex++, .T. ) ) .AND. ( ( l_pointIndex < Len( l_framePoints ) ) )
                l_points[ l_index + 1 ][ l_pointIndex + 1 ][ 1 ] := l_framePoints[ l_pointIndex + 1 ][ 1 ]
                l_points[ l_index + 1 ][ l_pointIndex + 1 ][ 2 ] := l_framePoints[ l_pointIndex + 1 ][ 2 ]
            ENDDO
        ENDDO
        RETURN l_points

    
METHOD toAnimationArrayFromListOfPointList_1(l_vector) CLASS VectorAnimationUtil
   LOCAL l_size, l_points, l_nextBasicArrayList, l_framePoints, l_index, jvforN67383, l_pointIndex, jvforN67555
        l_size := l_vector:size_0()
        l_points := JR_NewArray3( l_size, 0, 0, 0 )
        l_nextBasicArrayList := NIL
        l_framePoints := NIL
        l_index := 0
        jvforN67383 := .T.
        DO WHILE IIF( jvforN67383, ( jvforN67383 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextBasicArrayList := l_vector:f_objectArray[ l_index + 1 ]
            l_framePoints := ::toFrameArrayFromPointBasicArrayList_1( l_nextBasicArrayList )
            l_points[ l_index + 1 ] := JR_NewArray2( Len( l_framePoints ), 2, 0 )
            l_pointIndex := 0
            jvforN67555 := .T.
            DO WHILE IIF( jvforN67555, ( jvforN67555 := .F., .T. ), ( l_pointIndex++, .T. ) ) .AND. ( ( l_pointIndex < Len( l_framePoints ) ) )
                l_points[ l_index + 1 ][ l_pointIndex + 1 ][ 1 ] := l_framePoints[ l_pointIndex + 1 ][ 1 ]
                l_points[ l_index + 1 ][ l_pointIndex + 1 ][ 2 ] := l_framePoints[ l_pointIndex + 1 ][ 2 ]
            ENDDO
        ENDDO
        RETURN l_points

    
METHOD toFrameArrayFromPointBasicArrayList_1(l_list) CLASS VectorAnimationUtil
   LOCAL l_points, l_size, l_index, jvforN68053, l_nextPoint
        l_points := JR_NewArray2( l_list:size_0(), 2, 0 )
        l_size := l_list:size_0()
        l_index := 0
        jvforN68053 := .T.
        DO WHILE IIF( jvforN68053, ( jvforN68053 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextPoint := l_list:f_objectArray[ l_index + 1 ]
            l_points[ l_index + 1 ][ 1 ] := l_nextPoint:getX_0()
            l_points[ l_index + 1 ][ 2 ] := l_nextPoint:getY_0()
        ENDDO
        RETURN l_points



