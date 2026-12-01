// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS ModifyTag INHERIT HelperTag
   VAR f_logUtil
   METHOD initFields_ModifyTag()
   METHOD jinit_ModifyTag_1(l_tagHelperFactoryInterface)
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ModifyTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ModifyTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModifyTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModifyTag_jstatics
   RETURN Self

METHOD initFields_ModifyTag() CLASS ModifyTag
   ModifyTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ModifyTag_1(l_tagHelperFactoryInterface) CLASS ModifyTag
        ::HelperTag:jinit_HelperTag_1( l_tagHelperFactoryInterface )
        ::initFields_ModifyTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD insert_0() CLASS ModifyTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN69703, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_helperClass:getMethod_2( e"insert", NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69703
            IF ValType( jvcN69703 ) != "C"
                jvcN69703 := JR_Caught( jvcN69703 )
                IF JR_InstanceOf( jvcN69703, "Exception" )
                l_e := jvcN69703
            l_error := e"Failed to insert"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69703 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS ModifyTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70135, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_delete_0, NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70135
            IF ValType( jvcN70135 ) != "C"
                jvcN70135 := JR_Caught( jvcN70135 )
                IF JR_InstanceOf( jvcN70135, "Exception" )
                l_e := jvcN70135
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70135 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS ModifyTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70579, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_helperClass:getMethod_2( e"update", NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70579
            IF ValType( jvcN70579 ) != "C"
                jvcN70579 := JR_Caught( jvcN70579 )
                IF JR_InstanceOf( jvcN70579, "Exception" )
                l_e := jvcN70579
            l_error := e"Failed to update"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70579 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS ModifyTag
   LOCAL l_request, l_stringBuffer, l_commonStrings, l_output, jvrv, jvx := "", jvcN71011, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                l_request := Self:f_pageContext:getRequest_0()
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Command: " )
                l_stringBuffer:append_1( ::getCommand_0() )
                l_stringBuffer:append_1( e" Request URI: " )
                l_stringBuffer:append_1( l_request:getRequestURI_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            ENDIF
            IF ( ::getCommand_0() != NIL )
                ::setHelper_0()
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                IF ( ::getCommand_0():compareTo_1( l_commonStrings:f_INSERT ) == 0 )
                    l_output := ::insert_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                        Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                    ENDIF
                ELSEIF ( ::getCommand_0():compareTo_1( l_commonStrings:f_DELETE_6 ) == 0 )
                    l_output := ::delete_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                        Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                    ENDIF
                ELSEIF ( ::getCommand_0():compareTo_1( l_commonStrings:f_UPDATE ) == 0 )
                    l_output := ::update_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                        Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := Self:f_EVAL_BODY_INCLUDE
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71011
            IF ValType( jvcN71011 ) != "C"
                jvcN71011 := JR_Caught( jvcN71011 )
                IF JR_InstanceOf( jvcN71011, "LicensingException" )
                l_e := jvcN71011
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ModifyTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71011, "Exception" )
                l_e := jvcN71011
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ModifyTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71011 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



