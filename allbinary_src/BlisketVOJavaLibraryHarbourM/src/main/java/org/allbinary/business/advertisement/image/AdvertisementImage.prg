// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.image
#include "hbclass.ch"

CREATE CLASS AdvertisementImage INHERIT JObject
   VAR f_imageFileName
   VAR f_imageUrl
   VAR f_constraint
   METHOD initFields_AdvertisementImage()
   METHOD jifaces()
   METHOD jinit_AdvertisementImage_0()
   METHOD getFileName_0()
   METHOD getUrl_0()
   METHOD getTwoDimensionalConstraint_0()
ENDCLASS

CREATE CLASS AdvertisementImage_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementImage_jstatics
   RETURN Self

METHOD initFields_AdvertisementImage() CLASS AdvertisementImage
   AdvertisementImage_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementImage
   RETURN " AdvertisementImageInterface " + ::JObject:jifaces()

    
METHOD jinit_AdvertisementImage_0() CLASS AdvertisementImage
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementImage()
   RETURN Self

    
METHOD getFileName_0() CLASS AdvertisementImage
        RETURN Self:f_imageFileName

    
METHOD getUrl_0() CLASS AdvertisementImage
        RETURN Self:f_imageUrl

    
METHOD getTwoDimensionalConstraint_0() CLASS AdvertisementImage
        RETURN Self:f_constraint



