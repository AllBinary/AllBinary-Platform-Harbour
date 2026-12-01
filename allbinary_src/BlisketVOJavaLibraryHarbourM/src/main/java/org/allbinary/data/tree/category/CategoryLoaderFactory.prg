// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryLoaderFactory INHERIT JObject
   METHOD initFields_CategoryLoaderFactory()
   METHOD jinit_CategoryLoaderFactory_0()
ENDCLASS

CREATE CLASS CategoryLoaderFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_categoryFactoryInterface)
ENDCLASS

FUNCTION CategoryLoaderFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryLoaderFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryLoaderFactory_jstatics
   RETURN Self

METHOD initFields_CategoryLoaderFactory() CLASS CategoryLoaderFactory
   CategoryLoaderFactory_jcls()
   RETURN Self

    
METHOD jinit_CategoryLoaderFactory_0() CLASS CategoryLoaderFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryLoaderFactory()
   RETURN Self

    
METHOD getInstance_1(l_categoryFactoryInterface) CLASS CategoryLoaderFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN68865, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := CategoryLoader():jinit_CategoryLoader_1( l_categoryFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68865
            IF ValType( jvcN68865 ) != "C"
                jvcN68865 := JR_Caught( jvcN68865 )
                IF JR_InstanceOf( jvcN68865, "Exception" )
                l_e := jvcN68865
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"CategoryNodeFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68865 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



