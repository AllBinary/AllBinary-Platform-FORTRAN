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
module Email_m
  use JR_m
  use ByteArrayOutputStream_m
  use PrintStream_m
  use HashMap_m
  use Properties_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use EmailInterface_m
  use EmailData_m
  implicit none

  type, extends(EmailInterface) :: Email
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(MimeMessage), pointer :: f_msg => null()
    class(Properties), pointer :: f_properties => null()
    class(ByteArrayOutputStream), pointer :: f_bs => null()
    logical :: f_isDebug = .false.
  contains
    procedure :: jm_init_7 => Email_jm_init_7
    procedure :: jm_init_8 => Email_jm_init_8
    procedure :: jm_getMimeMessage_0 => Email_jm_getMimeMessage_0
    procedure :: jm_getDebugInfo_0 => Email_jm_getDebugInfo_0
    procedure :: jm_log_0 => Email_jm_log_0
    procedure :: jm_toHashMap_0 => Email_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => Email_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => Email_jm_toXmlDoc_0
  end type

  character(len=:), allocatable, save :: Email_jcell_DEBUG
  logical, save :: Email_jset_DEBUG = .false.
  character(len=:), allocatable, save :: Email_jcell_SMTP_HOST
  logical, save :: Email_jset_SMTP_HOST = .false.
  character(len=:), allocatable, save :: Email_jcell_SMTP_PORT
  logical, save :: Email_jset_SMTP_PORT = .false.
  character(len=:), allocatable, save :: Email_jcell_SMTP_USER
  logical, save :: Email_jset_SMTP_USER = .false.
  character(len=:), allocatable, save :: Email_jcell_SMTP_RETURN_ADDRESS
  logical, save :: Email_jset_SMTP_RETURN_ADDRESS = .false.
  character(len=:), allocatable, save :: Email_jcell_SMTP_LOCAL_HOST
  logical, save :: Email_jset_SMTP_LOCAL_HOST = .false.

contains

  function Email_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Email), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Email)
      jresult => object
    end select
  end function

  function Email_jstatic_DEBUG() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Email_jset_DEBUG) then
      Email_jset_DEBUG = .true.
      Email_jcell_DEBUG = 'mail.debug'
    end if
    jresult = Email_jcell_DEBUG
  end function

  subroutine Email_jsetstatic_DEBUG(jvalue)
    character(len=*), intent(in) :: jvalue
    Email_jset_DEBUG = .true.
    Email_jcell_DEBUG = jvalue
  end subroutine

  function Email_jstatic_SMTP_HOST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Email_jset_SMTP_HOST) then
      Email_jset_SMTP_HOST = .true.
      Email_jcell_SMTP_HOST = 'mail.smtp.host'
    end if
    jresult = Email_jcell_SMTP_HOST
  end function

  subroutine Email_jsetstatic_SMTP_HOST(jvalue)
    character(len=*), intent(in) :: jvalue
    Email_jset_SMTP_HOST = .true.
    Email_jcell_SMTP_HOST = jvalue
  end subroutine

  function Email_jstatic_SMTP_PORT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Email_jset_SMTP_PORT) then
      Email_jset_SMTP_PORT = .true.
      Email_jcell_SMTP_PORT = 'mail.smtp.port'
    end if
    jresult = Email_jcell_SMTP_PORT
  end function

  subroutine Email_jsetstatic_SMTP_PORT(jvalue)
    character(len=*), intent(in) :: jvalue
    Email_jset_SMTP_PORT = .true.
    Email_jcell_SMTP_PORT = jvalue
  end subroutine

  function Email_jstatic_SMTP_USER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Email_jset_SMTP_USER) then
      Email_jset_SMTP_USER = .true.
      Email_jcell_SMTP_USER = 'mail.smtp.user'
    end if
    jresult = Email_jcell_SMTP_USER
  end function

  subroutine Email_jsetstatic_SMTP_USER(jvalue)
    character(len=*), intent(in) :: jvalue
    Email_jset_SMTP_USER = .true.
    Email_jcell_SMTP_USER = jvalue
  end subroutine

  function Email_jstatic_SMTP_RETURN_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Email_jset_SMTP_RETURN_ADDRESS) then
      Email_jset_SMTP_RETURN_ADDRESS = .true.
      Email_jcell_SMTP_RETURN_ADDRESS = 'mail.from'
    end if
    jresult = Email_jcell_SMTP_RETURN_ADDRESS
  end function

  subroutine Email_jsetstatic_SMTP_RETURN_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    Email_jset_SMTP_RETURN_ADDRESS = .true.
    Email_jcell_SMTP_RETURN_ADDRESS = jvalue
  end subroutine

  function Email_jstatic_SMTP_LOCAL_HOST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Email_jset_SMTP_LOCAL_HOST) then
      Email_jset_SMTP_LOCAL_HOST = .true.
      Email_jcell_SMTP_LOCAL_HOST = 'mail.smtp.localhost'
    end if
    jresult = Email_jcell_SMTP_LOCAL_HOST
  end function

  subroutine Email_jsetstatic_SMTP_LOCAL_HOST(jvalue)
    character(len=*), intent(in) :: jvalue
    Email_jset_SMTP_LOCAL_HOST = .true.
    Email_jcell_SMTP_LOCAL_HOST = jvalue
  end subroutine

  recursive function Email_jnew_7(j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase) result(this)
    character(len=*), intent(in) :: j_from
    character(len=*), intent(in) :: j_to
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_server
    character(len=*), intent(in) :: j_textBody
    character(len=*), intent(in) :: j_htmlAttachment
    character(len=*), intent(in) :: j_contentBase
    class(Email), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Email'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
        this%f_isDebug = .false.
        call this%jm_init_7(j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase)
  end function

  recursive function Email_jnew_8(j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase, j_isDebug) result(this)
    character(len=*), intent(in) :: j_from
    character(len=*), intent(in) :: j_to
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_server
    character(len=*), intent(in) :: j_textBody
    character(len=*), intent(in) :: j_htmlAttachment
    character(len=*), intent(in) :: j_contentBase
    logical, value :: j_isDebug
    class(Email), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Email'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
        this%f_isDebug = j_isDebug
        call this%jm_init_7(j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase)
  end function

  recursive subroutine Email_jm_init_7(this, j_from, j_to, j_subject, j_server, j_textBody, j_htmlAttachment, j_contentBase)
    class(Email), target :: this
    character(len=*), intent(in) :: j_from
    character(len=*), intent(in) :: j_to
    character(len=*), intent(in) :: j_subject
    character(len=*), intent(in) :: j_server
    character(len=*), intent(in) :: j_textBody
    character(len=*), intent(in) :: j_htmlAttachment
    character(len=*), intent(in) :: j_contentBase
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    type(JRef), allocatable :: j_mimeBodyParts(:)
    class(InternetHeaders), pointer :: j_internetHeaders
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            j_mimeBodyParts = JR_newRefArray(merge(2, 1, (.not. j_stringValidationUtil%jm_isEmpty_1(j_htmlAttachment))))
            j_mimeBodyParts((0) + 1)%v => MimeBodyPart_jnew_0()
            associate (jstaticref1 => MimeBodyPart_jcast(j_mimeBodyParts((0) + 1)%v))
            call jstaticref1%jm_setText_1(j_textBody)
            end associate
            if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_htmlAttachment))) then
                j_internetHeaders => InternetHeaders_jnew_0()
                call j_internetHeaders%jm_addHeader_2('Content-Type', 'text/html')
                if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_contentBase))) then
                    call j_internetHeaders%jm_addHeader_2('Content-Base', j_contentBase)
                end if
                j_mimeBodyParts((1) + 1)%v => MimeBodyPart_jnew_2(j_internetHeaders, JR_getBytes(j_htmlAttachment))
            end if
            call this%jm_init_8(j_server, Authenticator_jcast(null()), [JRef :: JRef(InternetAddress_jnew_1(j_from))], [JRef :: JRef(InternetAddress_jnew_1(j_to))], null(), null(), j_subject, j_mimeBodyParts)
  end subroutine

  recursive subroutine Email_jm_init_8(this, j_server, j_authenticator, j_addresses_from, j_addresses_to, j_addresses_cc, j_addresses_bcc, j_subject, j_mimeBodyParts)
    class(Email), target :: this
    character(len=*), intent(in) :: j_server
    class(Authenticator), target, optional :: j_authenticator
    type(JRef) :: j_addresses_from(:)
    type(JRef) :: j_addresses_to(:)
    type(JRef) :: j_addresses_cc(:)
    type(JRef) :: j_addresses_bcc(:)
    character(len=*), intent(in) :: j_subject
    type(JRef) :: j_mimeBodyParts(:)
    character(len=:), allocatable :: j_hostName
    class(Session), pointer :: j_session
    class(PrintStream), pointer :: j_printStream
    class(MimeMultipart), pointer :: j_mimeMultipart
    integer(4) :: j_i
    class(StringUtil), pointer :: jtemp2
    class(StringValidationUtil), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_properties => Properties_jnew_0()
        jdiscardRef => this%f_properties%jm_put_2(Email_jstatic_SMTP_HOST(), j_server)
        continue ! try
            jtemp2 => StringUtil_jm_getInstance_0()
            j_hostName = jtemp2%f_EMPTY_STRING
            jtemp3 => StringValidationUtil_jm_getInstance_0()
            if (jtemp3%jm_isEmpty_1(j_hostName)) then
                associate (jstatic_N75105 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75105%jm_contains_1(jtemp4%f_EMAILLOGGINGERROR)) then
                    call this%f_logUtil%jm_putF_3('Unable to get HostName so using fake', this, 'init()')
                end if
                end associate
                jdiscardRef => this%f_properties%jm_put_2(Email_jstatic_SMTP_LOCAL_HOST(), 'FakeHostName')
            end if
        if (this%f_isDebug) then
            jdiscardRef => this%f_properties%jm_put_2(Email_jstatic_DEBUG(), 'true')
        end if
        j_session => Session_jm_getInstance_2(this%f_properties, j_authenticator)
        if (this%f_isDebug) then
            call j_session%jm_setDebug_1(.true.)
            this%f_bs => ByteArrayOutputStream_jnew_0()
            j_printStream => PrintStream_jnew_1(this%f_bs)
            call j_session%jm_setDebugOut_1(j_printStream)
        end if
        this%f_msg => MimeMessage_jnew_1(j_session)
        call this%f_msg%jm_addFrom_1(j_addresses_from)
        associate (jstatic_N75839 => Message_jstatic_RecipientType())
        call this%f_msg%jm_setRecipients_2(jstatic_N75839%f_TO, j_addresses_to)
        end associate
        associate (jstatic_N75897 => Message_jstatic_RecipientType())
        call this%f_msg%jm_setRecipients_2(jstatic_N75897%f_CC, j_addresses_cc)
        end associate
        associate (jstatic_N75955 => Message_jstatic_RecipientType())
        call this%f_msg%jm_setRecipients_2(jstatic_N75955%f_BCC, j_addresses_bcc)
        end associate
        call this%f_msg%jm_setSubject_1(j_subject)
        j_mimeMultipart => MimeMultipart_jnew_0()
        j_i = 0
        do while ((j_i < size(j_mimeBodyParts, 1)))
            call j_mimeMultipart%jm_addBodyPart_1(MimeBodyPart_jcast(j_mimeBodyParts((j_i) + 1)%v))
            j_i = j_i + 1
        end do
        call this%f_msg%jm_setContent_1(j_mimeMultipart)
  end subroutine

  recursive function Email_jm_getMimeMessage_0(this) result(jresult)
    class(Email), target :: this
    class(MimeMessage), pointer :: jresult
        jresult => this%f_msg
        return
  end function

  recursive function Email_jm_getDebugInfo_0(this) result(jresult)
    class(Email), target :: this
    character(len=:), allocatable :: jresult
        if (this%f_isDebug) then
            jresult = ('More Logging Before This To Standard Out: ' // this%f_bs%jm_toString_0())
            return
        else
            jresult = 'Debugging Is Off'
            return
        end if
  end function

  recursive function Email_jm_log_0(this) result(jresult)
    class(Email), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: jtemp6
        jtemp6 => this%jm_toHashMap_0()
        jresult = (JR_unescape('\nHashMap: ') // jtemp6%jm_toString_0())
        return
  end function

  recursive function Email_jm_toHashMap_0(this) result(jresult)
    class(Email), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    type(JRef), allocatable :: j_addresses(:)
    integer(4) :: j_index
    class(MimeMultipart), pointer :: j_mimeMultipart
    character(len=:), allocatable :: j_content
    class(StdUtil), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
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
            jtemp7 => StdUtil_jm_getInstance_0()
            j_hashMap => jtemp7%jm_createHashMap_0()
            jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_SERVER(), JR_toString(this%f_properties%jm_get_1(Email_jstatic_SMTP_HOST())))
            j_addresses = this%f_msg%jm_getFrom_0()
            if (allocated(j_addresses)) then
                j_index = 0
                do while ((j_index < size(j_addresses, 1)))
                    jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_FROM(), JR_toString(Address_jcast(j_addresses((j_index) + 1)%v)))
                    j_index = j_index + 1
                end do
            end if
            associate (jstatic_N77068 => Message_jstatic_RecipientType())
            j_addresses = this%f_msg%jm_getRecipients_1(jstatic_N77068%f_TO)
            end associate
            if (allocated(j_addresses)) then
                j_index = 0
                do while ((j_index < size(j_addresses, 1)))
                    jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_TO(), JR_toString(Address_jcast(j_addresses((j_index) + 1)%v)))
                    j_index = j_index + 1
                end do
            end if
            associate (jstatic_N77307 => Message_jstatic_RecipientType())
            j_addresses = this%f_msg%jm_getRecipients_1(jstatic_N77307%f_CC)
            end associate
            if (allocated(j_addresses)) then
                j_index = 0
                do while ((j_index < size(j_addresses, 1)))
                    jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_CC(), JR_toString(Address_jcast(j_addresses((j_index) + 1)%v)))
                    j_index = j_index + 1
                end do
            end if
            associate (jstatic_N77546 => Message_jstatic_RecipientType())
            j_addresses = this%f_msg%jm_getRecipients_1(jstatic_N77546%f_BCC)
            end associate
            if (allocated(j_addresses)) then
                j_index = 0
                do while ((j_index < size(j_addresses, 1)))
                    jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_BCC(), JR_toString(Address_jcast(j_addresses((j_index) + 1)%v)))
                    j_index = j_index + 1
                end do
            end if
            jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_SUBJECT(), this%f_msg%jm_getSubject_0())
            j_mimeMultipart => MimeMultipart_jcast(this%f_msg%jm_getContent_0())
            if (associated(j_mimeMultipart)) then
                j_index = 0
                do while ((j_index < j_mimeMultipart%jm_getCount_0()))
                    jtemp8 => j_mimeMultipart%jm_getBodyPart_1(j_index)
                    j_content = JR_toString(jtemp8%jm_getContent_0())
                    jdiscardRef => j_hashMap%jm_put_2(EmailData_jstatic_CONTENT(), j_content)
                    j_index = j_index + 1
                end do
            end if
            jresult => j_hashMap
            return
  end function

  recursive function Email_jm_toXmlNode_1(this, j_document) result(jresult)
    class(Email), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, EmailData_jstatic_NAME(), this%jm_toHashMap_0())
        jresult => j_node
        return
  end function

  recursive function Email_jm_toXmlDoc_0(this) result(jresult)
    class(Email), target :: this
    class(Document), pointer :: jresult
    class(CommonStrings), pointer :: jtemp10
        jtemp10 => CommonStrings_jm_getInstance_0()
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module Email_m

