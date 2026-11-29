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
! package taghelpers.transform.info
module TransformInfoRequestHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use ModifyTable_m
  use TransformInfoEntityBuilder_m
  use LogUtil_m
  use TransformInfoHttpInterface_m
  use TransformInfoHttpStoreNoManipulation_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoEntity_m
  implicit none

  type, extends(ModifyTable) :: TransformInfoRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(TransformInfoHttpInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_update_0 => TransformInfoRequestHelper_jm_update_0
    procedure :: jm_insert_0 => TransformInfoRequestHelper_jm_insert_0
    procedure :: jm_delete_0 => TransformInfoRequestHelper_jm_delete_0
  end type


contains

  function TransformInfoRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoRequestHelper)
      jresult => object
    end select
  end function

  recursive function TransformInfoRequestHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoRequestHelper), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_transformInfoInterface => TransformInfoHttpStoreNoManipulation_jnew_2(j_propertiesHashMap, j_pageContext)
  end function

  recursive function TransformInfoRequestHelper_jm_update_0(this) result(jresult)
    class(TransformInfoRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(HashMap), pointer :: j_hashMapData
    character(len=:), allocatable :: j_error
    class(TransformInfoEntity), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Updated Successfully'
            j_hashMapData => this%f_transformInfoInterface%jm_toHashMap_0()
            jtemp1 => TransformInfoEntityBuilder_jm_getInstance_0()
            call jtemp1%jm_update_1(j_hashMapData)
            associate (jstatic_N70912 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70912%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function TransformInfoRequestHelper_jm_insert_0(this) result(jresult)
    class(TransformInfoRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(BasicArrayList), pointer :: j_values
    character(len=:), allocatable :: j_error
    class(TransformInfoEntity), pointer :: jtemp4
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
            j_success = 'Added TransformInfo Successfully'
            j_values => this%f_transformInfoInterface%jm_toVector_0()
            jtemp4 => TransformInfoEntityBuilder_jm_getInstance_0()
            call jtemp4%jm_insert_1(j_values)
            associate (jstatic_N71380 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71380%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'insert()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function TransformInfoRequestHelper_jm_delete_0(this) result(jresult)
    class(TransformInfoRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(TransformInfoEntity), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Delete Successfully'
            jtemp7 => TransformInfoEntityBuilder_jm_getInstance_0()
            call jtemp7%jm_delete_1(JR_toString(this%f_transformInfoInterface%jm_getKey_0()))
            associate (jstatic_N71825 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71825%jm_contains_1(jtemp8%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module TransformInfoRequestHelper_m

