// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS CellPositionFactory INHERIT JObject
   VAR f_logUtil
   VAR f_NONE
   VAR f_cellPositionArray
   VAR f_columns INIT 0
   VAR f_rows INIT 0
   METHOD initFields_CellPositionFactory()
   METHOD jinit_CellPositionFactory_0()
   METHOD init_2(l_columns, l_rows)
   METHOD getInstanceColRow_2(l_i_column, l_i_row)
   METHOD createInstance_2(l_i_column, l_i_row)
   METHOD getColumns_0()
   METHOD getRows_0()
ENDCLASS

CREATE CLASS CellPositionFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CellPositionFactory_jstatics
    ::f_SINGLETON := CellPositionFactory():jinit_CellPositionFactory_0()
   RETURN Self

METHOD initFields_CellPositionFactory() CLASS CellPositionFactory
   CellPositionFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_NONE := CellPosition():jinit_CellPosition_4( JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) )
    ::f_cellPositionArray := JR_NewArray2( 0, 0, NIL )
   RETURN Self

    
METHOD getInstance_0() CLASS CellPositionFactory_jstatics
        RETURN CellPositionFactory_jcls():f_SINGLETON

    
METHOD jinit_CellPositionFactory_0() CLASS CellPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CellPositionFactory()
   RETURN Self

    
METHOD init_2(l_columns, l_rows) CLASS CellPositionFactory
   LOCAL l_commonStrings, l_stringBuffer, l_column, jvforN68159, l_row, jvforN68167
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Init: columns: " )
        l_stringBuffer:appendint_1( l_columns )
        l_stringBuffer:append_1( e" rows: " )
        l_stringBuffer:appendint_1( l_rows )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_INIT )
        Self:f_cellPositionArray := JR_NewArray2( l_columns, l_rows, NIL )
        Self:f_columns := l_columns
        Self:f_rows := l_rows
        l_column := 0
        jvforN68159 := .T.
        DO WHILE IIF( jvforN68159, ( jvforN68159 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_columns ) )
            l_row := 0
            jvforN68167 := .T.
            DO WHILE IIF( jvforN68167, ( jvforN68167 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_rows ) )
                ::createInstance_2( l_column, l_row )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD getInstanceColRow_2(l_i_column, l_i_row) CLASS CellPositionFactory
   LOCAL jvrv, jvx := "", jvcN68404, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_cellPositionArray[ l_i_column + 1 ][ l_i_row + 1 ]
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68404
            IF ValType( jvcN68404 ) != "C"
                jvcN68404 := JR_Caught( jvcN68404 )
                IF JR_InstanceOf( jvcN68404, "Exception" )
                l_e := jvcN68404
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( e"columns: " ):appendint_1( ::getColumns_0() ):append_1( e" rows: " ):appendint_1( ::getRows_0() ):append_1( e" col: " ):appendint_1( l_i_column ):append_1( e" row: " ):appendint_1( l_i_row ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN Self:f_NONE
                ELSE
                    Break( jvcN68404 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createInstance_2(l_i_column, l_i_row) CLASS CellPositionFactory
   LOCAL l_cellPositionCanBeNull
        l_cellPositionCanBeNull := Self:f_cellPositionArray[ l_i_column + 1 ][ l_i_row + 1 ]
        IF ( l_cellPositionCanBeNull == NIL )
            l_cellPositionCanBeNull := CellPosition():jinit_CellPosition_4( l_i_column, l_i_row, Self:f_columns, Self:f_rows )
            Self:f_cellPositionArray[ l_i_column + 1 ][ l_i_row + 1 ] := l_cellPositionCanBeNull
        ENDIF
        RETURN l_cellPositionCanBeNull

    
METHOD getColumns_0() CLASS CellPositionFactory
        RETURN Self:f_columns

    
METHOD getRows_0() CLASS CellPositionFactory
        RETURN Self:f_rows



