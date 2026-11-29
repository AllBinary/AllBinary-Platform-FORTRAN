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
! package org.allbinary.business.context.modules.storefront.statistics.advertisements
module StoreFrontAdvertisementsStatisticsView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use StoreFrontAdvertisementsStatisticsInterface_m
  use StoreFrontAdvertisementsStatisticsData_m
  implicit none

  type, extends(DomNodeInterface) :: StoreFrontAdvertisementsStatisticsView
    class(StoreFrontAdvertisementsStatisticsInterface), pointer :: f_storeFrontAdvertisementsStatisticsInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreFrontAdvertisementsStatisticsView_jm_toXmlNode_1
  end type


contains

  function StoreFrontAdvertisementsStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontAdvertisementsStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontAdvertisementsStatisticsView)
      jresult => object
    end select
  end function

  recursive function StoreFrontAdvertisementsStatisticsView_jnew_1(j_storeFrontAdvertisementsStatisticsInterface) result(this)
    class(StoreFrontAdvertisementsStatisticsInterface), target, optional :: j_storeFrontAdvertisementsStatisticsInterface
    class(StoreFrontAdvertisementsStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontAdvertisementsStatisticsView'
    
        this%f_storeFrontAdvertisementsStatisticsInterface => j_storeFrontAdvertisementsStatisticsInterface
  end function

  recursive function StoreFrontAdvertisementsStatisticsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreFrontAdvertisementsStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(StoreFrontAdvertisementsStatisticsData), pointer :: jtemp1
        j_hashMap => this%f_storeFrontAdvertisementsStatisticsInterface%jm_toHashMap_0()
        jtemp1 => StoreFrontAdvertisementsStatisticsData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, j_hashMap)
        jresult => j_node
        return
  end function
end module StoreFrontAdvertisementsStatisticsView_m

