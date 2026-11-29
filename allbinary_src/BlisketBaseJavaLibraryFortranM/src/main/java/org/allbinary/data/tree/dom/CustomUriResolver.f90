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
module CustomUriResolver_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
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

  type, extends(URIResolver) :: CustomUriResolver
    class(LogUtil), pointer :: f_logUtil => null()
    class(URIResolverStrings), pointer :: f_uriResolverStrings => null()
    character(len=:), allocatable :: f_path
    class(BasicUriResolver), pointer :: f_basicURIResolver => null()
  contains
    procedure :: jm_resolve_2 => CustomUriResolver_jm_resolve_2
    procedure :: jm_toString_0 => CustomUriResolver_jm_toString_0
  end type


contains

  function CustomUriResolver_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomUriResolver), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomUriResolver)
      jresult => object
    end select
  end function

  recursive function CustomUriResolver_jnew_2(j_path, j_basicURIResolver) result(this)
    character(len=*), intent(in) :: j_path
    class(BasicUriResolver), target, optional :: j_basicURIResolver
    class(CustomUriResolver), pointer :: this
    allocate(this)
    this%jclass = 'CustomUriResolver'
    this%f_path = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_uriResolverStrings => URIResolverStrings_jm_getInstance_0()
    
    
        this%f_path = j_path
        this%f_basicURIResolver => j_basicURIResolver
  end function

  recursive function CustomUriResolver_jm_resolve_2(this, j_href, j_base) result(jresult)
    class(CustomUriResolver), target :: this
    character(len=*), intent(in) :: j_href
    character(len=*), intent(in) :: j_base
    class(Source), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_fileAbPath
    class(AbPathData), pointer :: jtemp1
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
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_path)
            jtemp1 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_SEPARATOR)
            jdiscardRef => j_stringBuffer%jm_append_1(j_href)
            j_fileAbPath => AbPath_jcast(AbFilePath_jnew_1(j_stringBuffer%jm_toString_0()))
            associate (jstatic_N70051 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70051%jm_contains_1(jtemp2%f_XMLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_ATTEMPT)
                jdiscardRef => j_stringBuffer%jm_append_1(j_href)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_BASE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_base)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NEW_PATH)
                jdiscardRef => j_stringBuffer%jm_append_1(j_fileAbPath%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NOTE)
                jtemp3 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_XSLPATH)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_URL_GLOBAL)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_REQUIRED_EXTENSION)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicURIResolver%jm_getExtension_0())
            end if
            end associate
            jtemp5 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp6 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp4 => CryptFileReader_jnew_2(jtemp5%f_UNCRYPTED_EXTENSION, jtemp6%f_ENCRYPTED_EXTENSION)
            jresult => StreamSource_jnew_1(jtemp4%jm_getInputStream_1(j_fileAbPath))
            return
  end function

  recursive function CustomUriResolver_jm_toString_0(this) result(jresult)
    class(CustomUriResolver), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_path
        return
  end function
end module CustomUriResolver_m

