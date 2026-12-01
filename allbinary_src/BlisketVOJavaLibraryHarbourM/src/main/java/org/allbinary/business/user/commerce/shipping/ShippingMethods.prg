// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethods INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_shippingVector
   VAR f_defaultShippingMethodInterface
   METHOD initFields_ShippingMethods()
   METHOD jifaces()
   METHOD jinit_ShippingMethods_2(l_abeClientInformation, l_storeFrontInterface)
   METHOD get_0()
   METHOD getShippingInterface_1(l_name)
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS ShippingMethods_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethods_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethods_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethods_jstatics
   RETURN Self

METHOD initFields_ShippingMethods() CLASS ShippingMethods
   ShippingMethods_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ShippingMethods
   RETURN " ShippingMethodsInterface " + ::JObject:jifaces()

    
METHOD jinit_ShippingMethods_2(l_abeClientInformation, l_storeFrontInterface) CLASS ShippingMethods
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingMethods()
        Self:f_defaultShippingMethodInterface := ShippingMethodsFactory():jinit_ShippingMethodsFactory_2( l_abeClientInformation, l_storeFrontInterface ):getDefaultInstance_0()
        Self:f_shippingVector := ShippingMethodsFactory():jinit_ShippingMethodsFactory_2( l_abeClientInformation, l_storeFrontInterface ):getInstance_0()
   RETURN Self

    
METHOD get_0() CLASS ShippingMethods
        RETURN Self:f_shippingVector

    
METHOD getShippingInterface_1(l_name) CLASS ShippingMethods
   LOCAL l_shipping, l_size, l_index, jvforN70390, l_error
        l_shipping := NIL
        l_size := Self:f_shippingVector:size_0()
        l_index := 0
        jvforN70390 := .T.
        DO WHILE IIF( jvforN70390, ( jvforN70390 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_shipping := Self:f_shippingVector:get_1( l_index )
            IF ( l_name:compareTo_1( l_shipping:getName_0() ) == 0 )
                RETURN l_shipping
            ENDIF
        ENDDO
        l_error := ( e"Error Finding Shipping: " + l_name )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SHIPPINGERROR )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, e"getShippingInterface(String name)" )
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )

    
METHOD getDefault_0() CLASS ShippingMethods
        RETURN Self:f_defaultShippingMethodInterface



