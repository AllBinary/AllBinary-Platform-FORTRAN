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
! package admin.tags
module CustomLoaderTag_m
  use JR_m
  use HashMap_m
  use CustomLoaderHelperFactory_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(CustomTagSupport) :: CustomLoaderTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_webappPath
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_setCommand_1 => CustomLoaderTag_jm_setCommand_1
    procedure :: jm_setWebappPath_1 => CustomLoaderTag_jm_setWebappPath_1
    procedure :: jm_setCustomLoaderWebappPath_0 => CustomLoaderTag_jm_setCustomLoaderWebappPath_0
    procedure :: jm_doStartTag_0 => CustomLoaderTag_jm_doStartTag_0
  end type


contains

  function CustomLoaderTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomLoaderTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomLoaderTag)
      jresult => object
    end select
  end function

  recursive function CustomLoaderTag_jnew_0() result(this)
    class(CustomLoaderTag), pointer :: this
    allocate(this)
    this%jclass = 'CustomLoaderTag'
    this%f_command = ''
    this%f_webappPath = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue
  end function

  recursive subroutine CustomLoaderTag_jm_setCommand_1(this, j_command)
    class(CustomLoaderTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine CustomLoaderTag_jm_setWebappPath_1(this, j_value)
    class(CustomLoaderTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_webappPath = j_value
  end subroutine

  recursive subroutine CustomLoaderTag_jm_setCustomLoaderWebappPath_0(this)
    class(CustomLoaderTag), target :: this
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    type(JRef), allocatable :: j_methodParams(:)
    type(JRef), allocatable :: j_methodArgs(:)
    class(Method), pointer :: j_setMethod
    class(CustomLoaderHelperFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => CustomLoaderHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_methodParams = [JString :: JString(JR_className(this%f_webappPath))]
            j_methodArgs = [JRef :: JRef(this%f_webappPath)]
            j_setMethod => j_helperClass%jm_getMethod_2('setWebappPath', j_methodParams)
            call j_setMethod%jm_invoke_2(j_anyType, j_methodArgs)
  end subroutine

  recursive function CustomLoaderTag_jm_doStartTag_0(this) result(jresult)
    class(CustomLoaderTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(StdUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71553 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71553%jm_contains_1(jtemp3%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            if (.true.) then
                jtemp4 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp4%jm_createHashMap_0()
                if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_SET()) == 0)) then
                    call this%jm_setCustomLoaderWebappPath_0()
                end if
            end if
            jresult = CustomTagSupport_jstatic_SKIP_BODY()
            return
  end function
end module CustomLoaderTag_m

function CustomLoaderTag_jnew_0_jext() result(this)
  use CustomLoaderTag_m, only: JObject, CustomLoaderTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CustomLoaderTag_jnew_0()
end function

