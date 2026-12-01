// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS StoreWorkFlowTag INHERIT HelperTag
   VAR f_logUtil
   VAR f_viewName
   VAR f_viewFile
   METHOD initFields_StoreWorkFlowTag()
   METHOD jinit_StoreWorkFlowTag_0()
   METHOD setName_1(l_value)
   METHOD process_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS StoreWorkFlowTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreWorkFlowTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreWorkFlowTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreWorkFlowTag_jstatics
   RETURN Self

METHOD initFields_StoreWorkFlowTag() CLASS StoreWorkFlowTag
   StoreWorkFlowTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreWorkFlowTag_0() CLASS StoreWorkFlowTag
        ::HelperTag:jinit_HelperTag_1( StoreTagWorkFlowHelperFactory():jinit_StoreTagWorkFlowHelperFactory_0() )
        ::initFields_StoreWorkFlowTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD setName_1(l_value) CLASS StoreWorkFlowTag
        Self:f_viewName := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_NAME, Self:f_viewName )
    RETURN NIL

    
METHOD process_0() CLASS StoreWorkFlowTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70109, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_PROCESS )
            ENDIF
            l_helperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_PROCESS, NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result:intValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70109
            IF ValType( jvcN70109 ) != "C"
                jvcN70109 := JR_Caught( jvcN70109 )
                IF JR_InstanceOf( jvcN70109, "Exception" )
                l_e := jvcN70109
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70109 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS StoreWorkFlowTag
   LOCAL jvrv, jvx := "", jvcN70674, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            ::setHelper_0()
            jvrv := ::process_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70674
            IF ValType( jvcN70674 ) != "C"
                jvcN70674 := JR_Caught( jvcN70674 )
                IF JR_InstanceOf( jvcN70674, "LicensingException" )
                l_e := jvcN70674
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreWorkFlowTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN70674, "Exception" )
                l_e := jvcN70674
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreWorkFlowTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70674 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



