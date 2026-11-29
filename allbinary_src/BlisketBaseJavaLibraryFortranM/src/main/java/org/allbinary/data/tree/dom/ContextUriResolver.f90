!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!   
! Generated Code Do Not Modify
! package org.allbinary.data.tree.dom
module ContextUriResolver_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use CryptFileReader_m
  use AbFilePath_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use TransformInfoTemplateData_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use URIResolverStrings_m
  use BasicUriResolver_m
  implicit none

  type, extends(URIResolver) :: ContextUriResolver
    class(LogUtil), pointer :: f_logUtil => null()
    class(URIResolverStrings), pointer :: f_uriResolverStrings => null()
    class(BasicUriResolver), pointer :: f_basicURIResolver => null()
  contains
    procedure :: jm_resolve_2 => ContextUriResolver_jm_resolve_2
    procedure :: jm_toString_0 => ContextUriResolver_jm_toString_0
  end type


contains

  function ContextUriResolver_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextUriResolver), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextUriResolver)
      jresult => object
    end select
  end function

  recursive function ContextUriResolver_jnew_1(j_basicURIResolver) result(this)
    class(BasicUriResolver), target, optional :: j_basicURIResolver
    class(ContextUriResolver), pointer :: this
    allocate(this)
    this%jclass = 'ContextUriResolver'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_uriResolverStrings => URIResolverStrings_jm_getInstance_0()
    
        this%f_basicURIResolver => j_basicURIResolver
  end function

  recursive function ContextUriResolver_jm_resolve_2(this, j_href, j_base) result(jresult)
    class(ContextUriResolver), target :: this
    character(len=*), intent(in) :: j_href
    character(len=*), intent(in) :: j_base
    class(Source), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_fileAbPath
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp5
    class(CryptFileReader), pointer :: jtemp6
    class(TransformInfoTemplateData), pointer :: jtemp7
    class(TransformInfoTemplateData), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
            jtemp1 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_XSLPATH)
            jtemp2 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_INSTALLPATH)
            jtemp3 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_SEPARATOR)
            jdiscardRef => j_stringBuffer%jm_append_1(j_href)
            j_fileAbPath => AbFilePath_jnew_1(j_stringBuffer%jm_toString_0())
            associate (jstatic_N70058 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70058%jm_contains_1(jtemp4%f_XMLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_ATTEMPT)
                jdiscardRef => j_stringBuffer%jm_append_1(j_href)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_BASE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_base)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NEW_PATH)
                jdiscardRef => j_stringBuffer%jm_append_1(j_fileAbPath%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NOTE)
                jtemp5 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_XSLPATH)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_URL_GLOBAL)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_REQUIRED_EXTENSION)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicURIResolver%jm_getExtension_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_uriResolverStrings%f_RESOLVE)
            end if
            end associate
            jtemp7 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp8 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp6 => CryptFileReader_jnew_2(jtemp7%f_UNCRYPTED_EXTENSION, jtemp8%f_ENCRYPTED_EXTENSION)
            jresult => StreamSource_jnew_1(jtemp6%jm_getInputStream_1(j_fileAbPath))
            return
  end function

  recursive function ContextUriResolver_jm_toString_0(this) result(jresult)
    class(ContextUriResolver), target :: this
    character(len=:), allocatable :: jresult
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp9
        continue ! try
            jtemp9 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jresult = ((URLGLOBALS_jm_getMainPath_0() // jtemp9%f_INSTALLPATH) // this%f_uriResolverStrings%f_IMPORT_URL)
            return
  end function
end module ContextUriResolver_m

