// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypeFactory INHERIT JObject
   VAR f_NO_DESCRIPTION
   VAR f_AUTHENTICATION
   VAR f_AUTHENTICATIONERROR
   VAR f_CATEGORY
   VAR f_CATEGORYERROR
   VAR f_CRYPT
   VAR f_CRYPTERROR
   VAR f_EMAILLOGGING
   VAR f_EMAILLOGGINGERROR
   VAR f_ENTITYFACTORYERROR
   VAR f_NETBEANS_MODULE
   VAR f_NETBEANS_MODULE_ERROR
   VAR f_FACTORYERROR
   VAR f_FILE
   VAR f_FILEERROR
   VAR f_HTTP
   VAR f_HTTPERROR
   VAR f_HTTPREQUEST
   VAR f_HTTPREQUESTERROR
   VAR f_IDLOGGING
   VAR f_JSPEXTRAOUTPUT
   VAR f_JSPTAGEXTRAOUTPUT
   VAR f_JSPTAG
   VAR f_JSPTAGERROR
   VAR f_LICENSING
   VAR f_LICENSINGERROR
   VAR f_LOADER
   VAR f_LOADERERROR
   VAR f_OS
   VAR f_OSERROR
   VAR f_PAYMENT
   VAR f_PAYMENTERROR
   VAR f_PRELOADER
   VAR f_PRELOADERERROR
   VAR f_PRODUCTSEARCHLOGGING
   VAR f_PRODUCTSEARCHLOGGINGERROR
   VAR f_SERVLET
   VAR f_SERVLETERROR
   VAR f_SHIPPINGERROR
   VAR f_SQLLOGGINGERROR
   VAR f_SQLLOGGING
   VAR f_SQLTAGS
   VAR f_SQLTAGSERROR
   VAR f_STYLE
   VAR f_STYLEERROR
   VAR f_TAGHELPER
   VAR f_TAGHELPERERROR
   VAR f_TAGHELPERFACTORY
   VAR f_TAGHELPERFACTORYERROR
   VAR f_TAX
   VAR f_TAXERROR
   VAR f_VALIDATION
   VAR f_VALIDATIONERROR
   VAR f_VIEW
   VAR f_VIEWERROR
   VAR f_VIEWFACTORYERROR
   VAR f_WORKFLOW
   VAR f_WORKFLOWERROR
   VAR f_XMLLOGGING
   VAR f_XMLLOGGINGERROR
   VAR f_XSLLOGGING
   VAR f_XSLLOGGINGERROR
   VAR f_REPLACE
   VAR f_REPLACE_INFO
   VAR f_REPLACEERROR
   VAR f_SQLLOGGINGPOOL
   VAR f_SQLLOGGINGPOOLERROR
   VAR f_STATICPAGEGENERATIONLOGGING
   VAR f_STATICPAGEGENERATIONLOGGINGERROR
   METHOD initFields_LogConfigTypeFactory()
   METHOD jinit_LogConfigTypeFactory_0()
ENDCLASS

CREATE CLASS LogConfigTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogConfigTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigTypeFactory_jstatics
    ::f_instance := LogConfigTypeFactory():jinit_LogConfigTypeFactory_0()
   RETURN Self

METHOD initFields_LogConfigTypeFactory() CLASS LogConfigTypeFactory
   LogConfigTypeFactory_jcls()
    ::f_NO_DESCRIPTION := e"No Description"
    ::f_AUTHENTICATION := LogConfigType():jinit_LogConfigType_2( e"Authentication", Self:f_NO_DESCRIPTION )
    ::f_AUTHENTICATIONERROR := LogConfigType():jinit_LogConfigType_2( e"Authentication Error", Self:f_NO_DESCRIPTION )
    ::f_CATEGORY := LogConfigType():jinit_LogConfigType_2( e"Category", Self:f_NO_DESCRIPTION )
    ::f_CATEGORYERROR := LogConfigType():jinit_LogConfigType_2( e"Category Error", Self:f_NO_DESCRIPTION )
    ::f_CRYPT := LogConfigType():jinit_LogConfigType_2( e"Crypt", Self:f_NO_DESCRIPTION )
    ::f_CRYPTERROR := LogConfigType():jinit_LogConfigType_2( e"Crypt Error", Self:f_NO_DESCRIPTION )
    ::f_EMAILLOGGING := LogConfigType():jinit_LogConfigType_2( e"Email", Self:f_NO_DESCRIPTION )
    ::f_EMAILLOGGINGERROR := LogConfigType():jinit_LogConfigType_2( e"Email Error", Self:f_NO_DESCRIPTION )
    ::f_ENTITYFACTORYERROR := LogConfigType():jinit_LogConfigType_2( e"Entity Factory Error", Self:f_NO_DESCRIPTION )
    ::f_NETBEANS_MODULE := LogConfigType():jinit_LogConfigType_2( e"NetBeans Module", Self:f_NO_DESCRIPTION )
    ::f_NETBEANS_MODULE_ERROR := LogConfigType():jinit_LogConfigType_2( e"NetBeans Module Error", Self:f_NO_DESCRIPTION )
    ::f_FACTORYERROR := LogConfigType():jinit_LogConfigType_2( e"General Factory Error", Self:f_NO_DESCRIPTION )
    ::f_FILE := LogConfigType():jinit_LogConfigType_2( e"File", Self:f_NO_DESCRIPTION )
    ::f_FILEERROR := LogConfigType():jinit_LogConfigType_2( e"File Error", Self:f_NO_DESCRIPTION )
    ::f_HTTP := LogConfigType():jinit_LogConfigType_2( e"HTTP", Self:f_NO_DESCRIPTION )
    ::f_HTTPERROR := LogConfigType():jinit_LogConfigType_2( e"HTTP Error", Self:f_NO_DESCRIPTION )
    ::f_HTTPREQUEST := LogConfigType():jinit_LogConfigType_2( e"Http Request", Self:f_NO_DESCRIPTION )
    ::f_HTTPREQUESTERROR := LogConfigType():jinit_LogConfigType_2( e"Http Request Error", Self:f_NO_DESCRIPTION )
    ::f_IDLOGGING := LogConfigType():jinit_LogConfigType_2( e"ID Logging", Self:f_NO_DESCRIPTION )
    ::f_JSPEXTRAOUTPUT := LogConfigType():jinit_LogConfigType_2( e"JSP Extra Output", Self:f_NO_DESCRIPTION )
    ::f_JSPTAGEXTRAOUTPUT := LogConfigType():jinit_LogConfigType_2( e"JSP Tag Extra Output", Self:f_NO_DESCRIPTION )
    ::f_JSPTAG := LogConfigType():jinit_LogConfigType_2( e"JSP Tag", Self:f_NO_DESCRIPTION )
    ::f_JSPTAGERROR := LogConfigType():jinit_LogConfigType_2( e"JSP Tag Error", Self:f_NO_DESCRIPTION )
    ::f_LICENSING := LogConfigType():jinit_LogConfigType_2( e"Licensing", Self:f_NO_DESCRIPTION )
    ::f_LICENSINGERROR := LogConfigType():jinit_LogConfigType_2( e"Licensing Error", Self:f_NO_DESCRIPTION )
    ::f_LOADER := LogConfigType():jinit_LogConfigType_2( e"Loader", Self:f_NO_DESCRIPTION )
    ::f_LOADERERROR := LogConfigType():jinit_LogConfigType_2( e"Loader Error", Self:f_NO_DESCRIPTION )
    ::f_OS := LogConfigType():jinit_LogConfigType_2( e"OS", Self:f_NO_DESCRIPTION )
    ::f_OSERROR := LogConfigType():jinit_LogConfigType_2( e"OS Error", Self:f_NO_DESCRIPTION )
    ::f_PAYMENT := LogConfigType():jinit_LogConfigType_2( e"Payment", Self:f_NO_DESCRIPTION )
    ::f_PAYMENTERROR := LogConfigType():jinit_LogConfigType_2( e"Payment Error", Self:f_NO_DESCRIPTION )
    ::f_PRELOADER := LogConfigType():jinit_LogConfigType_2( e"PreLoader", Self:f_NO_DESCRIPTION )
    ::f_PRELOADERERROR := LogConfigType():jinit_LogConfigType_2( e"PreLoader Error", Self:f_NO_DESCRIPTION )
    ::f_PRODUCTSEARCHLOGGING := LogConfigType():jinit_LogConfigType_2( e"Product Search Logging", Self:f_NO_DESCRIPTION )
    ::f_PRODUCTSEARCHLOGGINGERROR := LogConfigType():jinit_LogConfigType_2( e"Product Search Logging Error", Self:f_NO_DESCRIPTION )
    ::f_SERVLET := LogConfigType():jinit_LogConfigType_2( e"Servlet", Self:f_NO_DESCRIPTION )
    ::f_SERVLETERROR := LogConfigType():jinit_LogConfigType_2( e"Servlet Error", Self:f_NO_DESCRIPTION )
    ::f_SHIPPINGERROR := LogConfigType():jinit_LogConfigType_2( e"Shipping Error", Self:f_NO_DESCRIPTION )
    ::f_SQLLOGGINGERROR := LogConfigType():jinit_LogConfigType_2( e"SQL Error", Self:f_NO_DESCRIPTION )
    ::f_SQLLOGGING := LogConfigType():jinit_LogConfigType_2( e"SQL Logging", Self:f_NO_DESCRIPTION )
    ::f_SQLTAGS := LogConfigType():jinit_LogConfigType_2( e"SQL Tag Logging", Self:f_NO_DESCRIPTION )
    ::f_SQLTAGSERROR := LogConfigType():jinit_LogConfigType_2( e"SQL Tag Error", Self:f_NO_DESCRIPTION )
    ::f_STYLE := LogConfigType():jinit_LogConfigType_2( e"Style", Self:f_NO_DESCRIPTION )
    ::f_STYLEERROR := LogConfigType():jinit_LogConfigType_2( e"Style Error", Self:f_NO_DESCRIPTION )
    ::f_TAGHELPER := LogConfigType():jinit_LogConfigType_2( e"Tag Helper", Self:f_NO_DESCRIPTION )
    ::f_TAGHELPERERROR := LogConfigType():jinit_LogConfigType_2( e"Tag Helper Error", Self:f_NO_DESCRIPTION )
    ::f_TAGHELPERFACTORY := LogConfigType():jinit_LogConfigType_2( e"Tag Helper Factory", Self:f_NO_DESCRIPTION )
    ::f_TAGHELPERFACTORYERROR := LogConfigType():jinit_LogConfigType_2( e"Tag Helper Factory Error", Self:f_NO_DESCRIPTION )
    ::f_TAX := LogConfigType():jinit_LogConfigType_2( e"Tax", Self:f_NO_DESCRIPTION )
    ::f_TAXERROR := LogConfigType():jinit_LogConfigType_2( e"Tax Error", Self:f_NO_DESCRIPTION )
    ::f_VALIDATION := LogConfigType():jinit_LogConfigType_2( e"Validation", Self:f_NO_DESCRIPTION )
    ::f_VALIDATIONERROR := LogConfigType():jinit_LogConfigType_2( e"Validation Error", Self:f_NO_DESCRIPTION )
    ::f_VIEW := LogConfigType():jinit_LogConfigType_2( e"View", Self:f_NO_DESCRIPTION )
    ::f_VIEWERROR := LogConfigType():jinit_LogConfigType_2( e"View Error", Self:f_NO_DESCRIPTION )
    ::f_VIEWFACTORYERROR := LogConfigType():jinit_LogConfigType_2( e"View Factory Error", Self:f_NO_DESCRIPTION )
    ::f_WORKFLOW := LogConfigType():jinit_LogConfigType_2( e"Workflow", Self:f_NO_DESCRIPTION )
    ::f_WORKFLOWERROR := LogConfigType():jinit_LogConfigType_2( e"Workflow Error", Self:f_NO_DESCRIPTION )
    ::f_XMLLOGGING := LogConfigType():jinit_LogConfigType_2( e"XML Logging", Self:f_NO_DESCRIPTION )
    ::f_XMLLOGGINGERROR := LogConfigType():jinit_LogConfigType_2( e"XML Logging Error", Self:f_NO_DESCRIPTION )
    ::f_XSLLOGGING := LogConfigType():jinit_LogConfigType_2( e"XSL Logging", Self:f_NO_DESCRIPTION )
    ::f_XSLLOGGINGERROR := LogConfigType():jinit_LogConfigType_2( e"XSL Logging Error", Self:f_NO_DESCRIPTION )
    ::f_REPLACE := LogConfigType():jinit_LogConfigType_2( e"Replace", Self:f_NO_DESCRIPTION )
    ::f_REPLACE_INFO := LogConfigType():jinit_LogConfigType_2( e"Replace Info", Self:f_NO_DESCRIPTION )
    ::f_REPLACEERROR := LogConfigType():jinit_LogConfigType_2( e"Replace Error", Self:f_NO_DESCRIPTION )
    ::f_SQLLOGGINGPOOL := LogConfigType():jinit_LogConfigType_2( e"SQL Pool", Self:f_NO_DESCRIPTION )
    ::f_SQLLOGGINGPOOLERROR := LogConfigType():jinit_LogConfigType_2( e"SQL Pool Error", Self:f_NO_DESCRIPTION )
    ::f_STATICPAGEGENERATIONLOGGING := LogConfigType():jinit_LogConfigType_2( e"Static Page Generation Logging", Self:f_NO_DESCRIPTION )
    ::f_STATICPAGEGENERATIONLOGGINGERROR := LogConfigType():jinit_LogConfigType_2( e"Static Page Generation Logging Error", Self:f_NO_DESCRIPTION )
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigTypeFactory_jstatics
        RETURN LogConfigTypeFactory_jcls():f_instance

    
METHOD jinit_LogConfigTypeFactory_0() CLASS LogConfigTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypeFactory()
        PreLogUtil_jcls():put_3( e"FreeBlisket", Self, CommonStrings_jcls():getInstance_0():f_CONSTRUCTOR )
   RETURN Self



