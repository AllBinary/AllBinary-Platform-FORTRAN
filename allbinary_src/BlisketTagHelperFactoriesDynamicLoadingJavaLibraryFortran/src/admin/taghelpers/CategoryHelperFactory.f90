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
! package admin.taghelpers
module CategoryHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: CategoryHelperFactory
  contains
    procedure :: jm_getInstance_2 => CategoryHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: CategoryHelperFactory_jcell_CLASSNAME
  logical, save :: CategoryHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: CategoryHelperFactory_jcell_FACTORYNAME
  logical, save :: CategoryHelperFactory_jset_FACTORYNAME = .false.

contains

  function CategoryHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryHelperFactory)
      jresult => object
    end select
  end function

  function CategoryHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CategoryHelperFactory_jset_CLASSNAME) then
      CategoryHelperFactory_jset_CLASSNAME = .true.
      CategoryHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.CategoryHelper'
    end if
    jresult = CategoryHelperFactory_jcell_CLASSNAME
  end function

  subroutine CategoryHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CategoryHelperFactory_jset_CLASSNAME = .true.
    CategoryHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function CategoryHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CategoryHelperFactory_jset_FACTORYNAME) then
      CategoryHelperFactory_jset_FACTORYNAME = .true.
      CategoryHelperFactory_jcell_FACTORYNAME = 'CategoryHelperFactory'
    end if
    jresult = CategoryHelperFactory_jcell_FACTORYNAME
  end function

  subroutine CategoryHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CategoryHelperFactory_jset_FACTORYNAME = .true.
    CategoryHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function CategoryHelperFactory_jnew_0() result(this)
    class(CategoryHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryHelperFactory'
        continue
  end function

  recursive function CategoryHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(CategoryHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(CategoryHelperFactory_jstatic_FACTORYNAME(), CategoryHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module CategoryHelperFactory_m

