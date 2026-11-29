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
! package org.allbinary.business.context.modules.storefront.statistics.users
module StoreFrontUsersStatisticsView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use StoreFrontUsersStatisticsInterface_m
  use StoreFrontUsersStatisticsData_m
  implicit none

  type, extends(DomNodeInterface) :: StoreFrontUsersStatisticsView
    class(StoreFrontUsersStatisticsInterface), pointer :: f_storeFrontUsersStatisticsInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreFrontUsersStatisticsView_jm_toXmlNode_1
  end type


contains

  function StoreFrontUsersStatisticsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontUsersStatisticsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontUsersStatisticsView)
      jresult => object
    end select
  end function

  recursive function StoreFrontUsersStatisticsView_jnew_1(j_storeFrontUsersStatisticsInterface) result(this)
    class(StoreFrontUsersStatisticsInterface), target, optional :: j_storeFrontUsersStatisticsInterface
    class(StoreFrontUsersStatisticsView), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontUsersStatisticsView'
    
        this%f_storeFrontUsersStatisticsInterface => j_storeFrontUsersStatisticsInterface
  end function

  recursive function StoreFrontUsersStatisticsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreFrontUsersStatisticsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(StoreFrontUsersStatisticsData), pointer :: jtemp1
        j_hashMap => this%f_storeFrontUsersStatisticsInterface%jm_toHashMap_0()
        jtemp1 => StoreFrontUsersStatisticsData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, j_hashMap)
        jresult => j_node
        return
  end function
end module StoreFrontUsersStatisticsView_m

