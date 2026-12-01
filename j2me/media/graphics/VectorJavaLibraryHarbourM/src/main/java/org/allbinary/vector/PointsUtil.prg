// Generated Code Do Not Modify
// package org.allbinary.vector
#include "hbclass.ch"

CREATE CLASS PointsUtil INHERIT JObject
   METHOD initFields_PointsUtil()
   METHOD jinit_PointsUtil_0()
   METHOD adjustXY_3(l_points, l_x, l_y)
   METHOD adjust_2(l_points, l_both)
   METHOD adjust_3(l_points, l_x, l_y)
ENDCLASS

CREATE CLASS PointsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PointsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsUtil_jstatics
    ::f_instance := PointsUtil():jinit_PointsUtil_0()
   RETURN Self

METHOD initFields_PointsUtil() CLASS PointsUtil
   PointsUtil_jcls()
   RETURN Self

METHOD jinit_PointsUtil_0() CLASS PointsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PointsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PointsUtil_jstatics
        RETURN PointsUtil_jcls():f_instance

    
METHOD adjustXY_3(l_points, l_x, l_y) CLASS PointsUtil
   LOCAL l_size, l_newPoints, l_index, jvforN66031, l_size2, l_index2, jvforN66157
        l_size := Len( l_points )
        l_newPoints := JR_NewArray3( l_size, 0, 0, 0 )
        l_index := 0
        jvforN66031 := .T.
        DO WHILE IIF( jvforN66031, ( jvforN66031 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_size2 := Len( l_points[ l_index + 1 ] )
            l_newPoints[ l_index + 1 ] := JR_NewArray2( l_size2, 2, 0 )
            l_index2 := 0
            jvforN66157 := .T.
            DO WHILE IIF( jvforN66157, ( jvforN66157 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                IF ( ! JR_Eq( l_points[ l_index + 1 ][ l_index2 + 1 ][ 1 ], 1000 ) )
                    l_newPoints[ l_index + 1 ][ l_index2 + 1 ][ 1 ] := ( l_points[ l_index + 1 ][ l_index2 + 1 ][ 1 ] + l_x )
                    l_newPoints[ l_index + 1 ][ l_index2 + 1 ][ 2 ] := ( l_points[ l_index + 1 ][ l_index2 + 1 ][ 2 ] + l_y )
                ELSE
                    l_newPoints[ l_index + 1 ][ l_index2 + 1 ][ 1 ] := 1000
                    l_newPoints[ l_index + 1 ][ l_index2 + 1 ][ 2 ] := 1000
                ENDIF
            ENDDO
        ENDDO
        RETURN l_newPoints

    
METHOD adjust_2(l_points, l_both) CLASS PointsUtil
        RETURN ::adjust_3( l_points, l_both, l_both )

    
METHOD adjust_3(l_points, l_x, l_y) CLASS PointsUtil
   LOCAL l_newPoints, l_index2, jvforN67008
        l_newPoints := JR_NewArray2( Len( l_points ), 2, 0 )
        l_index2 := 0
        jvforN67008 := .T.
        DO WHILE IIF( jvforN67008, ( jvforN67008 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < Len( l_points ) ) )
            IF ( ! JR_Eq( l_points[ l_index2 + 1 ][ 1 ], 1000 ) )
                l_newPoints[ l_index2 + 1 ][ 1 ] := ( l_points[ l_index2 + 1 ][ 1 ] + l_x )
                l_newPoints[ l_index2 + 1 ][ 2 ] := ( l_points[ l_index2 + 1 ][ 2 ] + l_y )
            ELSE
                l_newPoints[ l_index2 + 1 ][ 1 ] := 1000
                l_newPoints[ l_index2 + 1 ][ 2 ] := 1000
            ENDIF
        ENDDO
        RETURN l_newPoints



