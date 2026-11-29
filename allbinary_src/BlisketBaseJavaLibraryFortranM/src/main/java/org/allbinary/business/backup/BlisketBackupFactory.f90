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
! package org.allbinary.business.backup
module BlisketBackupFactory_m
  use JR_m
  use StoreFrontInterface_m
  use StoreFrontsEntity_m
  use StoreFrontsEntityFactory_m
  use PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use PreLogUtil_m
  use AbFile_m
  use Directory_m
  use ZipFileUtil_m
  use AbPath_m
  use StringMaker_m
  use StringUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(JObject) :: BlisketBackupFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(StringUtil), pointer :: f_stringUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Directory), pointer :: f_directory => null()
  contains
    procedure :: jm_getFileBasicArrayList_1 => BlisketBackupFactory_jm_getFileBasicArrayList_1
    procedure :: jm_backup_0 => BlisketBackupFactory_jm_backup_0
    procedure :: jm_backupViews_0 => BlisketBackupFactory_jm_backupViews_0
    procedure :: jm_backupResources_0 => BlisketBackupFactory_jm_backupResources_0
    procedure :: jm_backupJsps_0 => BlisketBackupFactory_jm_backupJsps_0
    procedure :: jm_backup_2 => BlisketBackupFactory_jm_backup_2
  end type

  class(BlisketBackupFactory), pointer, save :: BlisketBackupFactory_jcell_instance => null()
  logical, save :: BlisketBackupFactory_jset_instance = .false.

contains

  function BlisketBackupFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BlisketBackupFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BlisketBackupFactory)
      jresult => object
    end select
  end function

  function BlisketBackupFactory_jstatic_instance() result(jresult)
    class(BlisketBackupFactory), pointer :: jresult
    if (.not. BlisketBackupFactory_jset_instance) then
      BlisketBackupFactory_jset_instance = .true.
      BlisketBackupFactory_jcell_instance => BlisketBackupFactory_jnew_0()
    end if
    jresult => BlisketBackupFactory_jcell_instance
  end function

  subroutine BlisketBackupFactory_jsetstatic_instance(jvalue)
    class(BlisketBackupFactory), target, optional :: jvalue
    BlisketBackupFactory_jset_instance = .true.
    if (present(jvalue)) then
      BlisketBackupFactory_jcell_instance => jvalue
    else
      BlisketBackupFactory_jcell_instance => null()
    end if
  end subroutine

  function BlisketBackupFactory_jnew_0() result(this)
    class(BlisketBackupFactory), pointer :: this
    allocate(this)
    this%jclass = 'BlisketBackupFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
  end function

  recursive function BlisketBackupFactory_jm_getInstance_0() result(jresult)
    class(BlisketBackupFactory), pointer :: jresult
        jresult => BlisketBackupFactory_jstatic_instance()
        return
  end function

  recursive function BlisketBackupFactory_jm_getFileBasicArrayList_1(this, j_pathString) result(jresult)
    class(BlisketBackupFactory), target :: this
    character(len=*), intent(in) :: j_pathString
    class(BasicArrayList), pointer :: jresult
    class(AbPath), pointer :: j_path
    class(AbFile), pointer :: j_file
        j_path => AbPath_jnew_2(j_pathString, this%f_stringUtil%f_EMPTY_STRING)
        j_file => AbFile_jm_createAbFileFromAbPath_1(j_path)
        jresult => this%f_directory%jm_search_2(j_file, .true.)
        return
  end function

  recursive subroutine BlisketBackupFactory_jm_backup_0(this)
    class(BlisketBackupFactory), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_backupPath
    class(AbPath), pointer :: j_path
    class(BasicArrayList), pointer :: j_fileBasicArrayList
    class(PATH_GLOBALS), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'backup()')
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp1 => PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_BACKUP_PATH)
            j_backupPath = j_stringBuffer%jm_toString_0()
            j_path => AbPath_jnew_2(j_backupPath, this%f_stringUtil%f_EMPTY_STRING)
            j_fileBasicArrayList => this%jm_getFileBasicArrayList_1(j_backupPath)
            call this%jm_backup_2(j_fileBasicArrayList, (j_path%jm_toFileSystemString_0() // 'backup.zip'))
  end subroutine

  recursive subroutine BlisketBackupFactory_jm_backupViews_0(this)
    class(BlisketBackupFactory), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_backupPath
    class(AbPath), pointer :: j_path
    class(BasicArrayList), pointer :: j_fileBasicArrayList
    class(StoreFrontsEntity), pointer :: j_storeFrontsEntity
    class(BasicArrayList), pointer :: j_storeFrontNamesBasicArrayList
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextStore
    character(len=:), allocatable :: j_viewsPath
    integer(4) :: j_index
    class(PATH_GLOBALS), pointer :: jtemp2
    class(StoreFrontsEntityFactory), pointer :: jtemp3
    class(PATH_GLOBALS), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'backupViews()')
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp2 => PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_BACKUP_PATH)
            j_backupPath = j_stringBuffer%jm_toString_0()
            j_path => AbPath_jnew_2(j_backupPath, this%f_stringUtil%f_EMPTY_STRING)
            j_fileBasicArrayList => BasicArrayListD_jnew_0()
            jtemp3 => StoreFrontsEntityFactory_jm_getInstance_0()
            j_storeFrontsEntity => jtemp3%jm_getStoreFrontsEntityInstance_0()
            j_storeFrontNamesBasicArrayList => j_storeFrontsEntity%jm_getStoreFrontNames_0()
            j_size = j_storeFrontNamesBasicArrayList%jm_size_0()
            continue
            continue
            j_index = 0
            do while ((j_index < j_size))
                j_nextStore = JR_toString(j_storeFrontNamesBasicArrayList%jm_get_1(j_index))
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
                jtemp4 => PATH_GLOBALS_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_VIEWS_PATH)
                jdiscardRef => j_stringBuffer%jm_append_1(j_nextStore)
                j_viewsPath = j_stringBuffer%jm_toString_0()
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1('Backup Store Views: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_nextStore)
                jdiscardRef => j_stringBuffer%jm_append_1(' from: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_viewsPath)
                call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this, 'backupViews()')
                jdiscardBoolean = j_fileBasicArrayList%jm_addAllList_1(this%jm_getFileBasicArrayList_1(j_viewsPath))
                j_index = j_index + 1
            end do
            call this%jm_backup_2(j_fileBasicArrayList, (j_path%jm_toFileSystemString_0() // 'backupViews.zip'))
  end subroutine

  recursive subroutine BlisketBackupFactory_jm_backupResources_0(this)
    class(BlisketBackupFactory), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_backupPath
    class(AbPath), pointer :: j_path
    class(BasicArrayList), pointer :: j_fileBasicArrayList
    class(StoreFrontsEntity), pointer :: j_storeFrontsEntity
    class(BasicArrayList), pointer :: j_storeFrontNamesBasicArrayList
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextStore
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_resourcesPath
    integer(4) :: j_index
    class(PATH_GLOBALS), pointer :: jtemp5
    class(StoreFrontsEntityFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'backupResources()')
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp5 => PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_BACKUP_PATH)
            j_backupPath = j_stringBuffer%jm_toString_0()
            j_path => AbPath_jnew_2(j_backupPath, this%f_stringUtil%f_EMPTY_STRING)
            j_fileBasicArrayList => BasicArrayListD_jnew_0()
            jtemp6 => StoreFrontsEntityFactory_jm_getInstance_0()
            j_storeFrontsEntity => jtemp6%jm_getStoreFrontsEntityInstance_0()
            j_storeFrontNamesBasicArrayList => j_storeFrontsEntity%jm_getStoreFrontNames_0()
            j_size = j_storeFrontNamesBasicArrayList%jm_size_0()
            continue
            continue
            continue
            j_index = 0
            do while ((j_index < j_size))
                j_nextStore = JR_toString(j_storeFrontNamesBasicArrayList%jm_get_1(j_index))
                j_storeFrontInterface => j_storeFrontsEntity%jm_getStoreFrontInterface_1(j_nextStore)
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getCategoryPath_0())
                j_resourcesPath = j_stringBuffer%jm_toString_0()
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1('Backup Store Resrouces: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_nextStore)
                jdiscardRef => j_stringBuffer%jm_append_1(' from: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_resourcesPath)
                call PreLogUtil_jm_put_3(j_stringBuffer%jm_toString_0(), this, 'backupResources()')
                jdiscardBoolean = j_fileBasicArrayList%jm_addAllList_1(this%jm_getFileBasicArrayList_1(j_resourcesPath))
                j_index = j_index + 1
            end do
            call this%jm_backup_2(j_fileBasicArrayList, (j_path%jm_toFileSystemString_0() // 'backupResources.zip'))
  end subroutine

  recursive subroutine BlisketBackupFactory_jm_backupJsps_0(this)
    class(BlisketBackupFactory), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_backupPath
    class(AbPath), pointer :: j_path
    class(BasicArrayList), pointer :: j_fileBasicArrayList
    class(StoreFrontsEntity), pointer :: j_storeFrontsEntity
    class(BasicArrayList), pointer :: j_storeFrontNamesBasicArrayList
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextStore
    integer(4) :: j_index
    class(PATH_GLOBALS), pointer :: jtemp7
    class(StoreFrontsEntityFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'backupJsps()')
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp7 => PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_BACKUP_PATH)
            j_backupPath = j_stringBuffer%jm_toString_0()
            j_path => AbPath_jnew_2(j_backupPath, this%f_stringUtil%f_EMPTY_STRING)
            j_fileBasicArrayList => BasicArrayListD_jnew_0()
            jtemp8 => StoreFrontsEntityFactory_jm_getInstance_0()
            j_storeFrontsEntity => jtemp8%jm_getStoreFrontsEntityInstance_0()
            j_storeFrontNamesBasicArrayList => j_storeFrontsEntity%jm_getStoreFrontNames_0()
            j_size = j_storeFrontNamesBasicArrayList%jm_size_0()
            continue
            j_index = 0
            do while ((j_index < j_size))
                j_nextStore = JR_toString(j_storeFrontNamesBasicArrayList%jm_get_1(j_index))
                call PreLogUtil_jm_put_3(('Backup Store Jsps: ' // j_nextStore), this, 'backupJsps()')
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_nextStore)
                jdiscardBoolean = j_fileBasicArrayList%jm_addAllList_1(this%jm_getFileBasicArrayList_1(j_stringBuffer%jm_toString_0()))
                j_index = j_index + 1
            end do
            call this%jm_backup_2(j_fileBasicArrayList, (j_path%jm_toFileSystemString_0() // 'backupJsps.zip'))
  end subroutine

  recursive subroutine BlisketBackupFactory_jm_backup_2(this, j_fileBasicArrayList, j_zipFile)
    class(BlisketBackupFactory), target :: this
    class(BasicArrayList), target, optional :: j_fileBasicArrayList
    character(len=*), intent(in) :: j_zipFile
    class(StringMaker), pointer :: j_stringBuffer
    class(ZipFileUtil), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1('ZipFile: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_zipFile)
            jdiscardRef => j_stringBuffer%jm_append_1(' BasicArrayList: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileBasicArrayList%jm_size_0())
            call PreLogUtil_jm_put_3(('Creating Backup Zip File: ' // j_stringBuffer%jm_toString_0()), this, 'backup()')
            jtemp9 => ZipFileUtil_jm_getInstance_0()
            call jtemp9%jm_create_2(j_zipFile, j_fileBasicArrayList)
            call this%f_logUtil%jm_putF_3('Created Backup Zip File', this, 'backup()')
  end subroutine
end module BlisketBackupFactory_m

