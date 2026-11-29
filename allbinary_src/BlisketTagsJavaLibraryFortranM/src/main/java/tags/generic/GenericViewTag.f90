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
! package tags.generic
module GenericViewTag_m
  use JR_m
  use LogUtil_m
  use InputOutputTypeData_m
  use TransformTag_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TransformTag) :: GenericViewTag
    character(len=:), allocatable :: f_output
    character(len=:), allocatable :: f_file
  contains
    procedure :: jm_setOutput_1 => GenericViewTag_jm_setOutput_1
    procedure :: jm_setFile_1 => GenericViewTag_jm_setFile_1
  end type


contains

  function GenericViewTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericViewTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericViewTag)
      jresult => object
    end select
  end function

  recursive function GenericViewTag_jnew_0() result(this)
    class(GenericViewTag), pointer :: this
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
    this%jclass = 'GenericViewTag'
    this%f_output = ''
    this%f_file = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        associate (jstatic_N68740 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68740%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive subroutine GenericViewTag_jm_setOutput_1(this, j_value)
    class(GenericViewTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp2
    class(InputOutputTypeData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_output = j_value
        jtemp3 => InputOutputTypeData_jm_getInstance_0()
        jtemp2 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp2%jm_put_2(jtemp3%f_NAME, this%f_output)
  end subroutine

  recursive subroutine GenericViewTag_jm_setFile_1(this, j_value)
    class(GenericViewTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp4
    class(InputOutputTypeData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_file = j_value
        jtemp5 => InputOutputTypeData_jm_getInstance_0()
        jtemp4 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp4%jm_put_2(jtemp5%f_FILE, this%f_file)
  end subroutine
end module GenericViewTag_m

function GenericViewTag_jnew_0_jext() result(this)
  use GenericViewTag_m, only: JObject, GenericViewTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericViewTag_jnew_0()
end function

