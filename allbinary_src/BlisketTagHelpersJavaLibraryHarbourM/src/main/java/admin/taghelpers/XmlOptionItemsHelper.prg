// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_XmlOptionItemsHelper()
   METHOD jinit_XmlOptionItemsHelper_2(l_hashMap, l_pageContext)
   METHOD create_0()
   METHOD drop_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS XmlOptionItemsHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsHelper_jstatics
   RETURN Self

METHOD initFields_XmlOptionItemsHelper() CLASS XmlOptionItemsHelper
   XmlOptionItemsHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_XmlOptionItemsHelper_2(l_hashMap, l_pageContext) CLASS XmlOptionItemsHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_XmlOptionItemsHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD create_0() CLASS XmlOptionItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69852, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69852
            IF ValType( jvcN69852 ) != "C"
                jvcN69852 := JR_Caught( jvcN69852 )
                IF JR_InstanceOf( jvcN69852, "Exception" )
                l_e := jvcN69852
            l_error := e"Failed to create table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69852 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS XmlOptionItemsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70264, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70264
            IF ValType( jvcN70264 ) != "C"
                jvcN70264 := JR_Caught( jvcN70264 )
                IF JR_InstanceOf( jvcN70264, "Exception" )
                l_e := jvcN70264
            l_error := e"Failed to drop pricing tables"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70264 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS XmlOptionItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70706, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0(), ::f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70706
            IF ValType( jvcN70706 ) != "C"
                jvcN70706 := JR_Caught( jvcN70706 )
                IF JR_InstanceOf( jvcN70706, "Exception" )
                l_e := jvcN70706
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70706 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS XmlOptionItemsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71190, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( XmlOptionItemsEntityFactory_jcls():getInstance_0():getXmlOptionItemsEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71190
            IF ValType( jvcN71190 ) != "C"
                jvcN71190 := JR_Caught( jvcN71190 )
                IF JR_InstanceOf( jvcN71190, "Exception" )
                l_e := jvcN71190
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71190 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



