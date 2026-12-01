// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_BasicGroupItemsHelper()
   METHOD jinit_BasicGroupItemsHelper_2(l_hashMap, l_pageContext)
   METHOD create_0()
   METHOD drop_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS BasicGroupItemsHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsHelper_jstatics
   RETURN Self

METHOD initFields_BasicGroupItemsHelper() CLASS BasicGroupItemsHelper
   BasicGroupItemsHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicGroupItemsHelper_2(l_hashMap, l_pageContext) CLASS BasicGroupItemsHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_BasicGroupItemsHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD create_0() CLASS BasicGroupItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN72023, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72023
            IF ValType( jvcN72023 ) != "C"
                jvcN72023 := JR_Caught( jvcN72023 )
                IF JR_InstanceOf( jvcN72023, "Exception" )
                l_e := jvcN72023
            l_error := e"Failed to create table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72023 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS BasicGroupItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN72435, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72435
            IF ValType( jvcN72435 ) != "C"
                jvcN72435 := JR_Caught( jvcN72435 )
                IF JR_InstanceOf( jvcN72435, "Exception" )
                l_e := jvcN72435
            l_error := e"Failed to drop pricing tables"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72435 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS BasicGroupItemsHelper
   LOCAL l_success, l_basicGroupItemsEntity, l_result, jvrv, jvx := "", jvcN72877, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_basicGroupItemsEntity := BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0()
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( l_basicGroupItemsEntity, Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72877
            IF ValType( jvcN72877 ) != "C"
                jvcN72877 := JR_Caught( jvcN72877 )
                IF JR_InstanceOf( jvcN72877, "Exception" )
                l_e := jvcN72877
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72877 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS BasicGroupItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN73406, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( BasicGroupItemsEntityFactory_jcls():getInstance_0():getBasicGroupItemsEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73406
            IF ValType( jvcN73406 ) != "C"
                jvcN73406 := JR_Caught( jvcN73406 )
                IF JR_InstanceOf( jvcN73406, "Exception" )
                l_e := jvcN73406
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73406 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



