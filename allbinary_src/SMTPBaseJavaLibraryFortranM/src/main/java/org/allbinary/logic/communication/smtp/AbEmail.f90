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
module AbEmail_m
  use JR_m
  use HashMap_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use EmailInterface_m
  use Email_m
  implicit none

  type, extends(EmailInterface) :: AbEmail
    class(Email), pointer :: f_email => null()
  contains
    procedure :: jm_getMimeMessage_0 => AbEmail_jm_getMimeMessage_0
    procedure :: jm_getDebugInfo_0 => AbEmail_jm_getDebugInfo_0
    procedure :: jm_log_0 => AbEmail_jm_log_0
    procedure :: jm_toHashMap_0 => AbEmail_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => AbEmail_jm_toXmlNode_1
    procedure :: jm_getEmail_0 => AbEmail_jm_getEmail_0
    procedure :: jm_toXmlDoc_0 => AbEmail_jm_toXmlDoc_0
  end type


contains

  function AbEmail_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbEmail), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbEmail)
      jresult => object
    end select
  end function

  recursive function AbEmail_jnew_7(j_server, j_from, j_to, j_subject, j_textBody, j_htmlAttachment, j_contentBase) result(this)
    character(len=*), intent(in) :: j_server
    character(len=*), intent(in) :: j_from
    character(len=*), intent(in) :: j_to
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_textBody
    character(len=*), intent(in) :: j_htmlAttachment
    character(len=*), intent(in) :: j_contentBase
    class(AbEmail), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AbEmail'
    
        associate (jstatic_N68555 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68555%jm_contains_1(jtemp1%f_EMAILLOGGINGERROR)) then
            this%f_email => Email_jnew_8(j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase, .true.)
        else
            this%f_email => Email_jnew_7(j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase)
        end if
        end associate
  end function

  recursive function AbEmail_jm_getMimeMessage_0(this) result(jresult)
    class(AbEmail), target :: this
    class(MimeMessage), pointer :: jresult
        jresult => this%f_email%jm_getMimeMessage_0()
        return
  end function

  recursive function AbEmail_jm_getDebugInfo_0(this) result(jresult)
    class(AbEmail), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_email%jm_getDebugInfo_0()
        return
  end function

  recursive function AbEmail_jm_log_0(this) result(jresult)
    class(AbEmail), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_email%jm_log_0()
        return
  end function

  recursive function AbEmail_jm_toHashMap_0(this) result(jresult)
    class(AbEmail), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_email%jm_toHashMap_0()
        return
  end function

  recursive function AbEmail_jm_toXmlNode_1(this, j_document) result(jresult)
    class(AbEmail), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => this%f_email%jm_toXmlNode_1(j_document)
        return
  end function

  recursive function AbEmail_jm_getEmail_0(this) result(jresult)
    class(AbEmail), target :: this
    class(Email), pointer :: jresult
        jresult => Email_jcast(this%f_email)
        return
  end function

  recursive function AbEmail_jm_toXmlDoc_0(this) result(jresult)
    class(AbEmail), target :: this
    class(Document), pointer :: jresult
        jresult => this%f_email%jm_toXmlDoc_0()
        return
  end function
end module AbEmail_m

