// Generated Code Do Not Modify
// package org.allbinary.data.tables.staticpages
#include "hbclass.ch"

CREATE CLASS StaticPagesEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_TABLENAME
   METHOD initFields_StaticPagesEntity()
   METHOD jifaces()
   METHOD jinit_StaticPagesEntity_0()
   METHOD insert_1(l_values)
   METHOD getFile_2(l_store, l_keywords)
   METHOD delete_1(l_keywords)
   METHOD dropTable_0()
   METHOD update_1(l_updatedValues)
   METHOD createTableStatement_0()
   METHOD createTable_0()
ENDCLASS

CREATE CLASS StaticPagesEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesEntity_jstatics
   RETURN Self

METHOD initFields_StaticPagesEntity() CLASS StaticPagesEntity
   StaticPagesEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_TABLENAME := e"staticpages"
   RETURN Self

METHOD jifaces() CLASS StaticPagesEntity
   RETURN " StaticPagesEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_StaticPagesEntity_0() CLASS StaticPagesEntity
        ::AbSqlBean:jinit_AbSqlBean_1( StaticPagesDbInitInfo():jinit_StaticPagesDbInitInfo_0() )
        ::initFields_StaticPagesEntity()
        ::setTableName_1( Self:f_TABLENAME )
   RETURN Self

    
METHOD insert_1(l_values) CLASS StaticPagesEntity
   LOCAL jvcN73283, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN73283
            IF ValType( jvcN73283 ) != "C"
                jvcN73283 := JR_Caught( jvcN73283 )
                IF JR_InstanceOf( jvcN73283, "Exception" )
                l_e := jvcN73283
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN73283 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getFile_2(l_store, l_keywords) CLASS StaticPagesEntity
   LOCAL l_whereHashMap, l_file
        l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_whereHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_store )
        l_whereHashMap:put_2( ::f_basicItemData:f_KEYWORDS, l_keywords )
        l_file := ::AbSqlBean:getField_2( l_whereHashMap, SearchData_jcls():f_PAGE )
        RETURN l_file

    
METHOD delete_1(l_keywords) CLASS StaticPagesEntity
        ::AbSqlBean:deleteWhere_2( ::f_basicItemData:f_KEYWORDS, l_keywords )
    RETURN NIL

    
METHOD dropTable_0() CLASS StaticPagesEntity
   LOCAL l_returnStr
        l_returnStr := ::AbSqlBean:dropTable_0()
        RETURN l_returnStr

    
METHOD update_1(l_updatedValues) CLASS StaticPagesEntity
        ::AbSqlBean:updateWhere_3( ::f_basicItemData:f_KEYWORDS, l_updatedValues:get_1( ::f_basicItemData:f_KEYWORDS ), l_updatedValues )
    RETURN NIL

    
METHOD createTableStatement_0() CLASS StaticPagesEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_TABLENAME ):append_1( Self:f_sqlStrings:f_START ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( Self:f_sqlTypeStrings:f_SIXTY_CHAR_COLUMN_NOT_NULL ):append_1( ::f_basicItemData:f_KEYWORDS ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( SearchData_jcls():f_PAGE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( StoreFrontData_jcls():getInstance_0():f_NAME ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):append_1( ::f_basicItemData:f_KEYWORDS ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS StaticPagesEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )



