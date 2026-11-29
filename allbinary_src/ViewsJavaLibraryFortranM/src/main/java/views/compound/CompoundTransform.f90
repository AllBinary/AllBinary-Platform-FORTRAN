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
! package views.compound
module CompoundTransform_m
  use JR_m
  use InputStream_m
  use BasicUriResolver_m
  use StoreUriResolver_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use AbTransformer_m
  use TransformInfoInterface_m
  use CompoundContextTransformInfoObjectConfig_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigInterface_m
  implicit none

  type, extends(AbTransformer) :: CompoundTransform
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
  end type


contains

  function CompoundTransform_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CompoundTransform), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CompoundTransform)
      jresult => object
    end select
  end function

  recursive function CompoundTransform_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CompoundTransform), pointer :: this
    class(CompoundContextTransformInfoObjectConfig), pointer :: j_objectConfig
    class(InputStream), pointer :: j_templateInputStream
    class(TransformInfoObjectConfigInterface), pointer :: jtemp1
    class(TransformInfoInterface), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CompoundTransform'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
        continue ! super()
        call this%jm_setURIResolver_1(URIResolver_jcast(StoreUriResolver_jnew_2(this%jm_getTransformInfoInterface_0(), BasicUriResolver_jcast(this%jm_getURIResolver_0()))))
        jtemp2 => this%jm_getTransformInfoInterface_0()
        jtemp1 => jtemp2%jm_getObjectConfigInterface_0()
        j_objectConfig => CompoundContextTransformInfoObjectConfig_jnew_3(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0(), jtemp1%jm_toXmlDoc_0())
        associate (jstatic_N71800 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71800%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3((JR_unescape('\nObjectConfig: \n') // j_objectConfig%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        j_templateInputStream => j_objectConfig%jm_createInputStream_0()
        call this%jm_setInputStream_1(j_templateInputStream)
  end function
end module CompoundTransform_m

