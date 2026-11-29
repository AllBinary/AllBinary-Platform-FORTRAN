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
! package org.allbinary.business.category.properties.root.store.theme
module RootStoreThemeCategoryProperties_m
  use JR_m
  use HashMap_m
  use RootStoreCategoryProperties_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use TransformInfoHttpStoreInterface_m
  use TransformInfoInterface_m
  use Node_m
  implicit none

  type, extends(RootStoreCategoryProperties) :: RootStoreThemeCategoryProperties
  contains
    procedure :: jm_initPath_0 => RootStoreThemeCategoryProperties_jm_initPath_0
  end type


contains

  function RootStoreThemeCategoryProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootStoreThemeCategoryProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootStoreThemeCategoryProperties)
      jresult => object
    end select
  end function

  recursive function RootStoreThemeCategoryProperties_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(RootStoreThemeCategoryProperties), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryProperties'
        continue ! super()
  end function

  recursive function RootStoreThemeCategoryProperties_jnew_2(j_transformInfoInterface, j_abPath) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_abPath
    class(RootStoreThemeCategoryProperties), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryProperties'
        continue ! super()
  end function

  recursive function RootStoreThemeCategoryProperties_jnew_2b(j_transformInfoInterface, j_node) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Node), target, optional :: j_node
    class(RootStoreThemeCategoryProperties), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryProperties'
        continue ! super()
  end function

  recursive function RootStoreThemeCategoryProperties_jnew_2c(j_transformInfoInterface, j_categoryPropertiesHashMap) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(RootStoreThemeCategoryProperties), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryProperties'
        continue ! super()
  end function

  recursive subroutine RootStoreThemeCategoryProperties_jm_initPath_0(this)
    class(RootStoreThemeCategoryProperties), target :: this
    class(TransformInfoHttpStoreInterface), pointer :: j_transformInfoHttpStoreInterface
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_abPath
    class(HttpServletRequest), pointer :: j_httpServletRequest
    class(AbPathData), pointer :: jtemp1
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp4
    class(StringUtil), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(StringUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoHttpStoreInterface => TransformInfoHttpStoreInterface_jcast(this%f_transformInfoInterface)
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_transformInfoHttpStoreInterface%jm_getStoreName_0())
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_SEPARATOR)
        jtemp2 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getName_0())
        jtemp3 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_SEPARATOR)
        jtemp4 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_THEMEPATH)
        jtemp5 => StringUtil_jm_getInstance_0()
        j_abPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp5%f_EMPTY_STRING)
        jtemp6 => j_transformInfoHttpStoreInterface%jm_getPageContext_0()
        j_httpServletRequest => HttpServletRequest_jcast(jtemp6%jm_getRequest_0())
        jtemp7 => StringUtil_jm_getInstance_0()
        this%f_webAppAbPath => AbPath_jnew_2((j_httpServletRequest%jm_getContextPath_0() // j_abPath%jm_toString_0()), jtemp7%f_EMPTY_STRING)
        jtemp8 => StringUtil_jm_getInstance_0()
        call this%jm_setRootFilePath_1(AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // j_abPath%jm_toString_0()), jtemp8%f_EMPTY_STRING))
  end subroutine
end module RootStoreThemeCategoryProperties_m

