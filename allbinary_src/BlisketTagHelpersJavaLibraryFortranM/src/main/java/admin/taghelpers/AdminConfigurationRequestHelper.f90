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
module AdminConfigurationRequestHelper_m
  use JR_m
  use HashMap_m
  use AdminConfiguration_m
  use AdminConfigurationInterface_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ModifyTable_m
  implicit none

  type, extends(ModifyTable) :: AdminConfigurationRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(HttpServletRequest), pointer :: f_request => null()
  contains
    procedure :: jm_insert_0 => AdminConfigurationRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => AdminConfigurationRequestHelper_jm_delete_0
    procedure :: jm_update_0 => AdminConfigurationRequestHelper_jm_update_0
  end type


contains

  function AdminConfigurationRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfigurationRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfigurationRequestHelper)
      jresult => object
    end select
  end function

  recursive function AdminConfigurationRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(AdminConfigurationRequestHelper), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdminConfigurationRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        associate (jstatic_N68528 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68528%jm_contains_1(jtemp1%f_SQLTAGS)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
  end function

  recursive function AdminConfigurationRequestHelper_jm_insert_0(this) result(jresult)
    class(AdminConfigurationRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(AdminConfigurationInterface), pointer :: j_adminConfigurationInterface
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N68772 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68772%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'insert()')
            end if
            end associate
            j_success = 'Successfully inserted AdminConfiguration'
            j_adminConfigurationInterface => AdminConfigurationInterface_jcast(AdminConfiguration_jnew_1(this%f_request))
            call j_adminConfigurationInterface%jm_write_0()
            associate (jstatic_N69002 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69002%jm_contains_1(jtemp3%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function AdminConfigurationRequestHelper_jm_delete_0(this) result(jresult)
    class(AdminConfigurationRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Successfully deleted AdminConfiguration'
            associate (jstatic_N69385 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69385%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function AdminConfigurationRequestHelper_jm_update_0(this) result(jresult)
    class(AdminConfigurationRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(AdminConfigurationInterface), pointer :: j_adminConfigurationInterface
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Updated AdminConfiguration Successful'
            j_adminConfigurationInterface => AdminConfigurationInterface_jcast(AdminConfiguration_jnew_1(this%f_request))
            associate (jstatic_N69833 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69833%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module AdminConfigurationRequestHelper_m

