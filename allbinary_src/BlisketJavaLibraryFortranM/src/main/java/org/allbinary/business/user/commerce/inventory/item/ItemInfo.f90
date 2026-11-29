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
module ItemInfo_m
  use JR_m
  implicit none

  type, extends(JObject) :: ItemInfo
    type(JString), allocatable :: f_type(:)
    type(JString), allocatable :: f_view(:)
    type(JString), allocatable :: f_data(:)
    type(JString), allocatable :: f_creationDate(:)
    type(JString), allocatable :: f_lastModified(:)
  end type


contains

  function ItemInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ItemInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ItemInfo)
      jresult => object
    end select
  end function

  recursive function ItemInfo_jnew_0() result(this)
    class(ItemInfo), pointer :: this
    allocate(this)
    this%jclass = 'ItemInfo'
    
    
    
    
    
        continue
  end function
end module ItemInfo_m

