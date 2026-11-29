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
! package views.business.context.modules.storefront.customizer.generic.page
module PageView_m
  use JR_m
  use LogUtil_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: PageView
  contains
    procedure :: jm_view_0 => PageView_jm_view_0
  end type


contains

  function PageView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PageView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PageView)
      jresult => object
    end select
  end function

  recursive function PageView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PageView), pointer :: this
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
    this%jclass = 'PageView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N69488 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69488%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function PageView_jm_view_0(this) result(jresult)
    class(PageView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module PageView_m

