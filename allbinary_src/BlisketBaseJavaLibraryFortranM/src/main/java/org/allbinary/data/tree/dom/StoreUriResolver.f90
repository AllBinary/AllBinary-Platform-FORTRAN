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
module StoreUriResolver_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use CryptFileReader_m
  use AbFilePath_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use TransformInfoHttpStoreInterface_m
  use TransformInfoInterface_m
  use TransformInfoTemplateData_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use URIResolverStrings_m
  use BasicUriResolver_m
  implicit none

  type, extends(URIResolver) :: StoreUriResolver
    class(LogUtil), pointer :: f_logUtil => null()
    class(URIResolverStrings), pointer :: f_uriResolverStrings => null()
    class(BasicUriResolver), pointer :: f_basicURIResolver => null()
    class(TransformInfoInterface), pointer :: f_parentTransformInfoInterface => null()
  contains
    procedure :: jm_resolve_2 => StoreUriResolver_jm_resolve_2
    procedure :: jm_toString_0 => StoreUriResolver_jm_toString_0
  end type


contains

  function StoreUriResolver_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreUriResolver), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreUriResolver)
      jresult => object
    end select
  end function

  recursive function StoreUriResolver_jnew_2(j_parentTransformInfoInterface, j_basicURIResolver) result(this)
    class(TransformInfoInterface), target, optional :: j_parentTransformInfoInterface
    class(BasicUriResolver), target, optional :: j_basicURIResolver
    class(StoreUriResolver), pointer :: this
    allocate(this)
    this%jclass = 'StoreUriResolver'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_uriResolverStrings => URIResolverStrings_jm_getInstance_0()
    
    
        this%f_parentTransformInfoInterface => j_parentTransformInfoInterface
        this%f_basicURIResolver => j_basicURIResolver
  end function

  recursive function StoreUriResolver_jm_resolve_2(this, j_href, j_base) result(jresult)
    class(StoreUriResolver), target :: this
    character(len=*), intent(in) :: j_href
    character(len=*), intent(in) :: j_base
    class(Source), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(TransformInfoHttpStoreInterface), pointer :: j_transformInfoHttpStoreInterface
    class(AbPath), pointer :: j_fileAbPath
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp5
    class(AbPathData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp8
    class(CryptFileReader), pointer :: jtemp9
    class(TransformInfoTemplateData), pointer :: jtemp10
    class(TransformInfoTemplateData), pointer :: jtemp11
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
            j_transformInfoHttpStoreInterface => TransformInfoHttpStoreInterface_jcast(this%f_parentTransformInfoInterface)
            jtemp5 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jtemp4 => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
            jtemp6 => AbPathData_jm_getInstance_0()
            jtemp3 => jtemp4%jm_append_1(jtemp5%f_XSLPATH)
            jtemp2 => jtemp3%jm_append_1(j_transformInfoHttpStoreInterface%jm_getStoreName_0())
            jtemp1 => jtemp2%jm_append_1(jtemp6%f_SEPARATOR)
            jdiscardRef => jtemp1%jm_append_1(j_href)
            j_fileAbPath => AbPath_jcast(AbFilePath_jnew_1(j_stringBuffer%jm_toString_0()))
            associate (jstatic_N70964 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70964%jm_contains_1(jtemp7%f_XMLLOGGING)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_ATTEMPT)
                jdiscardRef => j_stringBuffer%jm_append_1(j_href)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_BASE)
                jdiscardRef => j_stringBuffer%jm_append_1(j_base)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NEW_PATH)
                jdiscardRef => j_stringBuffer%jm_append_1(j_fileAbPath%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_NOTE)
                jtemp8 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp8%f_XSLPATH)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_URL_GLOBAL)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_uriResolverStrings%f_REQUIRED_EXTENSION)
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_basicURIResolver%jm_getExtension_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_uriResolverStrings%f_RESOLVE)
            end if
            end associate
            jtemp10 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp11 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp9 => CryptFileReader_jnew_2(jtemp10%f_UNCRYPTED_EXTENSION, jtemp11%f_ENCRYPTED_EXTENSION)
            jresult => StreamSource_jnew_1(jtemp9%jm_getInputStream_1(j_fileAbPath))
            return
  end function

  recursive function StoreUriResolver_jm_toString_0(this) result(jresult)
    class(StoreUriResolver), target :: this
    character(len=:), allocatable :: jresult
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp12
        continue ! try
            jtemp12 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jresult = ((URLGLOBALS_jm_getMainPath_0() // jtemp12%f_XSLPATH) // '{Store Name if Any}/{import url}')
            return
  end function
end module StoreUriResolver_m

