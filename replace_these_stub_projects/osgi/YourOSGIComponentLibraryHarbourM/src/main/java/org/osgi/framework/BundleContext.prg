// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS BundleContext INHERIT JObject
   METHOD jinit_BundleContext_0()
   METHOD getBundles_0()
   METHOD installBundle_1(l_location)
   METHOD registerService_3(l_clazz, l_service, l_properties)
   METHOD getService_1(l_reference)
   METHOD getServiceReferences_2(l_clazz, l_filter)
   METHOD getServiceReference_1(l_clazz)
ENDCLASS

CREATE CLASS BundleContext_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BundleContext_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BundleContext_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BundleContext_jstatics
   RETURN Self

METHOD jinit_BundleContext_0() CLASS BundleContext
   RETURN Self

    
METHOD getBundles_0() CLASS BundleContext
   Break( JR_AbstractMethod( "getBundles" ) )
   RETURN NIL

    
METHOD installBundle_1(l_location) CLASS BundleContext
   Break( JR_AbstractMethod( "installBundle" ) )
   RETURN NIL

    
METHOD registerService_3(l_clazz, l_service, l_properties) CLASS BundleContext
   Break( JR_AbstractMethod( "registerService" ) )
   RETURN NIL

    
METHOD getService_1(l_reference) CLASS BundleContext
   Break( JR_AbstractMethod( "getService" ) )
   RETURN NIL

    
METHOD getServiceReferences_2(l_clazz, l_filter) CLASS BundleContext
   Break( JR_AbstractMethod( "getServiceReferences" ) )
   RETURN NIL

    
METHOD getServiceReference_1(l_clazz) CLASS BundleContext
   Break( JR_AbstractMethod( "getServiceReference" ) )
   RETURN NIL



