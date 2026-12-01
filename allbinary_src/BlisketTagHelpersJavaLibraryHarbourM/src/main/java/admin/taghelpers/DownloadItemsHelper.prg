// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS DownloadItemsHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_DownloadItemsHelper()
   METHOD jinit_DownloadItemsHelper_2(l_hashMap, l_pageContext)
   METHOD create_0()
   METHOD drop_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS DownloadItemsHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsHelper_jstatics
   RETURN Self

METHOD initFields_DownloadItemsHelper() CLASS DownloadItemsHelper
   DownloadItemsHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DownloadItemsHelper_2(l_hashMap, l_pageContext) CLASS DownloadItemsHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_DownloadItemsHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD create_0() CLASS DownloadItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69864, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69864
            IF ValType( jvcN69864 ) != "C"
                jvcN69864 := JR_Caught( jvcN69864 )
                IF JR_InstanceOf( jvcN69864, "Exception" )
                l_e := jvcN69864
            l_error := e"Failed to create table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69864 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS DownloadItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70276, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70276
            IF ValType( jvcN70276 ) != "C"
                jvcN70276 := JR_Caught( jvcN70276 )
                IF JR_InstanceOf( jvcN70276, "Exception" )
                l_e := jvcN70276
            l_error := e"Failed to drop pricing tables"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70276 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS DownloadItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70718, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70718
            IF ValType( jvcN70718 ) != "C"
                jvcN70718 := JR_Caught( jvcN70718 )
                IF JR_InstanceOf( jvcN70718, "Exception" )
                l_e := jvcN70718
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70718 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS DownloadItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71205, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71205
            IF ValType( jvcN71205 ) != "C"
                jvcN71205 := JR_Caught( jvcN71205 )
                IF JR_InstanceOf( jvcN71205, "Exception" )
                l_e := jvcN71205
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71205 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



