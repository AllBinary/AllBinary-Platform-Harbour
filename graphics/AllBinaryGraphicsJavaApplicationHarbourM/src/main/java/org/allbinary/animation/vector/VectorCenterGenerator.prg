// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS VectorCenterGenerator INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_minX INIT 0
   VAR f_minY INIT 0
   VAR f_maxX INIT 0
   VAR f_maxY INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_VectorCenterGenerator()
   METHOD jinit_VectorCenterGenerator_0()
   METHOD calculate_1(l_hashMap)
   METHOD transform_1(l_hashMap)
   METHOD getInstance_1(l_pointVector)
   METHOD getWidth_0()
   METHOD setWidth_1(l_width)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
ENDCLASS

CREATE CLASS VectorCenterGenerator_jstatics
   METHOD jclinit()
   METHOD translate_3(l_list, l_x, l_y)
ENDCLASS

FUNCTION VectorCenterGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorCenterGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorCenterGenerator_jstatics
   RETURN Self

METHOD initFields_VectorCenterGenerator() CLASS VectorCenterGenerator
   VectorCenterGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_minX := Integer_jcls():f_MAX_VALUE
    ::f_minY := Integer_jcls():f_MAX_VALUE
    ::f_maxX := Integer_jcls():f_MIN_VALUE
    ::f_maxY := Integer_jcls():f_MIN_VALUE
    ::f_dx := 0
    ::f_dy := 0
   RETURN Self

    
METHOD jinit_VectorCenterGenerator_0() CLASS VectorCenterGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_VectorCenterGenerator()
   RETURN Self

    
METHOD calculate_1(l_hashMap) CLASS VectorCenterGenerator
   LOCAL l_graphicItemArray, l_size, l_index, jvforN69951, l_item, l_max, l_middle, l_commonLabels, l_s, l_currentMiddleX, l_currentMiddleY
        l_graphicItemArray := l_hashMap:keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN69951 := .T.
        DO WHILE IIF( jvforN69951, ( jvforN69951 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_hashMap:get_1( l_graphicItemArray[ l_index + 1 ] )
            IF ( JR_Eq( l_item:getName_0(), LinesGraphicItem_jcls():getStaticName_0() ) )
                ::getInstance_1( l_item:getPointsInterface_0():getPoints_0() )
            ENDIF
        ENDDO
        Self:f_logUtil:putF_3( ( ( ( ( ( ( ( e"minX: " + JR_Str( Self:f_minX ) ) + e" minY: " ) + JR_Str( Self:f_minY ) ) + e" maxX: " ) + JR_Str( Self:f_maxX ) ) + e" maxY: " ) + JR_Str( Self:f_maxY ) ), Self, Self:f_commonStrings:f_GET_INSTANCE )
        ::setWidth_1( JR_I32( Self:f_maxX - Self:f_minX ) )
        ::setHeight_1( JR_I32( Self:f_maxY - Self:f_minY ) )
        l_max := ::getWidth_0()
        IF ( ::getHeight_0() > l_max )
            l_max := ::getHeight_0()
        ENDIF
        l_middle := JR_IDiv( l_max, 2 )
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_s := StringMaker():jinit_StringMaker_0():append_1( l_commonLabels:f_WIDTH_LABEL ):appendint_1( ::getWidth_0() ):append_1( l_commonLabels:f_HEIGHT_LABEL ):appendint_1( ::getHeight_0() ):append_1( e" max: " ):appendint_1( l_max ):append_1( e" middle: " ):appendint_1( l_middle ):toString_0()
        Self:f_logUtil:putF_3( l_s, Self, Self:f_commonStrings:f_GET_INSTANCE )
        l_currentMiddleX := JR_I32( Self:f_minX + JR_IDiv( ::getWidth_0(), 2 ) )
        l_currentMiddleY := JR_I32( Self:f_minY + JR_IDiv( ::getHeight_0(), 2 ) )
        Self:f_dx := JR_I32( l_middle - l_currentMiddleX )
        Self:f_dy := JR_I32( l_middle - l_currentMiddleY )
    RETURN NIL

    
METHOD transform_1(l_hashMap) CLASS VectorCenterGenerator
   LOCAL l_graphicItemArray, l_size, l_index, jvforN71418, l_item, l_list, l_newPoints
        ::calculate_1( l_hashMap )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e" dx: " ):appendint_1( Self:f_dx ):append_1( e" dy: " ):appendint_1( Self:f_dy ):toString_0(), Self, Self:f_commonStrings:f_GET_INSTANCE )
        l_graphicItemArray := l_hashMap:keySet_0():toArray_0()
        l_size := Len( l_graphicItemArray )
        l_index := 0
        jvforN71418 := .T.
        DO WHILE IIF( jvforN71418, ( jvforN71418 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := l_hashMap:get_1( l_graphicItemArray[ l_index + 1 ] )
            l_list := VectorCenterGenerator_jcls():translate_3( l_item:getPointsInterface_0():getPoints_0(), ::f_dx, ::f_dy )
            l_newPoints := Points():jinit_Points_0()
            l_newPoints:addPoints_1( l_list )
            l_item:setPointsInterface_1( l_newPoints )
        ENDDO
    RETURN NIL

    
METHOD getInstance_1(l_pointVector) CLASS VectorCenterGenerator
   LOCAL l_size, l_index, jvforN71868, l_point, jvcN71814, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_size := l_pointVector:size_0()
            l_index := 0
            jvforN71868 := .T.
            DO WHILE IIF( jvforN71868, ( jvforN71868 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_point := l_pointVector:get_1( l_index )
                IF ( l_point:getX_0() < Self:f_minX )
                    Self:f_minX := l_point:getX_0()
                ENDIF
                IF ( l_point:getX_0() > Self:f_maxX )
                    Self:f_maxX := l_point:getX_0()
                ENDIF
                IF ( l_point:getY_0() < Self:f_minY )
                    Self:f_minY := l_point:getY_0()
                ENDIF
                IF ( l_point:getY_0() > Self:f_maxY )
                    Self:f_maxY := l_point:getY_0()
                ENDIF
            ENDDO
        RECOVER USING jvcN71814
            IF ValType( jvcN71814 ) != "C"
                jvcN71814 := JR_Caught( jvcN71814 )
                IF JR_InstanceOf( jvcN71814, "Exception" )
                l_e := jvcN71814
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71814 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD translate_3(l_list, l_x, l_y) CLASS VectorCenterGenerator_jstatics
   LOCAL l_graphicsPipe
        l_graphicsPipe := BasicGraphicsPipeline():jinit_BasicGraphicsPipeline_1( l_list )
        l_graphicsPipe:createMatrix_0()
        l_graphicsPipe:translate_2( l_x, l_y )
        RETURN l_graphicsPipe:getMatrix_0()

    
METHOD getWidth_0() CLASS VectorCenterGenerator
        RETURN Self:f_width

    
METHOD setWidth_1(l_width) CLASS VectorCenterGenerator
        Self:f_width := l_width
    RETURN NIL

    
METHOD getHeight_0() CLASS VectorCenterGenerator
        RETURN Self:f_height

    
METHOD setHeight_1(l_height) CLASS VectorCenterGenerator
        Self:f_height := l_height
    RETURN NIL



