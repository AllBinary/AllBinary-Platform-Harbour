// Generated Code Do Not Modify
// package org.allbinary.osgi
#include "hbclass.ch"

CREATE CLASS OSGIActivatorUtil INHERIT JObject
   METHOD initFields_OSGIActivatorUtil()
   METHOD jinit_OSGIActivatorUtil_0()
ENDCLASS

CREATE CLASS OSGIActivatorUtil_jstatics
   METHOD jclinit()
   METHOD registerAsService_3(l_bundleContext, l_anyType, l_serviceName)
   METHOD registerAsService_4(l_bundleContext, l_anyType, l_serviceName, l_properties)
ENDCLASS

FUNCTION OSGIActivatorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OSGIActivatorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OSGIActivatorUtil_jstatics
   RETURN Self

METHOD initFields_OSGIActivatorUtil() CLASS OSGIActivatorUtil
   OSGIActivatorUtil_jcls()
   RETURN Self

    
METHOD jinit_OSGIActivatorUtil_0() CLASS OSGIActivatorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OSGIActivatorUtil()
   RETURN Self

    
METHOD registerAsService_3(l_bundleContext, l_anyType, l_serviceName) CLASS OSGIActivatorUtil_jstatics
        OSGIActivatorUtil_jcls():registerAsService_4( l_bundleContext, l_anyType, l_serviceName, StdUtil_jcls():getInstance_0():createHashtable_0() )
    RETURN NIL

    
METHOD registerAsService_4(l_bundleContext, l_anyType, l_serviceName, l_properties) CLASS OSGIActivatorUtil_jstatics
   LOCAL l_serviceRegistration, l_serviceReference
        l_serviceRegistration := l_bundleContext:registerService_3( l_serviceName, l_anyType, l_properties )
        l_serviceReference := l_serviceRegistration:getReference_0()
        l_serviceReference := l_bundleContext:getServiceReference_1( l_serviceName )
        IF ( JR_Eq( l_serviceReference, NullServiceReferenceFactory_jcls():getInstance_0():f_NULL_SERVICE_REFERENCE ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such Service Reference" ) ) )
        ENDIF
    RETURN NIL



