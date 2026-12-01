// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS DownloadItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_DownloadItemsRequestHelperFactory METHOD jm1()
   MESSAGE jinit_DownloadItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS DownloadItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadItemsRequestHelperFactory
   DownloadItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS DownloadItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_DownloadItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS DownloadItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68687, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := DownloadItemsRequestHelper():jinit_DownloadItemsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68687
            IF ValType( jvcN68687 ) != "C"
                jvcN68687 := JR_Caught( jvcN68687 )
                IF JR_InstanceOf( jvcN68687, "Exception" )
                l_e := jvcN68687
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68687 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



