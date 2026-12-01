// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS CapturedBufferedImagesCacheSingleton INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_CapturedBufferedImage_98a2945bef METHOD jm1()
   MESSAGE jinit_CapturedBufferedImagesCacheSingleton_0 METHOD jm2()
ENDCLASS

CREATE CLASS CapturedBufferedImagesCacheSingleton_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CapturedBufferedImagesCacheSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapturedBufferedImagesCacheSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapturedBufferedImagesCacheSingleton_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN68050, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"CapturedBufferedImagesCacheSingleton"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            CapturedBufferedImagesCacheSingleton_jcls():f_cacheInterface := CacheInterfaceFactory_jcls():getInstance_2( (CacheTypeFactory_jcls():getInstance_0():f_SET), (CachePolicyFactory_jcls():getInstance_0():f_ONE_MINUTE_FIVE_MAX) )
            l_logUtil:putF_3( l_commonStrings:f_END, l_instance, l_STATIC_BLOCK )
        RECOVER USING jvcN68050
            IF ValType( jvcN68050 ) != "C"
                jvcN68050 := JR_Caught( jvcN68050 )
                IF JR_InstanceOf( jvcN68050, "Exception" )
                l_e := jvcN68050
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN68050 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD jm1() CLASS CapturedBufferedImagesCacheSingleton
   CapturedBufferedImagesCacheSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS CapturedBufferedImagesCacheSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_CapturedBufferedImage_98a2945bef()
   RETURN Self

    
METHOD getInstance_0() CLASS CapturedBufferedImagesCacheSingleton_jstatics
        RETURN CapturedBufferedImagesCacheSingleton_jcls():f_cacheInterface

    


