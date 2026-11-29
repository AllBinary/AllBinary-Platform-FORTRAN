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
! package org.allbinary.business.context.modules.storefront.statistics.orders.history
module StoreFrontOrdersHistoryStatisticsView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use StoreFrontOrdersHistoryStatisticsInterface_m
  use StoreFrontOrdersHistoryStatisticsData_m
  implicit none

  type, extends(DomNodeInterface) :: StoreFrontOrdersHistoryStatisticsView
    class(StoreFrontOrdersHistoryStatisticsInterface), pointer :: f_storeFrontOrdersHistoryStatisticsInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreFrontOrdersHistoryStatisticsView_jm_toXmlNode_1
  end type


contains

  function StoreFrontOrdersHistoryStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontOrdersHistoryStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontOrdersHistoryStatisticsView)
      jresult => object
    end select
  end function

  recursive function StoreFrontOrdersHistoryStatisticsView_jnew_1(j_storeFrontOrdersHistoryStatisticsInterface) result(this)
    class(StoreFrontOrdersHistoryStatisticsInterface), target, optional :: j_storeFrontOrdersHistoryStatisticsInterface
    class(StoreFrontOrdersHistoryStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontOrdersHistoryStatisticsView'
    
        this%f_storeFrontOrdersHistoryStatisticsInterface => j_storeFrontOrdersHistoryStatisticsInterface
  end function

  recursive function StoreFrontOrdersHistoryStatisticsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreFrontOrdersHistoryStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(StoreFrontOrdersHistoryStatisticsData), pointer :: jtemp1
        j_hashMap => this%f_storeFrontOrdersHistoryStatisticsInterface%jm_toHashMap_0()
        jtemp1 => StoreFrontOrdersHistoryStatisticsData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, j_hashMap)
        jresult => j_node
        return
  end function
end module StoreFrontOrdersHistoryStatisticsView_m

