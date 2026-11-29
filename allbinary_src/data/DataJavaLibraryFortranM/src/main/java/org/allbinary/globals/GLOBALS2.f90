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
! package org.allbinary.globals
module GLOBALS2_m
  use JR_m
  implicit none

  type, extends(JObject) :: GLOBALS2
  end type

  character(len=:), allocatable, save :: GLOBALS2_jcell_GETCURRENTLOCATION
  logical, save :: GLOBALS2_jset_GETCURRENTLOCATION = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_GETCURRENTHOMELOCATION
  logical, save :: GLOBALS2_jset_GETCURRENTHOMELOCATION = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_GENERATEALLSTORES
  logical, save :: GLOBALS2_jset_GENERATEALLSTORES = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_LICENSEAGREEMENT
  logical, save :: GLOBALS2_jset_LICENSEAGREEMENT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_CREATEDATABASES
  logical, save :: GLOBALS2_jset_CREATEDATABASES = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_VIEWNAME
  logical, save :: GLOBALS2_jset_VIEWNAME = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SETSHIPPINGTYPE
  logical, save :: GLOBALS2_jset_SETSHIPPINGTYPE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_VIEWSUMMARY
  logical, save :: GLOBALS2_jset_VIEWSUMMARY = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SET
  logical, save :: GLOBALS2_jset_SET = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SELECT
  logical, save :: GLOBALS2_jset_SELECT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SELECTNEW
  logical, save :: GLOBALS2_jset_SELECTNEW = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SELECTEXISTING
  logical, save :: GLOBALS2_jset_SELECTEXISTING = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_PROCESS
  logical, save :: GLOBALS2_jset_PROCESS = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_LOGINSUCCESS
  logical, save :: GLOBALS2_jset_LOGINSUCCESS = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_LOGINFAILED
  logical, save :: GLOBALS2_jset_LOGINFAILED = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_NONE
  logical, save :: GLOBALS2_jset_NONE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_TOP
  logical, save :: GLOBALS2_jset_TOP = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_LEFT
  logical, save :: GLOBALS2_jset_LEFT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_RIGHT
  logical, save :: GLOBALS2_jset_RIGHT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_BACK
  logical, save :: GLOBALS2_jset_BACK = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_BOTTOM
  logical, save :: GLOBALS2_jset_BOTTOM = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_FRONT
  logical, save :: GLOBALS2_jset_FRONT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZE
  logical, save :: GLOBALS2_jset_AUTHORIZE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZEANDEVALBODY
  logical, save :: GLOBALS2_jset_AUTHORIZEANDEVALBODY = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZEANDEVALBODYONERROR
  logical, save :: GLOBALS2_jset_AUTHORIZEANDEVALBODYONERROR = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZEORDEREVALBODYONERROR
  logical, save :: GLOBALS2_jset_AUTHORIZEORDEREVALBODYONERROR = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZEFORMEVALBODYONERROR
  logical, save :: GLOBALS2_jset_AUTHORIZEFORMEVALBODYONERROR = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZEORDERANDSKIPBODY
  logical, save :: GLOBALS2_jset_AUTHORIZEORDERANDSKIPBODY = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AUTHORIZEORDERANDEVALBODY
  logical, save :: GLOBALS2_jset_AUTHORIZEORDERANDEVALBODY = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_EDITPRICING
  logical, save :: GLOBALS2_jset_EDITPRICING = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_UPDATEPRICING
  logical, save :: GLOBALS2_jset_UPDATEPRICING = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SETPAYMENTMETHOD
  logical, save :: GLOBALS2_jset_SETPAYMENTMETHOD = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_BACKUP
  logical, save :: GLOBALS2_jset_BACKUP = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_RESTORE
  logical, save :: GLOBALS2_jset_RESTORE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SUMMARY
  logical, save :: GLOBALS2_jset_SUMMARY = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_DESCRIPTION
  logical, save :: GLOBALS2_jset_DESCRIPTION = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_IMG
  logical, save :: GLOBALS2_jset_IMG = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_HREF
  logical, save :: GLOBALS2_jset_HREF = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_KEYWORD
  logical, save :: GLOBALS2_jset_KEYWORD = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_TYPE
  logical, save :: GLOBALS2_jset_TYPE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_DATA
  logical, save :: GLOBALS2_jset_DATA = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_NUM
  logical, save :: GLOBALS2_jset_NUM = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_PRICE
  logical, save :: GLOBALS2_jset_PRICE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_REGISTER
  logical, save :: GLOBALS2_jset_REGISTER = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_CHECKOUT
  logical, save :: GLOBALS2_jset_CHECKOUT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_ADMINCOMMAND
  logical, save :: GLOBALS2_jset_ADMINCOMMAND = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_PROCESSBODYIFNOTAUTHENTICATED
  logical, save :: GLOBALS2_jset_PROCESSBODYIFNOTAUTHENTICATED = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_PROCESSBODYIFAUTHENTICATED
  logical, save :: GLOBALS2_jset_PROCESSBODYIFAUTHENTICATED = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_PROCESSTRANSACTION
  logical, save :: GLOBALS2_jset_PROCESSTRANSACTION = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_NEWPASSWORD
  logical, save :: GLOBALS2_jset_NEWPASSWORD = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_CHANGEPASSWORD
  logical, save :: GLOBALS2_jset_CHANGEPASSWORD = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_JDBCDRIVER
  logical, save :: GLOBALS2_jset_JDBCDRIVER = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_WEBAPPPATH
  logical, save :: GLOBALS2_jset_WEBAPPPATH = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_AMOUNTVALUE
  logical, save :: GLOBALS2_jset_AMOUNTVALUE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_GETORDERIDFROMSESSION
  logical, save :: GLOBALS2_jset_GETORDERIDFROMSESSION = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SETUPPAYMENTMETHODS
  logical, save :: GLOBALS2_jset_SETUPPAYMENTMETHODS = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_CANCELSTOREFRONT
  logical, save :: GLOBALS2_jset_CANCELSTOREFRONT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_ADJUST
  logical, save :: GLOBALS2_jset_ADJUST = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_ISASUBSET
  logical, save :: GLOBALS2_jset_ISASUBSET = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_NOTASUBSET
  logical, save :: GLOBALS2_jset_NOTASUBSET = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_GENERATE
  logical, save :: GLOBALS2_jset_GENERATE = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_VIEW
  logical, save :: GLOBALS2_jset_VIEW = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_EDIT
  logical, save :: GLOBALS2_jset_EDIT = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_NEW
  logical, save :: GLOBALS2_jset_NEW = .false.
  character(len=:), allocatable, save :: GLOBALS2_jcell_SEARCH
  logical, save :: GLOBALS2_jset_SEARCH = .false.

contains

  function GLOBALS2_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GLOBALS2), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GLOBALS2)
      jresult => object
    end select
  end function

  function GLOBALS2_jstatic_GETCURRENTLOCATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_GETCURRENTLOCATION) then
      GLOBALS2_jset_GETCURRENTLOCATION = .true.
      GLOBALS2_jcell_GETCURRENTLOCATION = 'Get Current Location'
    end if
    jresult = GLOBALS2_jcell_GETCURRENTLOCATION
  end function

  subroutine GLOBALS2_jsetstatic_GETCURRENTLOCATION(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_GETCURRENTLOCATION = .true.
    GLOBALS2_jcell_GETCURRENTLOCATION = jvalue
  end subroutine

  function GLOBALS2_jstatic_GETCURRENTHOMELOCATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_GETCURRENTHOMELOCATION) then
      GLOBALS2_jset_GETCURRENTHOMELOCATION = .true.
      GLOBALS2_jcell_GETCURRENTHOMELOCATION = 'Get Current Home Location'
    end if
    jresult = GLOBALS2_jcell_GETCURRENTHOMELOCATION
  end function

  subroutine GLOBALS2_jsetstatic_GETCURRENTHOMELOCATION(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_GETCURRENTHOMELOCATION = .true.
    GLOBALS2_jcell_GETCURRENTHOMELOCATION = jvalue
  end subroutine

  function GLOBALS2_jstatic_GENERATEALLSTORES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_GENERATEALLSTORES) then
      GLOBALS2_jset_GENERATEALLSTORES = .true.
      GLOBALS2_jcell_GENERATEALLSTORES = 'Generate All Stores'
    end if
    jresult = GLOBALS2_jcell_GENERATEALLSTORES
  end function

  subroutine GLOBALS2_jsetstatic_GENERATEALLSTORES(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_GENERATEALLSTORES = .true.
    GLOBALS2_jcell_GENERATEALLSTORES = jvalue
  end subroutine

  function GLOBALS2_jstatic_LICENSEAGREEMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_LICENSEAGREEMENT) then
      GLOBALS2_jset_LICENSEAGREEMENT = .true.
      GLOBALS2_jcell_LICENSEAGREEMENT = 'License Agreement'
    end if
    jresult = GLOBALS2_jcell_LICENSEAGREEMENT
  end function

  subroutine GLOBALS2_jsetstatic_LICENSEAGREEMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_LICENSEAGREEMENT = .true.
    GLOBALS2_jcell_LICENSEAGREEMENT = jvalue
  end subroutine

  function GLOBALS2_jstatic_CREATEDATABASES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_CREATEDATABASES) then
      GLOBALS2_jset_CREATEDATABASES = .true.
      GLOBALS2_jcell_CREATEDATABASES = 'Create Databases'
    end if
    jresult = GLOBALS2_jcell_CREATEDATABASES
  end function

  subroutine GLOBALS2_jsetstatic_CREATEDATABASES(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_CREATEDATABASES = .true.
    GLOBALS2_jcell_CREATEDATABASES = jvalue
  end subroutine

  function GLOBALS2_jstatic_VIEWNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_VIEWNAME) then
      GLOBALS2_jset_VIEWNAME = .true.
      GLOBALS2_jcell_VIEWNAME = 'VIEW_NAME'
    end if
    jresult = GLOBALS2_jcell_VIEWNAME
  end function

  subroutine GLOBALS2_jsetstatic_VIEWNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_VIEWNAME = .true.
    GLOBALS2_jcell_VIEWNAME = jvalue
  end subroutine

  function GLOBALS2_jstatic_SETSHIPPINGTYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SETSHIPPINGTYPE) then
      GLOBALS2_jset_SETSHIPPINGTYPE = .true.
      GLOBALS2_jcell_SETSHIPPINGTYPE = 'Set Shipping Type'
    end if
    jresult = GLOBALS2_jcell_SETSHIPPINGTYPE
  end function

  subroutine GLOBALS2_jsetstatic_SETSHIPPINGTYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SETSHIPPINGTYPE = .true.
    GLOBALS2_jcell_SETSHIPPINGTYPE = jvalue
  end subroutine

  function GLOBALS2_jstatic_VIEWSUMMARY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_VIEWSUMMARY) then
      GLOBALS2_jset_VIEWSUMMARY = .true.
      GLOBALS2_jcell_VIEWSUMMARY = 'View Summary'
    end if
    jresult = GLOBALS2_jcell_VIEWSUMMARY
  end function

  subroutine GLOBALS2_jsetstatic_VIEWSUMMARY(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_VIEWSUMMARY = .true.
    GLOBALS2_jcell_VIEWSUMMARY = jvalue
  end subroutine

  function GLOBALS2_jstatic_SET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SET) then
      GLOBALS2_jset_SET = .true.
      GLOBALS2_jcell_SET = 'Set'
    end if
    jresult = GLOBALS2_jcell_SET
  end function

  subroutine GLOBALS2_jsetstatic_SET(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SET = .true.
    GLOBALS2_jcell_SET = jvalue
  end subroutine

  function GLOBALS2_jstatic_SELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SELECT) then
      GLOBALS2_jset_SELECT = .true.
      GLOBALS2_jcell_SELECT = 'Select'
    end if
    jresult = GLOBALS2_jcell_SELECT
  end function

  subroutine GLOBALS2_jsetstatic_SELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SELECT = .true.
    GLOBALS2_jcell_SELECT = jvalue
  end subroutine

  function GLOBALS2_jstatic_SELECTNEW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SELECTNEW) then
      GLOBALS2_jset_SELECTNEW = .true.
      GLOBALS2_jcell_SELECTNEW = 'Select New'
    end if
    jresult = GLOBALS2_jcell_SELECTNEW
  end function

  subroutine GLOBALS2_jsetstatic_SELECTNEW(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SELECTNEW = .true.
    GLOBALS2_jcell_SELECTNEW = jvalue
  end subroutine

  function GLOBALS2_jstatic_SELECTEXISTING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SELECTEXISTING) then
      GLOBALS2_jset_SELECTEXISTING = .true.
      GLOBALS2_jcell_SELECTEXISTING = 'Select Existing'
    end if
    jresult = GLOBALS2_jcell_SELECTEXISTING
  end function

  subroutine GLOBALS2_jsetstatic_SELECTEXISTING(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SELECTEXISTING = .true.
    GLOBALS2_jcell_SELECTEXISTING = jvalue
  end subroutine

  function GLOBALS2_jstatic_PROCESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_PROCESS) then
      GLOBALS2_jset_PROCESS = .true.
      GLOBALS2_jcell_PROCESS = 'Process'
    end if
    jresult = GLOBALS2_jcell_PROCESS
  end function

  subroutine GLOBALS2_jsetstatic_PROCESS(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_PROCESS = .true.
    GLOBALS2_jcell_PROCESS = jvalue
  end subroutine

  function GLOBALS2_jstatic_LOGINSUCCESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_LOGINSUCCESS) then
      GLOBALS2_jset_LOGINSUCCESS = .true.
      GLOBALS2_jcell_LOGINSUCCESS = 'Login Successful'
    end if
    jresult = GLOBALS2_jcell_LOGINSUCCESS
  end function

  subroutine GLOBALS2_jsetstatic_LOGINSUCCESS(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_LOGINSUCCESS = .true.
    GLOBALS2_jcell_LOGINSUCCESS = jvalue
  end subroutine

  function GLOBALS2_jstatic_LOGINFAILED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_LOGINFAILED) then
      GLOBALS2_jset_LOGINFAILED = .true.
      GLOBALS2_jcell_LOGINFAILED = 'Login Failed'
    end if
    jresult = GLOBALS2_jcell_LOGINFAILED
  end function

  subroutine GLOBALS2_jsetstatic_LOGINFAILED(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_LOGINFAILED = .true.
    GLOBALS2_jcell_LOGINFAILED = jvalue
  end subroutine

  function GLOBALS2_jstatic_NONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_NONE) then
      GLOBALS2_jset_NONE = .true.
      GLOBALS2_jcell_NONE = 'None'
    end if
    jresult = GLOBALS2_jcell_NONE
  end function

  subroutine GLOBALS2_jsetstatic_NONE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_NONE = .true.
    GLOBALS2_jcell_NONE = jvalue
  end subroutine

  function GLOBALS2_jstatic_TOP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_TOP) then
      GLOBALS2_jset_TOP = .true.
      GLOBALS2_jcell_TOP = 'Top'
    end if
    jresult = GLOBALS2_jcell_TOP
  end function

  subroutine GLOBALS2_jsetstatic_TOP(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_TOP = .true.
    GLOBALS2_jcell_TOP = jvalue
  end subroutine

  function GLOBALS2_jstatic_LEFT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_LEFT) then
      GLOBALS2_jset_LEFT = .true.
      GLOBALS2_jcell_LEFT = 'Left'
    end if
    jresult = GLOBALS2_jcell_LEFT
  end function

  subroutine GLOBALS2_jsetstatic_LEFT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_LEFT = .true.
    GLOBALS2_jcell_LEFT = jvalue
  end subroutine

  function GLOBALS2_jstatic_RIGHT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_RIGHT) then
      GLOBALS2_jset_RIGHT = .true.
      GLOBALS2_jcell_RIGHT = 'Right'
    end if
    jresult = GLOBALS2_jcell_RIGHT
  end function

  subroutine GLOBALS2_jsetstatic_RIGHT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_RIGHT = .true.
    GLOBALS2_jcell_RIGHT = jvalue
  end subroutine

  function GLOBALS2_jstatic_BACK() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_BACK) then
      GLOBALS2_jset_BACK = .true.
      GLOBALS2_jcell_BACK = 'Back'
    end if
    jresult = GLOBALS2_jcell_BACK
  end function

  subroutine GLOBALS2_jsetstatic_BACK(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_BACK = .true.
    GLOBALS2_jcell_BACK = jvalue
  end subroutine

  function GLOBALS2_jstatic_BOTTOM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_BOTTOM) then
      GLOBALS2_jset_BOTTOM = .true.
      GLOBALS2_jcell_BOTTOM = 'Bottom'
    end if
    jresult = GLOBALS2_jcell_BOTTOM
  end function

  subroutine GLOBALS2_jsetstatic_BOTTOM(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_BOTTOM = .true.
    GLOBALS2_jcell_BOTTOM = jvalue
  end subroutine

  function GLOBALS2_jstatic_FRONT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_FRONT) then
      GLOBALS2_jset_FRONT = .true.
      GLOBALS2_jcell_FRONT = 'Front'
    end if
    jresult = GLOBALS2_jcell_FRONT
  end function

  subroutine GLOBALS2_jsetstatic_FRONT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_FRONT = .true.
    GLOBALS2_jcell_FRONT = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZE) then
      GLOBALS2_jset_AUTHORIZE = .true.
      GLOBALS2_jcell_AUTHORIZE = 'Authorize'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZE
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZE = .true.
    GLOBALS2_jcell_AUTHORIZE = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZEANDEVALBODY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZEANDEVALBODY) then
      GLOBALS2_jset_AUTHORIZEANDEVALBODY = .true.
      GLOBALS2_jcell_AUTHORIZEANDEVALBODY = 'Authorize AND EVAL BODY'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZEANDEVALBODY
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZEANDEVALBODY(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZEANDEVALBODY = .true.
    GLOBALS2_jcell_AUTHORIZEANDEVALBODY = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZEANDEVALBODYONERROR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZEANDEVALBODYONERROR) then
      GLOBALS2_jset_AUTHORIZEANDEVALBODYONERROR = .true.
      GLOBALS2_jcell_AUTHORIZEANDEVALBODYONERROR = 'Authorize AND EVAL BODY On Error'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZEANDEVALBODYONERROR
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZEANDEVALBODYONERROR(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZEANDEVALBODYONERROR = .true.
    GLOBALS2_jcell_AUTHORIZEANDEVALBODYONERROR = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZEORDEREVALBODYONERROR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZEORDEREVALBODYONERROR) then
      GLOBALS2_jset_AUTHORIZEORDEREVALBODYONERROR = .true.
      GLOBALS2_jcell_AUTHORIZEORDEREVALBODYONERROR = 'Authorize Order Eval On Error'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZEORDEREVALBODYONERROR
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZEORDEREVALBODYONERROR(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZEORDEREVALBODYONERROR = .true.
    GLOBALS2_jcell_AUTHORIZEORDEREVALBODYONERROR = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZEFORMEVALBODYONERROR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZEFORMEVALBODYONERROR) then
      GLOBALS2_jset_AUTHORIZEFORMEVALBODYONERROR = .true.
      GLOBALS2_jcell_AUTHORIZEFORMEVALBODYONERROR = 'Authorize Form Eval On Error'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZEFORMEVALBODYONERROR
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZEFORMEVALBODYONERROR(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZEFORMEVALBODYONERROR = .true.
    GLOBALS2_jcell_AUTHORIZEFORMEVALBODYONERROR = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZEORDERANDSKIPBODY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZEORDERANDSKIPBODY) then
      GLOBALS2_jset_AUTHORIZEORDERANDSKIPBODY = .true.
      GLOBALS2_jcell_AUTHORIZEORDERANDSKIPBODY = 'Authorize Order Skip'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZEORDERANDSKIPBODY
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZEORDERANDSKIPBODY(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZEORDERANDSKIPBODY = .true.
    GLOBALS2_jcell_AUTHORIZEORDERANDSKIPBODY = jvalue
  end subroutine

  function GLOBALS2_jstatic_AUTHORIZEORDERANDEVALBODY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AUTHORIZEORDERANDEVALBODY) then
      GLOBALS2_jset_AUTHORIZEORDERANDEVALBODY = .true.
      GLOBALS2_jcell_AUTHORIZEORDERANDEVALBODY = 'Authorize Order Eval'
    end if
    jresult = GLOBALS2_jcell_AUTHORIZEORDERANDEVALBODY
  end function

  subroutine GLOBALS2_jsetstatic_AUTHORIZEORDERANDEVALBODY(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AUTHORIZEORDERANDEVALBODY = .true.
    GLOBALS2_jcell_AUTHORIZEORDERANDEVALBODY = jvalue
  end subroutine

  function GLOBALS2_jstatic_EDITPRICING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_EDITPRICING) then
      GLOBALS2_jset_EDITPRICING = .true.
      GLOBALS2_jcell_EDITPRICING = 'Edit Pricing'
    end if
    jresult = GLOBALS2_jcell_EDITPRICING
  end function

  subroutine GLOBALS2_jsetstatic_EDITPRICING(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_EDITPRICING = .true.
    GLOBALS2_jcell_EDITPRICING = jvalue
  end subroutine

  function GLOBALS2_jstatic_UPDATEPRICING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_UPDATEPRICING) then
      GLOBALS2_jset_UPDATEPRICING = .true.
      GLOBALS2_jcell_UPDATEPRICING = 'Update Pricing'
    end if
    jresult = GLOBALS2_jcell_UPDATEPRICING
  end function

  subroutine GLOBALS2_jsetstatic_UPDATEPRICING(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_UPDATEPRICING = .true.
    GLOBALS2_jcell_UPDATEPRICING = jvalue
  end subroutine

  function GLOBALS2_jstatic_SETPAYMENTMETHOD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SETPAYMENTMETHOD) then
      GLOBALS2_jset_SETPAYMENTMETHOD = .true.
      GLOBALS2_jcell_SETPAYMENTMETHOD = 'Set Payment Method'
    end if
    jresult = GLOBALS2_jcell_SETPAYMENTMETHOD
  end function

  subroutine GLOBALS2_jsetstatic_SETPAYMENTMETHOD(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SETPAYMENTMETHOD = .true.
    GLOBALS2_jcell_SETPAYMENTMETHOD = jvalue
  end subroutine

  function GLOBALS2_jstatic_BACKUP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_BACKUP) then
      GLOBALS2_jset_BACKUP = .true.
      GLOBALS2_jcell_BACKUP = 'Backup'
    end if
    jresult = GLOBALS2_jcell_BACKUP
  end function

  subroutine GLOBALS2_jsetstatic_BACKUP(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_BACKUP = .true.
    GLOBALS2_jcell_BACKUP = jvalue
  end subroutine

  function GLOBALS2_jstatic_RESTORE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_RESTORE) then
      GLOBALS2_jset_RESTORE = .true.
      GLOBALS2_jcell_RESTORE = 'Restore'
    end if
    jresult = GLOBALS2_jcell_RESTORE
  end function

  subroutine GLOBALS2_jsetstatic_RESTORE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_RESTORE = .true.
    GLOBALS2_jcell_RESTORE = jvalue
  end subroutine

  function GLOBALS2_jstatic_SUMMARY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SUMMARY) then
      GLOBALS2_jset_SUMMARY = .true.
      GLOBALS2_jcell_SUMMARY = 'Summary'
    end if
    jresult = GLOBALS2_jcell_SUMMARY
  end function

  subroutine GLOBALS2_jsetstatic_SUMMARY(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SUMMARY = .true.
    GLOBALS2_jcell_SUMMARY = jvalue
  end subroutine

  function GLOBALS2_jstatic_DESCRIPTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_DESCRIPTION) then
      GLOBALS2_jset_DESCRIPTION = .true.
      GLOBALS2_jcell_DESCRIPTION = 'Description'
    end if
    jresult = GLOBALS2_jcell_DESCRIPTION
  end function

  subroutine GLOBALS2_jsetstatic_DESCRIPTION(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_DESCRIPTION = .true.
    GLOBALS2_jcell_DESCRIPTION = jvalue
  end subroutine

  function GLOBALS2_jstatic_IMG() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_IMG) then
      GLOBALS2_jset_IMG = .true.
      GLOBALS2_jcell_IMG = 'img'
    end if
    jresult = GLOBALS2_jcell_IMG
  end function

  subroutine GLOBALS2_jsetstatic_IMG(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_IMG = .true.
    GLOBALS2_jcell_IMG = jvalue
  end subroutine

  function GLOBALS2_jstatic_HREF() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_HREF) then
      GLOBALS2_jset_HREF = .true.
      GLOBALS2_jcell_HREF = 'href'
    end if
    jresult = GLOBALS2_jcell_HREF
  end function

  subroutine GLOBALS2_jsetstatic_HREF(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_HREF = .true.
    GLOBALS2_jcell_HREF = jvalue
  end subroutine

  function GLOBALS2_jstatic_KEYWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_KEYWORD) then
      GLOBALS2_jset_KEYWORD = .true.
      GLOBALS2_jcell_KEYWORD = 'keyword'
    end if
    jresult = GLOBALS2_jcell_KEYWORD
  end function

  subroutine GLOBALS2_jsetstatic_KEYWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_KEYWORD = .true.
    GLOBALS2_jcell_KEYWORD = jvalue
  end subroutine

  function GLOBALS2_jstatic_TYPE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_TYPE) then
      GLOBALS2_jset_TYPE = .true.
      GLOBALS2_jcell_TYPE = 'TYPE'
    end if
    jresult = GLOBALS2_jcell_TYPE
  end function

  subroutine GLOBALS2_jsetstatic_TYPE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_TYPE = .true.
    GLOBALS2_jcell_TYPE = jvalue
  end subroutine

  function GLOBALS2_jstatic_DATA() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_DATA) then
      GLOBALS2_jset_DATA = .true.
      GLOBALS2_jcell_DATA = 'DATA'
    end if
    jresult = GLOBALS2_jcell_DATA
  end function

  subroutine GLOBALS2_jsetstatic_DATA(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_DATA = .true.
    GLOBALS2_jcell_DATA = jvalue
  end subroutine

  function GLOBALS2_jstatic_NUM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_NUM) then
      GLOBALS2_jset_NUM = .true.
      GLOBALS2_jcell_NUM = 'NUM'
    end if
    jresult = GLOBALS2_jcell_NUM
  end function

  subroutine GLOBALS2_jsetstatic_NUM(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_NUM = .true.
    GLOBALS2_jcell_NUM = jvalue
  end subroutine

  function GLOBALS2_jstatic_PRICE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_PRICE) then
      GLOBALS2_jset_PRICE = .true.
      GLOBALS2_jcell_PRICE = 'PRICE'
    end if
    jresult = GLOBALS2_jcell_PRICE
  end function

  subroutine GLOBALS2_jsetstatic_PRICE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_PRICE = .true.
    GLOBALS2_jcell_PRICE = jvalue
  end subroutine

  function GLOBALS2_jstatic_REGISTER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_REGISTER) then
      GLOBALS2_jset_REGISTER = .true.
      GLOBALS2_jcell_REGISTER = 'Register'
    end if
    jresult = GLOBALS2_jcell_REGISTER
  end function

  subroutine GLOBALS2_jsetstatic_REGISTER(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_REGISTER = .true.
    GLOBALS2_jcell_REGISTER = jvalue
  end subroutine

  function GLOBALS2_jstatic_CHECKOUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_CHECKOUT) then
      GLOBALS2_jset_CHECKOUT = .true.
      GLOBALS2_jcell_CHECKOUT = 'Checkout'
    end if
    jresult = GLOBALS2_jcell_CHECKOUT
  end function

  subroutine GLOBALS2_jsetstatic_CHECKOUT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_CHECKOUT = .true.
    GLOBALS2_jcell_CHECKOUT = jvalue
  end subroutine

  function GLOBALS2_jstatic_ADMINCOMMAND() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_ADMINCOMMAND) then
      GLOBALS2_jset_ADMINCOMMAND = .true.
      GLOBALS2_jcell_ADMINCOMMAND = 'AdminCommand'
    end if
    jresult = GLOBALS2_jcell_ADMINCOMMAND
  end function

  subroutine GLOBALS2_jsetstatic_ADMINCOMMAND(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_ADMINCOMMAND = .true.
    GLOBALS2_jcell_ADMINCOMMAND = jvalue
  end subroutine

  function GLOBALS2_jstatic_PROCESSBODYIFNOTAUTHENTICATED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_PROCESSBODYIFNOTAUTHENTICATED) then
      GLOBALS2_jset_PROCESSBODYIFNOTAUTHENTICATED = .true.
      GLOBALS2_jcell_PROCESSBODYIFNOTAUTHENTICATED = 'Not Authenticated'
    end if
    jresult = GLOBALS2_jcell_PROCESSBODYIFNOTAUTHENTICATED
  end function

  subroutine GLOBALS2_jsetstatic_PROCESSBODYIFNOTAUTHENTICATED(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_PROCESSBODYIFNOTAUTHENTICATED = .true.
    GLOBALS2_jcell_PROCESSBODYIFNOTAUTHENTICATED = jvalue
  end subroutine

  function GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_PROCESSBODYIFAUTHENTICATED) then
      GLOBALS2_jset_PROCESSBODYIFAUTHENTICATED = .true.
      GLOBALS2_jcell_PROCESSBODYIFAUTHENTICATED = 'Authenticated'
    end if
    jresult = GLOBALS2_jcell_PROCESSBODYIFAUTHENTICATED
  end function

  subroutine GLOBALS2_jsetstatic_PROCESSBODYIFAUTHENTICATED(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_PROCESSBODYIFAUTHENTICATED = .true.
    GLOBALS2_jcell_PROCESSBODYIFAUTHENTICATED = jvalue
  end subroutine

  function GLOBALS2_jstatic_PROCESSTRANSACTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_PROCESSTRANSACTION) then
      GLOBALS2_jset_PROCESSTRANSACTION = .true.
      GLOBALS2_jcell_PROCESSTRANSACTION = 'Process Transaction'
    end if
    jresult = GLOBALS2_jcell_PROCESSTRANSACTION
  end function

  subroutine GLOBALS2_jsetstatic_PROCESSTRANSACTION(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_PROCESSTRANSACTION = .true.
    GLOBALS2_jcell_PROCESSTRANSACTION = jvalue
  end subroutine

  function GLOBALS2_jstatic_NEWPASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_NEWPASSWORD) then
      GLOBALS2_jset_NEWPASSWORD = .true.
      GLOBALS2_jcell_NEWPASSWORD = 'New Password'
    end if
    jresult = GLOBALS2_jcell_NEWPASSWORD
  end function

  subroutine GLOBALS2_jsetstatic_NEWPASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_NEWPASSWORD = .true.
    GLOBALS2_jcell_NEWPASSWORD = jvalue
  end subroutine

  function GLOBALS2_jstatic_CHANGEPASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_CHANGEPASSWORD) then
      GLOBALS2_jset_CHANGEPASSWORD = .true.
      GLOBALS2_jcell_CHANGEPASSWORD = 'Change Password'
    end if
    jresult = GLOBALS2_jcell_CHANGEPASSWORD
  end function

  subroutine GLOBALS2_jsetstatic_CHANGEPASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_CHANGEPASSWORD = .true.
    GLOBALS2_jcell_CHANGEPASSWORD = jvalue
  end subroutine

  function GLOBALS2_jstatic_JDBCDRIVER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_JDBCDRIVER) then
      GLOBALS2_jset_JDBCDRIVER = .true.
      GLOBALS2_jcell_JDBCDRIVER = 'Jdbc Driver'
    end if
    jresult = GLOBALS2_jcell_JDBCDRIVER
  end function

  subroutine GLOBALS2_jsetstatic_JDBCDRIVER(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_JDBCDRIVER = .true.
    GLOBALS2_jcell_JDBCDRIVER = jvalue
  end subroutine

  function GLOBALS2_jstatic_WEBAPPPATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_WEBAPPPATH) then
      GLOBALS2_jset_WEBAPPPATH = .true.
      GLOBALS2_jcell_WEBAPPPATH = 'Webapp Path'
    end if
    jresult = GLOBALS2_jcell_WEBAPPPATH
  end function

  subroutine GLOBALS2_jsetstatic_WEBAPPPATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_WEBAPPPATH = .true.
    GLOBALS2_jcell_WEBAPPPATH = jvalue
  end subroutine

  function GLOBALS2_jstatic_AMOUNTVALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_AMOUNTVALUE) then
      GLOBALS2_jset_AMOUNTVALUE = .true.
      GLOBALS2_jcell_AMOUNTVALUE = 'Amount Value'
    end if
    jresult = GLOBALS2_jcell_AMOUNTVALUE
  end function

  subroutine GLOBALS2_jsetstatic_AMOUNTVALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_AMOUNTVALUE = .true.
    GLOBALS2_jcell_AMOUNTVALUE = jvalue
  end subroutine

  function GLOBALS2_jstatic_GETORDERIDFROMSESSION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_GETORDERIDFROMSESSION) then
      GLOBALS2_jset_GETORDERIDFROMSESSION = .true.
      GLOBALS2_jcell_GETORDERIDFROMSESSION = 'Get Order Id From Session'
    end if
    jresult = GLOBALS2_jcell_GETORDERIDFROMSESSION
  end function

  subroutine GLOBALS2_jsetstatic_GETORDERIDFROMSESSION(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_GETORDERIDFROMSESSION = .true.
    GLOBALS2_jcell_GETORDERIDFROMSESSION = jvalue
  end subroutine

  function GLOBALS2_jstatic_SETUPPAYMENTMETHODS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SETUPPAYMENTMETHODS) then
      GLOBALS2_jset_SETUPPAYMENTMETHODS = .true.
      GLOBALS2_jcell_SETUPPAYMENTMETHODS = 'Setup Payment Methods'
    end if
    jresult = GLOBALS2_jcell_SETUPPAYMENTMETHODS
  end function

  subroutine GLOBALS2_jsetstatic_SETUPPAYMENTMETHODS(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SETUPPAYMENTMETHODS = .true.
    GLOBALS2_jcell_SETUPPAYMENTMETHODS = jvalue
  end subroutine

  function GLOBALS2_jstatic_CANCELSTOREFRONT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_CANCELSTOREFRONT) then
      GLOBALS2_jset_CANCELSTOREFRONT = .true.
      GLOBALS2_jcell_CANCELSTOREFRONT = 'Cancel Store Front'
    end if
    jresult = GLOBALS2_jcell_CANCELSTOREFRONT
  end function

  subroutine GLOBALS2_jsetstatic_CANCELSTOREFRONT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_CANCELSTOREFRONT = .true.
    GLOBALS2_jcell_CANCELSTOREFRONT = jvalue
  end subroutine

  function GLOBALS2_jstatic_ADJUST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_ADJUST) then
      GLOBALS2_jset_ADJUST = .true.
      GLOBALS2_jcell_ADJUST = 'Adjust'
    end if
    jresult = GLOBALS2_jcell_ADJUST
  end function

  subroutine GLOBALS2_jsetstatic_ADJUST(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_ADJUST = .true.
    GLOBALS2_jcell_ADJUST = jvalue
  end subroutine

  function GLOBALS2_jstatic_ISASUBSET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_ISASUBSET) then
      GLOBALS2_jset_ISASUBSET = .true.
      GLOBALS2_jcell_ISASUBSET = 'Is a Subset'
    end if
    jresult = GLOBALS2_jcell_ISASUBSET
  end function

  subroutine GLOBALS2_jsetstatic_ISASUBSET(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_ISASUBSET = .true.
    GLOBALS2_jcell_ISASUBSET = jvalue
  end subroutine

  function GLOBALS2_jstatic_NOTASUBSET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_NOTASUBSET) then
      GLOBALS2_jset_NOTASUBSET = .true.
      GLOBALS2_jcell_NOTASUBSET = 'Not a Subset'
    end if
    jresult = GLOBALS2_jcell_NOTASUBSET
  end function

  subroutine GLOBALS2_jsetstatic_NOTASUBSET(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_NOTASUBSET = .true.
    GLOBALS2_jcell_NOTASUBSET = jvalue
  end subroutine

  function GLOBALS2_jstatic_GENERATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_GENERATE) then
      GLOBALS2_jset_GENERATE = .true.
      GLOBALS2_jcell_GENERATE = 'Generate'
    end if
    jresult = GLOBALS2_jcell_GENERATE
  end function

  subroutine GLOBALS2_jsetstatic_GENERATE(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_GENERATE = .true.
    GLOBALS2_jcell_GENERATE = jvalue
  end subroutine

  function GLOBALS2_jstatic_VIEW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_VIEW) then
      GLOBALS2_jset_VIEW = .true.
      GLOBALS2_jcell_VIEW = 'View'
    end if
    jresult = GLOBALS2_jcell_VIEW
  end function

  subroutine GLOBALS2_jsetstatic_VIEW(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_VIEW = .true.
    GLOBALS2_jcell_VIEW = jvalue
  end subroutine

  function GLOBALS2_jstatic_EDIT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_EDIT) then
      GLOBALS2_jset_EDIT = .true.
      GLOBALS2_jcell_EDIT = 'Edit'
    end if
    jresult = GLOBALS2_jcell_EDIT
  end function

  subroutine GLOBALS2_jsetstatic_EDIT(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_EDIT = .true.
    GLOBALS2_jcell_EDIT = jvalue
  end subroutine

  function GLOBALS2_jstatic_NEW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_NEW) then
      GLOBALS2_jset_NEW = .true.
      GLOBALS2_jcell_NEW = 'New'
    end if
    jresult = GLOBALS2_jcell_NEW
  end function

  subroutine GLOBALS2_jsetstatic_NEW(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_NEW = .true.
    GLOBALS2_jcell_NEW = jvalue
  end subroutine

  function GLOBALS2_jstatic_SEARCH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GLOBALS2_jset_SEARCH) then
      GLOBALS2_jset_SEARCH = .true.
      GLOBALS2_jcell_SEARCH = 'Search'
    end if
    jresult = GLOBALS2_jcell_SEARCH
  end function

  subroutine GLOBALS2_jsetstatic_SEARCH(jvalue)
    character(len=*), intent(in) :: jvalue
    GLOBALS2_jset_SEARCH = .true.
    GLOBALS2_jcell_SEARCH = jvalue
  end subroutine

  function GLOBALS2_jnew_0() result(this)
    class(GLOBALS2), pointer :: this
    allocate(this)
    this%jclass = 'GLOBALS2'
  end function
end module GLOBALS2_m

