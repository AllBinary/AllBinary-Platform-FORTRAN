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
! package views.generic.inventory
module InventoryColumnUtil_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicItemData_m
  use InventoryEntity_m
  use LogUtil_m
  use StringValidationUtil_m
  implicit none

  type, extends(JObject) :: InventoryColumnUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
  contains
    procedure :: jm_getColumnWhereLike_3 => InventoryColumnUtil_jm_getColumnWhereLike_3
  end type

  class(InventoryColumnUtil), pointer, save :: InventoryColumnUtil_jcell_instance => null()
  logical, save :: InventoryColumnUtil_jset_instance = .false.

contains

  function InventoryColumnUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryColumnUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryColumnUtil)
      jresult => object
    end select
  end function

  function InventoryColumnUtil_jstatic_instance() result(jresult)
    class(InventoryColumnUtil), pointer :: jresult
    if (.not. InventoryColumnUtil_jset_instance) then
      InventoryColumnUtil_jset_instance = .true.
      InventoryColumnUtil_jcell_instance => InventoryColumnUtil_jnew_0()
    end if
    jresult => InventoryColumnUtil_jcell_instance
  end function

  subroutine InventoryColumnUtil_jsetstatic_instance(jvalue)
    class(InventoryColumnUtil), target, optional :: jvalue
    InventoryColumnUtil_jset_instance = .true.
    if (present(jvalue)) then
      InventoryColumnUtil_jcell_instance => jvalue
    else
      InventoryColumnUtil_jcell_instance => null()
    end if
  end subroutine

  function InventoryColumnUtil_jnew_0() result(this)
    class(InventoryColumnUtil), pointer :: this
    allocate(this)
    this%jclass = 'InventoryColumnUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
  end function

  recursive function InventoryColumnUtil_jm_getInstance_0() result(jresult)
    class(InventoryColumnUtil), pointer :: jresult
        jresult => InventoryColumnUtil_jstatic_instance()
        return
  end function

  recursive function InventoryColumnUtil_jm_getColumnWhereLike_3(this, j_inventoryEntity, j_category, j_column) result(jresult)
    class(InventoryColumnUtil), target :: this
    class(InventoryEntity), target, optional :: j_inventoryEntity
    character(len=*), intent(in) :: j_category
    character(len=*), intent(in) :: j_column
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_keywords
    class(BasicArrayList), pointer :: j_vectorOfHashMaps
    integer(4) :: j_size
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_categoryName
    integer(4) :: j_index
    class(StringValidationUtil), pointer :: jtemp1
    logical :: jsc_N71888
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Start Category: ' // j_category), this, 'getKeywords')
        j_keywords => BasicArrayListD_jnew_0()
        j_vectorOfHashMaps => j_inventoryEntity%jm_getAllRows_0()
        j_size = j_vectorOfHashMaps%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_hashMap => HashMap_jcast(j_vectorOfHashMaps%jm_get_1(j_index))
            j_categoryName = JR_toString(j_hashMap%jm_get_1(this%f_basicItemData%f_CATEGORY))
            jtemp1 => StringValidationUtil_jm_getInstance_0()
            jsc_N71888 = (.not. jtemp1%jm_isEmpty_1(j_categoryName))
            if (jsc_N71888) then
                jsc_N71888 = JR_startsWith(j_categoryName, j_category)
            end if
            if (jsc_N71888) then
                jdiscardBoolean = j_keywords%jm_add_1(j_hashMap%jm_get_1(j_column))
            end if
            j_index = j_index + 1
        end do
        jresult => j_keywords
        return
  end function
end module InventoryColumnUtil_m

