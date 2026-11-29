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
! package org.allbinary.business.advertisement.search.category
module BasicAdvertisementCategory_m
  use JR_m
  use AdvertisementCategoryInterface_m
  implicit none

  type, extends(AdvertisementCategoryInterface) :: BasicAdvertisementCategory
    character(len=:), allocatable :: f_categoryId
  contains
    procedure :: jm_toString_0 => BasicAdvertisementCategory_jm_toString_0
  end type


contains

  function BasicAdvertisementCategory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicAdvertisementCategory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicAdvertisementCategory)
      jresult => object
    end select
  end function

  recursive function BasicAdvertisementCategory_jnew_1(j_categoryId) result(this)
    character(len=*), intent(in) :: j_categoryId
    class(BasicAdvertisementCategory), pointer :: this
    allocate(this)
    this%jclass = 'BasicAdvertisementCategory'
    this%f_categoryId = ''
    
        this%f_categoryId = j_categoryId
  end function

  recursive function BasicAdvertisementCategory_jm_toString_0(this) result(jresult)
    class(BasicAdvertisementCategory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_categoryId
        return
  end function
end module BasicAdvertisementCategory_m

