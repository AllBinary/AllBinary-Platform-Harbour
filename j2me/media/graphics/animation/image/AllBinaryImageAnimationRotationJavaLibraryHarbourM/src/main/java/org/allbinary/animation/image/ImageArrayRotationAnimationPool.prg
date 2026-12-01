// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayRotationAnimationPool INHERIT BasicArrayListResetablePool
   MESSAGE initFields_ImageArrayRotationAnimationPool METHOD jm1()
   MESSAGE jinit_ImageArrayRotationAnimationPool_1 METHOD jm2(l_cacheableInterfaceFactoryInterface)
   METHOD remove_1(l_key)
ENDCLASS

CREATE CLASS ImageArrayRotationAnimationPool_jstatics
   VAR f_IMAGE_ROTATION_ANIMATION_POOL
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageArrayRotationAnimationPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayRotationAnimationPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayRotationAnimationPool_jstatics
    ::f_IMAGE_ROTATION_ANIMATION_POOL := ImageArrayRotationAnimationPool():jinit_ImageArrayRotationAnimationPool_1( ImageArrayRotationAnimationCache_60e3adea6a():jinit_ImageArrayRotationAnimatio_3093fe1540() )
   RETURN Self

METHOD jm1() CLASS ImageArrayRotationAnimationPool
   ImageArrayRotationAnimationPool_jcls()
   RETURN Self

    
METHOD jm2(l_cacheableInterfaceFactoryInterface) CLASS ImageArrayRotationAnimationPool
        ::BasicArrayListResetablePool:jinit_BasicArrayListResetablePool_1( l_cacheableInterfaceFactoryInterface )
        ::initFields_ImageArrayRotationAnimationPool()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageArrayRotationAnimationPool_jstatics
        RETURN ImageArrayRotationAnimationPool_jcls():f_IMAGE_ROTATION_ANIMATION_POOL

    
METHOD remove_1(l_key) CLASS ImageArrayRotationAnimationPool
   LOCAL l_cacheableInterface, l_allBinaryImageRotationAnimationInfo, l_imageArrayRotationAnimationCacheable
        l_cacheableInterface := ::BasicArrayListResetablePool:remove_1( l_key )
        l_allBinaryImageRotationAnimationInfo := l_key
        l_imageArrayRotationAnimationCacheable := (l_cacheableInterface)
        l_imageArrayRotationAnimationCacheable:setImageArray_1( l_allBinaryImageRotationAnimationInfo:getImageArray_0() )
        RETURN l_cacheableInterface



