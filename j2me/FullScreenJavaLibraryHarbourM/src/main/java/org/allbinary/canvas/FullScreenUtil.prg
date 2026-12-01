// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS FullScreenUtil INHERIT JObject
   METHOD initFields_FullScreenUtil()
   METHOD jinit_FullScreenUtil_0()
   METHOD initOnRun_2(l_fullScreenInterface, l_commandListener)
   METHOD init_1(l_fullScreenInterface)
   METHOD isScreenChange_1(l_isFullScreen)
   METHOD isScreenChangeCanvas_1(l_fullScreenInterface)
ENDCLASS

CREATE CLASS FullScreenUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FullScreenUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FullScreenUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FullScreenUtil_jstatics
    ::f_instance := FullScreenUtil():jinit_FullScreenUtil_0()
   RETURN Self

METHOD initFields_FullScreenUtil() CLASS FullScreenUtil
   FullScreenUtil_jcls()
   RETURN Self

METHOD jinit_FullScreenUtil_0() CLASS FullScreenUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FullScreenUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS FullScreenUtil_jstatics
        RETURN FullScreenUtil_jcls():f_instance

    
METHOD initOnRun_2(l_fullScreenInterface, l_commandListener) CLASS FullScreenUtil
        (l_fullScreenInterface):waitOnNotify_1( 0 )
        IF ( l_commandListener != NIL )
            ::init_1( l_fullScreenInterface )
        ENDIF
    RETURN NIL

    
METHOD init_1(l_fullScreenInterface) CLASS FullScreenUtil
   LOCAL l_mainFeatureFactory, l_features
        l_mainFeatureFactory := MainFeatureFactory_jcls():getInstance_0()
        l_features := Features_jcls():getInstance_0()
        IF l_features:isFeature_1( l_mainFeatureFactory:f_FULL_SCREEN )
            l_fullScreenInterface:setFullScreenMode_1( .T. )
        ELSE
            l_fullScreenInterface:setFullScreenMode_1( .F. )
        ENDIF
    RETURN NIL

    
METHOD isScreenChange_1(l_isFullScreen) CLASS FullScreenUtil
   LOCAL l_mainFeatureFactory, l_features
        l_mainFeatureFactory := MainFeatureFactory_jcls():getInstance_0()
        l_features := Features_jcls():getInstance_0()
        IF ( l_features:isFeature_1( l_mainFeatureFactory:f_FULL_SCREEN ) != l_isFullScreen )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isScreenChangeCanvas_1(l_fullScreenInterface) CLASS FullScreenUtil
        RETURN ::isScreenChange_1( l_fullScreenInterface:isFullScreenMode_0() )



