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
! package org.allbinary.data.tables.category
module CategoryEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryEntity_m
  implicit none

  type, extends(JObject) :: CategoryEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getCategoryEntityInstance_0 => CategoryEntityFactory_jm_getCategoryEntityInstance_0
  end type

  class(CategoryEntityFactory), pointer, save :: CategoryEntityFactory_jcell_instance => null()
  logical, save :: CategoryEntityFactory_jset_instance = .false.

contains

  function CategoryEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryEntityFactory)
      jresult => object
    end select
  end function

  function CategoryEntityFactory_jstatic_instance() result(jresult)
    class(CategoryEntityFactory), pointer :: jresult
    if (.not. CategoryEntityFactory_jset_instance) then
      CategoryEntityFactory_jset_instance = .true.
      CategoryEntityFactory_jcell_instance => CategoryEntityFactory_jnew_0()
    end if
    jresult => CategoryEntityFactory_jcell_instance
  end function

  subroutine CategoryEntityFactory_jsetstatic_instance(jvalue)
    class(CategoryEntityFactory), target, optional :: jvalue
    CategoryEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      CategoryEntityFactory_jcell_instance => jvalue
    else
      CategoryEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function CategoryEntityFactory_jnew_0() result(this)
    class(CategoryEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function CategoryEntityFactory_jm_getInstance_0() result(jresult)
    class(CategoryEntityFactory), pointer :: jresult
        jresult => CategoryEntityFactory_jstatic_instance()
        return
  end function

  recursive function CategoryEntityFactory_jm_getCategoryEntityInstance_0(this) result(jresult)
    class(CategoryEntityFactory), target :: this
    class(CategoryEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => CategoryEntity_jnew_0()
            return
  end function
end module CategoryEntityFactory_m

