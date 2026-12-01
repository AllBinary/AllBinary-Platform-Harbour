// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS RequestWorkFlowFactory INHERIT JObject
   METHOD initFields_RequestWorkFlowFactory()
   METHOD jinit_RequestWorkFlowFactory_0()
ENDCLASS

CREATE CLASS RequestWorkFlowFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_4(l_request, l_response, l_servletConfig, l_servletContext)
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

FUNCTION RequestWorkFlowFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RequestWorkFlowFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RequestWorkFlowFactory_jstatics
   RETURN Self

METHOD initFields_RequestWorkFlowFactory() CLASS RequestWorkFlowFactory
   RequestWorkFlowFactory_jcls()
   RETURN Self

    
METHOD jinit_RequestWorkFlowFactory_0() CLASS RequestWorkFlowFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RequestWorkFlowFactory()
   RETURN Self

    
METHOD getInstance_4(l_request, l_response, l_servletConfig, l_servletContext) CLASS RequestWorkFlowFactory_jstatics
   LOCAL l_httpRequest, l_requestCommand, l_index, l_storeName, l_requestName
        l_httpRequest := l_request
        l_requestCommand := l_httpRequest:getPathInfo_0()
        l_index := l_requestCommand:indexOf_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_storeName := l_requestCommand:substring_2( 0, l_index )
        l_requestName := l_requestCommand:substring_2( l_index, l_requestCommand:length_0() )
        RETURN WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( l_requestName, l_storeName )

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS RequestWorkFlowFactory_jstatics
   LOCAL l_workFlowName, l_weblisketSession, l_storeName
        l_workFlowName := l_pageContext:getRequest_0():getParameter_1( WorkFlowData_jcls():getInstance_0():f_NAME )
        l_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        l_storeName := l_weblisketSession:getStoreName_0()
        RETURN WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( l_workFlowName, l_storeName )



