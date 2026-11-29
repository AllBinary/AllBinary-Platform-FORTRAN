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
module ItemInterface_m
  use JR_m
  use Money_m
  use TableMappingInterface_m
  implicit none

  type, extends(TableMappingInterface) :: ItemInterface
  contains
    procedure :: jm_setId_1 => ItemInterface_jm_setId_1
    procedure :: jm_setNumber_1 => ItemInterface_jm_setNumber_1
    procedure :: jm_setInBaskets_1 => ItemInterface_jm_setInBaskets_1
    procedure :: jm_setWeight_1 => ItemInterface_jm_setWeight_1
    procedure :: jm_setEnabled_1 => ItemInterface_jm_setEnabled_1
    procedure :: jm_setNewOrUsed_1 => ItemInterface_jm_setNewOrUsed_1
    procedure :: jm_setSummary_1 => ItemInterface_jm_setSummary_1
    procedure :: jm_setDistributor_1 => ItemInterface_jm_setDistributor_1
    procedure :: jm_setIdUsedByDistributor_1 => ItemInterface_jm_setIdUsedByDistributor_1
    procedure :: jm_setProducedBy_1 => ItemInterface_jm_setProducedBy_1
    procedure :: jm_setProductionDate_1 => ItemInterface_jm_setProductionDate_1
    procedure :: jm_setStartProductionDate_1 => ItemInterface_jm_setStartProductionDate_1
    procedure :: jm_setDescription_1 => ItemInterface_jm_setDescription_1
    procedure :: jm_setKeywords_1 => ItemInterface_jm_setKeywords_1
    procedure :: jm_setCategory_1 => ItemInterface_jm_setCategory_1
    procedure :: jm_setType_1 => ItemInterface_jm_setType_1
    procedure :: jm_setSmallImage_1 => ItemInterface_jm_setSmallImage_1
    procedure :: jm_setMediumImage_1 => ItemInterface_jm_setMediumImage_1
    procedure :: jm_setLargeImage_1 => ItemInterface_jm_setLargeImage_1
    procedure :: jm_setTimeEntered_1 => ItemInterface_jm_setTimeEntered_1
    procedure :: jm_setLastModified_1 => ItemInterface_jm_setLastModified_1
    procedure :: jm_setPrice_1 => ItemInterface_jm_setPrice_1
    procedure :: jm_setComment_1 => ItemInterface_jm_setComment_1
    procedure :: jm_setCustoms_1 => ItemInterface_jm_setCustoms_1
    procedure :: jm_setDownloads_1 => ItemInterface_jm_setDownloads_1
    procedure :: jm_setGroups_1 => ItemInterface_jm_setGroups_1
    procedure :: jm_setOptions_1 => ItemInterface_jm_setOptions_1
    procedure :: jm_setPermissions_1 => ItemInterface_jm_setPermissions_1
    procedure :: jm_setSpecials_1 => ItemInterface_jm_setSpecials_1
    procedure :: jm_getId_0 => ItemInterface_jm_getId_0
    procedure :: jm_getNumber_0 => ItemInterface_jm_getNumber_0
    procedure :: jm_getInBaskets_0 => ItemInterface_jm_getInBaskets_0
    procedure :: jm_getWeight_0 => ItemInterface_jm_getWeight_0
    procedure :: jm_getEnabled_0 => ItemInterface_jm_getEnabled_0
    procedure :: jm_getNewOrUsed_0 => ItemInterface_jm_getNewOrUsed_0
    procedure :: jm_getSummary_0 => ItemInterface_jm_getSummary_0
    procedure :: jm_getDistributor_0 => ItemInterface_jm_getDistributor_0
    procedure :: jm_getIdUsedByDistributor_0 => ItemInterface_jm_getIdUsedByDistributor_0
    procedure :: jm_getProducedBy_0 => ItemInterface_jm_getProducedBy_0
    procedure :: jm_getProductionDate_0 => ItemInterface_jm_getProductionDate_0
    procedure :: jm_getStartProductionDate_0 => ItemInterface_jm_getStartProductionDate_0
    procedure :: jm_getDescription_0 => ItemInterface_jm_getDescription_0
    procedure :: jm_getKeywords_0 => ItemInterface_jm_getKeywords_0
    procedure :: jm_getCategory_0 => ItemInterface_jm_getCategory_0
    procedure :: jm_getType_0 => ItemInterface_jm_getType_0
    procedure :: jm_getSmallImage_0 => ItemInterface_jm_getSmallImage_0
    procedure :: jm_getMediumImage_0 => ItemInterface_jm_getMediumImage_0
    procedure :: jm_getLargeImage_0 => ItemInterface_jm_getLargeImage_0
    procedure :: jm_getTimeEntered_0 => ItemInterface_jm_getTimeEntered_0
    procedure :: jm_getLastModified_0 => ItemInterface_jm_getLastModified_0
    procedure :: jm_getPrice_0 => ItemInterface_jm_getPrice_0
    procedure :: jm_getComment_0 => ItemInterface_jm_getComment_0
    procedure :: jm_getCustoms_0 => ItemInterface_jm_getCustoms_0
    procedure :: jm_getDownloads_0 => ItemInterface_jm_getDownloads_0
    procedure :: jm_getGroups_0 => ItemInterface_jm_getGroups_0
    procedure :: jm_getOptions_0 => ItemInterface_jm_getOptions_0
    procedure :: jm_getPermissions_0 => ItemInterface_jm_getPermissions_0
    procedure :: jm_getSpecials_0 => ItemInterface_jm_getSpecials_0
    procedure :: jm_getTotal_0 => ItemInterface_jm_getTotal_0
  end type


contains

  function ItemInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ItemInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ItemInterface)
      jresult => object
    end select
  end function

  function ItemInterface_jnew_0() result(this)
    class(ItemInterface), pointer :: this
    allocate(this)
    this%jclass = 'ItemInterface'
  end function

  recursive subroutine ItemInterface_jm_setId_1(this, j_itemId)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_itemId
    error stop 'AbstractMethodError: ItemInterface.setId'
  end subroutine

  recursive subroutine ItemInterface_jm_setNumber_1(this, j_number)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_number
    error stop 'AbstractMethodError: ItemInterface.setNumber'
  end subroutine

  recursive subroutine ItemInterface_jm_setInBaskets_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setInBaskets'
  end subroutine

  recursive subroutine ItemInterface_jm_setWeight_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setWeight'
  end subroutine

  recursive subroutine ItemInterface_jm_setEnabled_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setEnabled'
  end subroutine

  recursive subroutine ItemInterface_jm_setNewOrUsed_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setNewOrUsed'
  end subroutine

  recursive subroutine ItemInterface_jm_setSummary_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setSummary'
  end subroutine

  recursive subroutine ItemInterface_jm_setDistributor_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setDistributor'
  end subroutine

  recursive subroutine ItemInterface_jm_setIdUsedByDistributor_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setIdUsedByDistributor'
  end subroutine

  recursive subroutine ItemInterface_jm_setProducedBy_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setProducedBy'
  end subroutine

  recursive subroutine ItemInterface_jm_setProductionDate_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setProductionDate'
  end subroutine

  recursive subroutine ItemInterface_jm_setStartProductionDate_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setStartProductionDate'
  end subroutine

  recursive subroutine ItemInterface_jm_setDescription_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setDescription'
  end subroutine

  recursive subroutine ItemInterface_jm_setKeywords_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setKeywords'
  end subroutine

  recursive subroutine ItemInterface_jm_setCategory_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setCategory'
  end subroutine

  recursive subroutine ItemInterface_jm_setType_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setType'
  end subroutine

  recursive subroutine ItemInterface_jm_setSmallImage_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setSmallImage'
  end subroutine

  recursive subroutine ItemInterface_jm_setMediumImage_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setMediumImage'
  end subroutine

  recursive subroutine ItemInterface_jm_setLargeImage_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setLargeImage'
  end subroutine

  recursive subroutine ItemInterface_jm_setTimeEntered_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setTimeEntered'
  end subroutine

  recursive subroutine ItemInterface_jm_setLastModified_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setLastModified'
  end subroutine

  recursive subroutine ItemInterface_jm_setPrice_1(this, j_value)
    class(ItemInterface), target :: this
    class(Money), target, optional :: j_value
    error stop 'AbstractMethodError: ItemInterface.setPrice'
  end subroutine

  recursive subroutine ItemInterface_jm_setComment_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setComment'
  end subroutine

  recursive subroutine ItemInterface_jm_setCustoms_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setCustoms'
  end subroutine

  recursive subroutine ItemInterface_jm_setDownloads_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setDownloads'
  end subroutine

  recursive subroutine ItemInterface_jm_setGroups_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setGroups'
  end subroutine

  recursive subroutine ItemInterface_jm_setOptions_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setOptions'
  end subroutine

  recursive subroutine ItemInterface_jm_setPermissions_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setPermissions'
  end subroutine

  recursive subroutine ItemInterface_jm_setSpecials_1(this, j_value)
    class(ItemInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: ItemInterface.setSpecials'
  end subroutine

  recursive function ItemInterface_jm_getId_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getId'
  end function

  recursive function ItemInterface_jm_getNumber_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getNumber'
  end function

  recursive function ItemInterface_jm_getInBaskets_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getInBaskets'
  end function

  recursive function ItemInterface_jm_getWeight_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getWeight'
  end function

  recursive function ItemInterface_jm_getEnabled_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getEnabled'
  end function

  recursive function ItemInterface_jm_getNewOrUsed_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getNewOrUsed'
  end function

  recursive function ItemInterface_jm_getSummary_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getSummary'
  end function

  recursive function ItemInterface_jm_getDistributor_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getDistributor'
  end function

  recursive function ItemInterface_jm_getIdUsedByDistributor_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getIdUsedByDistributor'
  end function

  recursive function ItemInterface_jm_getProducedBy_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getProducedBy'
  end function

  recursive function ItemInterface_jm_getProductionDate_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getProductionDate'
  end function

  recursive function ItemInterface_jm_getStartProductionDate_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getStartProductionDate'
  end function

  recursive function ItemInterface_jm_getDescription_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getDescription'
  end function

  recursive function ItemInterface_jm_getKeywords_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getKeywords'
  end function

  recursive function ItemInterface_jm_getCategory_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getCategory'
  end function

  recursive function ItemInterface_jm_getType_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getType'
  end function

  recursive function ItemInterface_jm_getSmallImage_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getSmallImage'
  end function

  recursive function ItemInterface_jm_getMediumImage_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getMediumImage'
  end function

  recursive function ItemInterface_jm_getLargeImage_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getLargeImage'
  end function

  recursive function ItemInterface_jm_getTimeEntered_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getTimeEntered'
  end function

  recursive function ItemInterface_jm_getLastModified_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getLastModified'
  end function

  recursive function ItemInterface_jm_getPrice_0(this) result(jresult)
    class(ItemInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: ItemInterface.getPrice'
  end function

  recursive function ItemInterface_jm_getComment_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getComment'
  end function

  recursive function ItemInterface_jm_getCustoms_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getCustoms'
  end function

  recursive function ItemInterface_jm_getDownloads_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getDownloads'
  end function

  recursive function ItemInterface_jm_getGroups_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getGroups'
  end function

  recursive function ItemInterface_jm_getOptions_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getOptions'
  end function

  recursive function ItemInterface_jm_getPermissions_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getPermissions'
  end function

  recursive function ItemInterface_jm_getSpecials_0(this) result(jresult)
    class(ItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ItemInterface.getSpecials'
  end function

  recursive function ItemInterface_jm_getTotal_0(this) result(jresult)
    class(ItemInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: ItemInterface.getTotal'
  end function
end module ItemInterface_m

