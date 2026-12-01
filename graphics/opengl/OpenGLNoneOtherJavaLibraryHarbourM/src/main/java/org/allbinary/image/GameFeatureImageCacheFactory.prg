// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS GameFeatureImageCacheFactory INHERIT JObject
   MESSAGE initFields_GameFeatureImageCacheFactory METHOD jm1()
   MESSAGE jinit_GameFeatureImageCacheFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS GameFeatureImageCacheFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD init_0()
   METHOD releaseAll_0()
ENDCLASS

FUNCTION GameFeatureImageCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureImageCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureImageCacheFactory_jstatics
   RETURN Self

METHOD jm1() CLASS GameFeatureImageCacheFactory
   GameFeatureImageCacheFactory_jcls()
   RETURN Self

METHOD jm2() CLASS GameFeatureImageCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureImageCacheFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameFeatureImageCacheFactory_jstatics
        RETURN ImageCacheFactory_jcls():getInstance_0()

    
METHOD init_0() CLASS GameFeatureImageCacheFactory_jstatics
        ImageCacheFactory_jcls():init_0()
    RETURN NIL

    
METHOD releaseAll_0() CLASS GameFeatureImageCacheFactory_jstatics
        ImageCacheFactory_jcls():getInstance_0():releaseAll_0()
    RETURN NIL



