// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.quoterequest
#include "hbclass.ch"

CREATE CLASS QuoteRequestEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_QuoteRequestEntityFactory()
   METHOD jinit_QuoteRequestEntityFactory_0()
   METHOD getQuoteRequestEntityInstance_0()
ENDCLASS

CREATE CLASS QuoteRequestEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION QuoteRequestEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestEntityFactory_jstatics
    ::f_instance := QuoteRequestEntityFactory():jinit_QuoteRequestEntityFactory_0()
   RETURN Self

METHOD initFields_QuoteRequestEntityFactory() CLASS QuoteRequestEntityFactory
   QuoteRequestEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS QuoteRequestEntityFactory_jstatics
        RETURN QuoteRequestEntityFactory_jcls():f_instance

    
METHOD jinit_QuoteRequestEntityFactory_0() CLASS QuoteRequestEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_QuoteRequestEntityFactory()
   RETURN Self

    
METHOD getQuoteRequestEntityInstance_0() CLASS QuoteRequestEntityFactory
   LOCAL jvrv, jvx := "", jvcN71303, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := QuoteRequestEntity():jinit_QuoteRequestEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71303
            IF ValType( jvcN71303 ) != "C"
                jvcN71303 := JR_Caught( jvcN71303 )
                IF JR_InstanceOf( jvcN71303, "Exception" )
                l_e := jvcN71303
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71303 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



