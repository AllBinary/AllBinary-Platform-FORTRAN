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
module CategoryRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: CategoryRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => CategoryRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: CategoryRequestHelperFactory_jcell_CLASSNAME
  logical, save :: CategoryRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: CategoryRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: CategoryRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function CategoryRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryRequestHelperFactory)
      jresult => object
    end select
  end function

  function CategoryRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CategoryRequestHelperFactory_jset_CLASSNAME) then
      CategoryRequestHelperFactory_jset_CLASSNAME = .true.
      CategoryRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.CategoryRequestHelper'
    end if
    jresult = CategoryRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine CategoryRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CategoryRequestHelperFactory_jset_CLASSNAME = .true.
    CategoryRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function CategoryRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CategoryRequestHelperFactory_jset_FACTORYNAME) then
      CategoryRequestHelperFactory_jset_FACTORYNAME = .true.
      CategoryRequestHelperFactory_jcell_FACTORYNAME = 'CategoryRequestHelperFactory'
    end if
    jresult = CategoryRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine CategoryRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CategoryRequestHelperFactory_jset_FACTORYNAME = .true.
    CategoryRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function CategoryRequestHelperFactory_jnew_0() result(this)
    class(CategoryRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryRequestHelperFactory'
        continue
  end function

  recursive function CategoryRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(CategoryRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(CategoryRequestHelperFactory_jstatic_FACTORYNAME(), CategoryRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module CategoryRequestHelperFactory_m

