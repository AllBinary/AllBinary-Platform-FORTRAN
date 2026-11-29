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
module BasicUriResolver_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use CryptFileReader_m
  use AbFilePath_m
  use AbPath_m
  use StringMaker_m
  use TransformInfoTemplateData_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use URIResolverStrings_m
  implicit none

  type, extends(URIResolver) :: BasicUriResolver
    class(LogUtil), pointer :: f_logUtil => null()
    class(URIResolverStrings), pointer :: f_uriResolverStrings => null()
    character(len=:), allocatable :: f_extension
  contains
    procedure :: jm_getExtension_0 => BasicUriResolver_jm_getExtension_0
    procedure :: jm_resolve_2 => BasicUriResolver_jm_resolve_2
    procedure :: jm_toString_0 => BasicUriResolver_jm_toString_0
  end type


contains

  function BasicUriResolver_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicUriResolver), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicUriResolver)
      jresult => object
    end select
  end function

  recursive function BasicUriResolver_jnew_1(j_extension) result(this)
    character(len=*), intent(in) :: j_extension
    class(BasicUriResolver), pointer :: this
    allocate(this)
    this%jclass = 'BasicUriResolver'
    this%f_extension = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_uriResolverStrings => URIResolverStrings_jm_getInstance_0()
    
        this%f_extension = j_extension
  end function

  recursive function BasicUriResolver_jm_getExtension_0(this) result(jresult)
    class(BasicUriResolver), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_extension
        return
  end function

  recursive function BasicUriResolver_jm_resolve_2(this, j_href, j_base) result(jresult)
    class(BasicUriResolver), target :: this
    character(len=*), intent(in) :: j_href
    character(len=*), intent(in) :: j_base
    class(Source), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_abPath
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp3
    class(CryptFileReader), pointer :: jtemp4
    class(TransformInfoTemplateData), pointer :: jtemp5
    class(TransformInfoTemplateData), pointer :: jtemp6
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
            jdiscardRef => j_stringBuffer%jm_append_1(j_href)
            j_abPath => AbPath_jcast(AbFilePath_jnew_1(j_stringBuffer%jm_toString_0()))
            associate (jstatic_N69956 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69956%jm_contains_1(jtemp2%f_XMLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_ATTEMPT)
                jdiscardRef => j_stringBuffer%jm_append_1(j_href)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_BASE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_base)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NEW_PATH)
                jdiscardRef => j_stringBuffer%jm_append_1(j_abPath%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NOTE)
                jtemp3 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_XSLPATH)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_URL_GLOBAL)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_REQUIRED_EXTENSION)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_extension)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_uriResolverStrings%f_RESOLVE)
            end if
            end associate
            jtemp5 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp6 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp4 => CryptFileReader_jnew_2(jtemp5%f_UNCRYPTED_EXTENSION, jtemp6%f_ENCRYPTED_EXTENSION)
            jresult => StreamSource_jnew_1(jtemp4%jm_getInputStream_1(j_abPath))
            return
  end function

  recursive function BasicUriResolver_jm_toString_0(this) result(jresult)
    class(BasicUriResolver), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp7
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
            jtemp7 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_XSLPATH)
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_IMPORT_URL)
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function
end module BasicUriResolver_m

