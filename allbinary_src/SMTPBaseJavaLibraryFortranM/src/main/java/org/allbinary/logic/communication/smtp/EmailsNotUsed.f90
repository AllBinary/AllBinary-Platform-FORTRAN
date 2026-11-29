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
! package org.allbinary.logic.communication.smtp
module EmailsNotUsed_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicErrorNodeUtil_m
  use DomNodeInterface_m
  use LogUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use EmailData_m
  use Email_m
  implicit none

  type, extends(DomNodeInterface) :: EmailsNotUsed
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicArrayList), pointer :: f_emailInfoVector => null()
  contains
    procedure :: jm_toXmlNode_1 => EmailsNotUsed_jm_toXmlNode_1
  end type


contains

  function EmailsNotUsed_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailsNotUsed), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailsNotUsed)
      jresult => object
    end select
  end function

  recursive function EmailsNotUsed_jnew_0() result(this)
    class(EmailsNotUsed), pointer :: this
    allocate(this)
    this%jclass = 'EmailsNotUsed'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_emailInfoVector => BasicArrayListD_jnew_0()
  end function

  recursive function EmailsNotUsed_jm_toXmlNode_1(this, j_document) result(jresult)
    class(EmailsNotUsed), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    integer(4) :: j_size
    class(Email), pointer :: j_email
    class(Node), pointer :: j_emailNode
    integer(4) :: j_index
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp1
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
            associate (jstatic_N70571 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70571%jm_contains_1(jtemp1%f_PAYMENT)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'toXmlNode')
            end if
            end associate
            j_node => j_document%jm_createElement_1(EmailData_jstatic_NAME())
            j_size = this%f_emailInfoVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_email => Email_jcast(this%f_emailInfoVector%jm_get_1(j_index))
                j_emailNode => j_email%jm_toXmlNode_1(j_document)
                if (associated(j_emailNode)) then
                    call j_node%jm_appendChild_1(j_emailNode)
                end if
                j_index = j_index + 1
            end do
            associate (jstatic_N71051 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71051%jm_contains_1(jtemp2%f_PAYMENT)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, 'toXmlNode()')
            end if
            end associate
            jresult => j_node
            return
  end function
end module EmailsNotUsed_m

