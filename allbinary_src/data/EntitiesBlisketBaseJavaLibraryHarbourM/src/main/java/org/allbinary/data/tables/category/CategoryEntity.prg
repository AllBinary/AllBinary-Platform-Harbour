// Generated Code Do Not Modify
// package org.allbinary.data.tables.category
#include "hbclass.ch"

CREATE CLASS CategoryEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_CategoryEntity()
   METHOD jifaces()
   METHOD jinit_CategoryEntity_1(l_categoryFactoryInterface)
   METHOD jinit_CategoryEntity_0()
   METHOD insert_1_Category(l_category)
   METHOD delete_1(l_value)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD update_1(l_updatedValues)
   METHOD dropTable_0()
   METHOD insert_1_BasicArrayList(l_values)
   METHOD insert_1(a1)
ENDCLASS

CREATE CLASS CategoryEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryEntity_jstatics
   RETURN Self

METHOD initFields_CategoryEntity() CLASS CategoryEntity
   CategoryEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"categories"
   RETURN Self

METHOD jifaces() CLASS CategoryEntity
   RETURN " CategoryEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_CategoryEntity_1(l_categoryFactoryInterface) CLASS CategoryEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_CategoryEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD jinit_CategoryEntity_0() CLASS CategoryEntity
        ::AbSqlBean:jinit_AbSqlBean_1( InventoryDbInitInfo():jinit_InventoryDbInitInfo_0() )
        ::initFields_CategoryEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1_Category(l_category) CLASS CategoryEntity
   LOCAL l_categoryVector, l_values, jvcN73987, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_categoryVector := l_category:toVector_0()
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( l_categoryVector:get_1( 0 ) )
            l_values:add_1( l_categoryVector:get_1( 1 ) )
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN73987
            IF ValType( jvcN73987 ) != "C"
                jvcN73987 := JR_Caught( jvcN73987 )
                IF JR_InstanceOf( jvcN73987, "Exception" )
                l_e := jvcN73987
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN73987 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD delete_1(l_value) CLASS CategoryEntity
   LOCAL jvcN74523, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( CategoryData_jcls():getInstance_0():f_NAME, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, Self:f_commonStrings:f_delete )
            ENDIF
        RECOVER USING jvcN74523
            IF ValType( jvcN74523 ) != "C"
                jvcN74523 := JR_Caught( jvcN74523 )
                IF JR_InstanceOf( jvcN74523, "Exception" )
                l_e := jvcN74523
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_delete, l_e )
            ENDIF
                ELSE
                    Break( jvcN74523 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS CategoryEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( CategoryData_jcls():getInstance_0():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( CategoryData_jcls():getInstance_0():f_LEVEL )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( CategoryData_jcls():getInstance_0():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS CategoryEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD update_1(l_updatedValues) CLASS CategoryEntity
        ::AbSqlBean:updateWhere_3( CategoryData_jcls():getInstance_0():f_NAME, l_updatedValues:get_1( CategoryData_jcls():getInstance_0():f_NAME ), l_updatedValues )
    RETURN NIL

    
METHOD dropTable_0() CLASS CategoryEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1_BasicArrayList(l_values) CLASS CategoryEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL


METHOD insert_1(a1) CLASS CategoryEntity
    IF JR_IsA(a1, "Category")
        RETURN ::insert_1_Category(a1)
    ENDIF
    IF JR_IsA(a1, "BasicArrayList")
        RETURN ::insert_1_BasicArrayList(a1)
    ENDIF
    RETURN ::insert_1_Category(a1)


