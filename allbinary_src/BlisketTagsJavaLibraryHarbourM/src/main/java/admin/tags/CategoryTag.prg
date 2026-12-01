// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS CategoryTag INHERIT TableTag
   VAR f_logUtil
   VAR f_xsl
   METHOD initFields_CategoryTag()
   METHOD jinit_CategoryTag_0()
   METHOD setXsl_1(l_value)
   METHOD viewCategory_0()
   METHOD viewCategories_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS CategoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryTag_jstatics
   RETURN Self

METHOD initFields_CategoryTag() CLASS CategoryTag
   CategoryTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CategoryTag_0() CLASS CategoryTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_CategoryTag()
        ::setTagHelperFactory_1( CategoryHelperFactory():jinit_CategoryHelperFactory_0() )
        ::setTagRequestHelperFactory_1( CategoryRequestHelperFactory():jinit_CategoryRequestHelperFactory_0() )
   RETURN Self

    
METHOD setXsl_1(l_value) CLASS CategoryTag
        Self:f_xsl := l_value
    RETURN NIL

    
METHOD viewCategory_0() CLASS CategoryTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70200, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := CategoryRequestHelperFactory():jinit_CategoryRequestHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"viewCategory", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70200
            IF ValType( jvcN70200 ) != "C"
                jvcN70200 := JR_Caught( jvcN70200 )
                IF JR_InstanceOf( jvcN70200, "LicensingException" )
                l_e := jvcN70200
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70200, "Exception" )
                l_e := jvcN70200
            l_error := e"Failed to view a Category"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"viewCategory()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70200 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD viewCategories_0() CLASS CategoryTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70738, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := CategoryRequestHelperFactory():jinit_CategoryRequestHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"viewCategories", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70738
            IF ValType( jvcN70738 ) != "C"
                jvcN70738 := JR_Caught( jvcN70738 )
                IF JR_InstanceOf( jvcN70738, "LicensingException" )
                l_e := jvcN70738
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70738, "Exception" )
                l_e := jvcN70738
            l_error := e"Failed to view a Categories"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"viewCategories()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70738 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS CategoryTag
   LOCAL l_output, jvrv, jvx := "", jvcN71276, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_TEMPLATEFILENAME, Self:f_xsl )
                    IF ( ::getCommand_0():compareTo_1( CategoryData_jcls():getInstance_0():f_VIEW ) == 0 )
                        l_output := ::viewCategory_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            ::f_pageContext:getOut_0():print_1( l_output )
                        ENDIF
                    ELSEIF ( ::getCommand_0():compareTo_1( CategoryData_jcls():getInstance_0():f_VIEW ) == 0 )
                        l_output := ::viewCategories_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            ::f_pageContext:getOut_0():print_1( l_output )
                        ENDIF
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "CategoryTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71276
            IF ValType( jvcN71276 ) != "C"
                jvcN71276 := JR_Caught( jvcN71276 )
                IF JR_InstanceOf( jvcN71276, "LicensingException" )
                l_e := jvcN71276
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "CategoryTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71276, "Exception" )
                l_e := jvcN71276
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "CategoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71276 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



