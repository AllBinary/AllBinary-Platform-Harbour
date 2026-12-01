// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.sales
#include "hbclass.ch"

CREATE CLASS AffiliateSalesEntityFactory INHERIT JObject
   MESSAGE initFields_AffiliateSalesEntityFactory METHOD jm1()
   METHOD jinit_AffiliateSalesEntityFactory_0()
ENDCLASS

CREATE CLASS AffiliateSalesEntityFactory_jstatics
   VAR f_CLASSNAME INIT e"org.allbinary.data.tables.AffiliatesSalesEntity"
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AffiliateSalesEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AffiliateSalesEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AffiliateSalesEntityFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AffiliateSalesEntityFactory
   AffiliateSalesEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_AffiliateSalesEntityFactory_0() CLASS AffiliateSalesEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AffiliateSalesEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AffiliateSalesEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71046, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AffiliateSalesEntity():jinit_AffiliateSalesEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71046
            IF ValType( jvcN71046 ) != "C"
                jvcN71046 := JR_Caught( jvcN71046 )
                IF JR_InstanceOf( jvcN71046, "Exception" )
                l_e := jvcN71046
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"AffiliateEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71046 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



