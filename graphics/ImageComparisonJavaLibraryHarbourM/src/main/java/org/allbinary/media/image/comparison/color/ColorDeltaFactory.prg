// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.color
#include "hbclass.ch"

CREATE CLASS ColorDeltaFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ColorDeltaFactory()
   METHOD jinit_ColorDeltaFactory_0()
ENDCLASS

CREATE CLASS ColorDeltaFactory_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   METHOD getInstance_2(l_rgb1, l_rgb2)
ENDCLASS

FUNCTION ColorDeltaFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorDeltaFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorDeltaFactory_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN68071, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"ColorDeltaFactory"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            ColorDeltaFactory_jcls():f_cacheInterface := CacheInterfaceFactory_jcls():getInstance_2( CacheTypeFactory_jcls():getInstance_0():f_CACHE, CachePolicyFactory_jcls():getInstance_0():f_THIRTY_MINUTES_TEN_THOUSAND_MAX )
            l_logUtil:putF_3( l_commonStrings:f_END, l_instance, l_STATIC_BLOCK )
        RECOVER USING jvcN68071
            IF ValType( jvcN68071 ) != "C"
                jvcN68071 := JR_Caught( jvcN68071 )
                IF JR_InstanceOf( jvcN68071, "Exception" )
                l_e := jvcN68071
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN68071 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD initFields_ColorDeltaFactory() CLASS ColorDeltaFactory
   ColorDeltaFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
    
METHOD jinit_ColorDeltaFactory_0() CLASS ColorDeltaFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ColorDeltaFactory()
   RETURN Self

    
METHOD getInstance_2(l_rgb1, l_rgb2) CLASS ColorDeltaFactory_jstatics
   LOCAL l_colorDelta
        l_colorDelta := ColorDeltaFactory_jcls():f_cacheInterface:get_1( ColorDelta_jcls():getKey_2( l_rgb1, l_rgb2 ) )
        IF ( l_colorDelta == NIL )
            l_colorDelta := ColorDelta():jinit_ColorDelta_2( l_rgb1, l_rgb2 )
        ENDIF
        RETURN l_colorDelta



