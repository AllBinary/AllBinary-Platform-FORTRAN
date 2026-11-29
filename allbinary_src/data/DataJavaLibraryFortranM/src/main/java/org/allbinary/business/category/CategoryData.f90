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
! package org.allbinary.business.category
module CategoryData_m
  use JR_m
  use CommonDataFileStrings_m
  implicit none

  type, extends(JObject) :: CategoryData
    character(len=:), allocatable :: f_PARENT
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_PATH
    character(len=:), allocatable :: f_LABEL
    character(len=:), allocatable :: f_VIEW
    character(len=:), allocatable :: f_LEVEL
    character(len=:), allocatable :: f_REQUEST
    character(len=:), allocatable :: f_ROOTCATEGORY
    character(len=:), allocatable :: f_UNCRYPTED_EXTENSION
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
  end type

  class(CategoryData), pointer, save :: CategoryData_jcell_instance => null()
  logical, save :: CategoryData_jset_instance = .false.

contains

  function CategoryData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryData)
      jresult => object
    end select
  end function

  function CategoryData_jstatic_instance() result(jresult)
    class(CategoryData), pointer :: jresult
    if (.not. CategoryData_jset_instance) then
      CategoryData_jset_instance = .true.
      CategoryData_jcell_instance => CategoryData_jnew_0()
    end if
    jresult => CategoryData_jcell_instance
  end function

  subroutine CategoryData_jsetstatic_instance(jvalue)
    class(CategoryData), target, optional :: jvalue
    CategoryData_jset_instance = .true.
    if (present(jvalue)) then
      CategoryData_jcell_instance => jvalue
    else
      CategoryData_jcell_instance => null()
    end if
  end subroutine

  recursive function CategoryData_jnew_0() result(this)
    class(CategoryData), pointer :: this
    class(CommonDataFileStrings), pointer :: jtemp1
    class(CommonDataFileStrings), pointer :: jtemp2
    allocate(this)
    this%jclass = 'CategoryData'
    this%f_PARENT = ''
    this%f_NAME = ''
    this%f_PATH = ''
    this%f_LABEL = ''
    this%f_VIEW = ''
    this%f_LEVEL = ''
    this%f_REQUEST = ''
    this%f_ROOTCATEGORY = ''
    this%f_UNCRYPTED_EXTENSION = ''
    this%f_ENCRYPTED_EXTENSION = ''
    this%f_PARENT = 'CATEGORY_PARENT'
    this%f_NAME = 'CATEGORY_NAME'
    this%f_PATH = 'CATEGORY_PATH'
    this%f_LABEL = 'CATEGORY_LABEL'
    this%f_VIEW = 'CATEGORY_VIEW_CATEGORY'
    this%f_LEVEL = 'CATEGORY_LEVEL'
    this%f_REQUEST = 'request'
    this%f_ROOTCATEGORY = 'Category'
    jtemp1 => CommonDataFileStrings_jm_getInstance_0()
    this%f_UNCRYPTED_EXTENSION = jtemp1%f_UNCRYPTED_EXTENSION
    jtemp2 => CommonDataFileStrings_jm_getInstance_0()
    this%f_ENCRYPTED_EXTENSION = jtemp2%f_ENCRYPTED_EXTENSION
        continue
  end function

  recursive function CategoryData_jm_getInstance_0() result(jresult)
    class(CategoryData), pointer :: jresult
        jresult => CategoryData_jstatic_instance()
        return
  end function
end module CategoryData_m

