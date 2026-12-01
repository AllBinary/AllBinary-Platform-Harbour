// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql.connection.pool
#include "hbclass.ch"

CREATE CLASS SqlConnectionPool INHERIT JObject
   VAR f_logUtil
   VAR f_stdUtil
   VAR f_connectionHashMap
   VAR f_FIRST_NEW_CONNECTION_CREATED
   VAR f_FIRST
   VAR f_NEW_CONNECTION_FOR
   VAR f_CREATED
   VAR f_NUMBER_OF_SQL_CONNECTIONS_FOR
   VAR f_NUMBER_OF_SQL_CONNECTION_VECTORS
   VAR f_IS
   VAR f_CONNECTION_ALLREADY_CLOSED
   VAR f_METHOD_GET
   VAR f_METHOD_ADD
   METHOD initFields_SqlConnectionPool()
   METHOD jinit_SqlConnectionPool_0()
   METHOD get_1(l_url)
   METHOD add_2(l_url, l_sqlConnection)
ENDCLASS

CREATE CLASS SqlConnectionPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SqlConnectionPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SqlConnectionPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SqlConnectionPool_jstatics
    ::f_instance := SqlConnectionPool():jinit_SqlConnectionPool_0()
   RETURN Self

METHOD initFields_SqlConnectionPool() CLASS SqlConnectionPool
   SqlConnectionPool_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stdUtil := StdUtil_jcls():getInstance_0()
    ::f_connectionHashMap := NIL
    ::f_FIRST_NEW_CONNECTION_CREATED := e"First New Connection Created: "
    ::f_FIRST := e"First "
    ::f_NEW_CONNECTION_FOR := e"New Connection For "
    ::f_CREATED := e" Created"
    ::f_NUMBER_OF_SQL_CONNECTIONS_FOR := e"Number Of Sql Connections for: "
    ::f_NUMBER_OF_SQL_CONNECTION_VECTORS := e"Number Of Sql Connection Vectors: "
    ::f_IS := e" is "
    ::f_CONNECTION_ALLREADY_CLOSED := e"Connection AllReady Closed"
    ::f_METHOD_GET := e"get()"
    ::f_METHOD_ADD := e"add()"
   RETURN Self

    
METHOD getInstance_0() CLASS SqlConnectionPool_jstatics
        RETURN SqlConnectionPool_jcls():f_instance

    
METHOD jinit_SqlConnectionPool_0() CLASS SqlConnectionPool
   ::JObject:jinit_JObject_0()
   ::initFields_SqlConnectionPool()
   RETURN Self

    
METHOD get_1(l_url) CLASS SqlConnectionPool
   LOCAL l_connectionVector, l_stringBuffer, l_size, l_i, jvforN74152, l_sqlConnection
        IF ( Self:f_connectionHashMap == NIL )
            Self:f_connectionHashMap := Self:f_stdUtil:createHashMap_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
                Self:f_logUtil:putF_3( ( Self:f_FIRST_NEW_CONNECTION_CREATED + l_url ), Self, ::f_METHOD_GET )
            ENDIF
            RETURN DriverManager_jcls():getConnection_1( l_url )
        ELSE
            l_connectionVector := Self:f_connectionHashMap:get_1( l_url )
            IF ( l_connectionVector == NIL )
                l_connectionVector := BasicArrayListD():jinit_BasicArrayListD_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( Self:f_FIRST )
                    l_stringBuffer:append_1( Self:f_NEW_CONNECTION_FOR )
                    l_stringBuffer:append_1( l_url )
                    l_stringBuffer:append_1( Self:f_CREATED )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET )
                ENDIF
                RETURN DriverManager_jcls():getConnection_1( l_url )
            ELSEIF ( l_connectionVector:size_0() == 0 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_NEW_CONNECTION_FOR ):append_1( l_url ):append_1( Self:f_CREATED ):toString_0(), Self, ::f_METHOD_GET )
                ENDIF
                RETURN DriverManager_jcls():getConnection_1( l_url )
            ELSE
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_size := l_connectionVector:size_0()
                l_i := 0
                jvforN74152 := .T.
                DO WHILE IIF( jvforN74152, ( jvforN74152 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                    l_sqlConnection := l_connectionVector:get_1( l_i )
                    IF ( ! l_sqlConnection:isClosed_0() )
                        l_connectionVector:remove_1( l_sqlConnection )
                        Self:f_connectionHashMap:put_2( l_url, l_connectionVector )
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
                            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                            l_stringBuffer:append_1( Self:f_NUMBER_OF_SQL_CONNECTIONS_FOR )
                            l_stringBuffer:append_1( l_url )
                            l_stringBuffer:append_1( Self:f_IS )
                            l_stringBuffer:appendint_1( l_connectionVector:size_0() )
                            Self:f_logUtil:putF_3( ( ::f_NUMBER_OF_SQL_CONNECTION_VECTORS + JR_Str( Self:f_connectionHashMap:size_0() ) ), Self, Self:f_METHOD_GET )
                            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_METHOD_GET )
                        ENDIF
                        RETURN l_sqlConnection
                    ENDIF
                ENDDO
            ENDIF
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_NEW_CONNECTION_FOR )
            l_stringBuffer:append_1( l_url )
            l_stringBuffer:append_1( Self:f_CREATED )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_GET )
        ENDIF
        RETURN DriverManager_jcls():getConnection_1( l_url )

    
METHOD add_2(l_url, l_sqlConnection) CLASS SqlConnectionPool
   LOCAL l_connectionVector, l_stringBuffer
        IF ( ! l_sqlConnection:isClosed_0() )
            l_connectionVector := NIL
            IF ( Self:f_connectionHashMap == NIL )
                Self:f_connectionHashMap := Self:f_stdUtil:createHashMap_0()
                l_connectionVector := BasicArrayListD():jinit_BasicArrayListD_0()
                l_connectionVector:add_1( l_sqlConnection )
            ELSE
                l_connectionVector := Self:f_connectionHashMap:get_1( l_url )
                IF ( l_connectionVector == NIL )
                    l_connectionVector := BasicArrayListD():jinit_BasicArrayListD_0()
                ENDIF
                l_connectionVector:add_1( l_sqlConnection )
                Self:f_connectionHashMap:put_2( l_url, l_connectionVector )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( Self:f_NUMBER_OF_SQL_CONNECTIONS_FOR )
                l_stringBuffer:append_1( l_url )
                l_stringBuffer:append_1( Self:f_IS )
                l_stringBuffer:appendint_1( l_connectionVector:size_0() )
                Self:f_logUtil:putF_3( ( Self:f_NUMBER_OF_SQL_CONNECTION_VECTORS + JR_Str( Self:f_connectionHashMap:size_0() ) ), Self, Self:f_METHOD_ADD )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_METHOD_ADD )
            ENDIF
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGPOOL )
            Self:f_logUtil:putF_3( Self:f_CONNECTION_ALLREADY_CLOSED, Self, ::f_METHOD_ADD )
        ENDIF
    RETURN NIL



