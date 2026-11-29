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
! package org.allbinary.data.resource
module ResourceUtil_m
  use JR_m
  use InputStream_m
  use Activity_m
  use Context_m
  use Resources_m
  use DebugFactory_m
  use NoDebug_m
  use NullUtil_m
  use StdUtil_m
  use ForcedLogUtil_m
  use LogUtil_m
  use PreLogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use CommonStrings_m
  use ABHashtable_m
  use HashtableUtil_m
  use Integer_m
  implicit none

  type, extends(JObject) :: ResourceUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(JObject), pointer :: f_context => null()
    class(JObject), pointer :: f_resources => null()
    class(ABHashtable), pointer :: f_hashMap => null()
  contains
    procedure :: jm_setLoadingPaths_2 => ResourceUtil_jm_setLoadingPaths_2
    procedure :: jm_getContext_0 => ResourceUtil_jm_getContext_0
    procedure :: jm_setContextFromActivity_1 => ResourceUtil_jm_setContextFromActivity_1
    procedure :: jm_setContext_1 => ResourceUtil_jm_setContext_1
    procedure :: jm_getResourceId_1 => ResourceUtil_jm_getResourceId_1
    procedure :: jm_addResource_2 => ResourceUtil_jm_addResource_2
    procedure :: jm_containsDuplicate_2 => ResourceUtil_jm_containsDuplicate_2
    procedure :: jm_setResources_1 => ResourceUtil_jm_setResources_1
    procedure :: jm_getResourceAsStream_1 => ResourceUtil_jm_getResourceAsStream_1
  end type

  class(ResourceUtil), pointer, save :: ResourceUtil_jcell_instance => null()
  logical, save :: ResourceUtil_jset_instance = .false.

contains

  function ResourceUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ResourceUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ResourceUtil)
      jresult => object
    end select
  end function

  function ResourceUtil_jstatic_instance() result(jresult)
    class(ResourceUtil), pointer :: jresult
    if (.not. ResourceUtil_jset_instance) then
      ResourceUtil_jset_instance = .true.
      ResourceUtil_jcell_instance => ResourceUtil_jnew_0()
    end if
    jresult => ResourceUtil_jcell_instance
  end function

  subroutine ResourceUtil_jsetstatic_instance(jvalue)
    class(ResourceUtil), target, optional :: jvalue
    ResourceUtil_jset_instance = .true.
    if (present(jvalue)) then
      ResourceUtil_jcell_instance => jvalue
    else
      ResourceUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ResourceUtil_jnew_0() result(this)
    class(ResourceUtil), pointer :: this
    class(NullUtil), pointer :: jtemp1
    class(NullUtil), pointer :: jtemp2
    class(StdUtil), pointer :: jtemp3
    allocate(this)
    this%jclass = 'ResourceUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_context => jtemp1%f_NULL_OBJECT
    jtemp2 => NullUtil_jm_getInstance_0()
    this%f_resources => jtemp2%f_NULL_OBJECT
    jtemp3 => StdUtil_jm_getInstance_0()
    this%f_hashMap => jtemp3%jm_createHashtable_0()
        continue
  end function

  recursive function ResourceUtil_jm_getInstance_0() result(jresult)
    class(ResourceUtil), pointer :: jresult
        jresult => ResourceUtil_jstatic_instance()
        return
  end function

  recursive subroutine ResourceUtil_jm_setLoadingPaths_2(this, j_path, j_ext)
    class(ResourceUtil), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_ext
    class(CommonStrings), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(jtemp4%f_NOT_IMPLEMENTED, this, 'setLoadingPaths')
  end subroutine

  recursive function ResourceUtil_jm_getContext_0(this) result(jresult)
    class(ResourceUtil), target :: this
    class(Context), pointer :: jresult
        jresult => Context_jcast(this%f_context)
        return
  end function

  recursive subroutine ResourceUtil_jm_setContextFromActivity_1(this, j_activity)
    class(ResourceUtil), target :: this
    class(Activity), target, optional :: j_activity
        this%f_context => j_activity
  end subroutine

  recursive subroutine ResourceUtil_jm_setContext_1(this, j_aContext)
    class(ResourceUtil), target :: this
    class(Context), target, optional :: j_aContext
        this%f_context => j_aContext
  end subroutine

  recursive function ResourceUtil_jm_getResourceId_1(this, j_resource) result(jresult)
    class(ResourceUtil), target :: this
    character(len=*), intent(in) :: j_resource
    integer(4) :: jresult
    integer(4) :: j_value
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(CommonSeps), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_value = JR_unboxInt(this%f_hashMap%jm_get_1(JR_boxString(j_resource)))
        if ((DebugFactory_jm_getInstance_0() /= NoDebug_jm_getInstance_0())) then
            jtemp9 => CommonSeps_jm_getInstance_0()
            jtemp8 => StringMaker_jnew_0()
            jtemp7 => jtemp8%jm_append_1(j_resource)
            jtemp6 => jtemp7%jm_append_1(jtemp9%f_COLON)
            jtemp5 => jtemp6%jm_append_1(JR_toString(j_value))
            call PreLogUtil_jm_put_3(jtemp5%jm_toString_0(), this, 'getResourceId')
        end if
        jresult = j_value
        return
  end function

  recursive subroutine ResourceUtil_jm_addResource_2(this, j_resource, j_value)
    class(ResourceUtil), target :: this
    character(len=*), intent(in) :: j_resource
    integer(4), value :: j_value
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(CommonSeps), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((DebugFactory_jm_getInstance_0() /= NoDebug_jm_getInstance_0())) then
            jtemp14 => CommonSeps_jm_getInstance_0()
            jtemp13 => StringMaker_jnew_0()
            jtemp12 => jtemp13%jm_append_1(j_resource)
            jtemp11 => jtemp12%jm_append_1(jtemp14%f_COLON)
            jtemp10 => jtemp11%jm_append_1(JR_toString(j_value))
            call PreLogUtil_jm_put_3(jtemp10%jm_toString_0(), this, 'addResource')
            if (this%jm_containsDuplicate_2(j_resource, j_value)) then
                jtemp17 => StringMaker_jnew_0()
                jtemp16 => jtemp17%jm_append_1('Found Duplicate Resource: ')
                jtemp15 => jtemp16%jm_append_1(j_resource)
                call ForcedLogUtil_jm_log_2(jtemp15%jm_toString_0(), this)
            end if
        end if
        jdiscardRef => this%f_hashMap%jm_put_2(j_resource, j_value)
  end subroutine

  recursive function ResourceUtil_jm_containsDuplicate_2(this, j_resource, j_value) result(jresult)
    class(ResourceUtil), target :: this
    character(len=*), intent(in) :: j_resource
    integer(4), value :: j_value
    logical :: jresult
    type(JRef), allocatable :: j_objectArray(:)
    integer(4) :: j_integer
    integer(4) :: j_index
    class(HashtableUtil), pointer :: jtemp18
    integer(4) :: jtemp19
        jtemp18 => HashtableUtil_jm_getInstance_0()
        j_objectArray = jtemp18%jm_getKeysAsArray_1(this%f_hashMap)
        j_index = size(j_objectArray, 1)
        do
            j_index = j_index - 1
        jtemp19 = j_index
            if (.not. ((jtemp19 >= 0))) exit
            j_integer = JR_unboxInt(this%f_hashMap%jm_get_1(j_objectArray((j_index) + 1)%v))
            if ((.not. JR_strEquals(j_resource, j_objectArray((j_index) + 1)%v))) then
                if ((j_value /= j_integer)) then
                    if ((int(j_value, 4) == int(j_integer, 4))) then
                        jresult = .true.
                        return
                    end if
                end if
            end if
        end do
        jresult = .false.
        return
  end function

  recursive subroutine ResourceUtil_jm_setResources_1(this, j_resources)
    class(ResourceUtil), target :: this
    class(Resources), target, optional :: j_resources
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    character(len=:), allocatable :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp23 = JR_className(j_resources)
        jtemp22 => StringMaker_jnew_0()
        jtemp21 => jtemp22%jm_append_1('Resource Loader: ')
        jtemp20 => jtemp21%jm_append_1(jtemp23)
        call this%f_logUtil%jm_putF_3(jtemp20%jm_toString_0(), this, 'setResources')
        this%f_resources => j_resources
  end subroutine

  recursive function ResourceUtil_jm_getResourceAsStream_1(this, j_resource) result(jresult)
    class(ResourceUtil), target :: this
    character(len=*), intent(in) :: j_resource
    class(InputStream), pointer :: jresult
    integer(4) :: j_integer
    integer(4) :: j_id
    class(Resources), pointer :: j_resources
    class(InputStream), pointer :: j_inputStream
        j_integer = JR_unboxInt(this%f_hashMap%jm_get_1(JR_boxString(j_resource)))
        j_id = int(j_integer, 4)
        j_resources => Resources_jcast(this%f_resources)
        j_inputStream => j_resources%jm_openRawResource_1(j_id)
        if (associated(j_inputStream)) then
            jresult => j_inputStream
            return
        end if
        jresult => j_inputStream
        return
  end function
end module ResourceUtil_m

