// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS StoreTagWorkFlowHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_storeWorkFlowInterface
   METHOD initFields_StoreTagWorkFlowHelper()
   METHOD jinit_StoreTagWorkFlowHelper_2(l_hashMap, l_pageContext)
   METHOD process_0()
ENDCLASS

CREATE CLASS StoreTagWorkFlowHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreTagWorkFlowHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreTagWorkFlowHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreTagWorkFlowHelper_jstatics
   RETURN Self

METHOD initFields_StoreTagWorkFlowHelper() CLASS StoreTagWorkFlowHelper
   StoreTagWorkFlowHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreTagWorkFlowHelper_2(l_hashMap, l_pageContext) CLASS StoreTagWorkFlowHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_StoreTagWorkFlowHelper()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
            Self:f_logUtil:putF_3( ( e"Properties: " + l_hashMap:toString_0() ), Self, e"StoreTagWorkFlowHelper()" )
        ENDIF
        Self:f_storeWorkFlowInterface := StoreTagWorkFlowFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_hashMap, l_pageContext )
   RETURN Self

    
METHOD process_0() CLASS StoreTagWorkFlowHelper
   LOCAL jvrv, jvx := "", jvcN69624, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( e"Process", Self, Self:f_commonStrings:f_PROCESS )
            ENDIF
            jvrv := Self:f_storeWorkFlowInterface:process_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69624
            IF ValType( jvcN69624 ) != "C"
                jvcN69624 := JR_Caught( jvcN69624 )
                IF JR_InstanceOf( jvcN69624, "Exception" )
                l_e := jvcN69624
            l_error := e"Failed to process workflow: "
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69624 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



