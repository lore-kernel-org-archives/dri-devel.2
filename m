Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBDE606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1nuMuy0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57E9210E4D0;
	Tue,  8 Dec 2026 20:47:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E205A10E112
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 20:47:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7FC6F40A03;
 Tue,  8 Dec 2026 20:47:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4581F0092B;
 Tue,  8 Dec 2026 20:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796762866;
 bh=8gm8HSVNnejNez20ALqD15yaM+iUAiG8DF/pqKi5aPI=;
 h=Date:Cc:To:From:Subject;
 b=P1nuMuy0a0QoUsmbmdpGD3QnWCgk70EDNrGmYMCoAMajo4CuPRqBOpUErqUXEioT1
 tUP9eCs1F+cWkIId249bNykgW+A070N4jcxqM9apKvl8RWeenf8tfNYkr+UNj3kQjm
 4ENCaBz+nLSybBwWAHDRLshemuzzhH2UyUZf5xOl2XZ6G/nagiVktC17Mmfq0fIGGG
 ZXKmjyXpJhLxN07EzC54bbAS/xWkjpVNZKDNPQehn0wQ6i5MzIrNMNY6+9b9lqOEl4
 s7T1eEgRta2NbAaWuIKJ+Ahx6eamrSvYPZxXZRf49uqCWm8OUbEE4xavZhQhgo+S2j
 gHkbfL5G2PAvg==
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 21:47:43 +0100
Message-Id: <DNFNA07IE3X4.HSZ83HQJBK5D@kernel.org>
Cc: "Alice Ryhl" <aliceryhl@google.com>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 <dri-devel@lists.freedesktop.org>, <nova-gpu@lists.linux.dev>,
 <rust-for-linux@vger.kernel.org>
To: "Dave Airlie" <airlied@gmail.com>, "Simona Vetter" <simona.vetter@ffwll.ch>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: [GIT PULL] DRM Rust changes for v7.5-rc1
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
X-TUID: 6qYr18T1m02Z
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave and Sima,

Please pull these DRM Rust changes.

The highlights are lifetime-parameterized DRM file private data on the DRM
side; preparation for the r000 GSP firmware, a typed NVKV codec with GSP_IN=
IT
schemas, Falcon firmware loading and DMA improvements, and PRAMIN/TLB locki=
ng
improvements for nova-core; and VM unmap/remap fixes and safer GPU-info
usercopy for Tyr.

There are two external dependencies: shared signed tags from the alloc tree=
 for
in-place Vec initialization and ArrayVec, and from the driver-core tree for=
 PCI
SR-IOV support and VFIO prerequisites.

(I plan to send an early driver-core PR to Linus for this cycle.)

Thanks,
Danilo

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/rust/kernel.git tags/drm-rust-next-202=
6-12-08

for you to fetch changes up to a4c8dd96fdb1fce27ca86bbf060b4f0706393be4:

  nova-core: only bind to GPUs when explicitly requested (2026-12-08 01:56:=
31 +0100)

----------------------------------------------------------------
DRM Rust changes for v7.5-rc1

- Cross-subsystem:

  - Allocation (shared via signed tag alloc-vec-7.5-rc1): in-place Vec
    element initialization and fixed-capacity ArrayVec.

  - PCI (shared via signed tag pci-sriov-7.5-rc1): SR-IOV lifecycle and
    typed PF/VF data sharing, a sample driver, and PCI prerequisites for
    VFIO.

  - Synchronization: add WaitQueue infrastructure as a prerequisite for
    lifetime-parameterized DRM File private data. Reuse it in
    CondVar/PollCondVar, and add typed timeouts and non-exclusive
    freezable waits.

  - Add fallible lock payload initialization, zerocopy support in
    bindings/UAPI, buffer clearing and UAPI pointer conversion helpers,
    and I/O page-table address translation.

- DRM:

  - Make Driver::File lifetime-parameterized so owned per-file data can
    borrow RegistrationData. Guard fops.open and GEM open/close
    callbacks. On unregistration, revoke remaining file data and wait
    for all file data to be destroyed before dropping registration data.

  - Remove DRM device-private Driver::Data in favor of RegistrationData.

  - Enable standard fdinfo; driver-specific statistics remain follow-up
    work.

  - Allow non-static DMA fence callbacks.

  - Store the GPU buddy allocator's inner state in its mutex now that
    fallible initializers are supported.

  - Add access to per-mapping driver data and normalize GPUVM data
    accessor names.

  - Fix shmem page leaks after allocation failure.

- Nouveau / Nova:

  - Add DRM_NOUVEAU_BIND_GSP and per-driver bind_gsp controls for
    GSP-capable PCI GPUs. Prefer Nouveau by default when both are
    built; Nova-only builds bind automatically. Switching drivers at
    boot requires both parameters. Preserve Nova autoloading when
    binding is disabled.

  - Fix Nouveau resource leaks when device construction fails, including
    PCI device cleanup.

- Nova:

  - Move the development UAPI into a driver-local header.

  - Separate GSP transport from RPC processing, improving receive
    validation and waiting.

  - Prepare GSP queue handling and doorbell updates for r000 firmware.

  - Add GMC messaging infrastructure for r000, with reply matching and
    asynchronous event handling.

  - Extend GMC completion handling for custom timeouts and status-only
    replies.

  - Add a typed NVKV codec and GSP_INIT schemas with KUnit coverage.

  - Handle command sequence overflow and prepare queues for counter
    wraparound.

  - Generalize the Falcon bootloader for r000 and correct its IMEM
    placement; add framebuffer DMA sources and tagged DMEM transfers.

  - Unify Falcon image loading and booting.

  - Prepare r000 boot metadata, queue headers and firmware loading;
    add LIBOS3 logs and allocate a state monitor buffer.

  - Add r000 firmware load-and-execute handlers; switching from r570
    remains follow-up work.

  - Optionally retain GSP logs in debugfs after unbind.

  - Add Turing+ timer setup and offset calculation; passing the offset
    to GSP remains follow-up work.

  - Provide VF topology/BAR information to GSP-RM in vGPU mode.

  - Add aligned channel-ID range reservations and exact initial pool
    capacities for vGPU groundwork.

  - Enable shared GpuMm access with independent PRAMIN locking and
    embedded managers.

  - Enforce TLB register locking and document locking constraints for
    fence signalling.

  - Adopt pin-init self-references.

  - Adopt shared numeric helpers.

  - Reduce GSP polling latency; correct PCI location reporting, FSP
    strides and empty-TLV error reporting.

- Tyr:

  - Fix partial unmaps/remaps of 2 MiB blocks and unmap-length
    underflow.

  - Use zerocopy for safe GPU information usercopy.

  - Match Panthor GPU-info query sizing and zero excess output.

  - Clamp virtual-address widths to the kernel word size.

  - Audit numeric conversions and deny clippy::as_conversions, with
    documented exceptions.

  - Use pin-init self-references and guard firmware initialization
    cleanup.

  - Clear stale reset-completion interrupts.

----------------------------------------------------------------
Alexandre Courbot (33):
      gpu: nova-core: gsp: cmdq: remove stale comment
      gpu: nova-core: gsp: cmdq: simplify framing error description
      gpu: nova-core: gsp: cmdq: validate checksum earlier on receive
      gpu: nova-core: gsp: introduce and use proper RpcMessageHeader type
      gpu: nova-core: gsp: cmdq: group the RPC-specific part of send_single=
_command
      gpu: nova-core: gsp: cmdq: split the transport part of the send path
      gpu: nova-core: gsp: cmdq: split RPC parsing part of the receive path
      gpu: nova-core: gsp: cmdq: move RPC message logging to RpcMessage
      gpu: nova-core: gsp: cmdq: split the transport part of the receive pa=
th
      gpu: nova-core: gsp: cmdq: extract await_msg_with from await_msg
      gpu: nova-core: gsp: cmdq: do not sleep when waiting for a message wi=
th timeout 0
      gpu: nova-core: gsp: cmdq: use consume_element to implement drain
      gpu: nova-core: gsp: cmdq: move the RPC code into a sub-module
      gpu: nova-core: gsp: move the RPC commands into a sub-module
      gpu: nova-core: gsp: add `rpc` to RPC message send/receive methods
      gpu: nova-core: gsp: cmdq: reduce sleep delta in wait_for_msg
      gpu: nova-core: fix stride of NV_PFSP_* registers
      gpu: nova-core: gsp: cmdq: expose the sequence number of sent command=
s
      gpu: nova-core: gsp: cmdq: move message trimming into its own functio=
n
      gpu: nova-core: gsp: cmdq: do not use ENOMSG to skip messages
      gpu: nova-core: falcon: widen the IMEM PIO offset to 24 bits
      rust: io: register: implement Copy and Clone for RegisterArrayLoc
      gpu: nova-core: falcon: rename the local variables of dma_wr()
      gpu: nova-core: falcon: allow DMEM DMA transfers to request tagging
      gpu: nova-core: falcon: allow DMA transfers to read from a framebuffe=
r address
      gpu: nova-core: falcon: use src_start as FB offset for all DMA transf=
ers
      gpu: nova-core: falcon: program the FBIF_TRANSCFG register in dma_wr
      gpu: nova-core: gsp: cmdq: let GMC commands set their completion time=
out
      gpu: nova-core: gsp: cmdq: support GMC replies without payload
      gpu: nova-core: gsp: cmdq: reduce visibility of gsp-level constants
      gpu: nova-core: gsp: take all the msgq layout values from Cmdq in Msg=
qTxHeader::new()
      rust: bitfield: add missing doccomments for associated constants
      rust: pci: return a bitfield type for dev_id

Alice Ryhl (1):
      rust: drm: gpuvm: rename UniqueRefGpuVm data accessors

Daniel Almeida (13):
      drm/tyr: convert SeatInfo::slot from u8 to usize
      drm/tyr: convert VmAsData::va_bits from u8 to u32
      drm/tyr: convert the lock region exponents from u8 to u32
      drm/tyr: convert EntryHeader to `bitfield!`
      drm/tyr: use SizeConstants for the u32 and u64 size constants
      drm/tyr: replace lossless `as` casts with From and FromSafeCast
      drm/tyr: use `cv!` for constant conversions
      drm/tyr: use VmMapFlags::all_bits() to validate map flags
      drm/tyr: justify the casts of enums to their integer value
      drm/tyr: add split_u64() for the 64-bit register values
      drm/tyr: return usize from get_pgsize()
      drm/tyr: justify the physical address cast in pt_map()
      drm/tyr: deny `clippy::as_conversions`

Danilo Krummrich (33):
      drm/nova: mark the uAPI header as unstable
      Merge tag 'v7.4-rc1' into drm-rust-next
      Merge tag 'alloc-vec-7.5-rc1' of github.com:Rust-for-Linux/linux into=
 drm-rust-next
      gpu: nova-core: minor NovaCoreApi cleanup
      gpu: nova-core: use pin-init self-referential support
      rust: task: add safe schedule_timeout() wrapper
      rust: sync: add WaitQueue infrastructure
      rust: sync: convert CondVar and PollCondVar to use WaitQueue
      rust: sync: condvar: use task::schedule_timeout()
      rust: sync: condvar: add non-exclusive freezable waiting
      Merge tag 'waitqueue-7.5-rc1' of https://git.kernel.org/pub/scm/linux=
/kernel/git/dakr/linux into drm-rust-next
      rust: drm: rename Ioctl device context to Userspace
      rust: drm: gem: gate open/close callbacks with RegistrationGuard
      rust: drm: move file_operations from gem to device
      rust: fs: add iminor() helper
      rust: drm: wrap fops open with RegistrationGuard
      rust: drm: return impl PinInit from DriverFile::open()
      rust: drm: make Driver::File lifetime-parameterized
      Merge patch series "lifetime-parameterized DRM File private data"
      rust: drm: remove DRM device private data
      rust: pci: add VFIO override device IDs
      rust: pci: expose the VF index within its PF
      rust: pci: allow drivers to manage DMA ownership
      Merge tag 'pci-sriov-7.5-rc1' of git://git.kernel.org/pub/scm/linux/k=
ernel/git/driver-core/driver-core into drm-rust-next
      gpu: nova-core: mm: serialize PRAMIN access
      gpu: nova-core: mm: use shared references to GpuMm
      gpu: nova-core: mm: initialize GpuMm in place
      gpu: nova-core: mm: remove SharedPramin
      drm/tyr: clarify resource lifetime names
      drm/tyr: use pin-init self-referential support
      drm/tyr: use ScopeGuard for firmware loading cleanup
      gpu: nova-core: mm: document fence signalling lock dependencies
      gpu: nova-core: mm: move TLB register access behind the mutex

Dave Airlie (4):
      rust: time: expose as_nanos for clock sources.
      gpu: nova-core: add support for GPU timer block. (v7)
      drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      nova-core: only bind to GPUs when explicitly requested

Deborah Brouwer (6):
      rust: add zerocopy to bindings and uapi
      drm/tyr: safely write GpuInfo to userspace
      rust: uaccess: add UserSliceWriter::clear()
      rust: uaccess: add method to get UserPtr from u64
      drm/tyr: allow userspace buffers to be mismatched
      drm/tyr: clamp va_bits to available bits

Eliot Courtney (23):
      gpu: nova-core: use cv! for constant casts
      rust: alloc: add Vec::try_push_init and Vec::push_init
      rust: alloc: add ArrayVec
      gpu: nova-core: add NVKV encoder
      gpu: nova-core: add NVKV decoder
      gpu: nova-core: add NVKV typed encoding
      gpu: nova-core: add NVKV typed decoding
      gpu: nova-core: add NVKV GSP_INIT schemas
      rust: gpu: buddy: use Alignment size constants
      gpu: nova-core: use Alignment size constants
      gpu: nova-core: gsp: cmdq: wrap the sequence number on overflow
      gpu: nova-core: gsp: cmdq: increase MSGQ_NUM_PAGES to 64
      rust: id_pool: do not round capacity up to BitmapVec::MAX_INLINE_LEN
      gpu: nova-core: add ChannelIdPool
      gpu: nova-core: falcon: make pfalcon private
      gpu: nova-core: gsp: remove unnecessary start of `gsp_falcon`
      gpu: nova-core: falcon: program BROM and BOOTVEC in `boot`
      gpu: nova-core: use correct offset for imem in `BooterFirmware`
      gpu: nova-core: remove some dependencies on FalconDmaLoadTarget
      gpu: nova-core: falcon: separate staging data for DMA from its locati=
on
      gpu: nova-core: falcon: add `FalconImage` for `FalconFirmware` trait
      gpu: nova-core: falcon: load the firmware image in Falcon::boot
      gpu: nova-core: firmware: use `zerocopy` for `BootloaderDmemDescV2`

FUJITA Tomonori (1):
      rust: sync: condvar: use Delta<Jiffy> for timeout and result

Gary Guo (1):
      gpu: nova-core: migrate to `kernel::num::casts`

Ivan Tverdokhleb (2):
      rust: gpu: buddy: store the allocator inside the Mutex
      gpu: nova-core: firmware: use ENODATA for empty TLV values

Janne Grunau (1):
      rust: drm: gem: shmem: Drop unused unsafe for vm_ops assignment

John Hubbard (34):
      gpu: nova-core: regs: add msgq v2 BAR0 register declarations
      gpu: nova-core: gsp: cmdq: ring the GSP doorbell from the queue memor=
y
      gpu: nova-core: gsp: cmdq: compute the queue regions from a count and=
 a slot
      gpu: nova-core: gsp: fw: add the r000 bindings for the GMC API header
      gpu: nova-core: gsp: add the GMC API header
      gpu: nova-core: gsp: cmdq: add the GMC send path
      gpu: nova-core: gsp: cmdq: add the GMC receive path
      gpu: nova-core: factor out and expose Falcon::is_processor_suspended(=
)
      gpu: nova-core: separate the generic falcon bootloader from FWSEC
      gpu: nova-core: move the bootloader DMEM descriptor out of FWSEC
      gpu: nova-core: run the generic bootloader from its own type
      gpu: nova-core: place the generic bootloader at the top of IMEM
      gpu: nova-core: falcon: introduce and use with_fbif_transcfg
      gpu: nova-core: falcon: check the per-block DMA offsets for overflow
      rust: pci: add is_virtfn(), to check for VFs
      rust: pci: add domain_nr() accessor
      gpu: nova-core: gsp: rename and move the static configuration type
      gpu: nova-core: gsp: return the static GPU configuration from boot
      gpu: nova-core: gsp: add the short name and GID to the GSP_INIT reply
      gpu: nova-core: gsp: compute the msgq entry offset in MsgqTxHeader::n=
ew()
      gpu: nova-core: gsp: send the PCI domain, bus and device to GSP-RM
      gpu: nova-core: gsp: add the r000 queue element header
      gpu: nova-core: firmware: tlv: add method to load the file referenced=
 by a TLV
      gpu: nova-core: gsp: logbuffer: add LogBuffers::init_arguments()
      gpu: nova-core: gsp: logbuffer: make LogBuffer generic over its size
      gpu: nova-core: gsp: logbuffer: add RetainedLogBuffers::is_empty()
      gpu: nova-core: gsp: logbuffer: add LIBOS3 log buffers and state moni=
tor buffer
      gpu: nova-core: falcon: factor out the wait for the GSP suspend
      gpu: nova-core: gsp: factor out the core resume
      gpu: nova-core: gsp: fix resume_gsp_rm()'s error messages
      gpu: nova-core: falcon: select the BAR2 engine ID for DMA transfers
      gpu: nova-core: gsp: add the r000 load-and-execute HS binary handler
      gpu: nova-core: gsp: add the r000 load-and-execute bootloader handler
      gpu: nova-core: gsp: add the load-and-execute event dispatcher

Onur =C3=96zkan (1):
      drm/tyr: clear stale IRQ state before soft reset

Peder Bergan (1):
      rust: drm: enable standard fdinfo for Rust drivers

Peter Colberg (5):
      rust: pci: add internal SR-IOV enable and disable helpers
      rust: pci: add vtable attribute to pci::Driver trait
      rust: pci: add num_vf(), to return number of VFs
      rust: pci: add SR-IOV enable and disable callbacks
      samples: rust: add a Rust SR-IOV PF and VF driver sample

Philipp Stanner (2):
      rust: DmaFence: Remove static lifetime
      rust: sync: Accept errors for Lock payload data

Sami Tolvanen (5):
      rust: drm: gem: shmem: do not leak pages when sg_table() fails
      rust: drm/gpuvm: add GpuVa::data accessor
      rust: iommu: pgtable: add iova_to_phys
      drm/tyr: vm: expand sub-block unmaps to 2MB boundaries on remap
      drm/tyr: vm: check the remaining length in pt_unmap()

Simon Song (3):
      rust: pci: add SriovEnable::enable_all(), to enable all requested VFs
      rust: pci: add reset callbacks
      rust: pci: add an error_detected callback

Thorsten Blum (1):
      gpu: nova-core: firmware: fwsec: use KVVec::zeroed() to zero-pad buff=
er

Vishal Moola (Fractile) (1):
      rust: drm: ioctl: fix call to unsafe function

Vladislav Zaharov (4):
      gpu: nova-core: move the debugfs root into the module data
      gpu: nova-core: gsp: move the log buffers into their own file
      gpu: nova-core: gsp: retain the GSP-RM log buffers after unbind
      Documentation: nova: remove completed GSP log buffer task

Zhi Wang (4):
      gpu: nova-core: populate GSP_VF_INFO when vGPU is enabled
      rust: pci: drop driver data before remove returns
      rust: pci: add typed SR-IOV PF registration data
      rust: pci: add SR-IOV enable and disable tokens

 Documentation/gpu/nova/core/interrupts.rst               |    7 +-
 Documentation/gpu/nova/core/todo.rst                     |   12 -
 MAINTAINERS                                              |    1 +
 drivers/android/binder/process.rs                        |   13 +-
 drivers/gpu/drm/nouveau/Kconfig                          |   24 ++
 drivers/gpu/drm/nouveau/include/nvkm/core/pci.h          |    6 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c                    |   11 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c        |   66 ++++--
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c         |   11 +-
 drivers/gpu/drm/nova/driver.rs                           |    5 +-
 drivers/gpu/drm/nova/file.rs                             |   16 +-
 drivers/gpu/drm/nova/gem.rs                              |    8 +-
 drivers/gpu/drm/nova/nova_drm_unstable.h                 |  212 ++++++++++=
+++++++
 drivers/gpu/drm/tyr/driver.rs                            |   46 ++--
 drivers/gpu/drm/tyr/file.rs                              |   65 +++--
 drivers/gpu/drm/tyr/fw.rs                                |  158 +++++++---=
---
 drivers/gpu/drm/tyr/fw/parser.rs                         |   62 +++--
 drivers/gpu/drm/tyr/gem.rs                               |   15 +-
 drivers/gpu/drm/tyr/gpu.rs                               |   30 +--
 drivers/gpu/drm/tyr/mmu.rs                               |   69 +++---
 drivers/gpu/drm/tyr/mmu/address_space.rs                 |  134 ++++++----=
-
 drivers/gpu/drm/tyr/regs.rs                              |   56 ++++-
 drivers/gpu/drm/tyr/slot.rs                              |   23 +-
 drivers/gpu/drm/tyr/tyr.rs                               |    9 +
 drivers/gpu/drm/tyr/vm.rs                                |  397 ++++++++++=
++++++++++-----------
 drivers/gpu/nova-core/api.rs                             |   21 +-
 drivers/gpu/nova-core/debugfs.rs                         |   45 ++++
 drivers/gpu/nova-core/driver.rs                          |   58 ++---
 drivers/gpu/nova-core/falcon.rs                          |  486 ++++++++++=
++++++++--------------------
 drivers/gpu/nova-core/falcon/fsp.rs                      |    4 +-
 drivers/gpu/nova-core/falcon/gsp.rs                      |   22 ++
 drivers/gpu/nova-core/fb.rs                              |   12 +-
 drivers/gpu/nova-core/fb/hal/gb100.rs                    |    4 +-
 drivers/gpu/nova-core/firmware.rs                        |   79 ++-----
 drivers/gpu/nova-core/firmware/booter.rs                 |  118 +++++-----
 drivers/gpu/nova-core/firmware/fwsec.rs                  |   57 +++--
 drivers/gpu/nova-core/firmware/fwsec/bootloader.rs       |  253 +++-------=
----------
 drivers/gpu/nova-core/firmware/gen_bootloader.rs         |  268 ++++++++++=
+++++++++++
 drivers/gpu/nova-core/firmware/gsp.rs                    |   15 +-
 drivers/gpu/nova-core/firmware/radix3.rs                 |    6 +-
 drivers/gpu/nova-core/firmware/tlv.rs                    |   55 ++++-
 drivers/gpu/nova-core/fsp.rs                             |   23 +-
 drivers/gpu/nova-core/fsp/hal.rs                         |    7 +-
 drivers/gpu/nova-core/fsp/hal/gh100.rs                   |    5 +
 drivers/gpu/nova-core/fsp/regs.rs                        |   31 +++
 drivers/gpu/nova-core/gpu.rs                             |   91 +++----
 drivers/gpu/nova-core/gpu/channel.rs                     |  192 ++++++++++=
+++++
 drivers/gpu/nova-core/gsp.rs                             |  143 ++++------=
-
 drivers/gpu/nova-core/gsp/boot.rs                        |   41 ++--
 drivers/gpu/nova-core/gsp/cmdq.rs                        |  779 ++++++++++=
++++++++++++--------------------------------------
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs                    |  453 ++++++++++=
+++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs                    |  407 ++++++++++=
++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/cmdq/{ =3D> rpc}/continuation.rs |    0
 drivers/gpu/nova-core/gsp/commands.rs                    |  291 ++--------=
-------------
 drivers/gpu/nova-core/gsp/commands/rpc.rs                |  284 ++++++++++=
++++++++++++
 drivers/gpu/nova-core/gsp/fw.rs                          |  480 ++++++++++=
+++++++++++++++++++--------
 drivers/gpu/nova-core/gsp/fw/commands.rs                 |  237 ++++++++++=
++++++++-
 drivers/gpu/nova-core/gsp/fw/r000_00.rs                  |   29 +++
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs         |  207 ++++++++++=
++++++
 drivers/gpu/nova-core/gsp/hal/tu102.rs                   |   14 +-
 drivers/gpu/nova-core/gsp/load_exec.rs                   |  511 ++++++++++=
++++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/logbuffer.rs                   |  300 ++++++++++=
+++++++++++++
 drivers/gpu/nova-core/gsp/nvkv.rs                        |  133 ++++++++++=
+
 drivers/gpu/nova-core/gsp/nvkv/decode.rs                 | 1204 ++++++++++=
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++=
++++++++
 drivers/gpu/nova-core/gsp/nvkv/encode.rs                 |  465 ++++++++++=
++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/regs.rs                        |   22 +-
 drivers/gpu/nova-core/gsp/sequencer.rs                   |   50 +---
 drivers/gpu/nova-core/irq/interrupt_tree.rs              |   20 +-
 drivers/gpu/nova-core/mctp.rs                            |   32 ++-
 drivers/gpu/nova-core/mm.rs                              |   66 ++++--
 drivers/gpu/nova-core/mm/bar_user.rs                     |   72 +++---
 drivers/gpu/nova-core/mm/pagetable/map.rs                |   77 +++---
 drivers/gpu/nova-core/mm/pagetable/walk.rs               |   30 ++-
 drivers/gpu/nova-core/mm/pramin.rs                       |   13 +-
 drivers/gpu/nova-core/mm/tlb.rs                          |   78 +++---
 drivers/gpu/nova-core/mm/vmm.rs                          |   27 ++-
 drivers/gpu/nova-core/nova_core.rs                       |   95 ++++++--
 drivers/gpu/nova-core/num.rs                             |  211 ----------=
-------
 drivers/gpu/nova-core/regs.rs                            |   28 ++-
 drivers/gpu/nova-core/sbuffer.rs                         |    1 -
 drivers/gpu/nova-core/timer.rs                           |   40 ++++
 drivers/gpu/nova-core/timer/hal.rs                       |   39 +++
 drivers/gpu/nova-core/timer/hal/gh100.rs                 |   71 ++++++
 drivers/gpu/nova-core/timer/hal/tu102.rs                 |   49 ++++
 drivers/gpu/nova-core/timer/regs.rs                      |  103 ++++++++
 drivers/gpu/nova-core/vbios.rs                           |    9 +-
 include/linux/pci.h                                      |    7 +
 include/uapi/drm/nova_drm.h                              |  204 +---------=
------
 rust/Makefile                                            |   24 +-
 rust/bindgen_parameters                                  |    3 +
 rust/helpers/fs.c                                        |    5 +
 rust/helpers/pci.c                                       |   26 ++
 rust/helpers/uaccess.c                                   |    6 +
 rust/kernel/Kconfig.test                                 |   10 +
 rust/kernel/alloc.rs                                     |    3 +
 rust/kernel/alloc/arrayvec.rs                            |  351 ++++++++++=
+++++++++++++++++
 rust/kernel/alloc/kvec.rs                                |   86 ++++++-
 rust/kernel/alloc/kvec/errors.rs                         |   32 ++-
 rust/kernel/bitfield.rs                                  |    3 +
 rust/kernel/dma_buf/dma_fence.rs                         |   16 +-
 rust/kernel/drm/device.rs                                |  267 ++++++++++=
-----------
 rust/kernel/drm/driver.rs                                |  116 ++++++++-
 rust/kernel/drm/file.rs                                  |  172 ++++++++++=
----
 rust/kernel/drm/gem/mod.rs                               |   80 ++++---
 rust/kernel/drm/gem/shmem.rs                             |   42 ++--
 rust/kernel/drm/gpuvm/mod.rs                             |    4 +-
 rust/kernel/drm/gpuvm/sm_ops.rs                          |    6 +-
 rust/kernel/drm/gpuvm/va.rs                              |    6 +
 rust/kernel/drm/ioctl.rs                                 |   20 +-
 rust/kernel/drm/mod.rs                                   |    2 +-
 rust/kernel/gpu/buddy.rs                                 |   48 ++--
 rust/kernel/id_pool.rs                                   |   38 ++-
 rust/kernel/io/register.rs                               |    9 +
 rust/kernel/iommu/pgtable.rs                             |   23 ++
 rust/kernel/pci.rs                                       |  350 ++++++++++=
++++++++++++++++-
 rust/kernel/pci/iov.rs                                   |  481 ++++++++++=
+++++++++++++++++++++++++++
 rust/kernel/sync.rs                                      |    8 +
 rust/kernel/sync/condvar.rs                              |  159 ++++++----=
---
 rust/kernel/sync/lock.rs                                 |   28 ++-
 rust/kernel/sync/lock/spinlock.rs                        |    5 +-
 rust/kernel/sync/poll.rs                                 |   19 +-
 rust/kernel/sync/wait.rs                                 |  548 ++++++++++=
++++++++++++++++++++++++++++++++
 rust/kernel/task.rs                                      |   24 ++
 rust/kernel/time.rs                                      |    3 +-
 rust/kernel/uaccess.rs                                   |   32 +++
 rust/uapi/uapi_helper.h                                  |    2 +
 samples/rust/Kconfig                                     |   11 +
 samples/rust/Makefile                                    |    1 +
 samples/rust/rust_dma.rs                                 |    1 +
 samples/rust/rust_driver_auxiliary.rs                    |    1 +
 samples/rust/rust_driver_pci.rs                          |    1 +
 samples/rust/rust_driver_sriov/Makefile                  |    2 +
 samples/rust/rust_driver_sriov/pf.rs                     |  131 ++++++++++=
+
 samples/rust/rust_driver_sriov/rust_driver_sriov.rs      |   52 ++++
 samples/rust/rust_driver_sriov/vf.rs                     |   51 ++++
 scripts/generate_rust_analyzer.py                        |    4 +-
 136 files changed, 10664 insertions(+), 3278 deletions(-)
 create mode 100644 drivers/gpu/drm/nova/nova_drm_unstable.h
 create mode 100644 drivers/gpu/nova-core/debugfs.rs
 create mode 100644 drivers/gpu/nova-core/firmware/gen_bootloader.rs
 create mode 100644 drivers/gpu/nova-core/fsp/regs.rs
 create mode 100644 drivers/gpu/nova-core/gpu/channel.rs
 create mode 100644 drivers/gpu/nova-core/gsp/cmdq/gmc.rs
 create mode 100644 drivers/gpu/nova-core/gsp/cmdq/rpc.rs
 rename drivers/gpu/nova-core/gsp/cmdq/{ =3D> rpc}/continuation.rs (100%)
 create mode 100644 drivers/gpu/nova-core/gsp/commands/rpc.rs
 create mode 100644 drivers/gpu/nova-core/gsp/fw/r000_00.rs
 create mode 100644 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
 create mode 100644 drivers/gpu/nova-core/gsp/load_exec.rs
 create mode 100644 drivers/gpu/nova-core/gsp/logbuffer.rs
 create mode 100644 drivers/gpu/nova-core/gsp/nvkv.rs
 create mode 100644 drivers/gpu/nova-core/gsp/nvkv/decode.rs
 create mode 100644 drivers/gpu/nova-core/gsp/nvkv/encode.rs
 create mode 100644 drivers/gpu/nova-core/timer.rs
 create mode 100644 drivers/gpu/nova-core/timer/hal.rs
 create mode 100644 drivers/gpu/nova-core/timer/hal/gh100.rs
 create mode 100644 drivers/gpu/nova-core/timer/hal/tu102.rs
 create mode 100644 drivers/gpu/nova-core/timer/regs.rs
 create mode 100644 rust/kernel/alloc/arrayvec.rs
 create mode 100644 rust/kernel/pci/iov.rs
 create mode 100644 rust/kernel/sync/wait.rs
 create mode 100644 samples/rust/rust_driver_sriov/Makefile
 create mode 100644 samples/rust/rust_driver_sriov/pf.rs
 create mode 100644 samples/rust/rust_driver_sriov/rust_driver_sriov.rs
 create mode 100644 samples/rust/rust_driver_sriov/vf.rs
