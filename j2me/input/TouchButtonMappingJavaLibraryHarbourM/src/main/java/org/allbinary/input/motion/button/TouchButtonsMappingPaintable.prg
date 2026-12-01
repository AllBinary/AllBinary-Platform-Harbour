// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsMappingPaintable INHERIT Paintable
   VAR f_logUtil
   VAR f_foregroundColor INIT 0
   VAR f_paintableTable
   VAR f_touchButtonLocationHelper
   MESSAGE initFields_TouchButtonsMappingPaintable METHOD jm1()
   MESSAGE jinit_TouchButtonsMappingPaintable_1 METHOD jm2(l_basicColor)
   METHOD init_0()
   METHOD createPaintableTable_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS TouchButtonsMappingPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonsMappingPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsMappingPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsMappingPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonsMappingPaintable
   TouchButtonsMappingPaintable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_paintableTable := JR_NewArray2( 0, 0, NIL )
    ::f_touchButtonLocationHelper := TouchButtonLocationHelper():jinit_TouchButtonLocationHelper_0()
   RETURN Self

    
METHOD jm2(l_basicColor) CLASS TouchButtonsMappingPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_TouchButtonsMappingPaintable()
        Self:f_foregroundColor := l_basicColor:intValue_0()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS TouchButtonsMappingPaintable
   LOCAL jvcN69931, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_paintableTable := ::createPaintableTable_0()
        RECOVER USING jvcN69931
            IF ValType( jvcN69931 ) != "C"
                jvcN69931 := JR_Caught( jvcN69931 )
                IF JR_InstanceOf( jvcN69931, "Exception" )
                l_e := jvcN69931
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"updateRectangle", l_e )
                ELSE
                    Break( jvcN69931 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createPaintableTable_0() CLASS TouchButtonsMappingPaintable
   LOCAL l_totalColumns, l_totalRows, l_paintableTable, l_cellPositionFactory, l_commonButtons, l_index, jvforN70383, l_rowIndex, jvforN70391
        l_totalColumns := Self:f_touchButtonLocationHelper:getTotalColumns_0()
        l_totalRows := Self:f_touchButtonLocationHelper:getTotalRows_0()
        l_paintableTable := JR_NewArray2( l_totalColumns, l_totalRows, NIL )
        l_cellPositionFactory := CellPositionFactory_jcls():getInstance_0()
        l_commonButtons := CommonButtons_jcls():getInstance_0()
        l_index := JR_I32( l_totalColumns - 1 )
        jvforN70383 := .T.
        DO WHILE IIF( jvforN70383, ( jvforN70383 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rowIndex := JR_I32( l_totalRows - 1 )
            jvforN70391 := .T.
            DO WHILE IIF( jvforN70391, ( jvforN70391 := .F., .T. ), ( l_rowIndex--, .T. ) ) .AND. ( ( l_rowIndex >= 0 ) )
                Self:f_paintableTable[ l_index + 1 ][ l_rowIndex + 1 ] := TouchButton_jcls():createButton_6( BasicTouchInputFactory_jcls():getInstance_0():f_NONE, TouchButtonBlankResource_jcls():getInstance_0(), l_commonButtons:f_NORMAL_BUTTON, l_cellPositionFactory:getInstanceColRow_2( l_index, l_rowIndex ), Self:f_touchButtonLocationHelper:getColumnsRemainderHalf_0(), Self:f_touchButtonLocationHelper:getRowsRemainderHalf_0() )
            ENDDO
        ENDDO
        RETURN l_paintableTable

    
METHOD paint_1(l_graphics) CLASS TouchButtonsMappingPaintable
   LOCAL l_totalColumns, l_totalRows, l_index, jvforN70889, l_rowIndex, jvforN70897
        l_totalColumns := Self:f_touchButtonLocationHelper:getTotalColumns_0()
        l_totalRows := Self:f_touchButtonLocationHelper:getTotalRows_0()
        l_index := JR_I32( l_totalColumns - 1 )
        jvforN70889 := .T.
        DO WHILE IIF( jvforN70889, ( jvforN70889 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_rowIndex := JR_I32( l_totalRows - 1 )
            jvforN70897 := .T.
            DO WHILE IIF( jvforN70897, ( jvforN70897 := .F., .T. ), ( l_rowIndex--, .T. ) ) .AND. ( ( l_rowIndex >= 0 ) )
                Self:f_paintableTable[ l_index + 1 ][ l_rowIndex + 1 ]:paint_1( l_graphics )
            ENDDO
        ENDDO
    RETURN NIL



