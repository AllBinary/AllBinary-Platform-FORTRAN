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
module BasicTextEmailTag_m
  use JR_m
  use HashMap_m
  use BasicTextEmailHelperFactory_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use CustomTagSupport_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Class_m
  implicit none

  type, extends(CustomTagSupport) :: BasicTextEmailTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_subject
    character(len=:), allocatable :: f_body
  contains
    procedure :: jm_setSubject_1 => BasicTextEmailTag_jm_setSubject_1
    procedure :: jm_setBody_1 => BasicTextEmailTag_jm_setBody_1
    procedure :: jm_send_0 => BasicTextEmailTag_jm_send_0
    procedure :: jm_doStartTag_0 => BasicTextEmailTag_jm_doStartTag_0
  end type


contains

  function BasicTextEmailTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTextEmailTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTextEmailTag)
      jresult => object
    end select
  end function

  recursive function BasicTextEmailTag_jnew_0() result(this)
    class(BasicTextEmailTag), pointer :: this
    allocate(this)
    this%jclass = 'BasicTextEmailTag'
    this%f_subject = ''
    this%f_body = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue
  end function

  recursive subroutine BasicTextEmailTag_jm_setSubject_1(this, j_value)
    class(BasicTextEmailTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_subject = j_value
  end subroutine

  recursive subroutine BasicTextEmailTag_jm_setBody_1(this, j_value)
    class(BasicTextEmailTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_body = j_value
  end subroutine

  recursive function BasicTextEmailTag_jm_send_0(this) result(jresult)
    class(BasicTextEmailTag), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: j_propertiesHashMap
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_error
    class(StdUtil), pointer :: jtemp1
    class(BasicTextEmailHelperFactory), pointer :: jtemp2
    character(len=:), allocatable :: jtemp3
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
            jtemp1 => StdUtil_jm_getInstance_0()
            j_propertiesHashMap => jtemp1%jm_createHashMap_0()
            jdiscardRef => j_propertiesHashMap%jm_put_2('Subject', this%f_subject)
            jdiscardRef => j_propertiesHashMap%jm_put_2('Body', this%f_body)
            jtemp2 => BasicTextEmailHelperFactory_jnew_0()
            j_anyType => jtemp2%jm_getInstance_2(j_propertiesHashMap, this%f_pageContext)
            jtemp3 = JR_className(j_anyType)
            j_method => jtemp3%jm_getMethod_2('send', null())
            call j_method%jm_invoke_2(j_anyType, null())
            jresult = 'Email Sent'
            return
  end function

  recursive function BasicTextEmailTag_jm_doStartTag_0(this) result(jresult)
    class(BasicTextEmailTag), target :: this
    integer(4) :: jresult
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp5 => this%f_pageContext%jm_getOut_0()
            call jtemp5%jm_print_1(this%jm_send_0())
            jresult = CustomTagSupport_jstatic_SKIP_BODY()
            return
  end function
end module BasicTextEmailTag_m

function BasicTextEmailTag_jnew_0_jext() result(this)
  use BasicTextEmailTag_m, only: JObject, BasicTextEmailTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicTextEmailTag_jnew_0()
end function

