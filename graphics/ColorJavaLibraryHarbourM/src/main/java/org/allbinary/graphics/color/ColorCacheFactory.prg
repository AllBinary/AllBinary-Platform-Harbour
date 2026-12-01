// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorCacheFactory INHERIT JObject
   METHOD initFields_ColorCacheFactory()
   METHOD jinit_ColorCacheFactory_0()
ENDCLASS

CREATE CLASS ColorCacheFactory_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorCacheFactory_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, jvcN67869, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, JR_ClassOf( "ColorCacheFactory" ), l_STATIC_BLOCK )
            ColorCacheFactory_jcls():f_cacheInterface := AutomaticCacheInterfaceFactory_jcls():getInstance_3( ColorCacheableFactory():jinit_ColorCacheableFactory_0(), CacheTypeFactory_jcls():getInstance_0():f_CACHE, CachePolicyFactory_jcls():getInstance_0():f_THIRTY_MINUTES_TEN_THOUSAND_MAX )
            l_logUtil:putF_3( l_commonStrings:f_END, JR_ClassOf( "ColorCacheFactory" ), l_STATIC_BLOCK )
        RECOVER USING jvcN67869
            IF ValType( jvcN67869 ) != "C"
                jvcN67869 := JR_Caught( jvcN67869 )
                IF JR_InstanceOf( jvcN67869, "Exception" )
                l_e := jvcN67869
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, JR_ClassOf( "ColorCacheFactory" ), l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN67869 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD initFields_ColorCacheFactory() CLASS ColorCacheFactory
   ColorCacheFactory_jcls()
   RETURN Self

    
    
METHOD jinit_ColorCacheFactory_0() CLASS ColorCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ColorCacheFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorCacheFactory_jstatics
        RETURN ColorCacheFactory_jcls():f_cacheInterface



