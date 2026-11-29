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
! package org.allbinary.data.tables.user.commerce.inventory.item.downloads
module DownloadItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: DownloadItemsEntityInterface
  contains
    procedure :: jm_delete_1 => DownloadItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => DownloadItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => DownloadItemsEntityInterface_jm_update_1
  end type


contains

  function DownloadItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsEntityInterface)
      jresult => object
    end select
  end function

  function DownloadItemsEntityInterface_jnew_0() result(this)
    class(DownloadItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'DownloadItemsEntityInterface'
  end function

  recursive subroutine DownloadItemsEntityInterface_jm_delete_1(this, j_value)
    class(DownloadItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DownloadItemsEntityInterface.delete'
  end subroutine

  recursive subroutine DownloadItemsEntityInterface_jm_insert_1(this, j_values)
    class(DownloadItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: DownloadItemsEntityInterface.insert'
  end subroutine

  recursive subroutine DownloadItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(DownloadItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: DownloadItemsEntityInterface.update'
  end subroutine
end module DownloadItemsEntityInterface_m

