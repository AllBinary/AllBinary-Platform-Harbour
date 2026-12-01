// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads
#include "hbclass.ch"

CREATE CLASS DownloadItemsEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_DownloadItemsEntityFactory METHOD jm1()
   METHOD jinit_DownloadItemsEntityFactory_0()
   METHOD getDownloadItemsEntityInstance_0()
ENDCLASS

CREATE CLASS DownloadItemsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DownloadItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsEntityFactory_jstatics
    ::f_instance := DownloadItemsEntityFactory():jinit_DownloadItemsEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS DownloadItemsEntityFactory
   DownloadItemsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS DownloadItemsEntityFactory_jstatics
        RETURN DownloadItemsEntityFactory_jcls():f_instance

    
METHOD jinit_DownloadItemsEntityFactory_0() CLASS DownloadItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DownloadItemsEntityFactory()
   RETURN Self

    
METHOD getDownloadItemsEntityInstance_0() CLASS DownloadItemsEntityFactory
   LOCAL jvrv, jvx := "", jvcN71320, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := DownloadItemsEntity():jinit_DownloadItemsEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71320
            IF ValType( jvcN71320 ) != "C"
                jvcN71320 := JR_Caught( jvcN71320 )
                IF JR_InstanceOf( jvcN71320, "Exception" )
                l_e := jvcN71320
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71320 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



