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
module StoreFrontHelper_m
  use JR_m
  use HashMap_m
  use StoreFront_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use StringUtil_m
  use Replace_m
  use CommonSeps_m
  use TagHelper_m
  implicit none

  type, extends(TagHelper) :: StoreFrontHelper
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    character(len=:), allocatable :: f_currentLocation
    character(len=:), allocatable :: f_currentHomeLocation
  contains
    procedure :: jm_getCurrentLocation_0 => StoreFrontHelper_jm_getCurrentLocation_0
    procedure :: jm_getCurrentHomeLocation_0 => StoreFrontHelper_jm_getCurrentHomeLocation_0
  end type


contains

  function StoreFrontHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontHelper)
      jresult => object
    end select
  end function

  recursive function StoreFrontHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(StoreFrontHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(StringUtil), pointer :: j_stringUtil
    class(StoreFrontData), pointer :: jtemp1
    class(Replace), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(Replace), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    allocate(this)
    this%jclass = 'StoreFrontHelper'
    this%f_currentLocation = ''
    this%f_currentHomeLocation = ''
    
    
    
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_hashMap%jm_get_1(jtemp1%f_NAME))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
            jtemp3 => CommonSeps_jm_getInstance_0()
            jtemp2 => Replace_jnew_2(jtemp3%f_SPACE, '%20')
            this%f_currentLocation = jtemp2%jm_all_1((this%f_storeFrontInterface%jm_getCurrentHostName_0() // this%f_storeFrontInterface%jm_getCurrentHostNamePath_0()))
            jtemp5 => CommonSeps_jm_getInstance_0()
            jtemp4 => Replace_jnew_2(jtemp5%f_SPACE, '%20')
            this%f_currentHomeLocation = jtemp4%jm_all_1((this%f_storeFrontInterface%jm_getCurrentHomeHostName_0() // this%f_storeFrontInterface%jm_getCurrentHomeHostNamePath_0()))
        else
            j_stringUtil => StringUtil_jm_getInstance_0()
            this%f_storeFrontInterface => StoreFront_jnew_0()
            this%f_currentLocation = j_stringUtil%f_EMPTY_STRING
            this%f_currentHomeLocation = j_stringUtil%f_EMPTY_STRING
        end if
  end function

  recursive function StoreFrontHelper_jm_getCurrentLocation_0(this) result(jresult)
    class(StoreFrontHelper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_currentLocation
        return
  end function

  recursive function StoreFrontHelper_jm_getCurrentHomeLocation_0(this) result(jresult)
    class(StoreFrontHelper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_currentHomeLocation
        return
  end function
end module StoreFrontHelper_m

