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
! package org.allbinary.business.context.modules.storefronts
module BasicStoreFront_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use EntryData_m
  use UserData_m
  use Tokenizer_m
  use CommonSeps_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use URLGLOBALS_m
  use BasicStoreFrontInterface_m
  implicit none

  type, extends(BasicStoreFrontInterface) :: BasicStoreFront
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_basketName
    character(len=:), allocatable :: f_homeHostName
    character(len=:), allocatable :: f_homeHostNamePath
    character(len=:), allocatable :: f_hostName
    character(len=:), allocatable :: f_hostNamePath
    character(len=:), allocatable :: f_testHomeHostName
    character(len=:), allocatable :: f_testHomeHostNamePath
    character(len=:), allocatable :: f_testHostName
    character(len=:), allocatable :: f_testHostNamePath
    character(len=:), allocatable :: f_imagePath
    character(len=:), allocatable :: f_staticPath
    character(len=:), allocatable :: f_categoryPath
    character(len=:), allocatable :: f_inventoryControl
    character(len=:), allocatable :: f_subStores
    character(len=:), allocatable :: f_tagLocation
    character(len=:), allocatable :: f_packageLocation
    character(len=:), allocatable :: f_ftp
    character(len=:), allocatable :: f_ftpPath
    character(len=:), allocatable :: f_ftpUserName
    character(len=:), allocatable :: f_ftpPassword
    character(len=:), allocatable :: f_testFtp
    character(len=:), allocatable :: f_testFtpPath
    character(len=:), allocatable :: f_testFtpUserName
    character(len=:), allocatable :: f_testFtpPassword
    character(len=:), allocatable :: f_timeCreated
    character(len=:), allocatable :: f_lastModified
  contains
    procedure :: jm_getTestHtmlPath_0 => BasicStoreFront_jm_getTestHtmlPath_0
    procedure :: jm_getCurrentHostName_0 => BasicStoreFront_jm_getCurrentHostName_0
    procedure :: jm_getCurrentHostNamePath_0 => BasicStoreFront_jm_getCurrentHostNamePath_0
    procedure :: jm_getCurrentHomeHostName_0 => BasicStoreFront_jm_getCurrentHomeHostName_0
    procedure :: jm_getCurrentHomeHostNamePath_0 => BasicStoreFront_jm_getCurrentHomeHostNamePath_0
    procedure :: jm_getName_0 => BasicStoreFront_jm_getName_0
    procedure :: jm_getUserName_0 => BasicStoreFront_jm_getUserName_0
    procedure :: jm_getBasketName_0 => BasicStoreFront_jm_getBasketName_0
    procedure :: jm_getHomeHostName_0 => BasicStoreFront_jm_getHomeHostName_0
    procedure :: jm_getHomeHostNamePath_0 => BasicStoreFront_jm_getHomeHostNamePath_0
    procedure :: jm_getHostName_0 => BasicStoreFront_jm_getHostName_0
    procedure :: jm_getHostNamePath_0 => BasicStoreFront_jm_getHostNamePath_0
    procedure :: jm_getTestHomeHostName_0 => BasicStoreFront_jm_getTestHomeHostName_0
    procedure :: jm_getTestHomeHostNamePath_0 => BasicStoreFront_jm_getTestHomeHostNamePath_0
    procedure :: jm_getTestHostName_0 => BasicStoreFront_jm_getTestHostName_0
    procedure :: jm_getTestHostNamePath_0 => BasicStoreFront_jm_getTestHostNamePath_0
    procedure :: jm_getStaticPath_0 => BasicStoreFront_jm_getStaticPath_0
    procedure :: jm_getCategoryPath_0 => BasicStoreFront_jm_getCategoryPath_0
    procedure :: jm_getInventoryControl_0 => BasicStoreFront_jm_getInventoryControl_0
    procedure :: jm_getSubStores_0 => BasicStoreFront_jm_getSubStores_0
    procedure :: jm_getTagLocation_0 => BasicStoreFront_jm_getTagLocation_0
    procedure :: jm_getPackageLocation_0 => BasicStoreFront_jm_getPackageLocation_0
    procedure :: jm_getFtp_0 => BasicStoreFront_jm_getFtp_0
    procedure :: jm_getFtpUserName_0 => BasicStoreFront_jm_getFtpUserName_0
    procedure :: jm_getFtpPassword_0 => BasicStoreFront_jm_getFtpPassword_0
    procedure :: jm_getTestFtp_0 => BasicStoreFront_jm_getTestFtp_0
    procedure :: jm_getTestFtpUserName_0 => BasicStoreFront_jm_getTestFtpUserName_0
    procedure :: jm_getTestFtpPassword_0 => BasicStoreFront_jm_getTestFtpPassword_0
    procedure :: jm_getFtpPath_0 => BasicStoreFront_jm_getFtpPath_0
    procedure :: jm_getTestFtpPath_0 => BasicStoreFront_jm_getTestFtpPath_0
    procedure :: jm_getTimeCreated_0 => BasicStoreFront_jm_getTimeCreated_0
    procedure :: jm_getLastModified_0 => BasicStoreFront_jm_getLastModified_0
  end type


contains

  function BasicStoreFront_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicStoreFront), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicStoreFront)
      jresult => object
    end select
  end function

  recursive function BasicStoreFront_jnew_0() result(this)
    class(BasicStoreFront), pointer :: this
    allocate(this)
    this%jclass = 'BasicStoreFront'
    this%f_name = ''
    this%f_userName = ''
    this%f_basketName = ''
    this%f_homeHostName = ''
    this%f_homeHostNamePath = ''
    this%f_hostName = ''
    this%f_hostNamePath = ''
    this%f_testHomeHostName = ''
    this%f_testHomeHostNamePath = ''
    this%f_testHostName = ''
    this%f_testHostNamePath = ''
    this%f_imagePath = ''
    this%f_staticPath = ''
    this%f_categoryPath = ''
    this%f_inventoryControl = ''
    this%f_subStores = ''
    this%f_tagLocation = ''
    this%f_packageLocation = ''
    this%f_ftp = ''
    this%f_ftpPath = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    this%f_testFtp = ''
    this%f_testFtpPath = ''
    this%f_testFtpUserName = ''
    this%f_testFtpPassword = ''
    this%f_timeCreated = ''
    this%f_lastModified = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        continue
  end function

  recursive function BasicStoreFront_jnew_1(j_storeHashMap) result(this)
    class(HashMap), target, optional :: j_storeHashMap
    class(BasicStoreFront), pointer :: this
    class(StoreFrontData), pointer :: j_storeFrontData
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'BasicStoreFront'
    this%f_name = ''
    this%f_userName = ''
    this%f_basketName = ''
    this%f_homeHostName = ''
    this%f_homeHostNamePath = ''
    this%f_hostName = ''
    this%f_hostNamePath = ''
    this%f_testHomeHostName = ''
    this%f_testHomeHostNamePath = ''
    this%f_testHostName = ''
    this%f_testHostNamePath = ''
    this%f_imagePath = ''
    this%f_staticPath = ''
    this%f_categoryPath = ''
    this%f_inventoryControl = ''
    this%f_subStores = ''
    this%f_tagLocation = ''
    this%f_packageLocation = ''
    this%f_ftp = ''
    this%f_ftpPath = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    this%f_testFtp = ''
    this%f_testFtpPath = ''
    this%f_testFtpUserName = ''
    this%f_testFtpPassword = ''
    this%f_timeCreated = ''
    this%f_lastModified = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        j_storeFrontData => StoreFrontData_jm_getInstance_0()
        this%f_name = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_NAME))
        this%f_userName = JR_toString(j_storeHashMap%jm_get_1(UserData_jstatic_USERNAME()))
        this%f_basketName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_NAME))
        this%f_homeHostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_HOMEHOSTNAME))
        this%f_homeHostNamePath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_HOMEHOSTNAMEPATH))
        this%f_hostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_HOSTNAME))
        this%f_hostNamePath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_HOSTNAMEPATH))
        this%f_testHomeHostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTHOMEHOSTNAME))
        this%f_testHomeHostNamePath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTHOMEHOSTNAMEPATH))
        this%f_testHostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTHOSTNAME))
        this%f_testHostNamePath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTHOSTNAMEPATH))
        this%f_imagePath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_IMAGEPATH))
        this%f_staticPath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_STATICPATH))
        this%f_categoryPath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_CATEGORYPATH))
        this%f_inventoryControl = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_INVENTORYCONTROL))
        this%f_subStores = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_SUBSTORES))
        this%f_tagLocation = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TAGLOCATION))
        this%f_packageLocation = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_PACKAGELOCATION))
        this%f_ftp = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTP))
        this%f_ftpPath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTPPATH))
        this%f_ftpUserName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTPUSERNAME))
        this%f_ftpPassword = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTPPASSWORD))
        this%f_testFtp = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTP))
        this%f_testFtpPath = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTPPATH))
        this%f_testFtpUserName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTPUSERNAME))
        this%f_testFtpPassword = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTPPASSWORD))
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_timeCreated = JR_toString(j_storeHashMap%jm_get_1(jtemp1%f_TIMECREATED))
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_lastModified = JR_toString(j_storeHashMap%jm_get_1(jtemp2%f_LASTMODIFIED))
  end function

  recursive function BasicStoreFront_jm_getTestHtmlPath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = (URLGLOBALS_jm_getTestHtmlPath_0() + this%jm_getCurrentHostNamePath_0())
        return
  end function

  recursive function BasicStoreFront_jm_getCurrentHostName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = null()
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHostName_0()
        else
            j_location = this%jm_getHostName_0()
        end if
        jresult = j_location
        return
  end function

  recursive function BasicStoreFront_jm_getCurrentHostNamePath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = null()
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHostNamePath_0()
        else
            j_location = this%jm_getHostNamePath_0()
        end if
        jresult = j_location
        return
  end function

  recursive function BasicStoreFront_jm_getCurrentHomeHostName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = null()
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHomeHostName_0()
        else
            j_location = this%jm_getHomeHostName_0()
        end if
        jresult = j_location
        return
  end function

  recursive function BasicStoreFront_jm_getCurrentHomeHostNamePath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = null()
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHomeHostNamePath_0()
        else
            j_location = this%jm_getHomeHostNamePath_0()
        end if
        jresult = j_location
        return
  end function

  recursive function BasicStoreFront_jm_getName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function BasicStoreFront_jm_getUserName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function BasicStoreFront_jm_getBasketName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_basketName
        return
  end function

  recursive function BasicStoreFront_jm_getHomeHostName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_homeHostName
        return
  end function

  recursive function BasicStoreFront_jm_getHomeHostNamePath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_homeHostNamePath
        return
  end function

  recursive function BasicStoreFront_jm_getHostName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_hostName
        return
  end function

  recursive function BasicStoreFront_jm_getHostNamePath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_hostNamePath
        return
  end function

  recursive function BasicStoreFront_jm_getTestHomeHostName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHomeHostName
        return
  end function

  recursive function BasicStoreFront_jm_getTestHomeHostNamePath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHomeHostNamePath
        return
  end function

  recursive function BasicStoreFront_jm_getTestHostName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHostName
        return
  end function

  recursive function BasicStoreFront_jm_getTestHostNamePath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHostNamePath
        return
  end function

  recursive function BasicStoreFront_jm_getStaticPath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_staticPath
        return
  end function

  recursive function BasicStoreFront_jm_getCategoryPath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_categoryPath
        return
  end function

  recursive function BasicStoreFront_jm_getInventoryControl_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_inventoryControl
        return
  end function

  recursive function BasicStoreFront_jm_getSubStores_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    class(BasicArrayList), pointer :: jresult
    class(Tokenizer), pointer :: j_tokenizer
    class(BasicArrayList), pointer :: j_subStoreVector
    class(CommonSeps), pointer :: jtemp3
        continue ! try
            jtemp3 => CommonSeps_jm_getInstance_0()
            j_tokenizer => Tokenizer_jnew_1(jtemp3%f_SEMICOLON)
            j_subStoreVector => j_tokenizer%jm_getTokensFromString_2(this%f_subStores, BasicArrayListD_jnew_0())
            jresult => j_subStoreVector
            return
  end function

  recursive function BasicStoreFront_jm_getTagLocation_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_tagLocation
        return
  end function

  recursive function BasicStoreFront_jm_getPackageLocation_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_packageLocation
        return
  end function

  recursive function BasicStoreFront_jm_getFtp_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftp
        return
  end function

  recursive function BasicStoreFront_jm_getFtpUserName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpUserName
        return
  end function

  recursive function BasicStoreFront_jm_getFtpPassword_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpPassword
        return
  end function

  recursive function BasicStoreFront_jm_getTestFtp_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtp
        return
  end function

  recursive function BasicStoreFront_jm_getTestFtpUserName_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtpUserName
        return
  end function

  recursive function BasicStoreFront_jm_getTestFtpPassword_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtpPassword
        return
  end function

  recursive function BasicStoreFront_jm_getFtpPath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpPath
        return
  end function

  recursive function BasicStoreFront_jm_getTestFtpPath_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtpPath
        return
  end function

  recursive function BasicStoreFront_jm_getTimeCreated_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_timeCreated
        return
  end function

  recursive function BasicStoreFront_jm_getLastModified_0(this) result(jresult)
    class(BasicStoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_lastModified
        return
  end function
end module BasicStoreFront_m

