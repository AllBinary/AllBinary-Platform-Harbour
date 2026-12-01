// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.product
#include "hbclass.ch"

CREATE CLASS AdvertisementProduct INHERIT JObject
   VAR f_type
   VAR f_link
   VAR f_number INIT 0
   VAR f_constraint
   METHOD initFields_AdvertisementProduct()
   METHOD jifaces()
   METHOD jinit_AdvertisementProduct_0()
   METHOD getType_0()
   METHOD getLink_0()
   METHOD getNumber_0()
   METHOD getTwoDimensionalConstraint_0()
ENDCLASS

CREATE CLASS AdvertisementProduct_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementProduct_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementProduct_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementProduct_jstatics
   RETURN Self

METHOD initFields_AdvertisementProduct() CLASS AdvertisementProduct
   AdvertisementProduct_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementProduct
   RETURN " AdvertisementProductInterface " + ::JObject:jifaces()

    
METHOD jinit_AdvertisementProduct_0() CLASS AdvertisementProduct
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementProduct()
   RETURN Self

    
METHOD getType_0() CLASS AdvertisementProduct
        RETURN Self:f_type

    
METHOD getLink_0() CLASS AdvertisementProduct
        RETURN Self:f_link

    
METHOD getNumber_0() CLASS AdvertisementProduct
        RETURN Self:f_number

    
METHOD getTwoDimensionalConstraint_0() CLASS AdvertisementProduct
        RETURN Self:f_constraint



