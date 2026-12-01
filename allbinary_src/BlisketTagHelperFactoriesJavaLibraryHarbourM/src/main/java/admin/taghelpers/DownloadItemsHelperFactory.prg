// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS DownloadItemsHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_DownloadItemsHelperFactory METHOD jm1()
   METHOD jinit_DownloadItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS DownloadItemsHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadItemsHelperFactory
   DownloadItemsHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DownloadItemsHelperFactory_0() CLASS DownloadItemsHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_DownloadItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS DownloadItemsHelperFactory
   LOCAL jvrv, jvx := "", jvcN68552, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := DownloadItemsHelper():jinit_DownloadItemsHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68552
            IF ValType( jvcN68552 ) != "C"
                jvcN68552 := JR_Caught( jvcN68552 )
                IF JR_InstanceOf( jvcN68552, "Exception" )
                l_e := jvcN68552
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68552 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



