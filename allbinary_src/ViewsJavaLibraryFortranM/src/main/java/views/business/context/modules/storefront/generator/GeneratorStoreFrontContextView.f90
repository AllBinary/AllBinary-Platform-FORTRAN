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
module GeneratorStoreFrontContextView_m
  use JR_m
  use LogUtil_m
  use StringUtil_m
  use TransformsGeneratorUtil_m
  use TransformInfoInterface_m
  use TransformInfosData_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: GeneratorStoreFrontContextView
  contains
    procedure :: jm_view_1 => GeneratorStoreFrontContextView_jm_view_1
    procedure :: jm_view_0 => GeneratorStoreFrontContextView_jm_view_0
  end type


contains

  function GeneratorStoreFrontContextView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeneratorStoreFrontContextView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeneratorStoreFrontContextView)
      jresult => object
    end select
  end function

  recursive function GeneratorStoreFrontContextView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(GeneratorStoreFrontContextView), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GeneratorStoreFrontContextView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N69770 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69770%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function GeneratorStoreFrontContextView_jm_view_1(this, j_group) result(jresult)
    class(GeneratorStoreFrontContextView), target :: this
    character(len=*), intent(in) :: j_group
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_result
    class(TransformsGeneratorUtil), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
        jtemp2 => TransformsGeneratorUtil_jm_getInstance_0()
        j_result = jtemp2%jm_generateComponentsFromObjectConfig_3(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0(), j_group)
        associate (jstatic_N70042 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70042%jm_contains_1(jtemp3%f_JSPEXTRAOUTPUT)) then
            jresult = j_result
            return
        else
            jtemp4 => StringUtil_jm_getInstance_0()
            jresult = jtemp4%f_EMPTY_STRING
            return
        end if
        end associate
  end function

  recursive function GeneratorStoreFrontContextView_jm_view_0(this) result(jresult)
    class(GeneratorStoreFrontContextView), target :: this
    character(len=:), allocatable :: jresult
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
            jtemp5 => TransformInfosData_jm_getInstance_0()
            jresult = this%jm_view_1(jtemp5%f_ALL)
            return
  end function
end module GeneratorStoreFrontContextView_m

