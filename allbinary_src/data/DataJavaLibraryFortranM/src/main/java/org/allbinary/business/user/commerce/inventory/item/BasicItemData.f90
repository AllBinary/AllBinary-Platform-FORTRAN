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
module BasicItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicItemData
    character(len=:), allocatable :: f_ITEM
    character(len=:), allocatable :: f_TOTAL
    character(len=:), allocatable :: f_ID
    character(len=:), allocatable :: f_NUMBER
    character(len=:), allocatable :: f_INBASKETS
    character(len=:), allocatable :: f_WEIGHT
    character(len=:), allocatable :: f_NEWORUSED
    character(len=:), allocatable :: f_SUMMARY
    character(len=:), allocatable :: f_DISTRIBUTOR
    character(len=:), allocatable :: f_IDUSEDBYDISTRIBUTOR
    character(len=:), allocatable :: f_PRODUCEDBY
    character(len=:), allocatable :: f_PRODUCTIONDATE
    character(len=:), allocatable :: f_STARTPRODUCTIONDATE
    character(len=:), allocatable :: f_DESCRIPTION
    character(len=:), allocatable :: f_KEYWORDS
    character(len=:), allocatable :: f_CATEGORY
    character(len=:), allocatable :: f_TYPE
    character(len=:), allocatable :: f_IMAGE
    character(len=:), allocatable :: f_SMALLIMAGE
    character(len=:), allocatable :: f_MEDIUMIMAGE
    character(len=:), allocatable :: f_LARGEIMAGE
    character(len=:), allocatable :: f_PRICE
    character(len=:), allocatable :: f_COMMENT
    character(len=:), allocatable :: f_CUSTOMS
    character(len=:), allocatable :: f_DOWNLOADS
    character(len=:), allocatable :: f_GROUPS
    character(len=:), allocatable :: f_OPTIONS
    character(len=:), allocatable :: f_PERMISSIONS
    character(len=:), allocatable :: f_SPECIALS
  end type

  class(BasicItemData), pointer, save :: BasicItemData_jcell_instance => null()
  logical, save :: BasicItemData_jset_instance = .false.

contains

  function BasicItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicItemData)
      jresult => object
    end select
  end function

  function BasicItemData_jstatic_instance() result(jresult)
    class(BasicItemData), pointer :: jresult
    if (.not. BasicItemData_jset_instance) then
      BasicItemData_jset_instance = .true.
      BasicItemData_jcell_instance => BasicItemData_jnew_0()
    end if
    jresult => BasicItemData_jcell_instance
  end function

  subroutine BasicItemData_jsetstatic_instance(jvalue)
    class(BasicItemData), target, optional :: jvalue
    BasicItemData_jset_instance = .true.
    if (present(jvalue)) then
      BasicItemData_jcell_instance => jvalue
    else
      BasicItemData_jcell_instance => null()
    end if
  end subroutine

  function BasicItemData_jnew_0() result(this)
    class(BasicItemData), pointer :: this
    allocate(this)
    this%jclass = 'BasicItemData'
    this%f_ITEM = ''
    this%f_TOTAL = ''
    this%f_ID = ''
    this%f_NUMBER = ''
    this%f_INBASKETS = ''
    this%f_WEIGHT = ''
    this%f_NEWORUSED = ''
    this%f_SUMMARY = ''
    this%f_DISTRIBUTOR = ''
    this%f_IDUSEDBYDISTRIBUTOR = ''
    this%f_PRODUCEDBY = ''
    this%f_PRODUCTIONDATE = ''
    this%f_STARTPRODUCTIONDATE = ''
    this%f_DESCRIPTION = ''
    this%f_KEYWORDS = ''
    this%f_CATEGORY = ''
    this%f_TYPE = ''
    this%f_IMAGE = ''
    this%f_SMALLIMAGE = ''
    this%f_MEDIUMIMAGE = ''
    this%f_LARGEIMAGE = ''
    this%f_PRICE = ''
    this%f_COMMENT = ''
    this%f_CUSTOMS = ''
    this%f_DOWNLOADS = ''
    this%f_GROUPS = ''
    this%f_OPTIONS = ''
    this%f_PERMISSIONS = ''
    this%f_SPECIALS = ''
    this%f_ITEM = 'BASICITEM'
    this%f_TOTAL = 'BASICITEM_TOTAL'
    this%f_ID = 'BASICITEM_ID'
    this%f_NUMBER = 'BASICITEM_NUMBER'
    this%f_INBASKETS = 'BASICITEM_IN_BASKETS'
    this%f_WEIGHT = 'BASICITEM_WEIGHT'
    this%f_NEWORUSED = 'BASICITEM_NEW_OR_USED'
    this%f_SUMMARY = 'BASICITEM_SUMMARY'
    this%f_DISTRIBUTOR = 'BASICITEM_DISTRIBUTOR'
    this%f_IDUSEDBYDISTRIBUTOR = 'BASICITEM_IDUSEDBYDISTRIBUTOR'
    this%f_PRODUCEDBY = 'BASICITEM_PRODUCEDBY'
    this%f_PRODUCTIONDATE = 'BASICITEM_PRODUCTIONDATE'
    this%f_STARTPRODUCTIONDATE = 'BASICITEM_STARTPRODUCTIONDATE'
    this%f_DESCRIPTION = 'BASICITEM_DESCRIPTION'
    this%f_KEYWORDS = 'BASICITEM_KEYWORDS'
    this%f_CATEGORY = 'BASICITEM_CATEGORY'
    this%f_TYPE = 'BASICITEM_TYPE'
    this%f_IMAGE = 'BASICITEM_IMG'
    this%f_SMALLIMAGE = 'BASICITEM_SMALL_IMG'
    this%f_MEDIUMIMAGE = 'BASICITEM_MEDIUM_IMG'
    this%f_LARGEIMAGE = 'BASICITEM_LARGE_IMG'
    this%f_PRICE = 'BASICITEM_PRICE'
    this%f_COMMENT = 'BASICITEM_COMMENT'
    this%f_CUSTOMS = 'BASICITEM_CUSTOMS'
    this%f_DOWNLOADS = 'BASICITEM_DOWNLOADS'
    this%f_GROUPS = 'BASICITEM_GROUPS'
    this%f_OPTIONS = 'BASICITEM_OPTIONS'
    this%f_PERMISSIONS = 'BASICITEM_PERMISSIONS'
    this%f_SPECIALS = 'BASICITEM_SPECIALS'
  end function

  recursive function BasicItemData_jm_getInstance_0() result(jresult)
    class(BasicItemData), pointer :: jresult
        jresult => BasicItemData_jstatic_instance()
        return
  end function
end module BasicItemData_m

