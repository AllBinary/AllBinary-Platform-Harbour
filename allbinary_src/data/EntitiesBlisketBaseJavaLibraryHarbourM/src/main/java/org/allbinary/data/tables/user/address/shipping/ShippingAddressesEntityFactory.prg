// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.address.shipping
#include "hbclass.ch"

CREATE CLASS ShippingAddressesEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_ShippingAddressesEntityFactory METHOD jm1()
   MESSAGE jinit_ShippingAddressesEntityFactory_0 METHOD jm2()
   METHOD getInstance_1(l_userName)
ENDCLASS

CREATE CLASS ShippingAddressesEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShippingAddressesEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressesEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressesEntityFactory_jstatics
    ::f_instance := ShippingAddressesEntityFactory():jinit_ShippingAddressesEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS ShippingAddressesEntityFactory
   ShippingAddressesEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ShippingAddressesEntityFactory_jstatics
        RETURN ShippingAddressesEntityFactory_jcls():f_instance

    
METHOD jm2() CLASS ShippingAddressesEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingAddressesEntityFactory()
   RETURN Self

    
METHOD getInstance_1(l_userName) CLASS ShippingAddressesEntityFactory
   LOCAL jvrv, jvx := "", jvcN71463, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( l_userName )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71463
            IF ValType( jvcN71463 ) != "C"
                jvcN71463 := JR_Caught( jvcN71463 )
                IF JR_InstanceOf( jvcN71463, "Exception" )
                l_e := jvcN71463
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getShippingAddressesEntityInstance()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71463 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



