// Generated Code Do Not Modify
// package tags.workflow.processing.basic
#include "hbclass.ch"

CREATE CLASS BasicWorkFlowTag INHERIT StoreWorkFlowTag
   VAR f_logUtil
   METHOD initFields_BasicWorkFlowTag()
   METHOD jinit_BasicWorkFlowTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS BasicWorkFlowTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWorkFlowTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWorkFlowTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWorkFlowTag_jstatics
   RETURN Self

METHOD initFields_BasicWorkFlowTag() CLASS BasicWorkFlowTag
   BasicWorkFlowTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicWorkFlowTag_0() CLASS BasicWorkFlowTag
   ::StoreWorkFlowTag:jinit_StoreWorkFlowTag_0()
   ::initFields_BasicWorkFlowTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD doStartTag_0() CLASS BasicWorkFlowTag
   LOCAL jvrv, jvx := "", jvcN68711, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            ::getPropertiesHashMap_0():put_2( DynamicObjectData_jcls():f_NAME, e"workflows.template.data.BasicStoreWorkFlow" )
            jvrv := ::StoreWorkFlowTag:doStartTag_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68711
            IF ValType( jvcN68711 ) != "C"
                jvcN68711 := JR_Caught( jvcN68711 )
                IF JR_InstanceOf( jvcN68711, "Exception" )
                l_e := jvcN68711
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BasicWorkFlowTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN68711 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



