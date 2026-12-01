// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.pixel
#include "hbclass.ch"

CREATE CLASS PixelDeltaFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_PixelDeltaFactory()
   METHOD jinit_PixelDeltaFactory_0()
ENDCLASS

CREATE CLASS PixelDeltaFactory_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   METHOD getInstance_4(l_x, l_y, l_rgb1, l_rgb2)
ENDCLASS

FUNCTION PixelDeltaFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PixelDeltaFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PixelDeltaFactory_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN68486, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"PixelDeltaFactory"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            PixelDeltaFactory_jcls():f_cacheInterface := CacheInterfaceFactory_jcls():getInstance_2( CacheTypeFactory_jcls():getInstance_0():f_CACHE, CachePolicyFactory_jcls():getInstance_0():f_THIRTY_MINUTES_TEN_THOUSAND_MAX )
            l_logUtil:putF_3( l_commonStrings:f_END, l_instance, l_STATIC_BLOCK )
        RECOVER USING jvcN68486
            IF ValType( jvcN68486 ) != "C"
                jvcN68486 := JR_Caught( jvcN68486 )
                IF JR_InstanceOf( jvcN68486, "Exception" )
                l_e := jvcN68486
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN68486 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD initFields_PixelDeltaFactory() CLASS PixelDeltaFactory
   PixelDeltaFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
    
METHOD jinit_PixelDeltaFactory_0() CLASS PixelDeltaFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PixelDeltaFactory()
   RETURN Self

    
METHOD getInstance_4(l_x, l_y, l_rgb1, l_rgb2) CLASS PixelDeltaFactory_jstatics
   LOCAL l_point, l_colorDelta, l_pixelDelta
        l_point := PointFactory_jcls():getInstance_0():createXY_2( l_x, l_y )
        l_colorDelta := ColorDeltaFactory_jcls():getInstance_2( l_rgb1, l_rgb2 )
        l_pixelDelta := PixelDeltaFactory_jcls():f_cacheInterface:get_1( PixelDelta_jcls():getKey_2( l_point, l_colorDelta ) )
        IF ( l_pixelDelta == NIL )
            l_pixelDelta := PixelDelta():jinit_PixelDelta_2( l_point, l_colorDelta )
        ENDIF
        RETURN l_pixelDelta



