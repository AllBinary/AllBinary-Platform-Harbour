// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontsHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   VAR f_commonPhoneStrings
   METHOD initFields_StoreFrontsHelper()
   METHOD jinit_StoreFrontsHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
   METHOD generateSelect_0()
ENDCLASS

CREATE CLASS StoreFrontsHelper_jstatics
   VAR f_CLASS INIT e"class"
   VAR f_TEXT INIT e"text"
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsHelper_jstatics
   RETURN Self

METHOD initFields_StoreFrontsHelper() CLASS StoreFrontsHelper
   StoreFrontsHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontsHelper_2(l_hashMap, l_pageContext) CLASS StoreFrontsHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_StoreFrontsHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS StoreFrontsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70765, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70765
            IF ValType( jvcN70765 ) != "C"
                jvcN70765 := JR_Caught( jvcN70765 )
                IF JR_InstanceOf( jvcN70765, "Exception" )
                l_e := jvcN70765
            l_error := e"Failed to drop storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70765 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS StoreFrontsHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71207, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71207
            IF ValType( jvcN71207 ) != "C"
                jvcN71207 := JR_Caught( jvcN71207 )
                IF JR_InstanceOf( jvcN71207, "Exception" )
                l_e := jvcN71207
            l_error := e"Failed to create new storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71207 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS StoreFrontsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN71616, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71616
            IF ValType( jvcN71616 ) != "C"
                jvcN71616 := JR_Caught( jvcN71616 )
                IF JR_InstanceOf( jvcN71616, "Exception" )
                l_e := jvcN71616
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71616 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS StoreFrontsHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72100, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72100
            IF ValType( jvcN72100 ) != "C"
                jvcN72100 := JR_Caught( jvcN72100 )
                IF JR_InstanceOf( jvcN72100, "Exception" )
                l_e := jvcN72100
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72100 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD generateSelect_0() CLASS StoreFrontsHelper
   LOCAL l_success, l_storeNamesVector, l_storeSelect, l_size, l_index, jvforN73059, l_storeName, jvrv, jvx := "", jvcN72707, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := CommonSeps_jcls():getInstance_0():f_SPACE
            l_storeNamesVector := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0():getStoreFrontNames_0()
            l_storeSelect := HtmlSelect():jinit_HtmlSelect_4( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_commonPhoneStrings:f_ONE, StoreFrontData_jcls():getInstance_0():f_SELECTSTORENAME, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_storeSelect:addAttribute_2( StoreFrontsHelper_jcls():f_CLASS, StoreFrontsHelper_jcls():f_TEXT )
            l_size := l_storeNamesVector:size_0()
            l_index := 0
            jvforN73059 := .T.
            DO WHILE IIF( jvforN73059, ( jvforN73059 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_storeName := l_storeNamesVector:get_1( l_index )
                l_storeSelect:addOption_1( l_storeName )
            ENDDO
            l_success := ( JR_Str( l_success ) + JR_Str( l_storeSelect ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"generateSelect()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72707
            IF ValType( jvcN72707 ) != "C"
                jvcN72707 := JR_Caught( jvcN72707 )
                IF JR_InstanceOf( jvcN72707, "Exception" )
                l_e := jvcN72707
            l_error := e"Failed to generate storefronts select"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"generateSelect()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72707 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



