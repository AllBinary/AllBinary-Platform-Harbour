// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefronts
#include "hbclass.ch"

CREATE CLASS BasicStoreFrontsEntity INHERIT InitSql
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_BasicStoreFrontsEntity()
   METHOD jinit_BasicStoreFrontsEntity_0()
   METHOD getStoreFrontInterface_1(l_name)
ENDCLASS

CREATE CLASS BasicStoreFrontsEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicStoreFrontsEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicStoreFrontsEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicStoreFrontsEntity_jstatics
   RETURN Self

METHOD initFields_BasicStoreFrontsEntity() CLASS BasicStoreFrontsEntity
   BasicStoreFrontsEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"storefronts"
   RETURN Self

    
METHOD jinit_BasicStoreFrontsEntity_0() CLASS BasicStoreFrontsEntity
        ::InitSql:jinit_InitSql_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_BasicStoreFrontsEntity()
        ::setTable_1( Self:f_tableName )
   RETURN Self

    
METHOD getStoreFrontInterface_1(l_name) CLASS BasicStoreFrontsEntity
   LOCAL l_keysAndValues, l_storeHashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_name )
        l_storeHashMap := ::InitSql:getRow_1( l_keysAndValues )
        IF ( l_storeHashMap == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such Store: " + l_name ) ) ) )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
            Self:f_logUtil:putF_3( ( e"StoreFront: " + l_storeHashMap:toString_0() ), Self, e"getStore()" )
        ENDIF
        RETURN BasicStoreFront():jinit_BasicStoreFront_1( l_storeHashMap )



