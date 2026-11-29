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
! package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
module AuthorizeNetSimData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AuthorizeNetSimData
  end type

  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_FP_HASH
  logical, save :: AuthorizeNetSimData_jset_X_FP_HASH = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_FP_SEQUENCE
  logical, save :: AuthorizeNetSimData_jset_X_FP_SEQUENCE = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_FP_TIMESTAMP
  logical, save :: AuthorizeNetSimData_jset_X_FP_TIMESTAMP = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_SHOW_FORM
  logical, save :: AuthorizeNetSimData_jset_X_SHOW_FORM = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_HEADER_HTML_PAYMENT_FORM
  logical, save :: AuthorizeNetSimData_jset_X_HEADER_HTML_PAYMENT_FORM = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_FOOTER_HTML_PAYMENT_FORM
  logical, save :: AuthorizeNetSimData_jset_X_FOOTER_HTML_PAYMENT_FORM = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_HEADER_HTML_RECEIPT
  logical, save :: AuthorizeNetSimData_jset_X_HEADER_HTML_RECEIPT = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_FOOTER_HTML_RECEIPT
  logical, save :: AuthorizeNetSimData_jset_X_FOOTER_HTML_RECEIPT = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_RECEIPT_LINK_TEXT
  logical, save :: AuthorizeNetSimData_jset_X_RECEIPT_LINK_TEXT = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_RECEIPT_LINK_URL
  logical, save :: AuthorizeNetSimData_jset_X_RECEIPT_LINK_URL = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_LOGO_URL
  logical, save :: AuthorizeNetSimData_jset_X_LOGO_URL = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_BACKGROUND_URL
  logical, save :: AuthorizeNetSimData_jset_X_BACKGROUND_URL = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_COLOR_BACKGROUND
  logical, save :: AuthorizeNetSimData_jset_X_COLOR_BACKGROUND = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_COLOR_LINK
  logical, save :: AuthorizeNetSimData_jset_X_COLOR_LINK = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_COLOR_TEXT
  logical, save :: AuthorizeNetSimData_jset_X_COLOR_TEXT = .false.
  character(len=:), allocatable, save :: AuthorizeNetSimData_jcell_X_RELAY_URL
  logical, save :: AuthorizeNetSimData_jset_X_RELAY_URL = .false.

contains

  function AuthorizeNetSimData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthorizeNetSimData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthorizeNetSimData)
      jresult => object
    end select
  end function

  function AuthorizeNetSimData_jstatic_X_FP_HASH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_FP_HASH) then
      AuthorizeNetSimData_jset_X_FP_HASH = .true.
      AuthorizeNetSimData_jcell_X_FP_HASH = 'x_fp_hash'
    end if
    jresult = AuthorizeNetSimData_jcell_X_FP_HASH
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_FP_HASH(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_FP_HASH = .true.
    AuthorizeNetSimData_jcell_X_FP_HASH = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_FP_SEQUENCE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_FP_SEQUENCE) then
      AuthorizeNetSimData_jset_X_FP_SEQUENCE = .true.
      AuthorizeNetSimData_jcell_X_FP_SEQUENCE = 'x_fp_sequence'
    end if
    jresult = AuthorizeNetSimData_jcell_X_FP_SEQUENCE
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_FP_SEQUENCE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_FP_SEQUENCE = .true.
    AuthorizeNetSimData_jcell_X_FP_SEQUENCE = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_FP_TIMESTAMP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_FP_TIMESTAMP) then
      AuthorizeNetSimData_jset_X_FP_TIMESTAMP = .true.
      AuthorizeNetSimData_jcell_X_FP_TIMESTAMP = 'x_fp_timestamp'
    end if
    jresult = AuthorizeNetSimData_jcell_X_FP_TIMESTAMP
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_FP_TIMESTAMP(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_FP_TIMESTAMP = .true.
    AuthorizeNetSimData_jcell_X_FP_TIMESTAMP = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_SHOW_FORM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_SHOW_FORM) then
      AuthorizeNetSimData_jset_X_SHOW_FORM = .true.
      AuthorizeNetSimData_jcell_X_SHOW_FORM = 'x_show_form'
    end if
    jresult = AuthorizeNetSimData_jcell_X_SHOW_FORM
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_SHOW_FORM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_SHOW_FORM = .true.
    AuthorizeNetSimData_jcell_X_SHOW_FORM = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_HEADER_HTML_PAYMENT_FORM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_HEADER_HTML_PAYMENT_FORM) then
      AuthorizeNetSimData_jset_X_HEADER_HTML_PAYMENT_FORM = .true.
      AuthorizeNetSimData_jcell_X_HEADER_HTML_PAYMENT_FORM = 'x_header_html_payment_form'
    end if
    jresult = AuthorizeNetSimData_jcell_X_HEADER_HTML_PAYMENT_FORM
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_HEADER_HTML_PAYMENT_FORM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_HEADER_HTML_PAYMENT_FORM = .true.
    AuthorizeNetSimData_jcell_X_HEADER_HTML_PAYMENT_FORM = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_FOOTER_HTML_PAYMENT_FORM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_FOOTER_HTML_PAYMENT_FORM) then
      AuthorizeNetSimData_jset_X_FOOTER_HTML_PAYMENT_FORM = .true.
      AuthorizeNetSimData_jcell_X_FOOTER_HTML_PAYMENT_FORM = 'x_footer_html_payment_form'
    end if
    jresult = AuthorizeNetSimData_jcell_X_FOOTER_HTML_PAYMENT_FORM
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_FOOTER_HTML_PAYMENT_FORM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_FOOTER_HTML_PAYMENT_FORM = .true.
    AuthorizeNetSimData_jcell_X_FOOTER_HTML_PAYMENT_FORM = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_HEADER_HTML_RECEIPT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_HEADER_HTML_RECEIPT) then
      AuthorizeNetSimData_jset_X_HEADER_HTML_RECEIPT = .true.
      AuthorizeNetSimData_jcell_X_HEADER_HTML_RECEIPT = 'x_header_html_receipt'
    end if
    jresult = AuthorizeNetSimData_jcell_X_HEADER_HTML_RECEIPT
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_HEADER_HTML_RECEIPT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_HEADER_HTML_RECEIPT = .true.
    AuthorizeNetSimData_jcell_X_HEADER_HTML_RECEIPT = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_FOOTER_HTML_RECEIPT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_FOOTER_HTML_RECEIPT) then
      AuthorizeNetSimData_jset_X_FOOTER_HTML_RECEIPT = .true.
      AuthorizeNetSimData_jcell_X_FOOTER_HTML_RECEIPT = 'x_footer_html_receipt'
    end if
    jresult = AuthorizeNetSimData_jcell_X_FOOTER_HTML_RECEIPT
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_FOOTER_HTML_RECEIPT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_FOOTER_HTML_RECEIPT = .true.
    AuthorizeNetSimData_jcell_X_FOOTER_HTML_RECEIPT = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_RECEIPT_LINK_TEXT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_RECEIPT_LINK_TEXT) then
      AuthorizeNetSimData_jset_X_RECEIPT_LINK_TEXT = .true.
      AuthorizeNetSimData_jcell_X_RECEIPT_LINK_TEXT = 'x_receipt_link_text'
    end if
    jresult = AuthorizeNetSimData_jcell_X_RECEIPT_LINK_TEXT
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_RECEIPT_LINK_TEXT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_RECEIPT_LINK_TEXT = .true.
    AuthorizeNetSimData_jcell_X_RECEIPT_LINK_TEXT = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_RECEIPT_LINK_URL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_RECEIPT_LINK_URL) then
      AuthorizeNetSimData_jset_X_RECEIPT_LINK_URL = .true.
      AuthorizeNetSimData_jcell_X_RECEIPT_LINK_URL = 'x_receipt_link_url'
    end if
    jresult = AuthorizeNetSimData_jcell_X_RECEIPT_LINK_URL
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_RECEIPT_LINK_URL(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_RECEIPT_LINK_URL = .true.
    AuthorizeNetSimData_jcell_X_RECEIPT_LINK_URL = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_LOGO_URL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_LOGO_URL) then
      AuthorizeNetSimData_jset_X_LOGO_URL = .true.
      AuthorizeNetSimData_jcell_X_LOGO_URL = 'x_logo_url'
    end if
    jresult = AuthorizeNetSimData_jcell_X_LOGO_URL
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_LOGO_URL(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_LOGO_URL = .true.
    AuthorizeNetSimData_jcell_X_LOGO_URL = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_BACKGROUND_URL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_BACKGROUND_URL) then
      AuthorizeNetSimData_jset_X_BACKGROUND_URL = .true.
      AuthorizeNetSimData_jcell_X_BACKGROUND_URL = 'x_background_url'
    end if
    jresult = AuthorizeNetSimData_jcell_X_BACKGROUND_URL
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_BACKGROUND_URL(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_BACKGROUND_URL = .true.
    AuthorizeNetSimData_jcell_X_BACKGROUND_URL = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_COLOR_BACKGROUND() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_COLOR_BACKGROUND) then
      AuthorizeNetSimData_jset_X_COLOR_BACKGROUND = .true.
      AuthorizeNetSimData_jcell_X_COLOR_BACKGROUND = 'x_color_background'
    end if
    jresult = AuthorizeNetSimData_jcell_X_COLOR_BACKGROUND
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_COLOR_BACKGROUND(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_COLOR_BACKGROUND = .true.
    AuthorizeNetSimData_jcell_X_COLOR_BACKGROUND = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_COLOR_LINK() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_COLOR_LINK) then
      AuthorizeNetSimData_jset_X_COLOR_LINK = .true.
      AuthorizeNetSimData_jcell_X_COLOR_LINK = 'x_color_link'
    end if
    jresult = AuthorizeNetSimData_jcell_X_COLOR_LINK
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_COLOR_LINK(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_COLOR_LINK = .true.
    AuthorizeNetSimData_jcell_X_COLOR_LINK = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_COLOR_TEXT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_COLOR_TEXT) then
      AuthorizeNetSimData_jset_X_COLOR_TEXT = .true.
      AuthorizeNetSimData_jcell_X_COLOR_TEXT = 'x_color_text'
    end if
    jresult = AuthorizeNetSimData_jcell_X_COLOR_TEXT
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_COLOR_TEXT(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_COLOR_TEXT = .true.
    AuthorizeNetSimData_jcell_X_COLOR_TEXT = jvalue
  end subroutine

  function AuthorizeNetSimData_jstatic_X_RELAY_URL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetSimData_jset_X_RELAY_URL) then
      AuthorizeNetSimData_jset_X_RELAY_URL = .true.
      AuthorizeNetSimData_jcell_X_RELAY_URL = 'x_relay_url'
    end if
    jresult = AuthorizeNetSimData_jcell_X_RELAY_URL
  end function

  subroutine AuthorizeNetSimData_jsetstatic_X_RELAY_URL(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetSimData_jset_X_RELAY_URL = .true.
    AuthorizeNetSimData_jcell_X_RELAY_URL = jvalue
  end subroutine

  recursive function AuthorizeNetSimData_jnew_0() result(this)
    class(AuthorizeNetSimData), pointer :: this
    allocate(this)
    this%jclass = 'AuthorizeNetSimData'
        continue
  end function
end module AuthorizeNetSimData_m

