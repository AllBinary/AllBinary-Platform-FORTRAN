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
! package org.allbinary.business.context.modules.storefront.statistics
module RealTimeStoreFrontStatisticsView_m
  use JR_m
  use StoreFrontAdvertisementsStatisticsInterface_m
  use StoreFrontAdvertisementsStatisticsView_m
  use StoreFrontInventoryStatisticsInterface_m
  use StoreFrontInventoryStatisticsView_m
  use StoreFrontOrdersHistoryStatisticsInterface_m
  use StoreFrontOrdersHistoryStatisticsView_m
  use StoreFrontUsersStatisticsInterface_m
  use StoreFrontUsersStatisticsView_m
  use UserRole_m
  use UserRoleFactory_m
  use DomNodeInterface_m
  use Document_m
  use Node_m
  use StoreFrontStatisticsInterface_m
  use StoreFrontStatisticsData_m
  implicit none

  type, extends(DomNodeInterface) :: RealTimeStoreFrontStatisticsView
    class(StoreFrontStatisticsInterface), pointer :: f_storeFrontStatisticsInterface => null()
    class(UserRole), pointer :: f_userRole => null()
  contains
    procedure :: jm_toXmlNode_1 => RealTimeStoreFrontStatisticsView_jm_toXmlNode_1
  end type


contains

  function RealTimeStoreFrontStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RealTimeStoreFrontStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RealTimeStoreFrontStatisticsView)
      jresult => object
    end select
  end function

  recursive function RealTimeStoreFrontStatisticsView_jnew_2(j_storeFrontStatisticsInterface, j_userRole) result(this)
    class(StoreFrontStatisticsInterface), target, optional :: j_storeFrontStatisticsInterface
    class(UserRole), target, optional :: j_userRole
    class(RealTimeStoreFrontStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'RealTimeStoreFrontStatisticsView'
    
    
        this%f_storeFrontStatisticsInterface => j_storeFrontStatisticsInterface
        this%f_userRole => j_userRole
  end function

  recursive function RealTimeStoreFrontStatisticsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(RealTimeStoreFrontStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: j_storeFrontAdvertisementsStatisticsInterface
    class(DomNodeInterface), pointer :: j_storeFrontAdvertisementsStatisticsDomNodeInterface
    class(StoreFrontInventoryStatisticsInterface), pointer :: j_storeFrontInventoryStatisticsInterface
    class(DomNodeInterface), pointer :: j_storeFrontInventoryStatisticsDomNodeInterface
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: j_storeFrontOrdersHistoryStatisticsInterface
    class(DomNodeInterface), pointer :: j_storeFrontOrdersHistoryStatisticsDomNodeInterface
    class(StoreFrontUsersStatisticsInterface), pointer :: j_storeFrontUsersStatisticsInterface
    class(DomNodeInterface), pointer :: j_storeFrontUsersStatisticsDomNodeInterface
    class(StoreFrontStatisticsData), pointer :: jtemp1
    class(UserRoleFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StoreFrontStatisticsData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp1%f_NAME)
        j_storeFrontAdvertisementsStatisticsInterface => this%f_storeFrontStatisticsInterface%jm_getAdvertisements_0()
        j_storeFrontAdvertisementsStatisticsDomNodeInterface => StoreFrontAdvertisementsStatisticsView_jnew_1(j_storeFrontAdvertisementsStatisticsInterface)
        call j_node%jm_appendChild_1(j_storeFrontAdvertisementsStatisticsDomNodeInterface%jm_toXmlNode_1(j_document))
        j_storeFrontInventoryStatisticsInterface => this%f_storeFrontStatisticsInterface%jm_getInventory_0()
        j_storeFrontInventoryStatisticsDomNodeInterface => StoreFrontInventoryStatisticsView_jnew_1(j_storeFrontInventoryStatisticsInterface)
        call j_node%jm_appendChild_1(j_storeFrontInventoryStatisticsDomNodeInterface%jm_toXmlNode_1(j_document))
        j_storeFrontOrdersHistoryStatisticsInterface => this%f_storeFrontStatisticsInterface%jm_getOrders_0()
        j_storeFrontOrdersHistoryStatisticsDomNodeInterface => StoreFrontOrdersHistoryStatisticsView_jnew_1(j_storeFrontOrdersHistoryStatisticsInterface)
        call j_node%jm_appendChild_1(j_storeFrontOrdersHistoryStatisticsDomNodeInterface%jm_toXmlNode_1(j_document))
        jtemp2 => UserRoleFactory_jm_getInstance_0()
        if (JR_same(this%f_userRole, jtemp2%f_ADMINISTRATOR)) then
            j_storeFrontUsersStatisticsInterface => this%f_storeFrontStatisticsInterface%jm_getUsers_0()
            j_storeFrontUsersStatisticsDomNodeInterface => StoreFrontUsersStatisticsView_jnew_1(j_storeFrontUsersStatisticsInterface)
            call j_node%jm_appendChild_1(j_storeFrontUsersStatisticsDomNodeInterface%jm_toXmlNode_1(j_document))
        end if
        jresult => j_node
        return
  end function
end module RealTimeStoreFrontStatisticsView_m

