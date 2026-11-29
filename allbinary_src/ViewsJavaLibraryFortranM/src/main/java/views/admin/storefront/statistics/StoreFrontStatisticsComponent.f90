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
! package views.admin.storefront.statistics
module StoreFrontStatisticsComponent_m
  use JR_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use RealTimeStoreFrontStatistics_m
  use RealTimeStoreFrontStatisticsView_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: StoreFrontStatisticsComponent
    class(StoreFrontInterface), pointer :: f_newStoreFrontInterface => null()
    class(DomNodeInterface), pointer :: f_domNodeInterface => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => StoreFrontStatisticsComponent_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => StoreFrontStatisticsComponent_jm_view_0
  end type


contains

  function StoreFrontStatisticsComponent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontStatisticsComponent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontStatisticsComponent)
      jresult => object
    end select
  end function

  recursive function StoreFrontStatisticsComponent_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(StoreFrontStatisticsComponent), pointer :: this
    class(WeblisketSession), pointer :: jtemp1
    allocate(this)
    this%jclass = 'StoreFrontStatisticsComponent'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        this%f_newStoreFrontInterface => StoreFrontInterface_jcast(StoreFrontFactory_jm_getInstance_1(j_transformInfoInterface%jm_getStoreName_0()))
        jtemp1 => this%jm_getWeblisketSession_0()
        this%f_domNodeInterface => RealTimeStoreFrontStatisticsView_jnew_2(RealTimeStoreFrontStatistics_jnew_1(this%f_newStoreFrontInterface), jtemp1%jm_getRole_0())
  end function

  recursive subroutine StoreFrontStatisticsComponent_jm_addDomNodeInterfaces_0(this)
    class(StoreFrontStatisticsComponent), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this%f_domNodeInterface))
  end subroutine

  recursive function StoreFrontStatisticsComponent_jm_view_0(this) result(jresult)
    class(StoreFrontStatisticsComponent), target :: this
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module StoreFrontStatisticsComponent_m

