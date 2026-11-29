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
! package views.business.context.modules.storefront.generator
module PreviewGeneratorStoreFrontContextView_m
  use JR_m
  use LogUtil_m
  use TransformInfoData_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use TransformInfosData_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use GeneratorStoreFrontContextView_m
  implicit none

  type, extends(GeneratorStoreFrontContextView) :: PreviewGeneratorStoreFrontContextView
  contains
    procedure :: jm_view_0 => PreviewGeneratorStoreFrontContextView_jm_view_0
  end type


contains

  function PreviewGeneratorStoreFrontContextView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreviewGeneratorStoreFrontContextView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreviewGeneratorStoreFrontContextView)
      jresult => object
    end select
  end function

  recursive function PreviewGeneratorStoreFrontContextView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PreviewGeneratorStoreFrontContextView), pointer :: this
    allocate(this)
    this%jclass = 'PreviewGeneratorStoreFrontContextView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function PreviewGeneratorStoreFrontContextView_jm_view_0(this) result(jresult)
    class(PreviewGeneratorStoreFrontContextView), target :: this
    character(len=:), allocatable :: jresult
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(HashMap), pointer :: jtemp1
    class(TransformInfoData), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(TransformInfosData), pointer :: jtemp4
    class(TransformInfosData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
            jtemp3 => CommonSeps_jm_getInstance_0()
            jtemp4 => TransformInfosData_jm_getInstance_0()
            jtemp2 => TransformInfoData_jm_getInstance_0()
            jtemp1 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
            jdiscardRef => jtemp1%jm_put_2(jtemp2%f_PARTIAL, (jtemp3%f_SPACE // jtemp4%f_PREVIEW))
            jtemp5 => TransformInfosData_jm_getInstance_0()
            jresult = this%jm_view_1(jtemp5%f_PREVIEW)
            return
  end function
end module PreviewGeneratorStoreFrontContextView_m

