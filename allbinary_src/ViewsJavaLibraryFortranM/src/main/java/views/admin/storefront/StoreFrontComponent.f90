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
! package views.admin.storefront
module StoreFrontComponent_m
  use JR_m
  use StoreFront_m
  use StoreFrontInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: StoreFrontComponent
    class(StoreFrontInterface), pointer :: f_newStoreFrontInterface => null()
  contains
    procedure :: jm_view_0 => StoreFrontComponent_jm_view_0
  end type


contains

  function StoreFrontComponent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontComponent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontComponent)
      jresult => object
    end select
  end function

  recursive function StoreFrontComponent_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(StoreFrontComponent), pointer :: this
    class(PageContext), pointer :: jtemp1
    class(WeblisketSession), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontComponent'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_newStoreFrontInterface => StoreFrontInterface_jcast(StoreFront_jnew_1(HttpServletRequest_jcast(jtemp1%jm_getRequest_0())))
        if (.false.) then
            jtemp2 => this%jm_getWeblisketSession_0()
            call this%f_newStoreFrontInterface%jm_setName_1(jtemp2%jm_getStoreName_0())
        end if
  end function

  recursive function StoreFrontComponent_jm_view_0(this) result(jresult)
    class(StoreFrontComponent), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp3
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
end module StoreFrontComponent_m

