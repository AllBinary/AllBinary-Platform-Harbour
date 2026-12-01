// Generated Code Do Not Modify
// package workflows.template.data
#include "hbclass.ch"

CREATE CLASS BasicWorkFlow INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_validationDomNodeInterface
   VAR f_propertiesHashMap
   VAR f_pageContext
   METHOD initFields_BasicWorkFlow()
   METHOD jifaces()
   METHOD jinit_BasicWorkFlow_2(l_propertiesHashMap, l_pageContext)
   METHOD getName_0()
   METHOD getPropertiesHashMap_0()
   METHOD getPageContext_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS BasicWorkFlow_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWorkFlow_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWorkFlow_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWorkFlow_jstatics
   RETURN Self

METHOD initFields_BasicWorkFlow() CLASS BasicWorkFlow
   BasicWorkFlow_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicWorkFlow
   RETURN " WorkFlowInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicWorkFlow_2(l_propertiesHashMap, l_pageContext) CLASS BasicWorkFlow
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWorkFlow()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_WORKFLOW )
            Self:f_logUtil:putF_3( ( e"Properties: " + l_propertiesHashMap:toString_0() ), Self, e"BasicWorkFlow()" )
        ENDIF
        Self:f_propertiesHashMap := l_propertiesHashMap
        Self:f_pageContext := l_pageContext
        Self:f_validationDomNodeInterface := TransformFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_propertiesHashMap, l_pageContext )
   RETURN Self

    
METHOD getName_0() CLASS BasicWorkFlow
        RETURN ::getPropertiesHashMap_0():get_1( WorkFlowData_jcls():getInstance_0():f_NAME )

    
METHOD getPropertiesHashMap_0() CLASS BasicWorkFlow
        RETURN Self:f_propertiesHashMap

    
METHOD getPageContext_0() CLASS BasicWorkFlow
        RETURN Self:f_pageContext

    
METHOD process_0() CLASS BasicWorkFlow
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_WORKFLOW )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_PROCESS )
        ENDIF
        IF Self:f_validationDomNodeInterface:isValid_0():booleanValue_0()
            Self:f_pageContext:getOut_0():print_1( Self:f_validationDomNodeInterface:view_0() )
            RETURN Integer_jcls():valueOf_1( TagSupport_jcls():f_EVAL_BODY_INCLUDE )
        ELSE
            Self:f_pageContext:getOut_0():print_1( Self:f_validationDomNodeInterface:validationInfo_0() )
            RETURN Integer_jcls():valueOf_1( TagSupport_jcls():f_SKIP_BODY )
        ENDIF
    RETURN NIL



