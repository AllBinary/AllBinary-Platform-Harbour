// Generated Code Do Not Modify
// package org.allbinary.business.quoterequest
#include "hbclass.ch"

CREATE CLASS QuoteRequestData INHERIT JObject
   VAR f_ID
   VAR f_PROJECT_INFO
   VAR f_CUSTOMER_COMMENTS
   VAR f_BUDGET
   VAR f_TIMEFRAME
   VAR f_COMMENTS
   METHOD initFields_QuoteRequestData()
   METHOD jinit_QuoteRequestData_0()
ENDCLASS

CREATE CLASS QuoteRequestData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION QuoteRequestData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestData_jstatics
    ::f_instance := QuoteRequestData():jinit_QuoteRequestData_0()
   RETURN Self

METHOD initFields_QuoteRequestData() CLASS QuoteRequestData
   QuoteRequestData_jcls()
    ::f_ID := e"QUOTEREQUEST_ID"
    ::f_PROJECT_INFO := e"QUOTEREQUEST_PROJECT_INFO"
    ::f_CUSTOMER_COMMENTS := e"QUOTEREQUEST_CUSTOMER_COMMENTS"
    ::f_BUDGET := e"QUOTEREQUEST_BUDGET"
    ::f_TIMEFRAME := e"QUOTEREQUEST_TIMEFRAME"
    ::f_COMMENTS := e"QUOTEREQUEST_COMMENTS"
   RETURN Self

    
METHOD getInstance_0() CLASS QuoteRequestData_jstatics
        RETURN QuoteRequestData_jcls():f_instance

    
METHOD jinit_QuoteRequestData_0() CLASS QuoteRequestData
   ::JObject:jinit_JObject_0()
   ::initFields_QuoteRequestData()
   RETURN Self



