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
! package org.allbinary.business.user.commerce.inventory.item
module ItemFactoryUnused_m
  use JR_m
  use HashMap_m
  use MoneyException_m
  use TableMappingInterface_m
  use RequestParams_m
  use Item_m
  implicit none

  type, extends(JObject) :: ItemFactoryUnused
  end type


contains

  function ItemFactoryUnused_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ItemFactoryUnused), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ItemFactoryUnused)
      jresult => object
    end select
  end function

  recursive function ItemFactoryUnused_jnew_0() result(this)
    class(ItemFactoryUnused), pointer :: this
    allocate(this)
    this%jclass = 'ItemFactoryUnused'
        continue
  end function

  recursive function ItemFactoryUnused_jm_getInstance_1(j_hashMap) result(jresult)
    class(HashMap), target, optional :: j_hashMap
    class(TableMappingInterface), pointer :: jresult
        jresult => TableMappingInterface_jcast(Item_jnew_1(j_hashMap))
        return
  end function

  recursive function ItemFactoryUnused_jm_getInstance_1b(j_request) result(jresult)
    class(HttpServletRequest), target, optional :: j_request
    class(TableMappingInterface), pointer :: jresult
    class(RequestParams), pointer :: jtemp1
        jtemp1 => RequestParams_jnew_1(j_request)
        jresult => TableMappingInterface_jcast(Item_jnew_1(jtemp1%jm_toHashMap_0()))
        return
  end function
end module ItemFactoryUnused_m

