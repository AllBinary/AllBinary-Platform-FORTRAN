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
! package org.allbinary.business.context.modules.storefront.statistics.inventory
module StoreFrontInventoryStatisticsView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use StoreFrontInventoryStatisticsInterface_m
  use StoreFrontInventoryStatisticsData_m
  implicit none

  type, extends(DomNodeInterface) :: StoreFrontInventoryStatisticsView
    class(StoreFrontInventoryStatisticsInterface), pointer :: f_storeFrontInventoryStatisticsInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreFrontInventoryStatisticsView_jm_toXmlNode_1
  end type


contains

  function StoreFrontInventoryStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontInventoryStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontInventoryStatisticsView)
      jresult => object
    end select
  end function

  recursive function StoreFrontInventoryStatisticsView_jnew_1(j_storeFrontInventoryStatisticsInterface) result(this)
    class(StoreFrontInventoryStatisticsInterface), target, optional :: j_storeFrontInventoryStatisticsInterface
    class(StoreFrontInventoryStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontInventoryStatisticsView'
    
        this%f_storeFrontInventoryStatisticsInterface => j_storeFrontInventoryStatisticsInterface
  end function

  recursive function StoreFrontInventoryStatisticsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreFrontInventoryStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(StoreFrontInventoryStatisticsData), pointer :: jtemp1
        j_hashMap => this%f_storeFrontInventoryStatisticsInterface%jm_toHashMap_0()
        jtemp1 => StoreFrontInventoryStatisticsData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, j_hashMap)
        jresult => j_node
        return
  end function
end module StoreFrontInventoryStatisticsView_m

