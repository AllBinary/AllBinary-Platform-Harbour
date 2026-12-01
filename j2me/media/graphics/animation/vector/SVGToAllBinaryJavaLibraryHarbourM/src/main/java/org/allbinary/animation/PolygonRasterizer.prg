// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS PolygonRasterizer INHERIT JObject
   METHOD initFields_PolygonRasterizer()
   METHOD jinit_PolygonRasterizer_0()
   METHOD getPixelBuffer_6(l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height)
   METHOD fillPolygon_7(l_polyX, l_polyY, l_numPoints, l_buffer, l_width, l_height, l_colorRGB)
   METHOD main_1(l_args)
ENDCLASS

CREATE CLASS PolygonRasterizer_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PolygonRasterizer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PolygonRasterizer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PolygonRasterizer_jstatics
    ::f_instance := PolygonRasterizer():jinit_PolygonRasterizer_0()
   RETURN Self

METHOD initFields_PolygonRasterizer() CLASS PolygonRasterizer
   PolygonRasterizer_jcls()
   RETURN Self

METHOD jinit_PolygonRasterizer_0() CLASS PolygonRasterizer
   ::JObject:jinit_JObject_0()
   ::initFields_PolygonRasterizer()
   RETURN Self

    
METHOD getInstance_0() CLASS PolygonRasterizer_jstatics
        RETURN PolygonRasterizer_jcls():f_instance

    
METHOD getPixelBuffer_6(l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height) CLASS PolygonRasterizer
   LOCAL l_pointCount, l_i, jvforN66176
        l_pointCount := PathParser_jcls():parsePath_4( l_svgPath, l_pathX, l_pathY, Len( l_pathX ) )
        l_i := 0
        jvforN66176 := .T.
        DO WHILE IIF( jvforN66176, ( jvforN66176 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Len( l_pixelBuffer ) ) )
            l_pixelBuffer[ l_i + 1 ] := JR_I32( 0xFFFFFFFF )
        ENDDO
        PolygonRasterizer_jcls():getInstance_0():fillPolygon_7( l_pathX, l_pathY, l_pointCount, l_pixelBuffer, l_width, l_height, JR_I32( 0xFFFF00FF ) )
        RETURN l_pixelBuffer

    
METHOD fillPolygon_7(l_polyX, l_polyY, l_numPoints, l_buffer, l_width, l_height, l_colorRGB) CLASS PolygonRasterizer
   LOCAL l_fixedPoint, l_x, l_y, l_minY, l_maxY, l_i, jvforN66787, l_scanlineX, l_scanY, jvforN67305, l_intersectCount, jvforN67340, l_next, l_x1, l_y1, l_x2, l_y2, l_interX, jvforN67942, l_j, jvforN67950, l_temp, jvforN68301, l_startX, l_endX, l_rowOffset, l_pixelX, jvforN68586
        IF ( l_numPoints < 3 )
            RETURN NIL
        ENDIF
        l_fixedPoint := FixedPoint_jcls():getInstance_0()
        l_x := JR_NewArray( l_numPoints, 0 )
        l_y := JR_NewArray( l_numPoints, 0 )
        l_minY := l_height
        l_maxY := 0
        l_i := 0
        jvforN66787 := .T.
        DO WHILE IIF( jvforN66787, ( jvforN66787 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_numPoints ) )
            l_x[ l_i + 1 ] := l_fixedPoint:toInt_1( l_polyX[ l_i + 1 ] )
            l_y[ l_i + 1 ] := l_fixedPoint:toInt_1( l_polyY[ l_i + 1 ] )
            IF ( l_y[ l_i + 1 ] < l_minY )
                l_minY := l_y[ l_i + 1 ]
            ENDIF
            IF ( l_y[ l_i + 1 ] > l_maxY )
                l_maxY := l_y[ l_i + 1 ]
            ENDIF
        ENDDO
        IF ( l_minY < 0 )
            l_minY := 0
        ENDIF
        IF ( l_maxY >= l_height )
            l_maxY := JR_I32( l_height - 1 )
        ENDIF
        l_scanlineX := JR_NewArray( l_numPoints, 0 )
        l_scanY := l_minY
        jvforN67305 := .T.
        DO WHILE IIF( jvforN67305, ( jvforN67305 := .F., .T. ), ( l_scanY++, .T. ) ) .AND. ( ( l_scanY <= l_maxY ) )
            l_intersectCount := 0
            l_i := 0
            jvforN67340 := .T.
            DO WHILE IIF( jvforN67340, ( jvforN67340 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_numPoints ) )
                l_next := JR_IRem( (JR_I32( l_i + 1 )), l_numPoints )
                l_x1 := l_x[ l_i + 1 ]
                l_y1 := l_y[ l_i + 1 ]
                l_x2 := l_x[ l_next + 1 ]
                l_y2 := l_y[ l_next + 1 ]
                IF ( (( ( l_y1 < l_scanY ) .AND. ( l_y2 >= l_scanY ) )) .OR. (( ( l_y2 < l_scanY ) .AND. ( l_y1 >= l_scanY ) )) )
                    IF ( l_y2 != l_y1 )
                        l_interX := JR_I32( l_x1 + JR_IDiv( JR_I32( (JR_I32( l_scanY - l_y1 )) * (JR_I32( l_x2 - l_x1 )) ), (JR_I32( l_y2 - l_y1 )) ) )
                        l_scanlineX[ ( l_intersectCount++ ) + 1 ] := l_interX
                    ENDIF
                ENDIF
            ENDDO
            l_i := 0
            jvforN67942 := .T.
            DO WHILE IIF( jvforN67942, ( jvforN67942 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < JR_I32( l_intersectCount - 1 ) ) )
                l_j := JR_I32( l_i + 1 )
                jvforN67950 := .T.
                DO WHILE IIF( jvforN67950, ( jvforN67950 := .F., .T. ), ( l_j++, .T. ) ) .AND. ( ( l_j < l_intersectCount ) )
                    IF ( l_scanlineX[ l_i + 1 ] > l_scanlineX[ l_j + 1 ] )
                        l_temp := l_scanlineX[ l_i + 1 ]
                        l_scanlineX[ l_i + 1 ] := l_scanlineX[ l_j + 1 ]
                        l_scanlineX[ l_j + 1 ] := l_temp
                    ENDIF
                ENDDO
            ENDDO
            l_i := 0
            jvforN68301 := .T.
            DO WHILE IIF( jvforN68301, ( jvforN68301 := .F., .T. ), ( l_i := JR_I32( l_i + 2 ), .T. ) ) .AND. ( ( l_i < l_intersectCount ) )
                IF ( JR_I32( l_i + 1 ) >= l_intersectCount )
                    EXIT
                ENDIF
                l_startX := l_scanlineX[ l_i + 1 ]
                l_endX := l_scanlineX[ JR_I32( l_i + 1 ) + 1 ]
                IF ( l_startX < 0 )
                    l_startX := 0
                ENDIF
                IF ( l_endX >= l_width )
                    l_endX := JR_I32( l_width - 1 )
                ENDIF
                l_rowOffset := JR_I32( l_scanY * l_width )
                l_pixelX := l_startX
                jvforN68586 := .T.
                DO WHILE IIF( jvforN68586, ( jvforN68586 := .F., .T. ), ( l_pixelX++, .T. ) ) .AND. ( ( l_pixelX <= l_endX ) )
                    l_buffer[ JR_I32( l_rowOffset + l_pixelX ) + 1 ] := l_colorRGB
                ENDDO
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD main_1(l_args) CLASS PolygonRasterizer
   LOCAL l_width, l_height, l_pathX, l_pathY, l_pixelBuffer, l_svgPath
        l_width := 100
        l_height := 100
        l_pathX := JR_NewArray( 200, 0 )
        l_pathY := JR_NewArray( 200, 0 )
        l_pixelBuffer := JR_NewArray( JR_I32( l_width * l_height ), 0 )
        l_svgPath := e"M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        PolygonRasterizer_jcls():getInstance_0():getPixelBuffer_6( l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height )
    RETURN NIL



