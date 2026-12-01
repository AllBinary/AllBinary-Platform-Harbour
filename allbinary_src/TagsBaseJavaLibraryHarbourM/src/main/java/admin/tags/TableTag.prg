// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS TableTag INHERIT PropertiesTag
   VAR f_logUtil
   VAR f_enabled
   VAR f_tagHelperFactoryInterface
   VAR f_tagRequestHelperFactoryInterface
   VAR f_requestObject
   VAR f_current
   VAR f_total
   METHOD initFields_TableTag()
   METHOD jinit_TableTag_0()
   METHOD setIsSelected_1(l_enabled)
   METHOD isEnabled_0()
   METHOD setTagHelperFactory_1(l_tagHelperFactoryInterface)
   METHOD getTagHelperFactoryInterface_0()
   METHOD setTagRequestHelperFactory_1(l_tagHelperFactoryInterface)
   METHOD getTagRequestHelperFactoryInterface_0()
   METHOD setCurrent_1(l_current)
   METHOD getCurrent_0()
   METHOD setTotal_1(l_total)
   METHOD getTotal_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS TableTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TableTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TableTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TableTag_jstatics
   RETURN Self

METHOD initFields_TableTag() CLASS TableTag
   TableTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TableTag_0() CLASS TableTag
   ::PropertiesTag:jinit_PropertiesTag_0()
   ::initFields_TableTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD setIsSelected_1(l_enabled) CLASS TableTag
        Self:f_enabled := l_enabled
    RETURN NIL

    
METHOD isEnabled_0() CLASS TableTag
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_enabled ) )
            IF ( BooleanUtil_jcls():getInstance_0():getFromString_1( Self:f_enabled ) .OR. ( Self:f_enabled:compareTo_1( e"on" ) == 0 ) )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD setTagHelperFactory_1(l_tagHelperFactoryInterface) CLASS TableTag
        Self:f_tagHelperFactoryInterface := l_tagHelperFactoryInterface
    RETURN NIL

    
METHOD getTagHelperFactoryInterface_0() CLASS TableTag
        RETURN Self:f_tagHelperFactoryInterface

    
METHOD setTagRequestHelperFactory_1(l_tagHelperFactoryInterface) CLASS TableTag
        Self:f_tagRequestHelperFactoryInterface := l_tagHelperFactoryInterface
    RETURN NIL

    
METHOD getTagRequestHelperFactoryInterface_0() CLASS TableTag
        RETURN Self:f_tagRequestHelperFactoryInterface

    
METHOD setCurrent_1(l_current) CLASS TableTag
        Self:f_current := l_current
    RETURN NIL

    
METHOD getCurrent_0() CLASS TableTag
        RETURN Self:f_current

    
METHOD setTotal_1(l_total) CLASS TableTag
        Self:f_total := l_total
    RETURN NIL

    
METHOD getTotal_0() CLASS TableTag
        RETURN Self:f_total

    
METHOD drop_0() CLASS TableTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN71768, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"drop", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71768
            IF ValType( jvcN71768 ) != "C"
                jvcN71768 := JR_Caught( jvcN71768 )
                IF JR_InstanceOf( jvcN71768, "Exception" )
                l_e := jvcN71768
            l_error := e"Failed to drop table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71768 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS TableTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN72284, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"create", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72284
            IF ValType( jvcN72284 ) != "C"
                jvcN72284 := JR_Caught( jvcN72284 )
                IF JR_InstanceOf( jvcN72284, "Exception" )
                l_e := jvcN72284
            l_error := e"Failed to create table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72284 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS TableTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN72785, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"restore", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72785
            IF ValType( jvcN72785 ) != "C"
                jvcN72785 := JR_Caught( jvcN72785 )
                IF JR_InstanceOf( jvcN72785, "Exception" )
                l_e := jvcN72785
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72785 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS TableTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN73286, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ::getTagHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"backup", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73286
            IF ValType( jvcN73286 ) != "C"
                jvcN73286 := JR_Caught( jvcN73286 )
                IF JR_InstanceOf( jvcN73286, "Exception" )
                l_e := jvcN73286
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73286 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS TableTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN73787, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( Self:f_requestObject )
            l_method := l_helperClass:getMethod_2( e"insert", NIL )
            l_result := l_method:invoke_2( Self:f_requestObject, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73787
            IF ValType( jvcN73787 ) != "C"
                jvcN73787 := JR_Caught( jvcN73787 )
                IF JR_InstanceOf( jvcN73787, "Exception" )
                l_e := jvcN73787
            l_error := e"Failed to insert"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73787 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS TableTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN74219, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( Self:f_requestObject )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_delete, NIL )
            l_result := l_method:invoke_2( Self:f_requestObject, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74219
            IF ValType( jvcN74219 ) != "C"
                jvcN74219 := JR_Caught( jvcN74219 )
                IF JR_InstanceOf( jvcN74219, "Exception" )
                l_e := jvcN74219
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74219 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS TableTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN74663, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( Self:f_requestObject )
            l_method := l_helperClass:getMethod_2( e"update", NIL )
            l_result := l_method:invoke_2( Self:f_requestObject, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74663
            IF ValType( jvcN74663 ) != "C"
                jvcN74663 := JR_Caught( jvcN74663 )
                IF JR_InstanceOf( jvcN74663, "Exception" )
                l_e := jvcN74663
            l_error := e"Failed to update"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74663 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS TableTag
   LOCAL l_request, l_stringBuffer, l_output, jvrv, jvx := "", jvcN75099, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                l_request := Self:f_pageContext:getRequest_0()
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"TableTag Helper: " )
                l_stringBuffer:append_1( JR_GetClass( ::getTagHelperFactoryInterface_0() ):getName_0() )
                l_stringBuffer:append_1( e" Request URI: " )
                l_stringBuffer:append_1( l_request:getRequestURI_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF ( ::getTagRequestHelperFactoryInterface_0() != NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                    Self:f_logUtil:putF_3( ( e"TableTag RequestHelper: " + JR_GetClass( ::getTagRequestHelperFactoryInterface_0() ):getName_0() ), Self, Self:f_tagStrings:f_DO_START_TAG )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                    Self:f_logUtil:putF_3( e"TableTag RequestHelper: null", Self, Self:f_tagStrings:f_DO_START_TAG )
                ENDIF
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( ( e"TableTag this.getCommand(): " + JR_Str( ::getCommand_0() ) ), Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    IF ( ( ( ( ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( SqlStrings_jcls():getInstance_0():f_INSERT_INTO ) == 0 ) ) .OR. ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_DELETE ) == 0 ) ) .OR. ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_UPDATE ) == 0 ) ) .OR. ( ::getCommand_0():compareTo_1( SqlStrings_jcls():getInstance_0():f_UPDATE ) == 0 ) )
                        Self:f_requestObject := ::getTagRequestHelperFactoryInterface_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
                    ENDIF
                    IF ( ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( SqlStrings_jcls():getInstance_0():f_INSERT_INTO ) == 0 ) )
                        ::insert_0()
                    ELSEIF ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_DELETE ) == 0 )
                        ::delete_0()
                    ELSEIF ( ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_UPDATE ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( SqlStrings_jcls():getInstance_0():f_UPDATE ) == 0 ) )
                        ::update_0()
                    ENDIF
                    IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_BACKUP ) == 0 )
                        l_output := ::backup_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                        jvrv := JR_GetStatic( "TableTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_RESTORE ) == 0 )
                        ::getPropertiesHashMap_0():put_2( e"current", ::getCurrent_0() )
                        ::getPropertiesHashMap_0():put_2( e"total", ::getTotal_0() )
                        l_output := ::restore_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                        jvrv := JR_GetStatic( "TableTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSEIF ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_DROP ) == 0 )
                        l_output := ::drop_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                        jvrv := JR_GetStatic( "TableTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSEIF ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_CREATE ) == 0 )
                        l_output := ::create_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                        jvrv := JR_GetStatic( "TableTag", "f_SKIP_BODY" )
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSEIF ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_INSERT ) == 0 )
                        l_output := ::insert_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                    ELSEIF ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_DELETE ) == 0 )
                        l_output := ::delete_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                    ELSEIF ( ::getCommand_0():compareTo_1( ::f_commonStrings:f_UPDATE ) == 0 )
                        l_output := ::update_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "TableTag", "f_EVAL_BODY_INCLUDE" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75099
            IF ValType( jvcN75099 ) != "C"
                jvcN75099 := JR_Caught( jvcN75099 )
                IF JR_InstanceOf( jvcN75099, "LicensingException" )
                l_e := jvcN75099
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TableTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN75099, "Exception" )
                l_e := jvcN75099
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TableTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN75099 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



