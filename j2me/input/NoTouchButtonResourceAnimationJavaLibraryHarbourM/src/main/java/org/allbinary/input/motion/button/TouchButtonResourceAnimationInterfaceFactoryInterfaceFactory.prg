// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonResourceAnimationInte_6a130357ac INHERIT BaseResourceAnimationInterfaceFa_be522256c2
   MESSAGE initFields_TouchButtonResourceAn_aa08cb7658 METHOD jm1()
   MESSAGE jinit_TouchButtonResourceAnimati_2fae27c503 METHOD jm2(l_name)
   METHOD init_1(l_level)
   METHOD initImageCache_2(l_imageCache, l_level)
   METHOD isLoadingLevel_1(l_level)
   METHOD isFeature_0()
ENDCLASS

CREATE CLASS TouchButtonResourceAnimationInte_6a130357ac_jstatics
   METHOD jclinit()
   MESSAGE createFactory_0 METHOD jm1()
ENDCLASS

FUNCTION TouchButtonResourceAnimationInte_6a130357ac_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonResourceAnimationInte_6a130357ac_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonResourceAnimationInte_6a130357ac_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonResourceAnimationInte_6a130357ac
   TouchButtonResourceAnimationInte_6a130357ac_jcls()
   RETURN Self

    
METHOD jm1() CLASS TouchButtonResourceAnimationInte_6a130357ac_jstatics
        RETURN TouchButtonResourceAnimationInte_6a130357ac():jinit_TouchButtonResourceAnimati_2fae27c503( e"TouchButton Animations" )

    
METHOD jm2(l_name) CLASS TouchButtonResourceAnimationInte_6a130357ac
        ::BaseResourceAnimationInterfaceFa_be522256c2:jinit_BaseResourceAnimationInter_34f2e8dcf2( l_name, StdUtil_jcls():getInstance_0():createHashtable_0(), StdUtil_jcls():getInstance_0():createHashtable_0(), StdUtil_jcls():getInstance_0():createHashtable_0() )
        ::initFields_TouchButtonResourceAn_aa08cb7658()
   RETURN Self

    
METHOD init_1(l_level) CLASS TouchButtonResourceAnimationInte_6a130357ac
        ::initImageCache_2( ImageCacheFactory_jcls():getInstance_0(), l_level )
    RETURN NIL

    
METHOD initImageCache_2(l_imageCache, l_level) CLASS TouchButtonResourceAnimationInte_6a130357ac
        IF ::isInitialized_0()
            RETURN NIL
        ENDIF
        ::BaseResourceAnimationInterfaceFa_be522256c2:init_1( l_level )
    RETURN NIL

    
METHOD isLoadingLevel_1(l_level) CLASS TouchButtonResourceAnimationInte_6a130357ac
   LOCAL l_resourceLoadingLevelFactory
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF ( l_level == l_resourceLoadingLevelFactory:f_LOAD_TOUCH:getLevel_0() )
            RETURN .T.
        ELSE
            RETURN ::BaseResourceAnimationInterfaceFa_be522256c2:isLoadingLevel_1( l_level )
        ENDIF
    RETURN NIL

    
METHOD isFeature_0() CLASS TouchButtonResourceAnimationInte_6a130357ac
        IF ( ! Features_jcls():getInstance_0():isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



