// Generated Code Do Not Modify
// package org.allbinary.globals
#include "hbclass.ch"

CREATE CLASS UrlGlobalsViewFactory INHERIT JObject
   METHOD initFields_UrlGlobalsViewFactory()
   METHOD jinit_UrlGlobalsViewFactory_0()
ENDCLASS

CREATE CLASS UrlGlobalsViewFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UrlGlobalsViewFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UrlGlobalsViewFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UrlGlobalsViewFactory_jstatics
   RETURN Self

METHOD initFields_UrlGlobalsViewFactory() CLASS UrlGlobalsViewFactory
   UrlGlobalsViewFactory_jcls()
   RETURN Self

    
METHOD jinit_UrlGlobalsViewFactory_0() CLASS UrlGlobalsViewFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UrlGlobalsViewFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS UrlGlobalsViewFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN68385, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := UrlGlobalsView():jinit_UrlGlobalsView_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68385
            IF ValType( jvcN68385 ) != "C"
                jvcN68385 := JR_Caught( jvcN68385 )
                IF JR_InstanceOf( jvcN68385, "Exception" )
                l_e := jvcN68385
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"GlobalsViewFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68385 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



