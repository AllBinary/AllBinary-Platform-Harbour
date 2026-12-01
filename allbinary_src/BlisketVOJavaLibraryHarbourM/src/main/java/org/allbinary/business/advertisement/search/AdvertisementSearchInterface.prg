// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.search
#include "hbclass.ch"

CREATE CLASS AdvertisementSearchInterface INHERIT JObject
   MESSAGE jinit_AdvertisementSearchInterface_0 METHOD jm1()
   METHOD getWebSite_0()
   METHOD getCategory_0()
   METHOD getSizeConstraints_0()
   METHOD getPricingConstraints_0()
   METHOD getPageNumber_0()
   METHOD getProductsPerPage_0()
   METHOD getSearchParams_0()
   METHOD setCategory_1(l_advertisementCategoryInterface)
   METHOD setSizeConstraints_1(l_twoDimensionConstraintsInterface)
   METHOD setPricingConstraints_1(l_priceConstraintInterface)
   METHOD setPageNumber_1(l_pageNumber)
   METHOD setProductsPerPage_1(l_productsPerPage)
   METHOD setSearchParams_1(l_columnAndKeywordHashMap)
ENDCLASS

CREATE CLASS AdvertisementSearchInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementSearchInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementSearchInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementSearchInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementSearchInterface
   RETURN Self

    
METHOD getWebSite_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getWebSite" ) )
   RETURN NIL

    
METHOD getCategory_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getCategory" ) )
   RETURN NIL

    
METHOD getSizeConstraints_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getSizeConstraints" ) )
   RETURN NIL

    
METHOD getPricingConstraints_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getPricingConstraints" ) )
   RETURN NIL

    
METHOD getPageNumber_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getPageNumber" ) )
   RETURN NIL

    
METHOD getProductsPerPage_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getProductsPerPage" ) )
   RETURN NIL

    
METHOD getSearchParams_0() CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "getSearchParams" ) )
   RETURN NIL

    
METHOD setCategory_1(l_advertisementCategoryInterface) CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "setCategory" ) )
   RETURN NIL

    
METHOD setSizeConstraints_1(l_twoDimensionConstraintsInterface) CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "setSizeConstraints" ) )
   RETURN NIL

    
METHOD setPricingConstraints_1(l_priceConstraintInterface) CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "setPricingConstraints" ) )
   RETURN NIL

    
METHOD setPageNumber_1(l_pageNumber) CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "setPageNumber" ) )
   RETURN NIL

    
METHOD setProductsPerPage_1(l_productsPerPage) CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "setProductsPerPage" ) )
   RETURN NIL

    
METHOD setSearchParams_1(l_columnAndKeywordHashMap) CLASS AdvertisementSearchInterface
   Break( JR_AbstractMethod( "setSearchParams" ) )
   RETURN NIL



