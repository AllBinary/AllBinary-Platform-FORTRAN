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
! package org.allbinary.logic.visual.transform
module TransformFactory_m
  use JR_m
  use HashMap_m
  use TransformInfoEntity_m
  use TransformInfoEntityBuilder_m
  use LogUtil_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use TransformInfoData_m
  use TransformInfoHttpFactory_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use TransformInfoObjectFactory_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInterface_m
  implicit none

  type, extends(JObject) :: TransformFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getInstance_3 => TransformFactory_jm_getInstance_3
    procedure :: jm_getInstance_3b => TransformFactory_jm_getInstance_3b
    procedure :: jm_getInstance_2 => TransformFactory_jm_getInstance_2
  end type

  class(TransformFactory), pointer, save :: TransformFactory_jcell_instance => null()
  logical, save :: TransformFactory_jset_instance = .false.

contains

  function TransformFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformFactory)
      jresult => object
    end select
  end function

  function TransformFactory_jstatic_instance() result(jresult)
    class(TransformFactory), pointer :: jresult
    if (.not. TransformFactory_jset_instance) then
      TransformFactory_jset_instance = .true.
      TransformFactory_jcell_instance => TransformFactory_jnew_0()
    end if
    jresult => TransformFactory_jcell_instance
  end function

  subroutine TransformFactory_jsetstatic_instance(jvalue)
    class(TransformFactory), target, optional :: jvalue
    TransformFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformFactory_jcell_instance => jvalue
    else
      TransformFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformFactory_jnew_0() result(this)
    class(TransformFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function TransformFactory_jm_getInstance_0() result(jresult)
    class(TransformFactory), pointer :: jresult
        jresult => TransformFactory_jstatic_instance()
        return
  end function

  recursive function TransformFactory_jm_getInstance_3(this, j_abeClientInformation, j_viewName, j_ownerTransformInfoInterface) result(jresult)
    class(TransformFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_viewName
    class(TransformInfoInterface), target, optional :: j_ownerTransformInfoInterface
    class(TransformInterface), pointer :: jresult
    class(TransformInfoHttpInterface), pointer :: j_ownerTransformInfoHttpInterface
    class(TransformInfoEntity), pointer :: j_transformInfoEntity
    class(TransformInfoInterface), pointer :: j_transformInfoInterface
    class(JObject), pointer :: j_anyType
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformInfoObjectFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N73402 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73402%jm_contains_1(jtemp1%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3(('Creating Transform: ' // j_viewName), this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_ownerTransformInfoHttpInterface => TransformInfoHttpInterface_jcast(j_ownerTransformInfoInterface)
            j_transformInfoEntity => TransformInfoEntityBuilder_jm_getInstance_0()
            j_transformInfoInterface => j_transformInfoEntity%jm_get_3(j_viewName, j_ownerTransformInfoHttpInterface%jm_getPropertiesHashMap_0(), j_ownerTransformInfoHttpInterface%jm_getPageContext_0())
            if ((.not. associated(j_transformInfoInterface))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            call j_transformInfoInterface%jm_setChild_0()
            jtemp2 => TransformInfoObjectFactory_jm_getInstance_0()
            j_anyType => jtemp2%jm_getInstance_2(j_abeClientInformation, j_transformInfoInterface)
            associate (jstatic_N73865 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73865%jm_contains_1(jtemp3%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3(('Created Transform: ' // j_viewName), this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            jresult => TransformInterface_jcast(j_anyType)
            return
  end function

  recursive function TransformFactory_jm_getInstance_3b(this, j_abeClientInformation, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInterface), pointer :: jresult
    class(TransformInfoData), pointer :: j_transformInfoData
    class(TransformInfoEntity), pointer :: j_transformInfoEntity
    class(TransformInfoInterface), pointer :: j_transformInfoInterface
    class(JObject), pointer :: j_anyType
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(TransformInfoObjectFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(TransformInfoData), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_transformInfoData => TransformInfoData_jm_getInstance_0()
            associate (jstatic_N74382 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74382%jm_contains_1(jtemp5%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3(('Creating Transform: ' // j_propertiesHashMap%jm_get_1(j_transformInfoData%f_NAME)), this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_transformInfoEntity => TransformInfoEntityBuilder_jm_getInstance_0()
            j_transformInfoInterface => j_transformInfoEntity%jm_get_3(JR_toString(j_propertiesHashMap%jm_get_1(j_transformInfoData%f_NAME)), j_propertiesHashMap, j_pageContext)
            if (associated(j_transformInfoInterface)) then
                call j_transformInfoInterface%jm_override_1(j_propertiesHashMap)
            else
                j_transformInfoInterface => TransformInfoInterface_jcast(TransformInfoHttpFactory_jm_getInstance_2(j_propertiesHashMap, j_pageContext))
            end if
            jtemp6 => TransformInfoObjectFactory_jm_getInstance_0()
            j_anyType => jtemp6%jm_getInstance_2(j_abeClientInformation, j_transformInfoInterface)
            associate (jstatic_N74901 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74901%jm_contains_1(jtemp7%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3(('Created Transform: ' // j_propertiesHashMap%jm_get_1(j_transformInfoData%f_NAME)), this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            jresult => TransformInterface_jcast(j_anyType)
            return
  end function

  recursive function TransformFactory_jm_getInstance_2(this, j_abeClientInformation, j_transformInfoInterface) result(jresult)
    class(TransformFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInterface), pointer :: jresult
    class(JObject), pointer :: j_anyType
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(TransformInfoObjectFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N75562 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75562%jm_contains_1(jtemp10%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3(('Creating Transform: ' // j_transformInfoInterface%jm_getName_0()), this, 'getInstance(TransformInfoInterface)')
            end if
            end associate
            jtemp11 => TransformInfoObjectFactory_jm_getInstance_0()
            j_anyType => jtemp11%jm_getInstance_2(j_abeClientInformation, j_transformInfoInterface)
            associate (jstatic_N75759 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75759%jm_contains_1(jtemp12%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3(('Created Transform: ' // j_transformInfoInterface%jm_getName_0()), this, 'getInstance(TransformInfoInterface)')
            end if
            end associate
            jresult => TransformInterface_jcast(j_anyType)
            return
  end function
end module TransformFactory_m

