// Generated Code Do Not Modify
// package tags.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventoryTag INHERIT StoreValidationTransformTag
   VAR f_logUtil
   METHOD initFields_InventoryTag()
   METHOD jinit_InventoryTag_0()
   METHOD search_0()
   METHOD viewSummary_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS InventoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryTag_jstatics
   RETURN Self

METHOD initFields_InventoryTag() CLASS InventoryTag
   InventoryTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InventoryTag_0() CLASS InventoryTag
        ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0(  )
        ::initFields_InventoryTag()
   RETURN Self

    
METHOD search_0() CLASS InventoryTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvcN70478, l_e, l_error, jvcN70967, l_e2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := InventoryHelperFactory():jinit_InventoryHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"search", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            ::f_pageContext:getOut_0():print_1( l_result )
        RECOVER USING jvcN70478
            IF ValType( jvcN70478 ) != "C"
                jvcN70478 := JR_Caught( jvcN70478 )
                IF JR_InstanceOf( jvcN70478, "LicensingException" )
                l_e := jvcN70478
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70478, "Exception" )
                l_e := jvcN70478
            l_error := e"Failed to search Inventory by keyword"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"search()", l_e )
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::f_pageContext:getOut_0():print_1( ( l_error + e"<br>" ) )
                ::f_pageContext:getOut_0():print_1( ( ( e"Exception: " + JR_Str( l_e ) ) + e"<br>" ) )
            RECOVER USING jvcN70967
                IF ValType( jvcN70967 ) != "C"
                    jvcN70967 := JR_Caught( jvcN70967 )
                    IF JR_InstanceOf( jvcN70967, "Exception" )
                    l_e2 := jvcN70967
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                    Self:f_logUtil:put_4( e"Exception in Exception Handling", Self, e"search()", l_e )
                ENDIF
                    ELSE
                        Break( jvcN70967 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN70478 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD viewSummary_0() CLASS InventoryTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvcN71280, l_e, l_error, jvcN71769, l_e2
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := InventoryHelperFactory():jinit_InventoryHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"viewSummary", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            ::f_pageContext:getOut_0():print_1( l_result )
        RECOVER USING jvcN71280
            IF ValType( jvcN71280 ) != "C"
                jvcN71280 := JR_Caught( jvcN71280 )
                IF JR_InstanceOf( jvcN71280, "LicensingException" )
                l_e := jvcN71280
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71280, "Exception" )
                l_e := jvcN71280
            l_error := e"Failed to View Summary"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"viewSummary()", l_e )
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::f_pageContext:getOut_0():print_1( ( l_error + e"<br>" ) )
                ::f_pageContext:getOut_0():print_1( ( ( e"Exception: " + JR_Str( l_e ) ) + e"<br>" ) )
            RECOVER USING jvcN71769
                IF ValType( jvcN71769 ) != "C"
                    jvcN71769 := JR_Caught( jvcN71769 )
                    IF JR_InstanceOf( jvcN71769, "Exception" )
                    l_e2 := jvcN71769
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                    Self:f_logUtil:put_4( e"Exception in Exception Handling", Self, e"viewSummary())", l_e )
                ENDIF
                    ELSE
                        Break( jvcN71769 )
                    ENDIF
                ENDIF
            END SEQUENCE
                ELSE
                    Break( jvcN71280 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doStartTag_0() CLASS InventoryTag
   LOCAL jvrv, jvx := "", jvcN72082, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_SEARCH ) == 0 )
                    ::setName_1( e"Basic Search Inventory View" )
                    ::setObjectFile_1( e"views.generic.inventory.AutoSearchValidationInventoryView" )
                    ::search_0()
                    jvrv := JR_GetStatic( "InventoryTag", "f_EVAL_BODY_INCLUDE" )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEWSUMMARY ) == 0 )
                    ::setName_1( e"Basic Inventory View" )
                    ::setObjectFile_1( e"views.generic.inventory.AutoValidationInventoryView" )
                    ::viewSummary_0()
                    jvrv := JR_GetStatic( "InventoryTag", "f_EVAL_BODY_INCLUDE" )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Basic Inventory View" )
                    ::setObjectFile_1( e"views.generic.inventory.AutoValidationInventoryView" )
                    jvrv := ::StoreValidationTransformTag:doStartTag_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN72082
            IF ValType( jvcN72082 ) != "C"
                jvcN72082 := JR_Caught( jvcN72082 )
                IF JR_InstanceOf( jvcN72082, "LicensingException" )
                l_e := jvcN72082
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "InventoryTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN72082, "Exception" )
                l_e := jvcN72082
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "InventoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN72082 )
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
    RETURN NIL



