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
! package org.allbinary.input.automation.module.osgi
module InputAutomationNewBundleRunnable_m
  use JR_m
  use File_m
  use FileFilter_m
  use FileInputStream_m
  use URL_m
  use HashMap_m
  use Set_m
  use JarInputStream_m
  use Manifest_m
  use Bundle_m
  use BundleContext_m
  use Constants_m
  use InputAutomationBundleActivator_m
  use StdUtil_m
  use LogUtil_m
  use FileWrapperUtil_m
  use SubDirectory_m
  use BasicFileFilterUtil_m
  use CommonLabels_m
  use CommonStrings_m
  use RunnableInterface_m
  use TimeDelayHelper_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use System_m
  use Thread_m
  implicit none

  type, extends(RunnableInterface) :: InputAutomationNewBundleRunnable
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(InputAutomationBundleActivator), pointer :: f_inputAutomationBundleActivator => null()
    logical :: f_running = .false.
    class(BasicArrayList), pointer :: f_fileBasicArrayList => null()
  contains
    procedure :: jm_setThread_1 => InputAutomationNewBundleRunnable_jm_setThread_1
    procedure :: jm_isRunning_0 => InputAutomationNewBundleRunnable_jm_isRunning_0
    procedure :: jm_setRunning_1 => InputAutomationNewBundleRunnable_jm_setRunning_1
    procedure :: jm_updateModules_0 => InputAutomationNewBundleRunnable_jm_updateModules_0
    procedure :: jm_getAllJarSymbolicNameHashMap_0 => InputAutomationNewBundleRunnable_jm_getAllJarSymbolicN_6857c98d
    procedure :: jm_getJarModuleFileBasicArrayList_0 => InputAutomationNewBundleRunnable_jm_getJarModuleFileBa_31460542
    procedure :: jm_getInstalledJarSymbolicNameBasicArrayList_0 => InputAutomationNewBundleRunnable_jm_getInstalledJarSym_79844e93
    procedure :: jm_isInstalled_1 => InputAutomationNewBundleRunnable_jm_isInstalled_1
    procedure :: jm_findNewModules_0 => InputAutomationNewBundleRunnable_jm_findNewModules_0
    procedure :: jm_install_1 => InputAutomationNewBundleRunnable_jm_install_1
    procedure :: jm_run_0 => InputAutomationNewBundleRunnable_jm_run_0
  end type

  character(len=:), allocatable, save :: InputAutomationNewBundleRunnable_jcell_FILE
  logical, save :: InputAutomationNewBundleRunnable_jset_FILE = .false.
  character(len=:), allocatable, save :: InputAutomationNewBundleRunnable_jcell_JAR_DIR_PROP
  logical, save :: InputAutomationNewBundleRunnable_jset_JAR_DIR_PROP = .false.
  character(len=:), allocatable, save :: InputAutomationNewBundleRunnable_jcell_INPUT_AUTMATION_7ee56253
  logical, save :: InputAutomationNewBundleRunnable_jset_INPUT_AUTMATION__9eec92c5 = .false.
  integer(4), save :: InputAutomationNewBundleRunnable_jcell_MODULES_START_LEVEL
  logical, save :: InputAutomationNewBundleRunnable_jset_MODULES_START_LEVEL = .false.

contains

  function InputAutomationNewBundleRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationNewBundleRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationNewBundleRunnable)
      jresult => object
    end select
  end function

  function InputAutomationNewBundleRunnable_jstatic_FILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationNewBundleRunnable_jset_FILE) then
      InputAutomationNewBundleRunnable_jset_FILE = .true.
      InputAutomationNewBundleRunnable_jcell_FILE = 'file:'
    end if
    jresult = InputAutomationNewBundleRunnable_jcell_FILE
  end function

  subroutine InputAutomationNewBundleRunnable_jsetstatic_FILE(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationNewBundleRunnable_jset_FILE = .true.
    InputAutomationNewBundleRunnable_jcell_FILE = jvalue
  end subroutine

  function InputAutomationNewBundleRunnable_jstatic_JAR_DIR_PROP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationNewBundleRunnable_jset_JAR_DIR_PROP) then
      InputAutomationNewBundleRunnable_jset_JAR_DIR_PROP = .true.
      InputAutomationNewBundleRunnable_jcell_JAR_DIR_PROP = 'org.knopflerfish.gosg.jars'
    end if
    jresult = InputAutomationNewBundleRunnable_jcell_JAR_DIR_PROP
  end function

  subroutine InputAutomationNewBundleRunnable_jsetstatic_JAR_DIR_PROP(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationNewBundleRunnable_jset_JAR_DIR_PROP = .true.
    InputAutomationNewBundleRunnable_jcell_JAR_DIR_PROP = jvalue
  end subroutine

  function InputAutomationNewBundleRunnable_jstatic_INPUT_AUTMATI_47646e07() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationNewBundleRunnable_jset_INPUT_AUTMATION__9eec92c5) then
      InputAutomationNewBundleRunnable_jset_INPUT_AUTMATION__9eec92c5 = .true.
      InputAutomationNewBundleRunnable_jcell_INPUT_AUTMATION_7ee56253 = 'ia/auto'
    end if
    jresult = InputAutomationNewBundleRunnable_jcell_INPUT_AUTMATION_7ee56253
  end function

  subroutine InputAutomationNewBundleRunnable_jsetstatic_INPUT_AUTM_8ff5eb57(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationNewBundleRunnable_jset_INPUT_AUTMATION__9eec92c5 = .true.
    InputAutomationNewBundleRunnable_jcell_INPUT_AUTMATION_7ee56253 = jvalue
  end subroutine

  function InputAutomationNewBundleRunnable_jstatic_MODULES_START_LEVEL() result(jresult)
    integer(4) :: jresult
    if (.not. InputAutomationNewBundleRunnable_jset_MODULES_START_LEVEL) then
      InputAutomationNewBundleRunnable_jset_MODULES_START_LEVEL = .true.
      InputAutomationNewBundleRunnable_jcell_MODULES_START_LEVEL = 8
    end if
    jresult = InputAutomationNewBundleRunnable_jcell_MODULES_START_LEVEL
  end function

  subroutine InputAutomationNewBundleRunnable_jsetstatic_MODULES_START_LEVEL(jvalue)
    integer(4), value :: jvalue
    InputAutomationNewBundleRunnable_jset_MODULES_START_LEVEL = .true.
    InputAutomationNewBundleRunnable_jcell_MODULES_START_LEVEL = jvalue
  end subroutine

  recursive function InputAutomationNewBundleRunnable_jnew_1(j_inputAutomationBundleActivator) result(this)
    class(InputAutomationBundleActivator), target, optional :: j_inputAutomationBundleActivator
    class(InputAutomationNewBundleRunnable), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationNewBundleRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_inputAutomationBundleActivator => j_inputAutomationBundleActivator
        this%f_fileBasicArrayList => BasicArrayListD_jnew_0()
  end function

  recursive subroutine InputAutomationNewBundleRunnable_jm_setThread_1(this, j_thread)
    class(InputAutomationNewBundleRunnable), target :: this
    class(Thread), target, optional :: j_thread
    continue
  end subroutine

  recursive function InputAutomationNewBundleRunnable_jm_isRunning_0(this) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    logical :: jresult
        jresult = this%f_running
        return
  end function

  recursive subroutine InputAutomationNewBundleRunnable_jm_setRunning_1(this, j_isRunning)
    class(InputAutomationNewBundleRunnable), target :: this
    logical, value :: j_isRunning
        this%f_running = j_isRunning
  end subroutine

  recursive subroutine InputAutomationNewBundleRunnable_jm_updateModules_0(this)
    class(InputAutomationNewBundleRunnable), target :: this
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    class(Bundle), pointer :: j_bundle
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'updateModules')
        j_list => this%jm_findNewModules_0()
        j_size = j_list%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_bundle => this%jm_install_1(URL_jcast(j_list%jm_get_1(j_index)))
            if (associated(j_bundle)) then
                call j_bundle%jm_start_1(InputAutomationNewBundleRunnable_jstatic_MODULES_START_LEVEL())
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function InputAutomationNewBundleRunnable_jm_getAllJarSymbolicN_6857c98d(this) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(BasicArrayList), pointer :: j_jarFileBasicArrayList
    integer(4) :: j_size
    class(File), pointer :: j_file
    class(FileInputStream), pointer :: j_fileInputStream
    class(JarInputStream), pointer :: j_jarInputStream
    class(Manifest), pointer :: j_manifest
    character(len=:), allocatable :: j_symbolicName
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getAllJarSymbolicNameHashMap')
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        j_jarFileBasicArrayList => this%jm_getJarModuleFileBasicArrayList_0()
        call this%f_logUtil%jm_putF_3(('Jar Module Files: ' // JR_toString(j_jarFileBasicArrayList)), this, 'getAllJarSymbolicNameHashMap')
        j_size = j_jarFileBasicArrayList%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_file => File_jcast(j_jarFileBasicArrayList%jm_get_1(j_index))
            if ((.not. j_file%jm_isDirectory_0())) then
                j_fileInputStream => FileInputStream_jnew_1(j_file)
                j_jarInputStream => JarInputStream_jnew_1(j_fileInputStream)
                j_manifest => j_jarInputStream%jm_getManifest_0()
                if ((.not. associated(j_manifest))) then
                    continue
                else
                    jtemp2 => j_manifest%jm_getMainAttributes_0()
                    j_symbolicName = jtemp2%jm_getValue_1(Constants_jstatic_BUNDLE_SYMBOLICNAME())
                    if (.true.) then
                        jdiscardRef => j_hashMap%jm_put_2(j_symbolicName, URL_jnew_1((InputAutomationNewBundleRunnable_jstatic_FILE() // j_file%jm_getAbsolutePath_0())))
                    end if
                end if
            end if
            j_index = j_index + 1
        end do
        jresult => j_hashMap
        return
  end function

  recursive function InputAutomationNewBundleRunnable_jm_getJarModuleFileBa_31460542(this) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    class(BasicArrayList), pointer :: jresult
    character(len=:), allocatable :: j_baseJarPath
    class(FileFilter), pointer :: j_jarFileFilter
    character(len=:), allocatable :: j_path
    class(File), pointer :: j_file
    class(SubDirectory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getJarModuleFileBasicArrayList')
        j_baseJarPath = System_jm_getProperty_1(InputAutomationNewBundleRunnable_jstatic_JAR_DIR_PROP())
        if (JR_startsWith(j_baseJarPath, InputAutomationNewBundleRunnable_jstatic_FILE())) then
            associate (jstatic_N74971 => InputAutomationNewBundleRunnable_jstatic_FILE())
            j_baseJarPath = JR_substring(j_baseJarPath, jstatic_N74971%jm_length_0())
            end associate
        end if
        j_jarFileFilter => BasicFileFilterUtil_jm_getInstance_1('.jar')
        j_path = (j_baseJarPath // InputAutomationNewBundleRunnable_jstatic_INPUT_AUTMATI_47646e07())
        call this%f_logUtil%jm_putF_3(('Path: ' // j_path), this, 'getJarModuleFileBasicArrayList')
        j_file => File_jnew_1(j_path)
        call this%f_logUtil%jm_putF_3(((('File: ' // j_file%jm_getAbsolutePath_0()) // ' isDirectory: ') // JR_boolString(j_file%jm_isDirectory_0())), this, 'getJarModuleFileBasicArrayList')
        jtemp3 => SubDirectory_jm_getInstance_0()
        jresult => jtemp3%jm_search_2(j_jarFileFilter, FileWrapperUtil_jm_wrapFile_1(j_file))
        return
  end function

  recursive function InputAutomationNewBundleRunnable_jm_getInstalledJarSym_79844e93(this) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(BundleContext), pointer :: j_bundleContext
    type(JRef), allocatable :: j_bundleArray(:)
    class(Bundle), pointer :: j_bundle
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getInstalledJarSymbolicNameBasicArrayList')
        j_vector => BasicArrayListD_jnew_0()
        j_bundleContext => InputAutomationBundleActivator_jm_getBundleContext_0()
        j_bundleArray = j_bundleContext%jm_getBundles_0()
        if (allocated(j_bundleArray)) then
            call this%f_logUtil%jm_putF_3(('bundleArray: ' // JR_intString(size(j_bundleArray, 1))), this, 'getInputAutomationModuleServices')
            j_index = 0
            do while ((j_index < size(j_bundleArray, 1)))
                j_bundle => Bundle_jcast(j_bundleArray((j_index) + 1)%v)
                jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_bundle%jm_getSymbolicName_0()))
                j_index = j_index + 1
            end do
        end if
        jresult => j_vector
        return
  end function

  recursive function InputAutomationNewBundleRunnable_jm_isInstalled_1(this, j_symbolicName) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    character(len=*), intent(in) :: j_symbolicName
    logical :: jresult
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextSymbolicName
    integer(4) :: j_index
    class(CommonLabels), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp4%f_START // j_symbolicName), this, 'isInstalled')
        j_list => this%jm_getInstalledJarSymbolicNameBasicArrayList_0()
        j_size = j_list%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_nextSymbolicName = JR_toString(j_list%jm_get_1(j_index))
            if ((JR_compareTo(j_nextSymbolicName, j_symbolicName) == 0)) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function InputAutomationNewBundleRunnable_jm_findNewModules_0(this) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_symbolicNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_symbolicName
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'findNewModules')
        j_vector => BasicArrayListD_jnew_0()
        j_hashMap => this%jm_getAllJarSymbolicNameHashMap_0()
        call this%f_logUtil%jm_putF_3(('All: ' // JR_toString(j_hashMap)), this, 'findNewModules')
        j_set => j_hashMap%jm_keySet_0()
        j_symbolicNameArray = j_set%jm_toArray_0()
        j_size = size(j_symbolicNameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_symbolicName = JR_toString(j_symbolicNameArray((j_index) + 1)%v)
            if ((.not. this%jm_isInstalled_1(j_symbolicName))) then
                jdiscardBoolean = j_vector%jm_add_1(j_hashMap%jm_get_1(j_symbolicName))
            end if
            j_index = j_index + 1
        end do
        jresult => j_vector
        return
  end function

  recursive function InputAutomationNewBundleRunnable_jm_install_1(this, j_url) result(jresult)
    class(InputAutomationNewBundleRunnable), target :: this
    class(URL), target, optional :: j_url
    class(Bundle), pointer :: jresult
    class(BundleContext), pointer :: j_bundleContext
    class(CommonLabels), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp5%f_START // JR_toString(j_url)), this, 'install')
        j_bundleContext => InputAutomationBundleActivator_jm_getBundleContext_0()
        jresult => j_bundleContext%jm_installBundle_1(j_url%jm_toString_0())
        return
  end function

  recursive subroutine InputAutomationNewBundleRunnable_jm_run_0(this)
    class(InputAutomationNewBundleRunnable), target :: this
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(CommonLabels), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_RUN)
            call this%jm_setRunning_1(.true.)
            j_timeHelper => TimeDelayHelper_jnew_1(1000)
            do while (this%jm_isRunning_0())
                call j_timeHelper%jm_setStartTimeTNT_0()
                jtemp6 => CommonLabels_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3((jtemp6%f_ELAPSED // JR_longString(j_timeHelper%jm_getElapsedTNT_0())), this, this%f_commonStrings%f_RUN)
                call this%jm_updateModules_0()
                exit
            end do
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, this%f_commonStrings%f_RUN)
  end subroutine
end module InputAutomationNewBundleRunnable_m

