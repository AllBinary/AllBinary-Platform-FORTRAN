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
module BasicEmail_m
  use JR_m
  use HashMap_m
  use BasicEmailInfo_m
  use EmailInfo_m
  use Document_m
  use Node_m
  use EmailInterface_m
  use AbEmail_m
  use Email_m
  use EmailServerConfigurationInterface_m
  implicit none

  type, extends(EmailInterface) :: BasicEmail
    class(AbEmail), pointer :: f_email => null()
  contains
    procedure :: jm_getEmail_0 => BasicEmail_jm_getEmail_0
    procedure :: jm_getMimeMessage_0 => BasicEmail_jm_getMimeMessage_0
    procedure :: jm_getDebugInfo_0 => BasicEmail_jm_getDebugInfo_0
    procedure :: jm_log_0 => BasicEmail_jm_log_0
    procedure :: jm_toHashMap_0 => BasicEmail_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => BasicEmail_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => BasicEmail_jm_toXmlDoc_0
  end type


contains

  function BasicEmail_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicEmail), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicEmail)
      jresult => object
    end select
  end function

  recursive function BasicEmail_jnew_2(j_emailInfo, j_to) result(this)
    class(EmailInfo), target, optional :: j_emailInfo
    character(len=*), intent(in) :: j_to
    class(BasicEmail), pointer :: this
    class(BasicEmailInfo), pointer :: j_basicEmailInfo
    class(EmailServerConfigurationInterface), pointer :: jtemp1
    class(EmailServerConfigurationInterface), pointer :: jtemp2
    allocate(this)
    this%jclass = 'BasicEmail'
    
        j_basicEmailInfo => j_emailInfo%jm_getBasicEmailInfo_0()
        jtemp1 => j_basicEmailInfo%jm_getEmailServerConfigurationInterface_0()
        jtemp2 => j_basicEmailInfo%jm_getEmailServerConfigurationInterface_0()
        this%f_email => AbEmail_jnew_7(jtemp1%jm_getSmtpServer_0(), jtemp2%jm_getAccountName_0(), j_to, j_basicEmailInfo%jm_getSubject_0(), j_basicEmailInfo%jm_getTextBody_0(), j_emailInfo%jm_getHtmlAttachment_0(), j_emailInfo%jm_getContentBase_0())
  end function

  recursive function BasicEmail_jm_getEmail_0(this) result(jresult)
    class(BasicEmail), target :: this
    class(Email), pointer :: jresult
        jresult => Email_jcast(this%f_email%jm_getEmail_0())
        return
  end function

  recursive function BasicEmail_jm_getMimeMessage_0(this) result(jresult)
    class(BasicEmail), target :: this
    class(MimeMessage), pointer :: jresult
        jresult => this%f_email%jm_getMimeMessage_0()
        return
  end function

  recursive function BasicEmail_jm_getDebugInfo_0(this) result(jresult)
    class(BasicEmail), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_email%jm_getDebugInfo_0()
        return
  end function

  recursive function BasicEmail_jm_log_0(this) result(jresult)
    class(BasicEmail), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_email%jm_log_0()
        return
  end function

  recursive function BasicEmail_jm_toHashMap_0(this) result(jresult)
    class(BasicEmail), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_email%jm_toHashMap_0()
        return
  end function

  recursive function BasicEmail_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicEmail), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => this%f_email%jm_toXmlNode_1(j_document)
        return
  end function

  recursive function BasicEmail_jm_toXmlDoc_0(this) result(jresult)
    class(BasicEmail), target :: this
    class(Document), pointer :: jresult
        jresult => this%f_email%jm_toXmlDoc_0()
        return
  end function
end module BasicEmail_m

