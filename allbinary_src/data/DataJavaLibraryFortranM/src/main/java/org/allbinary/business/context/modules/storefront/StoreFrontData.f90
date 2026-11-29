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
! package org.allbinary.business.context.modules.storefront
module StoreFrontData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontData
    character(len=:), allocatable :: f_CANCEL
    character(len=:), allocatable :: f_SELECT
    character(len=:), allocatable :: f_INSTALL
    character(len=:), allocatable :: f_INSTALL_COMPLETE
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_CURRENTHOSTNAME
    character(len=:), allocatable :: f_CURRENTHOSTNAMEPATH
    character(len=:), allocatable :: f_CURRENTHOMEHOSTNAME
    character(len=:), allocatable :: f_CURRENTHOMEHOSTNAMEPATH
    character(len=:), allocatable :: f_HOMEHOSTNAME
    character(len=:), allocatable :: f_HOMEHOSTNAMEPATH
    character(len=:), allocatable :: f_HOSTNAME
    character(len=:), allocatable :: f_HOSTNAMEPATH
    character(len=:), allocatable :: f_TESTHOMEHOSTNAME
    character(len=:), allocatable :: f_TESTHOMEHOSTNAMEPATH
    character(len=:), allocatable :: f_TESTHOSTNAME
    character(len=:), allocatable :: f_TESTHOSTNAMEPATH
    character(len=:), allocatable :: f_IMAGEPATH
    character(len=:), allocatable :: f_STATICPATH
    character(len=:), allocatable :: f_CATEGORYPATH
    character(len=:), allocatable :: f_INVENTORYCONTROL
    character(len=:), allocatable :: f_CONFIGURATION
    character(len=:), allocatable :: f_SUBSTORES
    character(len=:), allocatable :: f_TAGLOCATION
    character(len=:), allocatable :: f_PACKAGELOCATION
    character(len=:), allocatable :: f_FTP
    character(len=:), allocatable :: f_FTPPATH
    character(len=:), allocatable :: f_FTPUSERNAME
    character(len=:), allocatable :: f_FTPPASSWORD
    character(len=:), allocatable :: f_TESTFTP
    character(len=:), allocatable :: f_TESTFTPPATH
    character(len=:), allocatable :: f_TESTFTPUSERNAME
    character(len=:), allocatable :: f_TESTFTPPASSWORD
    character(len=:), allocatable :: f_SELECTSTORENAME
  end type

  class(StoreFrontData), pointer, save :: StoreFrontData_jcell_instance => null()
  logical, save :: StoreFrontData_jset_instance = .false.

contains

  function StoreFrontData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontData)
      jresult => object
    end select
  end function

  function StoreFrontData_jstatic_instance() result(jresult)
    class(StoreFrontData), pointer :: jresult
    if (.not. StoreFrontData_jset_instance) then
      StoreFrontData_jset_instance = .true.
      StoreFrontData_jcell_instance => StoreFrontData_jnew_0()
    end if
    jresult => StoreFrontData_jcell_instance
  end function

  subroutine StoreFrontData_jsetstatic_instance(jvalue)
    class(StoreFrontData), target, optional :: jvalue
    StoreFrontData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontData_jcell_instance => jvalue
    else
      StoreFrontData_jcell_instance => null()
    end if
  end subroutine

  function StoreFrontData_jnew_0() result(this)
    class(StoreFrontData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontData'
    this%f_CANCEL = ''
    this%f_SELECT = ''
    this%f_INSTALL = ''
    this%f_INSTALL_COMPLETE = ''
    this%f_NAME = ''
    this%f_CURRENTHOSTNAME = ''
    this%f_CURRENTHOSTNAMEPATH = ''
    this%f_CURRENTHOMEHOSTNAME = ''
    this%f_CURRENTHOMEHOSTNAMEPATH = ''
    this%f_HOMEHOSTNAME = ''
    this%f_HOMEHOSTNAMEPATH = ''
    this%f_HOSTNAME = ''
    this%f_HOSTNAMEPATH = ''
    this%f_TESTHOMEHOSTNAME = ''
    this%f_TESTHOMEHOSTNAMEPATH = ''
    this%f_TESTHOSTNAME = ''
    this%f_TESTHOSTNAMEPATH = ''
    this%f_IMAGEPATH = ''
    this%f_STATICPATH = ''
    this%f_CATEGORYPATH = ''
    this%f_INVENTORYCONTROL = ''
    this%f_CONFIGURATION = ''
    this%f_SUBSTORES = ''
    this%f_TAGLOCATION = ''
    this%f_PACKAGELOCATION = ''
    this%f_FTP = ''
    this%f_FTPPATH = ''
    this%f_FTPUSERNAME = ''
    this%f_FTPPASSWORD = ''
    this%f_TESTFTP = ''
    this%f_TESTFTPPATH = ''
    this%f_TESTFTPUSERNAME = ''
    this%f_TESTFTPPASSWORD = ''
    this%f_SELECTSTORENAME = ''
    this%f_CANCEL = 'Cancel Store Front'
    this%f_SELECT = 'Select Store Front'
    this%f_INSTALL = 'Install Store Front'
    this%f_INSTALL_COMPLETE = 'Install Store Front Complete'
    this%f_NAME = 'STOREFRONT_NAME'
    this%f_CURRENTHOSTNAME = 'STOREFRONT_CURRENTHOSTNAME'
    this%f_CURRENTHOSTNAMEPATH = 'STOREFRONT_CURRENTHOSTNAMEPATH'
    this%f_CURRENTHOMEHOSTNAME = 'STOREFRONT_CURRENTHOMEHOSTNAME'
    this%f_CURRENTHOMEHOSTNAMEPATH = 'STOREFRONT_CURRENTHOMEHOSTNAMEPATH'
    this%f_HOMEHOSTNAME = 'STOREFRONT_HOMEHOSTNAME'
    this%f_HOMEHOSTNAMEPATH = 'STOREFRONT_HOMEHOSTNAMEPATH'
    this%f_HOSTNAME = 'STOREFRONT_HOSTNAME'
    this%f_HOSTNAMEPATH = 'STOREFRONT_HOSTNAMEPATH'
    this%f_TESTHOMEHOSTNAME = 'STOREFRONT_TESTHOMEHOSTNAME'
    this%f_TESTHOMEHOSTNAMEPATH = 'STOREFRONT_TESTHOMEHOSTNAMEPATH'
    this%f_TESTHOSTNAME = 'STOREFRONT_TESTHOSTNAME'
    this%f_TESTHOSTNAMEPATH = 'STOREFRONT_TESTHOSTNAMEPATH'
    this%f_IMAGEPATH = 'STOREFRONT_IMAGEPATH'
    this%f_STATICPATH = 'STOREFRONT_STATICPATH'
    this%f_CATEGORYPATH = 'STOREFRONT_CATEGORYPATH'
    this%f_INVENTORYCONTROL = 'STOREFRONT_INVENTORYCONTROL'
    this%f_CONFIGURATION = 'STOREFRONT_CONFIGURATION'
    this%f_SUBSTORES = 'STOREFRONT_SUBSTORES'
    this%f_TAGLOCATION = 'STOREFRONT_TAGLOCATION'
    this%f_PACKAGELOCATION = 'STOREFRONT_PACKAGELOCATION'
    this%f_FTP = 'STOREFRONT_FTP'
    this%f_FTPPATH = 'STOREFRONT_FTPPATH'
    this%f_FTPUSERNAME = 'STOREFRONT_FTPUSERNAME'
    this%f_FTPPASSWORD = 'STOREFRONT_FTPPASSWORD'
    this%f_TESTFTP = 'STOREFRONT_TESTFTP'
    this%f_TESTFTPPATH = 'STOREFRONT_TESTFTPPATH'
    this%f_TESTFTPUSERNAME = 'STOREFRONT_TESTFTPUSERNAME'
    this%f_TESTFTPPASSWORD = 'STOREFRONT_TESTFTPPASSWORD'
    this%f_SELECTSTORENAME = 'STOREFRONT_SELECTSTORENAME'
  end function

  recursive function StoreFrontData_jm_getInstance_0() result(jresult)
    class(StoreFrontData), pointer :: jresult
        jresult => StoreFrontData_jstatic_instance()
        return
  end function
end module StoreFrontData_m

