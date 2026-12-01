// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.thumbnail
#include "hbclass.ch"

CREATE CLASS AdvertisementThumbnail INHERIT JObject
   VAR f_imageFileName
   VAR f_imageUrl
   VAR f_constraint
   METHOD initFields_AdvertisementThumbnail()
   METHOD jifaces()
   METHOD jinit_AdvertisementThumbnail_0()
   METHOD getFileName_0()
   METHOD getUrl_0()
   METHOD getTwoDimensionalConstraint_0()
ENDCLASS

CREATE CLASS AdvertisementThumbnail_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementThumbnail_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementThumbnail_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementThumbnail_jstatics
   RETURN Self

METHOD initFields_AdvertisementThumbnail() CLASS AdvertisementThumbnail
   AdvertisementThumbnail_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementThumbnail
   RETURN " AdvertisementThumbnailInterface " + ::JObject:jifaces()

    
METHOD jinit_AdvertisementThumbnail_0() CLASS AdvertisementThumbnail
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementThumbnail()
   RETURN Self

    
METHOD getFileName_0() CLASS AdvertisementThumbnail
        RETURN Self:f_imageFileName

    
METHOD getUrl_0() CLASS AdvertisementThumbnail
        RETURN Self:f_imageUrl

    
METHOD getTwoDimensionalConstraint_0() CLASS AdvertisementThumbnail
        RETURN Self:f_constraint



