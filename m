Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DEA606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QClRlk2Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F1A110EDD7;
	Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6934910E012
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:12:37 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-9524f0aecfdso183480185a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797833556; cv=none;
 d=google.com; s=arc-20260327;
 b=UkY0Fpos5HVJO64CDXzqO3+UDSVcwsQguOeIlRpc7jomx0KMBqVjmId2sl/PBveJjT
 a8V1Zu31DKVfyddZVsVMGMNbd4vn4zlLqowN8p0wPE/QnTiYGnMBLZL5Pisi5cI+GZr2
 fiNy5nuNTLg0j/g99ujJTl217fMLRtEv8GIsTy2Zk9slORnTRJGE4OhRELfx1Bh+TwiN
 rI2Iz8U3fjgXApSW9biELXpHxtW2ggXSN0ddzVUfzyw9MAzMO21cmSehcyglMySUSttt
 Daqg1ZNCtv6onqcCvHeeNmQ1DBszym7jhMr0uZUTPqazCaM/5OPZMyP8wtdrs0RmKmJ0
 pibA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=XUQP+SXka2YqF+XyDGNAACRB5w39clsrrEgD6WmRuBs=;
 fh=HQwGS/tgfrjuEQ8NZOhWLiLZo088fJVbEezIgNGsHOo=;
 b=KFT1FssMYEJlMpfN8oxRCzLP4tLWnuL86L1mQKfY97kKd/u1LWa3n5/dlcUsTx33J6
 3MRa7OWpUxr/AuC39FZPHOUrbYPkWGnZ1ghXAnmoLX9nnpTsU6+6k9o5kHSkbrtRlF7y
 VqSE8MsiBCojGnkwTEo2ZXFnKrOF47ZIc3r209d7U2iyZ2ALwkxVnxsRLiedZhgRkxft
 p58Kbzhhwt+CsPH/Fi8FedUusSeHApkUO3IdAVxZr9mgL8J9ZzlWx1k9nR2KKMC28to4
 a2vtNI9QhYvCtaMpKXOdvQ4orH5HzDRVTOhB6E8XkZuUnQvX6nBeiHQ+e0bVS1EHthfA
 vLbQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797833556; x=1798438356; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XUQP+SXka2YqF+XyDGNAACRB5w39clsrrEgD6WmRuBs=;
 b=QClRlk2QeJ1fIn3noX5WO3OA3sGV7OWOgehnerLzjILHzuCfERba5Ck0962/K9jtZN
 HrWk4hhjpx8Gd7QkQCoqNGdqSLodnVaStJyXh8NMfTip8Q+oVDHhzQ6GNSg4bi7Vg7Ui
 wfTBbY7Iu85D8AIAQu1NstZVnU061EBOwDtuNUy2mFMaNAgTM5FAe+gMqbSe986JLYQc
 BPotOY+S+UMhQmqj+qZ0HLNC0InlM6p/FavpZYwsSFOixQa3tIGC5o7oYPTq8eIV/0h1
 TAyZQyRx9NST5JSeDl2Mj8I/aqW4QcQQCU0ZiElxjy5H0WWW7Jj+Vp9tBIG0XEw+PJ3q
 rIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797833556; x=1798438356;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XUQP+SXka2YqF+XyDGNAACRB5w39clsrrEgD6WmRuBs=;
 b=v//lwyvhRKspPOioE0kFV6CDxlPRxT9Z9oGPiyCAtReAtuvSk3SBWjsdZRlG5Sa3JW
 gHKLUDe+FZM5fnYBP2BVTJ7pjAYzzlVwbpfLFpyBW3o/hXUZHUF2LrljbH6LmeEhieCY
 GwJ4OxO2QrorA/aR+leifOX+QY6sOKrsWHIGiXvoSTkZ0g/Za8c0ExoNs/JS7tQPN1gC
 +ucHHv7FdFdzqY80p473zx3a+cps0bf2tbZ7ACUC9S1JDehC9vpmvtkg6jkKMdz3kblJ
 zWlmWDmR8i+o945naHrTVOCVZRWdi/Tv5rgWB3RYbBUsGpYWqlIqf1GrQyfdf8BL0MCZ
 TxHQ==
X-Gm-Message-State: AB4q+uGM1+CmFcQnZ4mYQp1wAaPkIerA+lLL4hEe5aTuq1EAGKARGfEH
 ImktmPmdYHHsfZJ4QZhYLHx5rZmomH9EHUYKFX6NqS2dLzEDuC3MuXMK9pgHAZHt51082r9z9tL
 lzJcX/PW3SaYO1s27XHl9Ji8ODBv2oGA=
X-Gm-Gg: AZFdTZdQ1waV2BlxHqldRt0A0jYx/gnXBCJ0qtpi5AGyZ8DB+MA/HhiTGnYO/oIBDyp
 /vVlGTo9X1NyJUyT7QqPKU57UvXeA8HF1+nlI0Njc1fSm4mgSxHsFwLPdtmqbHpJBMkp2JPlJh0
 34n405PnZcFpQNeaFakcwr+4wwKXAfINeFlxVkohbcLwl4btV4QAyUKMQfGk4t+F5WX3F+EfY5H
 GO6www3Hs19ecxErk2Csrt2/a+fYKn0tBuuIMYnRUNgqQJnBRVXZnolU1ItS+FipH6suVNR/xzc
 CmzB3CIyzQzddPmdukfD/hlz8+fDdWl7OuQwzEC0Vk9wzY5r8g2vBGVb3V42i+IOqojYdzPKwjL
 qEWTKLXNXV4iL01m5Ju1QuT30m9Kq8SRmGFa7EB/nZ/2xuy6vDZQzZnr7te+fOgZyT34fBw6vSS
 sS8u8IvRbAGiWsmnS04Dn1jKY7LHcIbIqqnyQv4Clu+Q0=
X-Received: by 2002:a05:620a:17ac:b0:944:dbd:8253 with SMTP id
 af79cd13be357-951ddbab667mr1186584685a.59.1797833554740; Sun, 20 Dec 2026
 22:12:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Mon, 21 Dec 2026 16:12:20 +1000
X-Gm-Features: Aa3M54qsMnK2V8HSzCULQtlJU_gWQZtEgPLkdwFlZDApqE7qpCgnJvOtYcF0B90
Message-ID: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
Subject: [git pull] drm for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>,
 LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Happy Christmas/New Years.

This is the main drm pull request for 7.5.

Most of the merges were okay, but amdgpu has a bit of complexity
around the ioctl due to reverts,
https://github.com/airlied/linux/tree/drm-next-7.5-rc1-merged
has my trial merge, which may have mistakes, but it looked okay to me.

It has some stuff that may come via rust trees, but has stable bases,
and some rust pci/vfio bits,
all should be acked.

As for highlights, this is big, also some stuff came in after rc6 and
I merged it because it seemed fine.

AMD has the start of support for new GFX 13 GPUs, Intel xe enables
Crescent Islands support, there is a massive refactoring around the
atomic commit interface so support better atomic state reset.
msm add some new GPUs and DP MST, and panthor adds support for mali v15.

Otherwise it's just lots of changes in lots of places.

Have a good holidays,
Regards,
Dave.


drm-next-2026-12-21:
drm next for 7.5-rc1

new driver:
- GlandaGPU driver

rust/core:
- in place Vec element initialisation
- pci: sr-iov lifecycle and PF/VF data sharing
- pci sample driver and VFIO prereqs
- sync: add WaitQueue infrastructure
- add fallable lock payload init
- add zerocopy support in bindings/uapi
- add I/O page table address translation

core:
- add CI pipelines for drm-misc-*
- Enable support for two-pass locking in ttm.
- Improve drm_gpuvm_init for rust.
- Add drm_gpusvm_pages helpers and use them in amdxdna
- bump max mmap offset range from 1 TB to 8 TB
- Add flags to dma_fence_init and remove dma_fence_init64
- remove dma_fence_later
- Make the FBIO_WAITFORVSYNC ioctl interruptible.
- Improve -EDEADLK support for drm/bridge helper and tests.
- Add a readable name to each drm_private_obj to distinguish them.
- Add kunit tests for drm_printer.
- Improve support for high resolutions to drm/log.
- Increase performance of drm/log's qrcode generation.
- Add helper to get plane type name
- Handle underflow/overflow in drm/rect better.

rust/drm:
- make Driver::File lifetime parameterized
- remove DRM device private Driver::Data
- enable standard fdinfo
- allow non-static DMA fence callbacks
- store GPU buddy inner state inside mutex

ttm:
- Allow skipping to the next priority in the bo LRU cursor

edid:
- EDID parsing support for HDMI 2.2 FRL rates from the SCDS

dma-buf:
- explicitly forbid exposing pages from get_user_pages()
- Update documentation for dma_buf_set_name().
- Fix DMA-BUF heaps selftest.
- Rename dma_buf_map_attachment() -> dma_buf_map_sgt().

cross-drivers:
- Cleanup a few unnecessary drm_simple_kms_helper.h includes.
- Convert drivers to use atomic_create_state
- remove mention of deprecated function in docs

udmabuf:
- Respect device's max sg segment size in udmabuf.

panel:
- Add BOE NE140WUM-N41 and BOE NS140WUM-L61 panels
- BOE NV116WH2-M32 V8.0, PNB601LS1-3 HW:1.2
- LG LH400WV3-SD04, Hitachi TX10D07VM0BAA
- LGD LP129WT112684, LG LP129WT332166
- Add support for DCLTek 300249 5.5", DLCTek 300248 10.5", Novetake NT37705=
,
  xiaomi-lavender, Tianma TL063FVMC43-02, Tianma TL063FVMCA01-00, Tianma
  TL060FVXS16-00, TXD TXDI600YANPA-43V3, AUO B101UAN01, Truly NT36850 WQHD,
  Novatek NT36850, Samsung AMS644VK04, Hitachi TX10D07VM0BAA, LG LH400WV3-S=
D04,
  Mingjun MJ070BI30IA2, Ilitek ILI97680A, Samsung AMB630QY01 and AMB577PX01
- Port to new mipi interfaces:
  - newvision-nv3051d, innolux-p079zca, kingdisplay-kd097d04
  - leadtek-ltk500hd1829, raydium-rm68200, feiyang-fy07024di26a30d,

bridge:
- fsl-ldb: i.MX94 support

amdgpu:
- SMU 13.x/14.x fixes
- userq query status uAPI
- UALink updates
- GPUVM updates
- SPM/VMID reservation rework
- prep for display init rework
- DC atomic state fixes
- DCN 4.2 and 6.2 updates
- HDR fixes
- DCN 6 DML2 fixes
- enable JPEG type 4 packet
- MES debug extension support
- remove fence ops release
- More display KUNIT tests
- Fix handling of ACPI tables when PCI bus numbers change
- Fix display handling for RGBA8888
- Initial GMC 13 support
- Initial SoC v2 support
- Initial SDMA v8 support
- Initial GC v13 support
- Apple 6k display fixes
- drop non-DC legacy display and DCE6/8/10 support
- drop atombios i2c support

amdkfd:
- GC 12.1 updates
- SVM/SDMA/hotplug/CRIU fixes
- Add support for discontiguous and CPU-less NUMA topologies
- Handle perfmon clocking when profiler is active

radeon:
- VCE fixes ported from amdgpu
- ATRM bounds checking
- UVD fixes

i915/display:
- Add support for Panel Replay and PSR2 with joiner
- Add debugfs to force GMBUS bit banging for testing
- Add tracepoints for DSB commit and flip queue
- Major display register access refactoring
- Use drm_printer for debugfs printing
- Display VT-d cleanups

i915/gt:
- Stolen memory selftests fixes and improvements
- Fixes and improvements for large object allocation and folio handling
- Reject relocation writes to RO userptr

xe:
- CRI PCI ID additions
- drop CRI and NVLP force probe
- hwmon: add CRI specific temperature sensor support
- hwmon: add fan control support
- refactor configfs code
- log: convert error reporting to new log interface
- CRI CPER logging support
- xe_wedge: consolidate the wedging implementation
- devcoredump: capture more register state
- add SIG ID for GuC component
- CRI ocode late binding support
- fix memory corruption with unaligned dst
- split bo shrinker and adjust batch size
- Update Wa_14026539277
- improve HW reserved PAT checking
- D3cold fixes
- Prepare SR-IOV provisioning for vGPU profiles
- Fix tile workaround resume handling and enable Wa_14028586678
- Optimise suspend handling for CCS iGPU platforms
- introduce Xe PCIE FLR
- handle non-fatal irq errors
- separate GGTT pools for submissions and VF provisioning
- transparent fallback from stolen to sysmem
- Define GuC firmware for CRI and NVL-P
- Fix TLB invalidation WARN when GuC CT is disabled during GT reset
- CRI PMT support
- Expose CRI memory capability limits via sysfs
- Extend CPER records with RAS info queue data
- Hold a fence reference while waiting for migration
- Protect drm_ras against unplugged or wedged device
- NVL-P PXP and GSC firmware enablement
- Apply Wa_14028597154 to SR-IOV VF
- move display init to last step
- cleanup OA stream on pci unbind/remove
- Software CPER error reporting
- process AMC alert
- decay-based reinstantement of soft-offlined VRAM
- add minimum age to shrinker/LRU fixes
- Implement Wa_14028597154
- use MI_SEMAPHORE_WAIT_64
- Increase CCS preempt timeout and scale GuC suspend wait

nova:
- add support for picking conflicting drivers
- separate GSP transport from RPC processing
- prepare GSP queue handling and doorbell updates
- add GMC messaging infrastructure for r000 fw
- add type NVKV codec and GSP_INIT schemas
- handle command sequence overflow and prepare queues
  for counter wraparound
- unify falcon image loading and booting
- prepare r000 boot metadata
- prepare r000 firmware load and execute
- retain GSP logs after unbind
- add turing+ timer setup and offset calculations
- provide VF topology to GSP-RM in vGPU mode
- add aligned channel-ID range reservations
- enable shared GpuMm access with independent PRAMIN locking
- enforce TLB register locking and document locking constraints
- adopt pin-init self-references.
- adopt shared numeric helpers.

tyr:
- fix partial unmaps/remaps of 2MiB blocks
- use zerocopy for safe GPU information usercopy
- Match Panthor GPU-info query sizing and zero excess output
- clamp virtual-address widths to the kernel word size
- audit numeric conversions and deny clippy::as_conversions
- use pin-init self-references
- clear stale reset-completion interrupts.

mediatek:
- dsi: Force command mode in mtk_dsi_poweron()
- dpi: Add compatible for mt8167
- Add support for mt8167 Digital Parallel Interface
- hdmi: Use regmap_assign_bits() for conditional set/clear

imagination:
- improve logging
- add register utilities
- fix soft reset code
- switch to kernel style MMU defines and access
- support for querying firmware info
- clamping of heap count and stride for legacy usermode.
- multiarch support

amdxdna:
- rename NPU3 firmware files
- support for NPU10 and NPU11 devices
- support firmware 6.0
- AIE4 support
- implement runtime suspend/resume
- HMM invalidate fixes
- remap BO pages instead of using vm_insert_pages
- add support for AIE4 contexts

msm:
- gpuvm fixes
- core:
  - validate UBWC framebuffers
  - move the UBWC planesize calculation out of DPU
  - separate the compressed P010 and P030 (TP10) formats
  - rework the KMS init/teardown paths to unwind a partial failure cleanly
  - order the display snapshot around its worker
  - fbdev: restore the framebuffer VMA reference and unpin the BO on destro=
y
- DT-Bindings:
  - add SM7250 (MDSS, DPU, DP, DSI) and the MSM8952 DSI compatible
  - add the INT2 GDSC to the Kaanapali DPU and the missing sm6115 AHB clock
  - Drop the bouncing sa8775p maintainer entry]
  - document a829, a753
- GPU:
  - Add a753 and a829 support
  - Attach a driver to the GMU to solve sync_state() pending warnings
  - Convert GEM locking to scope based cleanup.h
  - Rework IFPC-disable to decouple from sysprof, use scope based
    cleanup.h, and fix spots missing IPFC-disables
  - Deal with partial GEM mmaps in fault handler
  - gen8 devcoredump/snapshot support
  - Most of the re-work to fix DMABUF_DEBUG.. the last part cannot
    land until some iommu fixes are merged
  - Keep objects of queued VM_BIND unmaps busy
  - Wait for pending VM_BIND jobs when VM is closed
  - Preemption aware hangcheck
- DPU:
  - Add SM7250 support
  - Attach the CORE and INT2 power domains on Kaanapali
  - Link Glymur layer mixers 4-7 to DSPPs 4-7
  - Use a single DSC encoder when slice_count is 1
  - Keep SSPP priority order for split planes on DPU < 5.0
  - Reject undersized gamma LUT blobs
  - Restore dp_phy_intf_sel on sc8180x runtime resume
  - Count the pending frame before kicking it off, and don't flush a legacy
    CTL after its interface has stopped
  - Add the SSPP rec0/rec1 blocks to the snapshot
- MDP5:
  - Forget the hardware blocks of a previous bind
- DP:
  - Add MST support in the controller: channel-slot allocation, ACT and
    VCPF packets, mainlink MST enable, FIFO constant fill, plus the
    link_ready / active_stream_mask rework it builds on
  - Validate modes against the trained link rather than the sink's claim
  - Fix the eDP rate-set selection and stop the rate-set fallback at the
    lowest table entry
  - Stop logging an expected link-training fallback as an error and don't
    gate it on the HPD block
  - Drop extra references taken on repeated plug events
  - Skip the link teardown after a failed enable (fixes an external-abort
    reset regression)
  - Read eDP sink caps from .atomic_pre_enable()
- DSI:
  - Fix the TX buffer pin leak, the double put of the PHY on probe deferral
    and the stale DMA buffer pointer
  - Program PLL_SYSTEM_MUXES on the first PHY enable
  - Stop the AHB clock staying enabled across suspend
- HDMI:
  - Don't put runtime PM in detect_reg() when resume fails

tidss:
- devicetree bindings update
- DPI output detection support

ivpu:
- read preemption buffer size from boot params
- limit SSIDs to 128
- remove profiling frequency from debugfs

nouveau:
- start adding GV11B Xavier support
- add support for picking conflicting driver
- rework init path error paths

panthor:
- add support for mali v15
- add neural engine presence and power bits for v14+
- delegate neural power domain to CSF

tegra:
- fix autosuspend cleanup

v3d:
- add TFU constant color support
- Remove V3D 3.3 and 4.1 support
- remove BCM7268 and BCM7278 support

vc4:
- hdmi use common helpers and cleanups

vkms:
- document configfs interface
- optimise vkms LUT handling to avoid test timeout
- Improve non-uniform LUT support in vkms

rockchip:
- add RK3568 support
- vop2 fixes and cleanups

rocket:
- propogate job submission errors
- collect job deps before arming
- validate BO handle counts
- check allocation results

etnaviv:
- add Allwinner T527 VIP9000 support
- flush tile status cache properly
- add VIPPico v3 support

hyperv:
- cursor plane support

meson:
- higher bandwidth and pixel blending

loongsoon:
- fix double frees
- fix framebuffer selection for async cursor
- handle buffer mapping failures

sun4i:
- DE33 CSC support

renesas/rz-du:
- add runtime suspend/resume support
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364=
:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2026-12-21

for you to fetch changes up to d38fec6627e2e412506457d1c17f38a68e9bce38:

  Merge tag 'drm-xe-next-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next (2026-12-21
07:14:39 +1000)

----------------------------------------------------------------
drm next for 7.5-rc1

new driver:
- GlandaGPU driver

rust/core:
- in place Vec element initialisation
- pci: sr-iov lifecycle and PF/VF data sharing
- pci sample driver and VFIO prereqs
- sync: add WaitQueue infrastructure
- add fallable lock payload init
- add zerocopy support in bindings/uapi
- add I/O page table address translation

core:
- add CI pipelines for drm-misc-*
- Enable support for two-pass locking in ttm.
- Improve drm_gpuvm_init for rust.
- Add drm_gpusvm_pages helpers and use them in amdxdna
- bump max mmap offset range from 1 TB to 8 TB
- Add flags to dma_fence_init and remove dma_fence_init64
- remove dma_fence_later
- Make the FBIO_WAITFORVSYNC ioctl interruptible.
- Improve -EDEADLK support for drm/bridge helper and tests.
- Add a readable name to each drm_private_obj to distinguish them.
- Add kunit tests for drm_printer.
- Improve support for high resolutions to drm/log.
- Increase performance of drm/log's qrcode generation.
- Add helper to get plane type name
- Handle underflow/overflow in drm/rect better.

rust/drm:
- make Driver::File lifetime parameterized
- remove DRM device private Driver::Data
- enable standard fdinfo
- allow non-static DMA fence callbacks
- store GPU buddy inner state inside mutex

ttm:
- Allow skipping to the next priority in the bo LRU cursor

edid:
- EDID parsing support for HDMI 2.2 FRL rates from the SCDS

dma-buf:
- explicitly forbid exposing pages from get_user_pages()
- Update documentation for dma_buf_set_name().
- Fix DMA-BUF heaps selftest.
- Rename dma_buf_map_attachment() -> dma_buf_map_sgt().

cross-drivers:
- Cleanup a few unnecessary drm_simple_kms_helper.h includes.
- Convert drivers to use atomic_create_state
- remove mention of deprecated function in docs

udmabuf:
- Respect device's max sg segment size in udmabuf.

panel:
- Add BOE NE140WUM-N41 and BOE NS140WUM-L61 panels
- BOE NV116WH2-M32 V8.0, PNB601LS1-3 HW:1.2
- LG LH400WV3-SD04, Hitachi TX10D07VM0BAA
- LGD LP129WT112684, LG LP129WT332166
- Add support for DCLTek 300249 5.5", DLCTek 300248 10.5", Novetake NT37705=
,
  xiaomi-lavender, Tianma TL063FVMC43-02, Tianma TL063FVMCA01-00, Tianma
  TL060FVXS16-00, TXD TXDI600YANPA-43V3, AUO B101UAN01, Truly NT36850 WQHD,
  Novatek NT36850, Samsung AMS644VK04, Hitachi TX10D07VM0BAA, LG LH400WV3-S=
D04,
  Mingjun MJ070BI30IA2, Ilitek ILI97680A, Samsung AMB630QY01 and AMB577PX01
- Port to new mipi interfaces:
  - newvision-nv3051d, innolux-p079zca, kingdisplay-kd097d04
  - leadtek-ltk500hd1829, raydium-rm68200, feiyang-fy07024di26a30d,

bridge:
- fsl-ldb: i.MX94 support

amdgpu:
- SMU 13.x/14.x fixes
- userq query status uAPI
- UALink updates
- GPUVM updates
- SPM/VMID reservation rework
- prep for display init rework
- DC atomic state fixes
- DCN 4.2 and 6.2 updates
- HDR fixes
- DCN 6 DML2 fixes
- enable JPEG type 4 packet
- MES debug extension support
- remove fence ops release
- More display KUNIT tests
- Fix handling of ACPI tables when PCI bus numbers change
- Fix display handling for RGBA8888
- Initial GMC 13 support
- Initial SoC v2 support
- Initial SDMA v8 support
- Initial GC v13 support
- Apple 6k display fixes
- drop non-DC legacy display and DCE6/8/10 support
- drop atombios i2c support

amdkfd:
- GC 12.1 updates
- SVM/SDMA/hotplug/CRIU fixes
- Add support for discontiguous and CPU-less NUMA topologies
- Handle perfmon clocking when profiler is active

radeon:
- VCE fixes ported from amdgpu
- ATRM bounds checking
- UVD fixes

i915/display:
- Add support for Panel Replay and PSR2 with joiner
- Add debugfs to force GMBUS bit banging for testing
- Add tracepoints for DSB commit and flip queue
- Major display register access refactoring
- Use drm_printer for debugfs printing
- Display VT-d cleanups

i915/gt:
- Stolen memory selftests fixes and improvements
- Fixes and improvements for large object allocation and folio handling
- Reject relocation writes to RO userptr

xe:
- CRI PCI ID additions
- drop CRI and NVLP force probe
- hwmon: add CRI specific temperature sensor support
- hwmon: add fan control support
- refactor configfs code
- log: convert error reporting to new log interface
- CRI CPER logging support
- xe_wedge: consolidate the wedging implementation
- devcoredump: capture more register state
- add SIG ID for GuC component
- CRI ocode late binding support
- fix memory corruption with unaligned dst
- split bo shrinker and adjust batch size
- Update Wa_14026539277
- improve HW reserved PAT checking
- D3cold fixes
- Prepare SR-IOV provisioning for vGPU profiles
- Fix tile workaround resume handling and enable Wa_14028586678
- Optimise suspend handling for CCS iGPU platforms
- introduce Xe PCIE FLR
- handle non-fatal irq errors
- separate GGTT pools for submissions and VF provisioning
- transparent fallback from stolen to sysmem
- Define GuC firmware for CRI and NVL-P
- Fix TLB invalidation WARN when GuC CT is disabled during GT reset
- CRI PMT support
- Expose CRI memory capability limits via sysfs
- Extend CPER records with RAS info queue data
- Hold a fence reference while waiting for migration
- Protect drm_ras against unplugged or wedged device
- NVL-P PXP and GSC firmware enablement
- Apply Wa_14028597154 to SR-IOV VF
- move display init to last step
- cleanup OA stream on pci unbind/remove
- Software CPER error reporting
- process AMC alert
- decay-based reinstantement of soft-offlined VRAM
- add minimum age to shrinker/LRU fixes
- Implement Wa_14028597154
- use MI_SEMAPHORE_WAIT_64
- Increase CCS preempt timeout and scale GuC suspend wait

nova:
- add support for picking conflicting drivers
- separate GSP transport from RPC processing
- prepare GSP queue handling and doorbell updates
- add GMC messaging infrastructure for r000 fw
- add type NVKV codec and GSP_INIT schemas
- handle command sequence overflow and prepare queues
  for counter wraparound
- unify falcon image loading and booting
- prepare r000 boot metadata
- prepare r000 firmware load and execute
- retain GSP logs after unbind
- add turing+ timer setup and offset calculations
- provide VF topology to GSP-RM in vGPU mode
- add aligned channel-ID range reservations
- enable shared GpuMm access with independent PRAMIN locking
- enforce TLB register locking and document locking constraints
- adopt pin-init self-references.
- adopt shared numeric helpers.

tyr:
- fix partial unmaps/remaps of 2MiB blocks
- use zerocopy for safe GPU information usercopy
- Match Panthor GPU-info query sizing and zero excess output
- clamp virtual-address widths to the kernel word size
- audit numeric conversions and deny clippy::as_conversions
- use pin-init self-references
- clear stale reset-completion interrupts.

mediatek:
- dsi: Force command mode in mtk_dsi_poweron()
- dpi: Add compatible for mt8167
- Add support for mt8167 Digital Parallel Interface
- hdmi: Use regmap_assign_bits() for conditional set/clear

imagination:
- improve logging
- add register utilities
- fix soft reset code
- switch to kernel style MMU defines and access
- support for querying firmware info
- clamping of heap count and stride for legacy usermode.
- multiarch support

amdxdna:
- rename NPU3 firmware files
- support for NPU10 and NPU11 devices
- support firmware 6.0
- AIE4 support
- implement runtime suspend/resume
- HMM invalidate fixes
- remap BO pages instead of using vm_insert_pages
- add support for AIE4 contexts

msm:
- gpuvm fixes
- core:
  - validate UBWC framebuffers
  - move the UBWC planesize calculation out of DPU
  - separate the compressed P010 and P030 (TP10) formats
  - rework the KMS init/teardown paths to unwind a partial failure cleanly
  - order the display snapshot around its worker
  - fbdev: restore the framebuffer VMA reference and unpin the BO on destro=
y
- DT-Bindings:
  - add SM7250 (MDSS, DPU, DP, DSI) and the MSM8952 DSI compatible
  - add the INT2 GDSC to the Kaanapali DPU and the missing sm6115 AHB clock
  - Drop the bouncing sa8775p maintainer entry]
  - document a829, a753
- GPU:
  - Add a753 and a829 support
  - Attach a driver to the GMU to solve sync_state() pending warnings
  - Convert GEM locking to scope based cleanup.h
  - Rework IFPC-disable to decouple from sysprof, use scope based
    cleanup.h, and fix spots missing IPFC-disables
  - Deal with partial GEM mmaps in fault handler
  - gen8 devcoredump/snapshot support
  - Most of the re-work to fix DMABUF_DEBUG.. the last part cannot
    land until some iommu fixes are merged
  - Keep objects of queued VM_BIND unmaps busy
  - Wait for pending VM_BIND jobs when VM is closed
  - Preemption aware hangcheck
- DPU:
  - Add SM7250 support
  - Attach the CORE and INT2 power domains on Kaanapali
  - Link Glymur layer mixers 4-7 to DSPPs 4-7
  - Use a single DSC encoder when slice_count is 1
  - Keep SSPP priority order for split planes on DPU < 5.0
  - Reject undersized gamma LUT blobs
  - Restore dp_phy_intf_sel on sc8180x runtime resume
  - Count the pending frame before kicking it off, and don't flush a legacy
    CTL after its interface has stopped
  - Add the SSPP rec0/rec1 blocks to the snapshot
- MDP5:
  - Forget the hardware blocks of a previous bind
- DP:
  - Add MST support in the controller: channel-slot allocation, ACT and
    VCPF packets, mainlink MST enable, FIFO constant fill, plus the
    link_ready / active_stream_mask rework it builds on
  - Validate modes against the trained link rather than the sink's claim
  - Fix the eDP rate-set selection and stop the rate-set fallback at the
    lowest table entry
  - Stop logging an expected link-training fallback as an error and don't
    gate it on the HPD block
  - Drop extra references taken on repeated plug events
  - Skip the link teardown after a failed enable (fixes an external-abort
    reset regression)
  - Read eDP sink caps from .atomic_pre_enable()
- DSI:
  - Fix the TX buffer pin leak, the double put of the PHY on probe deferral
    and the stale DMA buffer pointer
  - Program PLL_SYSTEM_MUXES on the first PHY enable
  - Stop the AHB clock staying enabled across suspend
- HDMI:
  - Don't put runtime PM in detect_reg() when resume fails

tidss:
- devicetree bindings update
- DPI output detection support

ivpu:
- read preemption buffer size from boot params
- limit SSIDs to 128
- remove profiling frequency from debugfs

nouveau:
- start adding GV11B Xavier support
- add support for picking conflicting driver
- rework init path error paths

panthor:
- add support for mali v15
- add neural engine presence and power bits for v14+
- delegate neural power domain to CSF

tegra:
- fix autosuspend cleanup

v3d:
- add TFU constant color support
- Remove V3D 3.3 and 4.1 support
- remove BCM7268 and BCM7278 support

vc4:
- hdmi use common helpers and cleanups

vkms:
- document configfs interface
- optimise vkms LUT handling to avoid test timeout
- Improve non-uniform LUT support in vkms

rockchip:
- add RK3568 support
- vop2 fixes and cleanups

rocket:
- propogate job submission errors
- collect job deps before arming
- validate BO handle counts
- check allocation results

etnaviv:
- add Allwinner T527 VIP9000 support
- flush tile status cache properly
- add VIPPico v3 support

hyperv:
- cursor plane support

meson:
- higher bandwidth and pixel blending

loongsoon:
- fix double frees
- fix framebuffer selection for async cursor
- handle buffer mapping failures

sun4i:
- DE33 CSC support

renesas/rz-du:
- add runtime suspend/resume support

----------------------------------------------------------------
Abdulla Bubshait (1):
      drm/amd/display: Abort DPMS ON when enabling the link fails

Abel Vesa (1):
      drm/panel-edp: add BOE NS140WUM-L61 entry

Abhai Kollara (1):
      accel/rocket: use dev_err_probe() for MMIO mapping errors

Abhinav Kumar (8):
      drm/msm/dp: add support to send ACT packets for MST
      drm/msm/dp: add support to enable MST in mainlink control
      drm/msm/dp: no need to update tu calculation for mst
      drm/msm/dp: always program MST_FIFO_CONSTANT_FILL for MST use cases
      drm/msm/dp: add support for sending VCPF packets in DP controller
      drm/msm/dp: add support for MST channel slot allocation
      drm/msm/dp: replace power_on with active_stream_mask
      drm/msm/dp: factor out _helper variants of bridge ops accepting a pan=
el

Adrian Betschart (1):
      drm/amd/display: Apply the HDMI RGB range default only to HDMI signal=
s

Akash Sukhavasi (4):
      drm/panel: leadtek-ltk500hd1829: Use mipi_dsi_*_multi()
      drm/panel: kingdisplay-kd097d04: Use mipi_dsi_*_multi(); fix minor bu=
gs
      drm/panel: innolux-p079zca: Use mipi_dsi_*_multi(); fix minor bugs
      drm/panel: newvision-nv3051d: Use mipi_dsi_*_multi(); fix minor bugs

Akhil P Oommen (6):
      drm/msm/adreno: Fix invalid drvdata typecast in adreno_remove()
      drm/msm/adreno/a6xx: Mark cxpd device_link as stateless
      drm/msm: Keep DRM private data separate from GPU drvdata
      drm/msm/adreno: Simplify adreno_probe()
      drm/msm: Always use component model for standalone GPU
      drm/msm: Attach a driver to the GMU

Alan Liu (1):
      drm/amd/display: Avoid per-entry long division in __drm_lut32_to_dc_g=
amma

Alan Previn (3):
      drm/xe/guc: Add dump_cache to optimize GuC CT/Log compression flow
      drm/xe/guc: Add WA 14028709524 to disable PRL from VF
      drm/xe: Add support for Wa_14028250015

Alessio Belle (10):
      drm/imagination: Improve logging of unknown freelist IDs
      drm/imagination: Remove wrong soft reset code from GPU start sequence
      drm/imagination: Add utility function to write and read back register
      drm/imagination: Check virtual address space size only once
      drm/imagination: Switch to kernel-style MMU defines and access
      drm/imagination: Don't include MMU defines outside of MMU code
      drm/imagination: Limit access to the RISC-V firmware interface
      drm/imagination: Make the RISC-V firmware header arch-independent
      drm/imagination: Limit access to the META firmware interface
      drm/imagination: Make the META firmware header arch-independent

Alex Deucher (22):
      drm/amdgpu: drop async_gfx_ring parameter
      drm/amdgpu: re-enable SPM updates in the the IB path
      drm/amdgpu: reemit RLC SPM register in ring reemit
      Revert "drm/amdgpu: re-enable SPM updates in the the IB path"
      drm/amdgpu: fix audio parameter documentation
      drm/amdgpu: drop non-DC DCE10 support
      drm/amdgpu: drop non-DC DCE8 support
      drm/amdgpu: drop non-DC DCE6 support
      drm/amdgpu: remove legacy non-DC display support code
      Revert "drm/amdgpu: reemit RLC SPM register in ring reemit"
      drm/amdgpu/gfx7,8: program the RLC SPM in RLC resume
      drm/amdgpu/gfx9.4.3: program the RLC SPM in RLC resume
      drm/amdgpu: bring back the ring parameter for update_spm_vmid()
      drm/amdgpu: remove atombios i2c support
      drm/amdgpu: warn when driver is built without SI/DCE display support
      drm/amdkfd: move TBA/TMA back to system memory
      drm/amdgpu: add helper for determining removable devices (USB4, TB)
      drm/amdgpu: move tmz init into early_init()
      drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: allow dispatch tunneling on GFX12.1
      drm/amdgpu/gfx11: disable gfx pipe1 support

Alex Hung (22):
      drm/amd/display: Handle pipeline name OOM
      drm/amd/display: Fix CRTC init cleanup
      drm/amd/display: Flatten CRC update flow
      drm/amd/display: Clean up allocation handling
      drm/amd/display: Fix coding style errors
      drm/amd/display: Fix KUnit connector leaks
      drm/amd/display: Use kunit_kcalloc for arrays
      drm/amd/display: Destroy dup connector state
      drm/amd/display: Drop single-entry kcalloc
      drm/amd/display: Use kzalloc_obj in tests
      drm/amd/display: Assert NOT_NULL on allocs
      drm/amd/display: Avoid closing unowned DDC pins
      drm/amd/display: Add more backlight Kunit tests
      drm/amd/display: Add more color KUnit tests
      drm/amd/display: Add more CRC KUnit tests
      drm/amd/display: Add more connector KUnit tests
      drm/amd/display: Fix elapsed time indentation
      drm/amd/display: Fix KUnit tiled EDID size
      drm/amd/display: Test amdgpu_dm_dmub alt-ch apertures
      drm/amd/display: Test amdgpu_dm_dmub SET_CONFIG sync wait
      drm/amd/display: Test amdgpu_dm_dmub AUX transfer timeout
      drm/amd/display: Test amdgpu_dm_dmub fused IO replies

Alex Sierra (1):
      drm/amdgpu: reinitialize GFX compute across a partition switch

Alexander Stein (1):
      drm/bridge: tc358767: register DP aux bus even in
DRM_BRIDGE_ATTACH_NO_CONNECTOR case

Alexander Usyskin (2):
      mtd: mtd_intel_dg: add survivability partition
      drm/xe/nvm: define survivability partition

Alexandre Courbot (33):
      gpu: nova-core: gsp: cmdq: remove stale comment
      gpu: nova-core: gsp: cmdq: simplify framing error description
      gpu: nova-core: gsp: cmdq: validate checksum earlier on receive
      gpu: nova-core: gsp: introduce and use proper RpcMessageHeader type
      gpu: nova-core: gsp: cmdq: group the RPC-specific part of
send_single_command
      gpu: nova-core: gsp: cmdq: split the transport part of the send path
      gpu: nova-core: gsp: cmdq: split RPC parsing part of the receive path
      gpu: nova-core: gsp: cmdq: move RPC message logging to RpcMessage
      gpu: nova-core: gsp: cmdq: split the transport part of the receive pa=
th
      gpu: nova-core: gsp: cmdq: extract await_msg_with from await_msg
      gpu: nova-core: gsp: cmdq: do not sleep when waiting for a
message with timeout 0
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
      gpu: nova-core: falcon: allow DMA transfers to read from a
framebuffer address
      gpu: nova-core: falcon: use src_start as FB offset for all DMA transf=
ers
      gpu: nova-core: falcon: program the FBIF_TRANSCFG register in dma_wr
      gpu: nova-core: gsp: cmdq: let GMC commands set their completion time=
out
      gpu: nova-core: gsp: cmdq: support GMC replies without payload
      gpu: nova-core: gsp: cmdq: reduce visibility of gsp-level constants
      gpu: nova-core: gsp: take all the msgq layout values from Cmdq
in MsgqTxHeader::new()
      rust: bitfield: add missing doccomments for associated constants
      rust: pci: return a bitfield type for dev_id

Alexandre Marquet (2):
      drm/panel-edp: put panel delays in lexical order
      drm/panel-edp: Add SEC LTL101DL02-002 panel

Alexandru Andrie=C8=99 (1):
      drm/msm/dpu: use single DSC encoder when slice_count is 1

Alexandru Dadu (1):
      drm/imagination: Prepare heap config header for multi-arch support

Alexey Minnekhanov (9):
      dt-bindings: vendor-prefixes: Add Shenzhen TXD Technology Co., Ltd.
      dt-bindings: vendor-prefixes: Add Shen Chao Optoelectronics
      dt-bindings: display: novatek,nt36672a: Add 5 new panels
      drm/panel: novatek-nt36672a: Set driver name to novatek for consisten=
cy
      drm/panel: novatek-nt36672a: Combine two init callbacks into one
      drm/panel: novatek-nt36672a: Add 3 panels used in Xiaomi phones
      drm/panel: novatek-nt36672a: Add Tianma panel for Xiaomi Mi A2
      drm/panel: novatek-nt36672a: Add panel for Asus Zenfone Max Pro M1
      MAINTAINERS: Add Alexey Minnekhanov as maintainer for NT36672A panel

Alice Ryhl (2):
      drm/gpuvm: skip setting kernel_alloc_node range on overflow
      rust: drm: gpuvm: rename UniqueRefGpuVm data accessors

Allen Li (1):
      drm/amd/display: Allow bypassing link_off_frame_count check for
replay debug mode

Allen Pan (3):
      drm/amd/display: Update DCN42B stutter latency to match DCN42
      drm/amd/display: Always apply 0ppm pixel clock adjustment
      drm/amd/display: Add debug option to force DP link rate

Alvin Lee (16):
      drm/amd/display: Use aux hw inst if no ddc pin exists
      drm/amd/display: Program HDR visual confirm based on per pipe info
      drm/amd/display: Update DMU cmd header
      drm/amd/display: Use picoseconds for line time on DCN6+
      drm/amd/display: Correct next frame calculation
      drm/amd/display: Update alt-ch size calc to handle MPO + ODM correctl=
y
      drm/amd/display: Add visual confirm full viewport debug option
      drm/amd/display: Indicate wait_resp based on FAMS even in disable pat=
h
      drm/amd/display: Enable immediate restore for FAMS on DCN6
      drm/amd/display: Update alt shared lib to use dynamic state
      drm/amd/display: Update indicate pstate enable sequence
      drm/amd/display: Update DP HPO to use correct APG instance
      drm/amd/display: Updating missing assignments for DCN6
      drm/amd/display: Don't shrink zero-area recout in full viewport
visual confirm
      drm/amd/display: Add DMUB timer reference clock to ref_clocks
      drm/amd/display: Add Alternate + DRR p-state strategies for DCN6

Amadeusz S=C5=82awi=C5=84ski (2):
      drm/amdgpu: Prevent debugfs nullptr dereference
      drm/amd/display: Prevent debugfs nullptr dereference

Amber Lin (5):
      drm/amdgpu: Add xcp to reset_mes_compute function
      drm/amdgpu: Add debug messages for MES queue reset
      drm/amdgpu: No need of multiple hung_queue_db_array
      drm/amdgpu: Correct hung queue number for reset
      drm/amdkfd: Move gpu_recovery location

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Andreas Kemnade (1):
      drm/omap: dss: fix handling deferrals

Andrei Krautsou (1):
      drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Andrey Misiurov (1):
      drm/radeon: Bound GPIO I2C table entry count from VBIOS

Andrzej Kacprowski (3):
      accel/ivpu: Read preemption buffer size from boot params
      accel/ivpu: Replace profiling frequency debugfs with test mode bit
      accel/ivpu: Remove sched_mode module parameter

Andy Shevchenko (1):
      drm/amdkfd: Do not use internal implementation of tolower()

Animesh Manna (1):
      drm/i915/cmtg: Disable CMTG after encoder disable in hsw_crtc_disable=
()

Ankit Nautiyal (17):
      drm/i915/display: Add helper to compute link M/N ratio for reuse
      drm/i915/dp_mst: Limit M/N ratio for MST
      drm/i915/dp: Add M/N ratio check for DP link config
      drm/i915/display: Add bits for link_n_extended for DISPLAY >=3D 14
      drm/i915/display_wa: Add support for Wa_14021768792
      drm/i915/display: Implement Wa_14021768792 for BMG DP for
link_m/n ratio > 10
      drm/i915/dp: Extend intel_dp_can_support_m_n() for BMG M/N bypass
      drm/i915/dsc: Fix QP table index calculation for bpp selection
      drm/i915/dsc: Fix the helper range_bpg_offset()
      drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 1=
8
      drm/i915/hdmi: Split the intel_hdmi_dsc_get_bpp()
      drm/i915/dp: Fix FRL BW check for HDMI2.1 DFP
      drm/i915/dp: Add a wrapper to check frl/tmds downstream constraints
      drm/i915/dp: Use the common downstream bw check in compute_bpc
      drm/i915/hdmi: Expose DSC min/max bpp helpers
      drm/i915/hdmi: Add helper to check if DSC chunksize fits the sink lim=
its
      drm/i915/hdmi: Pass pixel clock to DSC slice helper

Anna Maniscalco (2):
      drm/msm: Add an helper to trigger recovery
      drm/msm: preemption aware hangcheck

Anoop Vijay (4):
      drm/xe/sysctrl: Add sysctrl debugfs infrastructure and loopback
test interface
      drm/xe/sysctrl: Add RAS error injection debugfs interface
      drm/xe/sysctrl: Add generic mailbox passthrough debugfs entry
      drm/xe/sysctrl: Add mailbox control state to error messages

Anton Protopopov (1):
      drm/msm/snapshot: Do not keep an error pointer as the atomic state

Apurv Mishra (3):
      drm/amdkfd: Don't reuse a VRAM page that is still referenced
      drm/amdkfd: Force perfmon clock on for profiler PMC requests
      drm/amdkfd: Don't require a VM for the profiler PMC lock

Aravind Iddamsetty (2):
      drm/ras: Add retired-pages node type
      drm/xe: Expose retired VRAM pages via drm-ras

Archit More (4):
      drm/panel: newvision-nv3051d: Propagate init sequence errors to prepa=
re()
      drm/panel: newvision-nv3051d: Use lowercase hex literals
      drm/panel: kingdisplay-kd097d04: Use lowercase hex literals
      drm/panel: leadtek-ltk500hd1829: Use lowercase hex literals

Aric Cyr (3):
      drm/amd/display: Invalidate the DRR shadow after a hardware re-init
      drm/amd/display: move timing_adjust_pending into dc_stream_state
      drm/amd/display: Ensure exit IPS before checking flip status

Arina Kharlamova (1):
      drm/msm/hdmi: Do not put runtime PM in detect_reg() when resume fails

Arnaud Bonnet (2):
      drm/amdgpu: add missing parameter documentation in amdgpu_ttm_map_buf=
fer
      drm/amdgpu: fix function parameter documentation warnings

Arnd Bergmann (2):
      drm: xe: select configfs
      drm/mipi-dbi: hide unused mipi_dbi_dcs_read_commands array

Arpit Saini (1):
      drm/msm/dsi: fix AHB clock staying enabled across suspend

Arunpravin Paneer Selvam (1):
      gpu/buddy: restore two-pass clear/dirty guard for range-biased alloca=
tion

Arvind Yadav (3):
      drm/xe: Rebind BOs evicted before the first LR queue
      drm/xe/svm: Preserve default PAT index when resetting VMA attributes
      drm/xe/irq: Always free requested IRQs on uninstall

Aryan Sinha (3):
      accel: ethosu: Fix kernel-doc for ethosu_gem_cmdstream_create()
      drm/amdgpu: fix kernel-doc in amdgpu_ualink.c
      drm/vkms: Fix kernel-doc parameter and member names

Asad Kamal (11):
      drm/amd/pm: Update smu_v15_0_8 PMFW headers
      drm/amd/pm: Add set_npm_limit function
      drm/amd/pm: Add NPM metrics reads and SetNpmLimit
      drm/amd/pm: Add store npm limit function
      drm/amd/pm: Notify node unload during driver unload
      drm/amd/pm: Report SMU 15.0.8 XGMI bandwidth
      drm/amd/pm: Add a metrics revision attribute ID
      drm/amd/pm: Add a metrics revision for SMU 15.0.8
      drm/amdgpu: Add 13.0.12 & 13.0.15 to TOS reload check
      drm/amd/pm: time SMU metrics caches with ktime
      drm/amd/pm: fix hwmon power1_input above 2147 W

Ashwin Santhosh (4):
      drm/amd/display: Pre-allocate DC state for atomic-context commits
      drm/amd/display: Skip visual confirm color programming when FW owns i=
t
      drm/amd/display: Account for split pipe overlap in alt channel copy s=
ize
      drm/amd/display: Make the Adaptive-Sync SDP line ASIC specific

Asif Ikbal (2):
      dt-bindings: panel-simple-dsi: Add AUO B101UAN01
      drm/panel: simple: Add AUO B101UAN01 panel

Austin Zheng (8):
      drm/amd/display: Expose Generic Function That Can Be Reused
      drm/amd/display: Update Rounding For VM stage groups
      drm/amd/display: Parameterize FCLK/PPT/Temp Read P-State Optimizer
      drm/amd/display: Fix Stage Optimizer Parameter Naming
      drm/amd/display: Read DCN6 SOP constraints from the idle row
      drm/amd/display: Use soc_bb hostvm fraction instead of hardcoded valu=
e
      drm/amd/display: Flip
dml2_core_utils_get_segment_horizontal_contiguous() Inputs
      drm/amd/display: Add effective_number_of_dpp parameter

Aveline Noir (1):
      drm/amdkfd: preserve the byte address when removing retry faults

Avi Weiss (2):
      drm/amd/pm: propagate errors when forcing SMU11 clock levels
      drm/amd/display: Initialize missing TD-LUT programming inputs

Ayush (1):
      drm/amdgpu: fix kernel-doc in amdgpu_gfx.h

Badal Nilawar (25):
      drm/xe/cper: Add CPER reporting entry point for xe_log
      drm/xe/cper: Retrieve the error counter record for CPER reporting
      drm/xe/cper: Initialize Intel-specific CPER header
      drm/xe/cper: Construct CPER record for hardware errors
      drm/xe/cper: Log CPER records for aggregate counter retrieval
      drm/xe/cper: Emit cper record to trace buf
      drm/xe/xe_ras: Report device memory errors using SIGID
      drm/xe/xe_ras: Report core compute errors using SIGID
      drm/xe/xe_ras: Report soc internal errors using SIGID
      drm/xe/xe_ras: Report correctable errors using SIGID
      drm/xe/xe_late_bind_fw: Fix firmware leak on missing manifest entry
      drm/xe/xe_late_bind_fw: Add string mappings of status codes
      drm/xe/xe_late_bind_fw: Convert late bind flag to mask
      drm/xe/xe_late_bind_fw: Add support to load Ocode firmware
      drm/xe/xe_late_bind_fw: Enable late binding support for CRI
      drm/xe/xe_late_bind_fw: Refactor pm flow
      drm/xe/cper: Drop redundant counter argument
      drm/xe/xe_ras: Add support to retrieve info queue data
      drm/xe/cper: Prepare Intel CPER info records
      drm/xe/cper: Add GUIDs for device IDs 6753-6756
      drm/xe: Request cold-reset recovery on AMC thermal trip alert
      drm/xe: Request cold-reset recovery on AMC OOB request alert
      drm/xe: Request cold-reset recovery on AMC CATERR alert
      drm/xe/i2c: Expose AMC alert reason through sysfs
      drm/xe: Request vendor recovery for AMC firmware download alert

Balasubramani Vivekanandan (2):
      drm/xe/cri: Add new PCI ID
      drm/xe/cri: Add new PCI ID

Baran Tuna (1):
      drm/amd/display: Document DM IRQ return values

Bas Nieuwenhuizen (1):
      drm/amdgpu: Check cs flags.

Benjamin Cheng (13):
      drm/amdgpu/userq: actually validate userq BOs
      drm/amdgpu/jpeg_v1_0: allow type4 commands
      drm/amdgpu/jpeg_v2_0: set only IB_RD_VMID to 0
      drm/amdgpu/jpeg_v4_0_3: set only IB_RD_VMID to 0
      drm/amdgpu/jpeg: allow type 4 commands
      drm/amdgpu: wait for tlb flush before freeing BO
      drm/amdgpu/gem: use dma_resv_add_fence directly
      drm/amdkfd: reserve TTM move fences
      drm/amdgpu/gem: reserve fences on the VM root PD
      drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd
      drm/amdgpu/vm: stop using amdgpu_bo_fence
      drm/amdgpu/uvd: stop using amdgpu_bo_fence
      drm/amdgpu/object: get rid of amdgpu_bo_fence

Benjamin Welton (1):
      drm/amdkfd: fix double lock acquisition in set_perfcount

Bob Zhou (1):
      drm/amdgpu: keep the address of cleared PDEs with translate further

Bommu Krishnaiah (3):
      drm/xe/oa: Zero OA buffer at allocation
      drm/xe: Hold a fence reference while waiting for migration
      drm/xe: Centralize migration fence updates

Boyuan Zhang (1):
      drm/amdgpu/psp: Fail on VCN firmware load error

Brajesh Gupta (1):
      drm/imagination: Support for querying Firmware information

Brian Norris (1):
      drm: Discard pm_runtime_put_autosuspend() return values

Burke Cates (1):
      drm/msm/dp: skip the link teardown after a failed enable

Caden Chien (1):
      drm/amdgpu/vpe: align with reg read permission

Calvin Owens (1):
      Revert "drm/amd/display: Allocate DCN32/1 dmub memory to GTT"

Ce Sun (6):
      drm/amdgpu/pm: move smu_feature_init to smu_early_init
      drm/amdgpu/ras: Use MP1 feature status to select fw-managed EEPROM
      drm/amdgpu/ras: Select EEPROM ops based on PSP IP version
      drm/amdgpu: skip RAS error count reset in debug mode
      drm/amdgpu: skip uniras block ECC query in GPU reset path
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is ena=
bled

Chaitanya Kumar Borah (1):
      drm/i915/dip: Write the DIP header last

Chandana G B (1):
      drm/amdgpu: add the new optc_underflow_enable

Changyul Lee (1):
      drm/amdkfd: lock event_mutex while counting events for CRIU

Chaoyi Chen (1):
      MAINTAINERS: accel/rocket: Add rockchip mail list for rocket

Charlene Liu (14):
      drm/amd/display: Fix rotate 90 degrees surface corruption issue
      drm/amd/display: use dmub to notify pme
      drm/amd/display: Do not allow vbios version of dmubfw in the driver
      drm/amd/display: remove hard code min dcfclk for AC.
      drm/amd/display: remove not used code
      drm/amd/display: Extend the IOMMU mismatch workaround to DCN42B
      drm/amd/display: update dcn42b based on dcn42
      drm/amd/display: enable DF C-state vote on DCN42B
      drm/amd/display: Increase the DCN42 DDR5 stutter latency
      drm/amd/display: Keep panel power across link-loss retrain
      drm/amd/display: Keep patched HDMI panels on FRL across detect
      drm/amd/display: Set HDMI bypass earlier
      drm/amd/display: enable dcn42b hubp/dpp pg control from driver side
      drm/amd/display: Correct pg_status check

Chen, Junjia (1):
      drm/xe: Unwrap sync fences before adding them as job dependencies

Chen-Yu Tsai (3):
      drm: Split framebuffer pixel offset calculation from
drm_fb_dma_get_gem_addr()
      drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      drm/sun4i: layers: Fix VI buffer address for clipped offsets

Chenglei Xie (2):
      drm/amdgpu: initialize VF2PF work before it can be cancelled
      drm/amdgpu: abort SPM VF init when the HBM aperture is missing

Chi Hong (1):
      drm/amd/ras: skip RAS TA firmware reload on resume for SR-IOV VFs

Christian K=C3=B6nig (4):
      dma-buf: explicitly forbid exposing pages from get_user_pages()
      drm/amdgpu: fix TLB invalidation fence handling v4
      drm/amdgpu: fix cleared PDE/PTE flag generation
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Christoph Berliner (2):
      drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Christoph Manszewski (2):
      drm/xe/xe_migrate: Fix page tracking in access_memory
      drm/xe/xe_migrate: Align MEM_COPY pitch with destination address

ChunTao (Chun-Tao) Tso (1):
      drm/amd/display: Set Replay frame skip enable DPCD per support

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Colin Ian King (3):
      drm/amd/display: remove extra trailing semicolon from a couple
of statements
      drm/amdgpu: make the read-only const array fw_err_code_msg static
      drm/bridge: tc358767: make read-only array ext_div static const

Cooper Morgan (2):
      drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets
      drm/amd/display: Use FreeSync v3 infopacket for sinks above 255 Hz

Cristian Ciocaltea (23):
      dt-bindings: display: vop2: Add missing reset properties
      drm/rockchip: vop2: Fix resource leak on vop2_enable() error path
      drm/rockchip: vop2: Disable core clocks before dropping runtime
PM reference
      drm/rockchip: vop2: Balance state on atomic_enable() error paths
      drm/rockchip: vop2: Avoid division by zero when computing max_dclk
      drm/rockchip: vop2: Fix VOP2_MAX_DCLK_RATE overflow on 32-bit
      drm/rockchip: vop2: Reset AXI and DCLK to improve robustness
      drm/rockchip: vop2: Consolidate HDMI PHY PLL clock parent switch
      drm/rockchip: vop2: Use TMDS character rate to select DCLK source
      drm/rockchip: vop2: Switch to enum vop_csc_format
      drm/bridge: dw-hdmi-qp: Log resolution and refresh rate in atomic_ena=
ble()
      drm/rockchip: dw_hdmi_qp: Do not mask error code in atomic_check()
      drm/rockchip: dw_hdmi_qp: Support 10-bit YUV422 output format
      drm/rockchip: dw_hdmi_qp: Enable YUV420 output format
      drm/vc4: hdmi: Use common TMDS char rate constants
      drm/vc4: hdmi: Switch to drm_hdmi_mode_needs_scrambling()
      drm/vc4: hdmi: Switch to .force_ctx() connector helper
      drm/vc4: hdmi: Propagate -EDEADLK to the top level
      drm/vc4: hdmi: Convert to drmm_connector_hdmi_init()
      drm/vc4: hdmi: Convert to common HDMI 2.0 scrambling infrastructure
      drm/vc4: hdmi: Clamp CEC clock divider to its register field width
      drm/vc4: hdmi: Bump BCM2835 max pixel clock to 165 MHz
      drm/vc4: hdmi: Defer pixel clock validation to HDMI helpers

Damon Ding (3):
      dt-bindings: display: rockchip: analogix-dp: Add support for RK3568
      drm/bridge: analogix_dp: Add support for RK3568
      drm/rockchip: analogix_dp: Add support for RK3568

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

Daniel Charles (2):
      drm/xe/pm: Apply tile workarounds after PCODE initialization
      drm/xe/cri: Drop force_probe requirement

Daniel Drake (1):
      drm/etnaviv: Add HWDB entry for VIPPico v3

Daniel Phillips (1):
      amdkfd: Fix memory availability double accounting of kfd pinned objec=
ts

Daniel Stone (2):
      drm/panthor: Add neural-engine presence and power bits for v14+
      drm/panthor: Delegate neural power domain to CSF when present

Daniele Ceraolo Spurio (13):
      drm/xe/gsc: Fix NVL-S GSC compatibility number
      drm/xe/guc: Use different error codes for GuC load errors
      drm/xe/uc: Report DMA failure using SIGID
      drm/xe/guc: Report major GuC failures using SIGID
      drm/xe/guc: Report errors that cause a CT shutdown using SIGID
      drm/xe/guc: Define GuC firmware for CRI
      drm/xe/guc: Define GuC firmware for NVL-P
      drm/xe/wopcm: Use the size from HW when excluding the wopcm
range from GGTT
      drm/xe/wopcm: Simplify GuC WOPCM programming
      drm/xe/gsc: Define GSC firmware for NVL-P
      drm/xe/pxp: Enable PXP for NVL-P
      drm/i915/pxp: access the component data under lock when sending
IO messages
      drm/i915/pxp: access the component data under lock when sending
stream messages

Danilo Krummrich (33):
      drm/nova: mark the uAPI header as unstable
      Merge tag 'v7.4-rc1' into drm-rust-next
      Merge tag 'alloc-vec-7.5-rc1' of github.com:Rust-for-Linux/linux
into drm-rust-next
      gpu: nova-core: minor NovaCoreApi cleanup
      gpu: nova-core: use pin-init self-referential support
      rust: task: add safe schedule_timeout() wrapper
      rust: sync: add WaitQueue infrastructure
      rust: sync: convert CondVar and PollCondVar to use WaitQueue
      rust: sync: condvar: use task::schedule_timeout()
      rust: sync: condvar: add non-exclusive freezable waiting
      Merge tag 'waitqueue-7.5-rc1' of
https://git.kernel.org/pub/scm/linux/kernel/git/dakr/linux into
drm-rust-next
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
      Merge tag 'pci-sriov-7.5-rc1' of
git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core
into drm-rust-next
      gpu: nova-core: mm: serialize PRAMIN access
      gpu: nova-core: mm: use shared references to GpuMm
      gpu: nova-core: mm: initialize GpuMm in place
      gpu: nova-core: mm: remove SharedPramin
      drm/tyr: clarify resource lifetime names
      drm/tyr: use pin-init self-referential support
      drm/tyr: use ScopeGuard for firmware loading cleanup
      gpu: nova-core: mm: document fence signalling lock dependencies
      gpu: nova-core: mm: move TLB register access behind the mutex

Dario Binacchi (1):
      drm/bridge: fsl-ldb: return -EPROBE_DEFER if the panel bridge is not =
found

Dariusz Marcinkiewicz (1):
      drm/amdgpu: check amdgpu_vm_ready() in dma-buf move notify

Dave Airlie (33):
      Merge tag 'drm-misc-next-2026-10-23' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-misc-next-2026-10-29' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-misc-next-2026-11-05' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'amd-drm-next-7.5-2026-10-28' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-next
      Merge tag 'drm-xe-next-2026-11-05' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      rust: time: expose as_nanos for clock sources.
      gpu: nova-core: add support for GPU timer block. (v7)
      Merge tag 'drm-xe-next-2026-11-12' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'amd-drm-next-7.5-2026-11-12' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-next
      Merge tag 'drm-misc-next-2026-11-13' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-xe-next-2026-11-19' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'drm-misc-next-2026-11-19' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-intel-next-2026-11-20' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
      Merge tag 'drm-intel-gt-next-2026-11-25' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
      Merge tag 'drm-xe-next-2026-11-26' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'drm-misc-next-2026-11-27' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'amd-drm-next-7.5-2026-11-26' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-next
      Merge tag 'drm-xe-next-2026-12-03' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'mediatek-drm-next-20261203' of
https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux
into drm-next
      Merge tag 'drm-intel-gt-next-2026-12-03' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
      Merge tag 'drm-xe-next-2026-12-04' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'drm-misc-next-2026-12-04' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-intel-next-2026-12-04' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
      Merge tag 'amd-drm-next-7.5-2026-12-04' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-next
      drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      nova-core: only bind to GPUs when explicitly requested
      Merge tag 'drm-rust-next-2026-12-08' of
https://gitlab.freedesktop.org/drm/rust/kernel into drm-next
      BackMerge tag 'v7.4-rc6' into drm-next
      Merge tag 'drm-msm-next-2026-12-08' of
https://gitlab.freedesktop.org/drm/msm into drm-next
      Merge tag 'drm-xe-next-fixes-2026-12-10' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'drm-misc-next-2026-12-12' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'amd-drm-next-7.5-2026-12-18' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-next
      Merge tag 'drm-xe-next-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next

Dave Stevenson (1):
      drm/vc4: hdmi: Remove unused packet_ram_enabled flag

Davey Hughes (2):
      drm/amd/display: Keep FreeSync flip timing across plane resets
      drm/amd/display: Test FreeSync flip timing across plane resets

David Belanger (5):
      drm/amdkfd: add watch_addresses to set_shader_debugger interface
      drm/amdkfd: pass watchpoint addresses to MES for GFX11
      drm/amdkfd: pass watchpoint addresses to MES for GFX12
      drm/amdkfd: Add max_cu_per_engine property
      drm/amdkfd: Add initial GC 13 support

David Francis (6):
      drm/amdkfd: Don't check for vm ready on svm unmap
      drm/amdkfd: Acquire buffers in CRIU queue restore (again)
      drm/amdkfd: Acquire cwsr buffer during CRIU resume
      drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore
      drm/amdkfd: Update mqd 12.1 restore for multi-xcc
      drm/amdkfd: Add checkpoint callbacks for mqd 12.1

David Heidelberg (7):
      dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC
and panel used
      dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      drm/panel: s6e3ha8: Prepare for supporting multiple panels
      drm/panel: s6e3ha8: Correct the polarity logic within
      drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel

David Lechner (2):
      dt-bindings: display: panel: himax,hx8279: add vddp-supply
      drm/panel: himax-hx8279: add the VDDP supply

David Rosca (4):
      drm/amdgpu: Use feedback buffer for VCE destroy message
      drm/amdgpu: Allow multiple VCE create commands with same handle
      drm/amdgpu: Fix VCE buffer size check for DPB and input surface
      drm/amdgpu: Allow VCE SEI command in IB

David Yat Sin (1):
      drm/amdkfd: Bump KFD ioctl version - SVM no access

David Zhang (26):
      accel/amdxdna: Rename NPU3 firmware files
      accel/amdxdna: Remove mmap for doorbell
      accel/amdxdna: Add CERT firmware version support
      accel/amdxdna: Support firmware 6.0
      accel/amdxdna: Add NPU3 classic device support
      accel/amdxdna: Add AIE version query to aie4_get_info
      accel/amdxdna: Add get and set power_mode for AIE4
      accel/amdxdna: Add clock, DPM frequency, and resource info
queries for AIE4
      accel/amdxdna: Add context switch hysteresis with debugfs control
      accel/amdxdna: Refactor AIE4 hardware initialization sequence
      accel/amdxdna: Decouple AIE4 doorbell and MSI-X notify transport hook=
s
      accel/amdxdna: Implement AIE4 kernel queue lifecycle and memory layou=
t
      accel/amdxdna: Prepare for AIE4 command submission
      accel/amdxdna: Move HMM invalidate wait into common GEM code
      accel/amdxdna: Make populate_range common for AIE2 and AIE4
      accel/amdxdna: Implement AIE4 command packet building and submission
      accel/amdxdna: Enable AIE4 firmware logging to DRAM
      accel/amdxdna: Implement AIE4 suspend and resume
      accel/amdxdna: Implement runtime suspend and resume support
      accel/amdxdna: Add NPU10 and NPU11 devices
      accel/amdxdna: Bump driver version to 1.0
      accel/amdxdna: Add AIE4 debug buffer support
      accel/amdxdna: Add AIE4 CERT firmware version query
      accel/amdxdna: Add AIE4 async event buffers
      accel/amdxdna: Add AIE4 context recovery
      accel/amdxdna: Recover hung AIE4 contexts

Dawid Osuchowski (1):
      MAINTAINERS: Add Dawid Osuchowski as Intel VPU maintainer

Deborah Brouwer (6):
      rust: add zerocopy to bindings and uapi
      drm/tyr: safely write GpuInfo to userspace
      rust: uaccess: add UserSliceWriter::clear()
      rust: uaccess: add method to get UserPtr from u64
      drm/tyr: allow userspace buffers to be mismatched
      drm/tyr: clamp va_bits to available bits

Dejan Andjelkovic (2):
      drm/amdgpu: enable IP discovery via PSP mailbox
      drm/amdgpu: add support for FB carveout disablement

Denis Arefev (1):
      drm/imx/dcss: Check return value of drm_mode_config_helper_suspend()

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Detlev Casanova (1):
      drm/bridge: dw-hdmi-qp: Return -EOPNOTSUPP in HDMI audio functions

Dhruv B (2):
      drm/amdkfd: Remove unused code in CRAT initialization
      drm/amdkfd: Add support for discontiguous and CPU-less NUMA topologie=
s

Dibin Moolakadan Subrahmanian (4):
      drm/i915/dmc: Harden DMC firmware payload parsing
      drm/i915/dmc: Add sanity check for DMC load address
      drm/i915/display: avoid logging DC3CO transitions
      drm/i915/dmc_wl: Avoid blocking on delayed wakelock release

Dillon Varone (9):
      drm/amd/display: Improve mandatory pstate optimization and check
      drm/amd/display: set VRR_EN for inactive state
      drm/amd/display: Relax stutter constraints for DRR streams
      drm/amd/display: cleanup tiling and address formats
      drm/amd/display: Enable DRR stutter constraint relaxation on DCN42
      drm/amd/display: Capture more diagnostic register state
      drm/amd/display: Refactor Max VStartup calculations for DCN6
      drm/amd/display: Improve P-state admissability logic
      drm/amd/display: Block CAB notifications per ASIC

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth(=
)

Dmitry Antipov (1):
      drm/amdkfd: simplify kfd_debugfs_hang_hws_write()

Dmitry Baryshkov (46):
      dt-bindings: display: panel: add Truly NT36850 WQHD panel
      drm/panel: add Novatek NT36850 panel driver
      drm/panel: remove the get_timings() callback
      drm/panel: remove the unused struct panel_bridge
      drm/tidss: get the panel type from the embedded bridge
      drm/bridge: lvds-codec: use devm_drm_panel_bridge_add()
      drm/ingenic: use devm_drm_panel_bridge_add()
      drm: mxsfb: use devm_drm_panel_bridge_add()
      drm: rcar-du: use devm_drm_panel_bridge_add()
      drm: rz-du: use devm_drm_panel_bridge_add()
      drm/mcde: use drm_panel_bridge_add()
      drm/pl111: use drm_panel_bridge_add()
      drm/rockchip: lvds: use drm_panel_bridge_add()
      drm/rockchip: rgb: use drm_panel_bridge_add()
      drm/panel: remove the _typed() panel bridge functions
      drm/panel: remove drm_panel.connector_type
      drm/amd/display: embed the writeback encoder in amdgpu_dm_wb_connecto=
r
      drm/komeda: embed the writeback encoder in komeda_wb_connector
      drm/mali: embed the writeback encoder in malidp_drm
      drm: renesas: rcar-du: embed the writeback encoder in rcar_du_crtc
      drm: writeback: drop excess connector initialization functions
      drm: writeback: rename drm_writeback_connector_init_with_encoder()
      drm: writeback: don't destroy the shared writeback properties
      drm: writeback: clean up writeback jobs outside the job_lock
      drm: writeback: clean up writeback connectors in drm_connector_cleanu=
p()
      drm: writeback: drop the drmm writeback cleanup action
      drm/msm/dpu: don't flush a legacy CTL after its interface has stopped
      drm/msm/dp: don't take extra references on multiple plug events
      drm/msm: fail the snapshot init when its worker cannot be created
      drm/msm/mdp5: forget the hardware blocks of a previous bind
      drm/msm: unwind msm_drm_kms_init() on failure
      drm/msm: order the display snapshot sources around its worker
      drm/msm: clean up after a failed msm_kms_init()
      drm/msm: let the kms drivers clean up a failed kms_init()
      drm/msm/mdp5: unwind a failed mdp5_kms_init()
      drm/msm/mdp4: unwind a failed mdp4_kms_init()
      drm/msm/dpu: don't tear down a failed hw_init twice
      drm/msm: tear down only a successfully initialised KMS
      drm/msm/dpu: clean up the self-refresh helpers on teardown
      drm/msm/dpu: unwind a failed dpu_kms_hw_init() step by step
      drm/msm/mdp4: disable the vdd regulator on teardown
      drm/msm: drop the runtime PM flags from the KMS teardown
      drm/msm/dpu: fix the comment on the RGB UBWC plane count
      drm/msm: separate compressed P010 and P030 (TP10)
      drm/msm: move the UBWC plane size calculation out of DPU
      drm/msm: check UBWC framebuffers against their layout

Dmitry Ilvokhin (2):
      drm/i915: switch to __nonnull_args() macro
      drm/gem: Switch to __nonnull_args() macro

Dnyaneshwar Bhadane (13):
      drm/i915/cx0_phy: Fix ARL-S host bridge detection
      drm/xe/log: Add VRAM, PAT, and HWMON DRIVER_HARDWARE components
      drm/xe/ggtt: Report GGTT errors using structured logging
      drm/xe/hwmon: Report errors using structured xe_log API
      drm/xe/mmio: Report BAR mapping errors using structured xe_log API
      drm/xe/memirq: Report errors using structured xe_log API
      drm/xe/reg_sr: Report save-restore errors using structured xe_log API
      drm/xe/pat: Return error from xe_pat_init_early() on unknown platform
      drm/xe/pat: Report missing PAT table using structured xe_log API
      drm/xe/pci: Report unknown GMDID versions using structured xe_log API
      drm/xe/lmtt: Report invalidation errors using structured xe_log API
      drm/xe/vram: Report tile vs device VRAM visibility errors
      drm/xe/vram: Report VRAM errors using structured xe_log API

Dominik Kaszewski (3):
      drm/amd/display: Directly include compiler_attributes.h
      drm/amd/display: Convert update scratch to memory pool
      drm/amd/display: Clarify endianness error

Dominik Kowalski (6):
      drm/amd/display: Rename DPMS to DPMS_v1
      drm/amd/display: Add DPMS-v2 files
      drm/amd/display: Add DPMS-v2 types
      drm/amd/display: Add DPMS-v2 init
      drm/amd/display: Add DPMS-v2 tx init
      drm/amd/display: Implement link_set_dpms_off_v2

Egor Perevoshchikov (1):
      drm/amd/display: Restore PSR-SU guard in power module

Elena Sakhnovitch (1):
      drm/amdgpu/gmc9: add extra type-2 TLB flush for gfx942/gfx950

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

Ellen Pan (1):
      drm/amd/amdgpu: Fix NULL RAS context deref on VF unrecoverable error

Eren =C3=96zen (1):
      drm/amdgpu/gfx9: make room for the SPM VMID write in the compute ring=
s

Erhan Bilgili (3):
      drm/amdgpu: Fix duplicate dependency fence releases
      drm/amdgpu: Report MES ring wait timeouts.
      drm/amdgpu: Fix UserQ slot availability checks

Eric Bernstein (2):
      drm/amd/display: Skip UPSP programming when UPSP regs are absent
      drm/amd/display: Do not read unused HPO stream encoders in hw state l=
og

Eric Huang (2):
      drm/amdkfd: disable queue reset in topology for gfx13
      drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation across engin=
es

Eriksen Xie (1):
      drm/i915/dip: Clear VSC_SELECT before setting it

FUJITA Tomonori (1):
      rust: sync: condvar: use Delta<Jiffy> for timeout and result

Fabio Estevam (1):
      drm/mxsfb: lcdif: Fix use-after-free on unbind

Fabricio Akio (3):
      drm/msm: Report no GPU time for a submit killed by hangcheck
      drm/msm/a5xx: Record per-submission GPU time and cycles
      drm/msm/a5xx: Write CP_RB_WPTR under the ring's preempt_lock

Fan Wu (1):
      drm/xe/i2c: cancel the client work on remove

Fangzhi Zuo (18):
      drm/amd/display: Simplify hdmi_automation debugfs with debugfs_create=
_bool
      drm/amd/display: reject invalid per-mode FreeSync timing
      drm/amd/display: warn on unadvertised modes without scaling
      drm/amd/display: align VRR timing gate with FreeSync module
      drm/amd/display: Poll passive DVI sinks for EDID readiness
      drm/amd/display: Cap DSC bpp for USB4 DP tunnels
      drm/amd/display: refresh cached HDMI FreeSync state
      drm/edid: Parse HDMI 2.2 FRL rates from the SCDS
      drm/amd/display: Accept HDMI 2.2 FRL rates from the sink EDID
      drm/amd/display: Fix unadvertised mode detection
      drm/amd/display: Add debugfs override for HDMI VRR
      drm/amd/display: Correct the forced YCbCr420 comment
      drm/amd/display: Move HDMI FRL Polling Outside dc_lock
      drm/amd/display: Stop HDMI FRL status polling on fini
      drm/amd/display: Enable SST PCON FRL DSC passthrough
      drm/amd/display: VRR Support on Direct MST Sinks
      drm/amd/display: Manage Apple secondary DP links
      drm/amd/display: Disable FEC for 6K tiled displays

Fei Yang (3):
      drm/xe/eu_stall: Don't mark stream enabled if enable fails
      drm/xe/cri: Implement Wa_14028586678
      drm/xe: Serialize migrate ULLS enter against a pending exit

Felix Kuehling (3):
      drm/amdgpu: Change default mtype_local for GFX12.1
      drm/amdkfd: Fix context ID cleanup after failures
      drm/amdkfd: Check ownership of device pages for DMA mapping

Florian Fainelli (1):
      drm/ingenic: Allocate and register the internal bridge separately

Frank Li (1):
      drm: xlnx: zynqmp_disp: use dmaengine_get_copy_align() accessor

Frank Min (19):
      drm/amdgpu: update mem rsv table
      drm/amdgpu: add helper function to get hdp base addr
      drm/amdgpu: use is_sos_alive func for sOS sol on soc v2.0
      drm/amdgpu: add v13_structs.h
      drm/amdgpu: Add sdma v8 ip block
      drm/amdgpu: update mes max sdma pipes
      drm/amdgpu: Add imu v13 ip block v2
      drm/amdgpu: Add gfx v13 ip block
      drm/amdgpu: add mes v13 ip block
      drm/amdgpu: Only suspend/resume VKMS modeset when it is initialized
      drm/amdgpu: add support for gfx 13.0.4
      drm/amdgpu: add lsdma v8 fw loading support
      drm/amdgpu: add lsdma v8 fw query interface
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx13: fix mutex unlock position for ucode loading
      drm/amdgpu: enable uni-mes for gfx13
      drm/amdgpu: skip VM inv eng allocation for schedulerless rings

Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Gabe Teeger (1):
      drm/amd/display: Fix two streams sharing one OTG

Gabriel Abarca (2):
      drm/amd/display: Increase state if dcfclk deep sleep needed exceeds d=
cfclk
      drm/amd/display: Update DCN6 Calcs

Gangliang Xie (1):
      drm/amd/ras: add ras error query support

Gary Guo (1):
      gpu: nova-core: migrate to `kernel::num::casts`

George Shen (6):
      drm/amd/display: Split link_set_dsc_on_stream into encoder and
DSC components
      drm/amd/display: Add new config_dsc hwseq function for dcn60
      drm/amd/display: Program DSC prior to OTG enable starting DCN60
      drm/amd/display: Preserve planes on DPMS-on during DP test link retra=
in
      drm/amd/display: Skip dsc sequence for stream if dpms off
      drm/amd/display: Refactor DP retrain link HW sequence

George Zhang (4):
      drm/amd/display: Don't let HPD IRQ handler take dc_lock in reset
      drm/amd/display: Add otg versions of get_vblank_counter/scanoutpos
      drm/amd/display: Queue vblank control work to sleepable context
      drm/amd/display: Fix KUnit tests for vblank control rework

Guangshuo Li (4):
      drm/amdgpu: Fix potential stale ACP domain on initialization failure
      drm/tegra: gr2d: fix autosuspend cleanup during teardown
      drm/tegra: gr3d: fix autosuspend cleanup during teardown
      drm/tegra: nvdec: fix autosuspend cleanup during teardown

Guillaume La Roque (11):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending plane updates with the flip event
      drm/meson: release canvas slots after stopping scanout
      drm/rect: avoid overflow when clipping distant rectangles
      drm/meson: add a linear RGB overlay on G12A OSD2

Guillaume Tucker (1):
      drm/xe/log: fix documentation title levels

Gustavo Sousa (14):
      drm/xe: Extract override_has_cached_pt()
      Revert "drm/xe/nvlp: Implement Wa_14026539277"
      drm/xe: Add up-to-date implementation for Wa_14026539277
      drm/xe: Bail from adjust_idledly() if in VF mode
      drm/xe: Sync Wa_16023105232 in xe_was to match OOB rule
      drm/xe: Use picosecond as common unit in adjust_idledly()
      drm/xe: Factor out {min,max}_idledly_ps in adjust_idledly()
      drm/xe: Bail from adjust_idledly() if no applicable workaround
      drm/xe: Drop early and redundant workaround checks in adjust_idledly(=
)
      drm/xe: Replace MAXCNT comment with a comment on adjust_idledly()
      drm/xe/guc: Increment regset size for Wa_1607983814 inside hwe loop
      drm/xe/guc: Increment regset size for RING_IDLEDLY workarounds
      drm/xe: Implement Wa_16031259911
      drm/xe/nvlp: Drop force_probe requirement

Gyeyoung Baek (1):
      drm/imagination: Update sgt_offset kerneldoc in pvr_mmu_op_context

Haipeng Lin (1):
      drm/panel-edp: Add LG LP129WT332166 panel

Haitao Xu (2):
      drm/msm: Remove dead gpu_ops parameter from msm_drm_init/uninit
      drm/msm: Consolidate msm_gpu_probe into msm_drv_probe

Hamza Mahfooz (1):
      drm/hyperv: add cursor plane support

Hans Verkuil (3):
      gpu: drm: sti: call cec_notifier_phys_addr_invalidate if no HPD
      gpu: drm: exynos: call cec_notifier_phys_addr_invalidate if no HPD
      gpu: drm: omapdrm: call cec_s_phys_addr only if HPD is present

Hanson Wang (2):
      drm/i915/dsb: Realign GOSUB only for QW slots 6 and 7
      drm/i915/display: Refresh global state after non-atomic sanitization

Haoming Gao (4):
      accel/rocket: Validate BO handle counts on job submission
      accel/rocket: Collect job dependencies before arming
      accel/rocket: Propagate job submission errors
      drm/panthor: Fix overflow in fdinfo engine time conversion

Haoxiang Li (3):
      drm/bridge: ti-sn65dsi86: Fix DSI host node reference leak
      drm/nouveau/iccsense: Free temporary BIOS rail table
      accel/qaic: Free the DBC buffer on management transfer errors

Harish Kasiviswanathan (3):
      drm/amdgpu: Don't hardcode hqd registers list size
      drm/amdkfd: fix NULL deref in SDMA HQD debugfs dump on GC 12.1
      drm/amdgpu: ratelimit doorbell_bo errors

Harkirat Gill (1):
      drm/amdgpu: re-enable GFXOFF for compute on GFX12

Harry VanZyllDeJong (2):
      drm/amd/display: Honor the Replay stream regeneration wait event
      drm/amd/display: Reject Replay activation on an inactive link

Harry Wentland (3):
      drm/amd/display: Add RGBA8888 surface pixel format support
      drm/amd/display: Fix DCE crossbar for RGBA8888 surface format
      drm/amd/display: cover gamma 2.4 and 2.6 on the wide curve

Hawking Zhang (22):
      drm/amdgpu/gfx_v12_0: Remove legacy CP programming
      drm/amdgpu: Add common NBIO doorbell entry helpers
      drm/amdgpu: Add nbio v6_3_2 doorbell layout
      drm/amdgpu: Use common doorbell helpers in nbio v6_3_2
      drm/amdgpu: Add nbio v4_3 doorbell layout
      drm/amdgpu: Use common doorbell helpers in nbio v4_3
      drm/amdgpu: Support doorbell range programming through smn
      drm/amdgpu: Use common doorbell helpers in nbio v7_9
      drm/amdgpu: Use common doorbell helpers in nbio v7_11_5
      drm/amdgpu: Add nbif v4_10_0 ip headers
      drm/amdgpu: Add nbio v7_11_4 support
      drm/amdgpu: Drop nbio v7_11_x support from nbif v6_3_1
      drm/amdgpu: Use common doorbell helpers in nbio v7_11_4
      drm/amdgpu: Use common doorbell helpers in nbif v6_3_1
      drm/amdgpu: Add gc v13_0_1 ip headers v6
      drm/amdgpu: Add gfxhub v13_0 support
      drm/amdgpu: Add gmc v13_0 support
      drm/amdgpu/discovery: Add gmc v13_0 ip block
      drm/amdgpu: Add soc v2_0 support
      drm/amdgpu/discovery: Add soc v2_0 common ip block
      drm/amdgpu: Add gfx v13_0_1 irqsrc header
      drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout

Helen Koike (1):
      drm/xe/lrc: Restore CTX_CS_INDIRECT_CTX_OFFSET programming for pre-Xe=
2

Hemalatha Pinnamreddy (1):
      drm/amd/display: Fix aux timeout callback across engines

Hemanth Selam (1):
      drm: fix typos in comments

Heng Zhou (1):
      drm/amdkfd: fix lost wakeup in interrupt drain on debugged process ex=
it

Henry Martin (1):
      drm/amdkfd: fix doorbell allocation race creating duplicate allocatio=
ns

Himal Prasad Ghimiray (5):
      drm/xe/pcode: Add MEMORY_CONFIG mailbox definitions
      drm/xe: Rename xe_vram_freq to xe_vram_config
      drm/xe: Expose CRI maximum memory frequency and bandwidth in sysfs
      drm/xe/guc: Scale suspend wait timeout with preempt timeout
      drm/xe/cri: Increase default CCS preempt timeout to 7.5s

Hongyan Xu (1):
      drm/amdkfd: fix use-after-free in create_process() error path

Horatio Zhang (1):
      drm/amdgpu: skip the PASID TLB fence for the UALink NPA VM

Hsieh Hung-En (7):
      drm/panel: feiyang-fy07024di26a30d: Fix prepare error cleanup
      drm/panel: raydium-rm68200: Fix prepare error cleanup
      drm/panel: feiyang-fy07024di26a30d: Use mipi_dsi_*_multi() functions
      drm/panel: raydium-rm68200: Use mipi_dsi_*_multi() functions
      drm/panel: raydium-rm68200: Use lowercase hex literals
      drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
      drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions

Hugo Sales (20):
      drm/amd/display: Fall back to the native mode, not the first, on eDP/=
LVDS
      drm/amd/display: Add KUnit tests for the eDP/LVDS native mode fallbac=
k
      drm/amdgpu: Clamp the ATIF backlight curve to its 99 points
      drm/client: Don't print a NULL firmware config mode
      drm/amd/display: Take every stream out of self-refresh before a modes=
et
      drm/amd/display: Add the AUX backlight minimum once on the custom cur=
ve
      drm/amd/display: Drop the unused min argument of
convert_custom_brightness()
      drm/amd/display: Add a KUnit test for the custom curve minimum
      drm/amd/display: Interpolate between backlight LUT entries
      drm/amd/display: Interpolate when reading PWM back as a percentage
      drm/amd/display: Hold the VRR vblank reference only on active CRTCs
      drm/amd/display: Add helpers to check PSR and Replay events
      drm/amd/display: Leave self-refresh before an ABM level update
      drm/amd/display: Send a changed ABM level once per commit
      drm/amd/display: Render the panel power savings kernel-doc
      drm/amd/display: Add the CRTC's planes when the ABM level changes
      drm/amd/display: Don't force a modeset when the ABM level changes
      drm/amd/display: Give the panel_power_savings store tests a full pipe
      drm/amd/display: Commit panel_power_savings writes from the kernel
      drm/amd/display: Test panel_power_savings commits

Hung-Chun Tseng (1):
      dma-buf: fix stale return value documentation for dma_buf_set_name()

Ian Rogers (6):
      drm/amdgpu: initialize r in amdgpu_vm_bo_update()
      drm/amdgpu: initialize r in amdgpu_ttm_clear_buffer()
      drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
      drm/nouveau: Fix error cleanup in nouveau_connector_create() default =
case
      drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20x
      drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check

Icenowy Zheng (3):
      dt-bindings: vendor-prefixes: add Shenzhen Mingjun Optoelectronics
      dt-bindings: ili9881c: add compatible string for Mingjun MJ070BI30IA2
      drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2

Igor Velkov (1):
      drm/panfrost: Enable GPU_PM_RT for RK3399

Ilya Bakoulin (7):
      drm/amd/display: Fix HDMI FRL FFE compliance test
      drm/amd/display: Adjust HDMI FRL LT timeout
      drm/amd/display: Adjust DSC slice calc. policy
      drm/amd/display: Expand DSCCLK support check
      drm/amd/display: Fix FFE test automation link rate change
      drm/amd/display: Account for downspread and DFS in clock validation
      drm/amd/display: Fix HDMI FRL no_timeout behavior

Ilya Shidlovskiy (3):
      drm/amd/display: dcn32: rebuild WM range table when memclk states cha=
nge
      drm/amd/pm: smu13.0.0: refresh the UCLK DPM table after an OD_MCLK ch=
ange
      drm/amd: let DC re-read UCLK DPM levels after an OD_MCLK change

Imre Deak (6):
      drm/i915/dp_aux: Take the TypeC port lock after the PPS lock
      drm/i915/pps: Hold a TypeC link reference for PPS VDD
      drm/i915/pps: Reset PPS state after TypeC port init on resume
      drm/i915/ptl+: Add TypeC HPD pin selection for port B
      drm/i915/mtl+: Use PHY type to identify TypeC ports in PLL ID lookup
      drm/i915/ptl+: Fix TypeC detection for eDP on port B

Ingyu Jang (1):
      drm/amd/pm: remove dead code in
smu7_patch_dependency_tables_with_leakage()

Ishu Brar (9):
      dt-bindings: display: panel: Add Samsung AMS644VK04
      drm/panel: Add Samsung AMS644VK04 panel driver
      drm/msm/a6xx: Protect the 0x1c800-0x1e7ff GMU range on A620 and A650
      dt-bindings: display/msm: dsi-controller-main: Add SM7250
      dt-bindings: display/msm: dpu: Document SM7250
      dt-bindings: display/msm: dp-controller: Add SM7250
      dt-bindings: display/msm: Add SM7250 MDSS
      drm/msm/dpu: Add SM7250 support
      drm/msm: mdss: Add SM7250 support

Ivan Lipski (16):
      drm/amd/display: fix NULL dc deref in hpd_init KUnit tests
      drm/amd/display: Re-init cursor offload to dmub after resume
      drm/amd/display: Use DCN6 driver_if for PPCLK_e enum
      drm/amd/display: Configure alternate-channel apertures
      drm/amd/display: Fix __udivdi3 link error in DCN6 DML2
      drm/amd/display: Initialize DMUB LSDMA ring buffer
      drm/amd/display: Enable HDCP on DCN6
      drm/amd/display: Use expanded DMUB-provided SoC BB and IP caps
      drm/amd/display: Limit VRAM aperture retrieval to DCN6
      drm/amd/display: Fix G7 P-state aperture addresses
      drm/amd/display: Set stream min/max refresh from VRR config
      drm/amd/display: Expose per-CRTC pstate method in connector debugfs
      drm/amd/display: Derive DCN6 DSCCLK range from DISPCLK
      drm/amd/display: Read max LSDMA BW from DMU
      drm/amd/display: Revoke alternate channel P-State before pipe teardow=
n
      drm/amd/display: Force disable DCN6 DPP cursor on plane reset

Ivan Tverdokhleb (2):
      rust: gpu: buddy: store the allocator inside the Mutex
      gpu: nova-core: firmware: use ENODATA for empty TLV values

Jackie Liu (1):
      drm/amd/display: Fix logger leak on perf trace allocation failure

Jagmeet Randhawa (2):
      drm/xe/guc: Fix race around q->guc->suspend_pending access
      drm/xe/guc: Do not attribute a TDR disable to a pending suspend

Jakov Novak (1):
      drm/drm_exec: fix kernel-doc string in drm_exec_retry

James Lin (4):
      drm/amd/display: commit validated target when minimal transition
cannot be built
      drm/amd/display: Guard connector I2C transfer without DDC pin
      drm/amd/display: cast clamped rate conversion
      drm/amd/display: Allow disabling CRC capture when the stream is gone

Jan Maslak (2):
      drm/xe/xe_migrate: Optimize unaligned access_memory copies
      drm/xe/tests: Add xe_migrate_access_memory subtest

Jani Nikula (38):
      drm/{i915, xe}: make intel_dmc_suspend() part of display
suspend/shutdown calls
      drm/i915/display: fix a few i915_reg_t usages that have crept back
      drm/dp: pass struct drm_printer to drm_dp_downstream_debug()
      drm/dp: prefer drm_printf_indent() over inline \t
      drm/i915/debugfs: pass struct drm_printer to intel_plane_info()
      drm/i915/debugfs: pass struct drm_printer to crtc_updates_info()
      drm/i915/debugfs: convert crtc_updates_info() to use drm_printf_inden=
t()
      drm/i915/debugfs: pass struct drm_printer to intel_scaler_info()
      drm/i915/debugfs: pass struct drm_printer to intel_encoder_info()
      drm/i915/debugfs: pass struct drm_printer to intel_crtc_info()
      drm/i915/debugfs: pass struct drm_printer to intel_{dp, dp_mst,
hdmi}_info()
      drm/i915/debugfs: pass struct drm_printer to intel_hdcp_info()
      drm/i915/debugfs: refactor intel_seq_print_mode() into intel_print_mo=
de()
      drm/i915/debugfs: pass struct drm_printer to intel_connector_info()
      drm/i915/debugfs: prefer drm_printf_indent() over inline \t
      Merge drm/drm-next into drm-intel-next
      drm/i915/display: add and use INTEL_REG_INVALID macro
      drm/i915/de: prefer intel_reg_offset() over i915_mmio_reg_offset()
      drm/i915/fb: move intel_dumb_fb_max_stride() to intel_fb.[ch]
      drm/i915: drop unnecessary display/ includes
      drm/i915: move FBC_RT_BASE register macros to intel_gt_regs.h
      drm/i915/gvt: rename kvmgt.c to kvmgt_module.c
      drm/i915/gvt: Descend to GVT Makefile through kbuild, not include
      drm/i915: use local __VLV_DISPLAY_BASE for i915 registers
      drm/i915/uncore: abstract intel_uncore_fw_domains_show()
      drm/i915/uncore: hide uncore forcewake iterators
      drm/i915/sbi: add and use intel_sbi_rmw()
      drm/i915/backlight: move struct intel_panel_bl_funcs to intel_backlig=
ht.h
      drm/xe/compat: remove leftover intel_uncore_arm_unclaimed_mmio_detect=
ion()
      drm/xe: remove unused fake uncore lock
      drm/i915/gmbus: move debugfs stuff at the end of the file
      drm/i915/gmbus: pass struct i2c_adapter to debugfs functions
      drm/i915/gmbus: remove and open-code intel_gmbus_is_adapter()
      drm/i915/gmbus: deduplicate setting force bit-banging
      drm/i915/display: don't be cute about printing enabling/disabling
      drm/i915/display: use str_enable_disable() more
      MAINTAINERS: Change drm/i915 and Intel display maintainership
      CREDITS: Add Jani Nikula

Janne Grunau (1):
      rust: drm: gem: shmem: Drop unused unsafe for vm_ops assignment

Jason Gunthorpe (1):
      treewide: Rename dma_buf_(un)map_attachment() to dma_buf_(un)map_sgt(=
)

Jay Cornwall (2):
      drm/amdkfd: Scope VOP3PX trap workaround to revision 0
      drm/amdkfd: gfx12.1 trap handler LDS store ack workaround

Jean-Francois Bobier (3):
      drm/msm/dp: don't gate link-training fallback on the
controller's HPD block
      drm/msm/dp: don't log an expected link-training fallback as errors
      drm/msm/dp: validate modes against the trained link, not the sink's c=
laim

Jeff Johnson (1):
      drm/amd/display: use include guards instead of #pragma once in
Core 2 headers

Jernej Skrabec (8):
      drm/sun4i: Add support for DE33 CSC
      drm/sun4i: vi_layer: Limit formats for DE33
      drm/sun4i: dw-hdmi: Deinit PHY in bind error path
      drm/sun4i: Reject fractional source coordinates without scaler
      dt-bindings: display: allwinner: Add DE33 planes
      drm/sun4i: Add DE33 shared plane driver
      dt-bindings: display: allwinner: Split H616 DE33 layer reg space
      drm/sun4i: Switch DE33 to split plane bindings

Jesse Casco (3):
      drm/msm/dp: carry the eDP rate-set selection into the link parameters
      drm/msm/dp: stop the rate-set fallback at the lowest table entry
      drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7

Jesse Zhang (57):
      drm/amdgpu: wake the GPU for INFO queries that access the hardware
      drm/amdgpu/userq: reject imported dma-bufs as WPTR BO
      drm/amdgpu: fix the error path in amdgpu_vm_pt_alloc()
      drm/amdgpu: don't drop the runtime PM reference twice in amdgpu_gpr
      drm/amdgpu: free the userptr ranges when a CS fails after parser_bos
      drm/amdgpu: report the BO alignment in bytes in GEM_LIST_HANDLES
      drm/amdgpu: keep the eviction fence until the last handle is closed
      drm/amdgpu: reject unknown GEM_METADATA ops
      drm/amdgpu: return copy errors from AMDGPU_INFO_UQ_FW_AREAS
      drm/amdgpu: reject ANONONLY userptrs that span multiple VMAs
      drm/amdkfd: don't drop an SVM CWSR reference that was never taken
      drm/amdgpu: keep PRT mappings off the VM state lists again
      drm/amdgpu: reject CS chunks too large for kvmalloc()
      drm/amdkfd: split vram_pages of SVM ranges prefetched without a
GPU mapping
      drm/amdkfd: send SMI process and VM fault events only to allowed clie=
nts
      drm/amdgpu: don't wait for the SPM VMID's jobs under the VMID manager=
 lock
      drm/amdgpu: drop the gang leader reference when freeing gang jobs
      drm/amdkfd: evict the queues only once for CRIU PROCESS_INFO
      drm/amdgpu/gfx12: flush the scratch register write in the ring test
      drm/amdgpu/gfx6: flush the scratch register write in the ring and IB =
tests
      drm/amdgpu: sign extend the addresses GEM_OP(GET_MAPPING_INFO) return=
s
      drm/amdgpu: parse CS IBs at the BO offset their VA mapping starts at
      drm/amdgpu: keep the CS user fence BO in GTT
      drm/amdkfd: use the queue's process info for the WPTR BO eviction fen=
ce
      drm/amdgpu/gfx7: flush the scratch register write in the ring and IB =
tests
      drm/amdgpu/gfx8: flush the scratch register write in the ring test
      drm/amdgpu/gfx9: flush the scratch register write in the ring test
      drm/amdgpu/gfx10: flush the scratch register write in the ring test
      drm/amdgpu/gfx11: flush the scratch register write in the ring test
      drm/amdgpu/userq: validate the moved individual BOs on restore
      drm/amdgpu/mes: wake the GPU before toggling mes_dbgext from debugfs
      drm/amdgpu/gfx12: disallow GFXOFF while updating the SPM VMID
      drm/amdgpu/gfx11: program the SPM VMID once the RLC runs
      drm/amdgpu/gfx12: program the SPM VMID once the RLC runs
      drm/amdgpu: drop the dma-buf reference when a KFD import fails
      drm/amdgpu: unlock the VM and BO when attaching a KFD BO fails
      drm/amdgpu: rewrite all PTEs of the BOs after a VM reset
      drm/amdgpu: don't walk the CS chunks when allocating them failed
      drm/amdgpu: don't drop the gang dependency fence twice
      drm/amdgpu/mes: initialize the dbgext work before it can be cancelled
      drm/amdkfd: skip GPUs without a VM when checkpointing the BO mappings
      drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()
      drm/amdgpu: release the IMU firmware with the other GFX microcode
      drm/amdkfd: don't check the HMM range when getting its pages failed
      drm/amdgpu/gfx11: enable the GFX pipe reset with new enough CP firmwa=
re
      drm/amdkfd: keep the DMA addresses of a range intact if splitting fai=
ls
      drm/amdgpu/gfx12: enable the GFX pipe reset with new enough CP firmwa=
re
      drm/amdgpu: don't take a per VM kernel BO for a page table
      drm/amdkfd: don't keep the debugger pointer when DBG_TRAP_ENABLE fail=
s
      drm/amdkfd: return the memory violation data to the debugger
      drm/amdgpu: unlink userptr bo_vas under the notifier_lock
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdkfd: only fence and flush the devices whose queues got suspend=
ed
      drm/amdgpu: enable traps for compute user queues with an L2 trap
handler on GFX 11.0.x
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Jesus Narvaez (1):
      drm/xe/guc: Handle GuC semaphore instruction field check error

Jiahao Li (2):
      drm/amd/amdgpu: Use RSMU index and data pair in nbio_v6_3_2
get_pcie_index/data_offset()
      Revert "drm/amd/amdgpu: Use RSMU index and data pair in
nbio_v6_3_2 get_pcie_index/data_offset()"

Jiale Yao (1):
      drm/amdkfd: validate SRAT subtables before parsing

Jiaming Fan (4):
      drm/radeon: only unregister the ATPX handler if we registered it
      drm/amdgpu: only unregister the ATPX handler if we registered it
      drm/amdgpu: undo module init in reverse order in module exit
      drm/amdgpu: unwind module init on failure

Jiawen Liu (1):
      drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM setup fails

Jing Zhou (1):
      drm/amd/display: Seed boot clocks to avoid lowering pre-OS display cl=
ocks

Jiwoo Kim (2):
      drm/msm: Wait for VM_BIND jobs in msm_gem_vm_close()
      drm/msm: Put the VM_BIND queue last when freeing a VM_BIND job

Jocelyn Falempe (1):
      drm/log: Add an automatic integer scaling

Joe Perches (1):
      MAINTAINERS: DRM DRIVERS AND MISC GPU PATCHES

Johan Hovold (2):
      drm/panel-simple: take i2c adapter module reference
      drm/imx/tve: take i2c adapter module reference

John Fisher (1):
      drm/amdgpu: wait for pending page table updates before switching
a VM to CPU updates

John Harrison (2):
      drm/amd/display: Fix some memory lifetime issues in KUnit tests
      drm/amd/display: Fix use-after-free in dm_test_hpd_rx_offload_work_ms=
g_rdy

John Hubbard (34):
      gpu: nova-core: regs: add msgq v2 BAR0 register declarations
      gpu: nova-core: gsp: cmdq: ring the GSP doorbell from the queue memor=
y
      gpu: nova-core: gsp: cmdq: compute the queue regions from a
count and a slot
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
      gpu: nova-core: firmware: tlv: add method to load the file
referenced by a TLV
      gpu: nova-core: gsp: logbuffer: add LogBuffers::init_arguments()
      gpu: nova-core: gsp: logbuffer: make LogBuffer generic over its size
      gpu: nova-core: gsp: logbuffer: add RetainedLogBuffers::is_empty()
      gpu: nova-core: gsp: logbuffer: add LIBOS3 log buffers and state
monitor buffer
      gpu: nova-core: falcon: factor out the wait for the GSP suspend
      gpu: nova-core: gsp: factor out the core resume
      gpu: nova-core: gsp: fix resume_gsp_rm()'s error messages
      gpu: nova-core: falcon: select the BAR2 engine ID for DMA transfers
      gpu: nova-core: gsp: add the r000 load-and-execute HS binary handler
      gpu: nova-core: gsp: add the r000 load-and-execute bootloader handler
      gpu: nova-core: gsp: add the load-and-execute event dispatcher

John Madieu (1):
      drm: renesas: rzg2l_mipi_dsi: Remove redundant driver data assignment

Jonathan Fouquart (1):
      drm/nouveau/fb/ramnv50: Fixed DDR2 reclocking on NV50 architectures

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Joonhoe Kim (1):
      drm/msm/dpu: add the SSPP rec0/rec1 blocks to the snapshot

Joonkyo Jung (1):
      drm/msm/submit: make fence_id u32 and split idr error handling

Jose Maria Casanova Crespo (1):
      drm/v3d: Count released supergroup IDs as CSD progress on V3D 7.x

Jose Nieto (1):
      drm/meson: plane: add pixel blend mode property

Joshua Horne (1):
      drm/amd/pm: send smu8 sclk level indices, not the level mask

Jouni H=C3=B6gander (14):
      drm/i915/psr: Clear selective fetch area when duplicating plane state
      drm/i915/display: Add enabled pipe planes into state for selective fe=
tch
      drm/i915/psr: Disable linked plane sel fetch as well
      drm/i915/psr: Fix SFF and CFF CTL register bit definitions
      drm/i915/psr: Skip sel fetch support check for invisible planes
      drm/i915/psr: Don't write 0 size area into plane sel fetch area regis=
ters
      drm/i915/psr: Remove drm_info_once on failed selective fetch area
      drm/i915/psr: Don't clip plane state destination rectangle
      drm/i915/psr: Flush on cursor update also when not using Selective Fe=
tch
      drm/i915/psr: Re-arm PSR after flush
      drm/i915/psr: Clear CFF state on flip flush
      drm/i915/display: Flush the fbdev frontbuffer
      drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk
      drm/i915/alpm: Track the configured transcoder lifetime

Jozef Wludzik (3):
      accel/ivpu: Avoid taking the context lock when unmapping pages
      accel/ivpu: Separate VA allocator locking from page-table locking
      accel/ivpu: Shorten bo_list_lock hold time in BO free

Julian Braha (2):
      drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c
      drm/amd/display: cleanup dead link_hwss_hpo_frl.c

Julius Bairaktaris (1):
      drm/msm: Keep objects of queued VM_BIND unmaps busy

Kaier Hsueh (1):
      drm/amd/display: YUV422 Semi-Planar Images Show Color Blurring
at Color Boundaries

Kanala Ramalingeswara Reddy (2):
      drm/amdgpu:smu: Update stapm_power_limit values in gpu_metrics for SM=
U14
      drm/amdgpu: use supported SMU clock messages on SMU 15.0.0

Karen Chen (1):
      drm/amd/display: fix hubbub read state logging

Karl Mehltretter (2):
      udmabuf: respect the device's maximum segment size
      drm/imagination: Fix PowerVR UAPI constant references in kernel-doc

Karol Wachowski (2):
      accel/ivpu: Limit SSIDs to 128 on all generations
      accel/ivpu: Allocate a scatterlist per userptr dma-buf mapping

Karthi Kandasamy (1):
      drm/amd/display: Do full link training during HDR/SDR seamless switch

Karthik Poosa (29):
      drm/xe/hwmon: Fix pcode power limit handling
      drm/xe/hwmon: Decode mailbox temperature as sign-magnitude
      drm/xe/hwmon: Fix thermal sensor data handling
      drm/xe/hwmon: Add helpers to validate thermal sensor readings
      drm/xe/hwmon: Handle unavailable memory controller sensors
      drm/xe/hwmon: Detect unavailable PCIe thermal sensors
      drm/xe/hwmon: Consolidate temperature sensor availability checks
      drm/xe/hwmon: Cache temperature availability to reduce probe time
      drm/xe/hwmon: use CRI-specific package and VRAM temperature registers
      drm/xe/hwmon: Add platform-aware VRAM thermal channel support
      drm/xe/hwmon: Decode CRI temperature registers as IEEE-754
      drm/xe/hwmon: Update memory controller temperature offset for CRI
      drm/xe/hwmon: add PCIe temperature support for CRI
      drm/xe/hwmon: Simplify temperature channels config
      drm/xe: Validate thermal sensor count before reads
      drm/xe/hwmon: Propagate all hardware read errors
      drm/xe/hwmon: Improve mailbox power limit init and visibility
      drm/xe/hwmon: Expose powerX_cap_max
      drm/xe/hwmon: Rename has_fan_control to has_fan
      drm/xe/hwmon: Initialize fan-control backend and table cache
      drm/xe/hwmon: Expose fanN_max
      drm/xe/pcode: Add ordered write batch helper
      drm/xe/hwmon: Expose pwm[1-3]
      drm/xe/hwmon: Expose pwm[1-3]_enable
      drm/xe/hwmon: Enable fan curve control support
      drm/xe: Expose tjmax_fan_control_enable device sysfs
      drm/xe/hwmon: Restore fan user tables after resume
      drm/xe/hwmon: Refresh fan data after late binding
      drm/xe/hwmon: Add kernel-doc for fan control

Karthik Sarvan (2):
      drm/vkms: Add DRM_FORMAT_XBGR8888 support to writeback
      drm/vkms: Set preferred_depth to 24 for XRGB8888 default

Karunika Choo (9):
      drm/panthor: Ignore -EOPNOTSUPP for shader-present nvmem lookup
      drm/panthor: Rename neural accelerator feature macro to NX
      drm/panthor: Move register access helpers out of panthor_device.h
      drm/panthor: Parse and store GPU_ID fields
      drm/panthor: Move register base offsets to the HW description
      drm/panthor: Derive MMU AS register addresses from base and stride
      drm/panthor: Skip devfreq when explicitly disabled
      dt-bindings: gpu: mali-gen5-am: Add Mali 5th-Gen AM schema
      drm/panthor: Add Mali v15 hardware support

Keita Morisaki (1):
      drm/amd/display: Fix swap in median3() for DSC rate control

Kenneth Feng (2):
      drm/amd/pm: add zero fan stop temperature support on smu 14.0.2
      drm/amd/pm:restate all customized OD features on every table
upload for smu 13.0.0/smu 14.0.2

Kent Russell (6):
      drm/amdgpu: Add log when register access is blocked in PTL
      drm/amdgpu: Ensure that harvest information gets set
      drm/amdgpu: Run shader cleaner on all XCCs on faults
      drm/amdgpu: Fix fault shader cleaner on MI3
      drm/amdgpu: Fix fault cleaner race condition
      drm/amdgpu: Disable XNACK retry on GFX12.1

Kevin Wang (12):
      drm/amd/pm: mark the current DPM clock level active
      drm/amd/pm: align smu 13.0.7 activity-monitor power profile output
      drm/amd/pm: reapply umd profile state after recovery
      drm/amd/pm: report smu energy accumulator updates
      drm/amd/pm: preserve committed OD features for SMU 13.0.0/13.0.7
      drm/amd/pm: preserve committed OD features for SMU 14.0.2
      drm/amd/pm: unwind init failures for SWSMU
      drm/amd/pm: populate unique ID for smu 13.0.7
      drm/amdgpu: add spirom dump support for asp 15.0.3
      drm/amdgpu: enable ifwi upload support on psp 15.0.3
      drm/amdgpu: enable mgcg/cgcg/cgls for gfx 13
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Khaled Almahallawy (1):
      drm/display: Increase DP_RECEIVER_CAP_SIZE from 15 to 16 bytes

Konrad Dybcio (2):
      drm/msm/a6xx: Polish up the IFPC counter enable
      drm/msm/adreno: Register GPU debugfs only on the primary minor

Krzysztof Karas (7):
      drm/i915/gt: Do not destroy uninitialized timer
      drm/i915/shmem: Validate max_segment
      drm/i915/gem: Count mapped pages in a folio
      drm/i915/gem: Free sg table on failure to acquire second folio
      drm/i915/gem: Pull out size validation into a separate function
      drm/i915/gem: Read and shrink memory in a separate function
      drm/i915/gem: Remove iterator and use while loop

Krzysztof Kozlowski (2):
      dt-bindings: display: panel: Make DSI panels port optional
      dt-bindings: display/msm: qcom, sa8775p-mdss: Remove bouncing Mahadev=
an

Kumar, Sachin (1):
      drm/xe/uc: Add missing HuC firmware entry for Alderlake-N

Kylie C (1):
      drm/amd/display: Don't select zero V_TOTAL_MIN/MAX on seamless boot

Lancelot SIX (4):
      drm/amdkfd: Add CWSR trap handler for GFX13
      drm/amdgpu: Add pci_domain to struct kfd_dbg_device_info_entry
      drm/amdkfd: fix gfx12.1 trap handler restore barrier
      drm/amdkfd: gfx12.1 trap handler skip unallocated named barriers

Lang Yu (1):
      drm/amdkfd: Add a helper to handle IP version specific client id

Laurentiu Palcu (4):
      dt-bindings: display: fsl,ldb: Add i.MX94 LDB
      drm/bridge: fsl-ldb: Add support for i.MX94
      drm/bridge: fsl-ldb: Remove panel naming and use scoped
device_node cleanup
      dt-bindings: display: imx: Add i.MX94 DCIF

Leander Kieweg (2):
      dt-bindings: display: Add GlandaGPU binding
      drm/glanda: Add initial DRM driver for GlandaGPU

Leandro Ribeiro (12):
      drm/vkms: rename VKMS_LUT_SIZE to VKMS_GAMMA_LUT_SIZE
      drm/vkms: properly compute gamma LUT size in vkms_atomic_check()
      drm/vkms: allow color curve LUTs to have different sizes
      drm/vkms: remove TEST_LUT_SIZE
      drm/vkms: remove linear_eotf
      drm/vkms: improve the way in which we access LUT member
      drm/vkms: rename struct vkms_color_lut::base to y
      drm/vkms: rename get_lut_index() to get_uniform_lut_index()
      drm/vkms: add support to non-uniform LUT for internal color curves
      drm/vkms: test sRGB and inverse sRGB LUTs using more samples
      drm/vkms: add script to create optimized LUTs for color curves
      drm/vkms: replace uniform sRGB LUT and its inverse with optimal ones

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Leo Chen (2):
      drm/amd/display: Disable HUBP/DPP power gating on DCN42
      drm/amd/display: Re-enable HUBP/DPP Driver PG on DCN42

Leo Liu (1):
      drm/amdgpu: cancel idle work in hw_init failure paths for vcn/uvd/vce=
/jpeg

Leon Huang (1):
      drm/amd/display: Add AS-SDP V3 support for VESA PR

Leonhard Hesse (1):
      drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz

Lijo Lazar (4):
      drm/amdgpu: Add missing firmware declarations
      drm/amdgpu: Allow cancelling a requested NPS mode
      drm/amdgpu: Fetch TOS version in PSP v15.0.8
      drm/amdgpu: Add CWSR and second-level trap handler infrastructure

Likun Gao (1):
      drm/amdgpu: add new sdma pkt header

Lin Huiyi (1):
      drm/amdgpu: Unwind UALink peer GART mappings on sw_init failure

Linus Walleij (3):
      dt-bindings: display: panel: samsung,s6e63m0: Describe ESD interrupt
      dt-bindings: display: ste,mcde: Deprecate EPOD supply
      drm/mcde: Use power domain for display power

Liviu Dudau (1):
      drm/panthor: Add more reviewers

Lizhi Hou (10):
      accel/amdxdna: Serialize HMM range faults on one umap
      accel/amdxdna: Remap BO pages instead of using vm_insert_pages
      accel/amdxdna: Use vma->vm_mm consistently in amdxdna_hmm_register()
      accel/amdxdna: Destroy the context when hwctx restart fails
      accel/amdxdna: Detect a driver command without firmware response
      accel/amdxdna: Abort jobs when the firmware context is gone
      accel/amdxdna: Reject zero length user buffer entry
      accel/amdxdna: Drop dma-buf wrapping for ubuf
      accel/amdxdna: Use mmput_async() in the job run error path
      accel/amdxdna: Downgrade user triggered error messages to debug

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Louis Chauvet (9):
      drm/vkms: Explicitly display connector status
      drm/vkms: Add new lines for configfs attributes
      Documentation: ABI: vkms: Add current VKMS ABI documentation
      drm/vkms: Reset config->dev when the device creation fails
      drm/vkms: Add error handling in plane config creation
      drm/vkms: Simplify plane_release code
      drm/vkms: Explicitly display plane type
      drm/vkms: Use enabled/disabled instead of 1/0 for debug
      drm/drm_mode_config: Add helper to get plane type name

Lo=C3=AFc Minier (1):
      drm/msm/dp: read eDP sink caps from .atomic_pre_enable()

Lu Yao (1):
      drm/i915/gem: Reset err for each fence entry

Luca Ceresoli (10):
      drm/bridge: stop mentioning deprecated devm_drm_of_get_bridge() in do=
cs
      drm/panel: stop mentioning deprecated devm_drm_of_get_bridge() in doc=
s
      drm/drv: stop mentioning deprecated drm_of_find_panel_or_bridge() in =
docs
      drm/imx/lcdc: fix inconsistent indenting
      drm/vc4: dpi: stop using deprecated drmm_of_get_bridge()
      drm/vc4: dsi: stop using deprecated drmm_of_get_bridge()
      drm/vc4: dsi: remove unnecessary intermediate pointer computation
      drm: adp: stop using deprecated drmm_of_get_bridge()
      drm/panel: remove drmm_of_get_bridge()
      drm/todo: remove drmm_of_get_bridge()

Luca Coelho (5):
      drm/i915/display: move the SNB FBC workaround comment
      drm/i915/display: separate display and core clock gating
      drm/i915/display: don't write Send Busy back when toggling AUX power
      drm/i915/dp: don't touch the AUX engine while it's still busy
      drm/i915/dp: only complain about a busy AUX engine when it's unexpect=
ed

Luca Leonardo Scorcia (2):
      dt-bindings: display: mediatek: dpi: Add compatible for mt8167
      drm/mediatek: Add support for mt8167 Digital Parallel Interface

Luca Weiss (2):
      dt-bindings: display: panel: Add Novatek NT37705
      drm/panel: Add driver for Novatek NT37705 panel

Luigi Lauro (2):
      drm/amdgpu: require _PR3 for BOCO
      drm/amd/display: take a runtime PM reference only when a CRTC turns o=
n

Luigi Santivetti (5):
      drm/imagination: switch to inline init of rogue_fwif_rta_ctl
      drm/imagination: drop unused arg in free_list_create_fw_structure()
      drm/imagination: improve DRM_PVR_DEV_QUERY_HEAP_INFO_GET documentatio=
n
      drm/imagination: clamp stride of heaps and static areas for legacy UM
      drm/imagination: clamp count of heaps and static areas for legacy UM

Lukasz Laguna (2):
      drm/xe/guc: Tear down exec queues on VF FLR prepare
      drm/xe/vf: Support PCIe FLR

Luke Macken (1):
      drm/panel-edp: Add BOE NE140WUM-N41 (0x0d9b) panel

Luo Liu (4):
      drm/komeda: Use dev_err_probe() when attaching a bridge
      drm/komeda: Use drmm_mode_config_init()
      drm/komeda: Use the bridge connector
      drm/komeda: Free the IRQ before clearing dev_private

Luqmaan Irshad (1):
      drm/amdgpu: defer XCP DRM device free until primary release

Maarten Lankhorst (4):
      drm/xe/display: Avoid using stolen memory for framebuffer when
media gt exists.
      drm/xe/migrate: Support copying between sysmem and stolen
      drm/xe: Raise gt frequency slightly earlier.
      drm/i915: Introduce intel_bo_fbdev_bios_fb_takeover()

Maciej Kucharek (3):
      drm/amdgpu: reset SI ASIC on MacBookPros with VRAM at 0
      drm/amdgpu: reset CIK ASIC on Apple boards with VRAM at 0
      drm/amdgpu: reset VI ASIC on Apple boards with VRAM at 0

Mahadevan P (1):
      drm/msm/dpu: keep SSPP priority order for split planes on DPU < 5.0

Mallesh Koujalagi (17):
      drm/xe/sysctrl: Return error codes from sysctrl_wait_bit_clear()
      drm/xe/sysctrl: Return error codes from sysctrl_wait_bit_set()
      drm/xe/sysctrl: Make sysctrl_write_frame() void
      drm/xe/sysctrl: Make sysctrl_read_frame() void
      drm/xe/sysctrl: Use xe_assert() for payload size validation
      drm/xe/sysctrl: Fix mailbox header handling
      drm/xe/sysctrl: Replace FIELD_GET() with REG_FIELD_GET()
      drm/xe/sysctrl: Improve firmware response error logging
      drm/xe/sysctrl: Log group and command ID on mailbox failure
      drm/xe/sysctrl: Report 'System Controller event' error using SIGID
      drm/xe/hwmon: Use overflows_type() for temperature range check
      drm/xe/cper: Add software CPER emission entry point
      drm/xe/cper: Prepare CPER headers for software errors
      drm/xe/cper: Emit software CPER records
      drm/xe/cper: Handle CPER allocations in atomic context
      drm/xe/log: Add software CPER information to KUnit output
      drm/xe/log: Test software CPER emission parameters

Marc-Olivier Champagne (6):
      dt-bindings: display: panel: add compatible for DCLTek 300249 5.5in p=
anel
      drm/panel: ilitek-ili9881c: Add DCLTek 300249 5.5in display
      drm/panel: st7703: set prepare_prev_first
      drm/panel: st7703: move init commands to prepare()
      dt-bindings: display: panel: add compatible for DCLTek 300248
10.25in panel
      drm/panel: st7703: Add DCLTek 300248 10.25in display

Marcin Bernatowicz (1):
      drm/xe/pf: Restore default PF scheduling on failed VF enable

Marek Szyprowski (1):
      drm/arm/hdlcd: Attach the output bridge directly

Mario Limonciello (13):
      drm/amd/display: don't WARN when removing an unallocated MST payload
      drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence
      accel/amdxdna: Load the aie4 firmware variant the PSP reports
      drm/amd: Select the firmware signing scheme the PSP reports
      drm/amd/display: Route connector DDC over AUX for native DP sinks
      PCI: Cache bridge firmware secondary bus number
      drm/amdgpu: Match VFCT using initial PCI bus number
      drm/radeon: Match VFCT using initial PCI bus number
      drm/amdgpu: unwind TTM on amdgpu_ttm_init() failure
      drm/amdgpu: unwind bo_init on GMC sw_init failure
      drm/amdgpu: release WC memtype and MTRR when amdgpu_bo_init() fails
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Martin Blumenstingl (1):
      drm/meson: add support for higher bandwidth HDMI DTDs

Matheus Tagliari (2):
      drm/radeon: process the VCE interrupt on SI and Trinity
      drm/radeon/vce1: enable the VCE trap interrupt

Matt Atwood (1):
      drm/xe/nvlp: add new PCI ID

Matt Roper (2):
      drm/xe/xe3p: Read resource copy presence from fuse register
      drm/xe/lrc: Fix math in LRC offset comments

Matt Turner (1):
      drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers

Matthew Auld (17):
      gpu/buddy: do not pass caller list to __alloc_contig_try_harder()
      drm/xe/madvise: use already clamped pat_index
      drm/xe/pat: initialise pat.valid everywhere
      drm/xe: revamp hw reserved PAT index checking
      drm/xe/pat: always check is_valid() when querying an index
      drm/xe: only evict CCS buffers from TT on iGPU
      drm/xe/pm: skip BO eviction on iGPU for non-hibernation sleep
      drm: increase 64-bit mmap_range size to 8TB
      drm/xe/vm: restore userptr invalidations on VMA op unwind
      drm/xe: run compute rebind worker on device NUMA node
      drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
      drm/xe/sa: allow callers to specify interruptible suballocator waits
      drm/xe/migrate: plumb interruptible wait flag to clear and copy
      drm/xe/migrate: avoid interruptible waits once passes are in flight
      drm/xe/migrate: optimise chunk sizes for identity VRAM clears
      drm/xe/bb: drop per-batch prefetch padding
      drm/xe/sa: remove unused shadow BO and two-step bb helpers

Matthew Brost (14):
      accel/amdxdna: Wait uninterruptibly for jobs in the HMM
invalidate callback
      drm/gpuvm: allow locking external objects in two passes
      drm/xe: lock the resident BOs of an exec last
      drm/panthor: lock the resident BOs of a submit last
      drm/msm: reject a submit_bo table on VM_BIND contexts
      drm/msm: use DRM_GPUVM_RESV_PROTECTED for VM_BIND VMs
      drm/msm: lock the resident BOs of a VM_BIND submit last
      drm/xe: Tie BO TTM LRU priority to DONTNEED/WILLNEED madvise state
      drm/gpusvm: Add drm_gpusvm_pages unmapped and retry helpers
      accel/amdxdna: Use drm_gpusvm_pages for user mapping tracking
      drm/xe: Bump the LRU on a successful page fault
      drm/ttm: Allow skipping to the next priority in the bo LRU cursor
      drm/xe: Add a minimum age gate to the shrinker
      drm/xe: Remove the 256G VRAM limit in the identity map

Matthew Schwartz (1):
      drm/amd/display: Keep the nominal vtotal while VRR is inactive

Matthew Stewart (1):
      drm/amd/display: Reuse mpc401_read_mpcc_state on dcn42, dcn60

Max Zhen (2):
      accel/amdxdna: Use compatible fdinfo engine key
      accel/amdxdna: Fix SMU command execution on platforms without
interrupt trigger

Maxime Ripard (177):
      drm/vmwgfx: Convert to atomic_create_state
      drm/amdgpu: dm: Switch to drm_atomic_helper_connector_create_state
      drm/bridge: sii902x: Switch to drm_atomic_helper_connector_create_sta=
te
      drm/bridge: simple-bridge: Switch to
drm_atomic_helper_connector_create_state
      drm/msm: dpu1: Switch to drm_atomic_helper_connector_create_state
      drm/stm: Switch to drm_atomic_helper_connector_create_state
      drm/rcar-du: Convert to atomic_create_state
      drm/ci: Add CI pipeline for drm-misc branches
      drm/hdmi: Change __drm_atomic_helper_connector_hdmi_state_init
parameter order
      drm/atomic-state-helper: Rename connector_tv_margins_reset to state_i=
nit
      drm/atomic-state-helper: Rename connector_tv_reset to state_init
      drm/panel: Add atomic_create_state support
      drm/aspeed: Switch to drm_atomic_helper_connector_create_state
      drm/ast: Switch to drm_atomic_helper_connector_create_state
      drm/hisilicon: hibmc: Switch to drm_atomic_helper_connector_create_st=
ate
      drm/logicvc: Switch to drm_atomic_helper_connector_create_state
      drm/mgag200: Switch to drm_atomic_helper_connector_create_state
      drm/qxl: Switch to drm_atomic_helper_connector_create_state
      drm/sitronix: st7920: Switch to drm_atomic_helper_connector_create_st=
ate
      drm/tiny: bochs: Switch to drm_atomic_helper_connector_create_state
      drm/tiny: cirrus: Switch to drm_atomic_helper_connector_create_state
      drm/tiny: gm12u320: Switch to drm_atomic_helper_connector_create_stat=
e
      drm/tiny: pixpaper: Switch to drm_atomic_helper_connector_create_stat=
e
      drm/tiny: repaper: Switch to drm_atomic_helper_connector_create_state
      drm/udl: Switch to drm_atomic_helper_connector_create_state
      drm/vboxvideo: Switch to drm_atomic_helper_connector_create_state
      drm/gud: Convert to atomic_create_state
      drm/vc4: hdmi: Convert to atomic_create_state
      drm/vc4: vec: Convert to atomic_create_state
      drm/ast: Convert to atomic_create_state
      drm/amdgpu: vkms: Switch to drm_atomic_helper_connector_create_state
      drm/bridge: analogix-anx6345: Switch to
drm_atomic_helper_connector_create_state
      drm/bridge: analogix-anx78xx: Switch to
drm_atomic_helper_connector_create_state
      drm/bridge: chrontel-ch7033: Switch to
drm_atomic_helper_connector_create_state
      drm/bridge: nxp-ptn3460: Switch to
drm_atomic_helper_connector_create_state
      drm/panel: Switch to drm_atomic_helper_connector_create_state
      drm/bridge: synopsys: dw-hdmi: Switch to
drm_atomic_helper_connector_create_state
      drm/bridge: tc358767: Switch to drm_atomic_helper_connector_create_st=
ate
      drm/bridge: tda998x: Switch to drm_atomic_helper_connector_create_sta=
te
      drm/bridge: ti-tfp410: Switch to drm_atomic_helper_connector_create_s=
tate
      drm/exynos: Switch to drm_atomic_helper_connector_create_state
      drm/fsl-dcu: Switch to drm_atomic_helper_connector_create_state
      drm/loongson: Switch to drm_atomic_helper_connector_create_state
      drm/mipi-dbi: Switch to drm_atomic_helper_connector_create_state
      drm/renesas: shmobile: Switch to drm_atomic_helper_connector_create_s=
tate
      drm/sitronix: st7571: Switch to drm_atomic_helper_connector_create_st=
ate
      drm/sti: Switch to drm_atomic_helper_connector_create_state
      drm/sun4i: Switch to drm_atomic_helper_connector_create_state
      drm/tegra: Switch to drm_atomic_helper_connector_create_state
      drm/tests: Switch to drm_atomic_helper_connector_create_state
      drm/tiny: arcpgu: Switch to drm_atomic_helper_connector_create_state
      drm/tiny: sharp: Switch to drm_atomic_helper_connector_create_state
      drm/virtio: Switch to drm_atomic_helper_connector_create_state
      drm/vkms: Switch to drm_atomic_helper_connector_create_state
      drm/xen: Switch to drm_atomic_helper_connector_create_state
      drm/bridge: synopsys: dw-hdmi: Convert to atomic_create_state
      drm/meson: Convert to atomic_create_state
      drm/sun4i: hdmi: Convert to atomic_create_state
      drm/sun4i: tv: Convert to atomic_create_state
      drm/tests: hdmi: Convert to atomic_create_state
      drm/connector: Remove drm_atomic_helper_connector_reset()
      drm/amdgpu: dm: Convert to atomic_create_state
      drm/i915: Convert to atomic_create_state
      drm/nouveau: Convert to atomic_create_state
      drm/tegra: Convert to atomic_create_state
      drm/connector: Remove __drm_atomic_helper_connector_reset()
      drm/connector: Remove reset
      drm/solomon: ssd130x: Drop the init-only assumption in
ssd130x_crtc_create_state()
      drm/atomic: Switch to krealloc_array() in
drm_atomic_get_private_obj_state()
      drm/atomic: Use __GFP_ZERO instead of explicit memset in
drm_atomic_get_private_obj_state()
      drm/atomic: Use __GFP_ZERO instead of explicit memset in
drm_atomic_get_connector_state()
      drm/atomic: Create function to insert CRTC state into a commit
      drm/atomic: Create function to insert plane state into a commit
      drm/atomic: Create function to insert colorop state into a commit
      drm/atomic: Create function to insert private obj state into a commit
      drm/atomic: Create function to insert connector state into a commit
      drm/vkms: Switch container_of helpers to container_of_const
      drm/appletbdrm: Switch to drm_mode_config_create_initial_state
      drm/komeda: Switch to drm_mode_config_create_initial_state
      drm/malidp: Switch to drm_mode_config_create_initial_state
      drm/aspeed: Switch to drm_mode_config_create_initial_state
      drm/atmel-hlcdc: Switch to drm_mode_config_create_initial_state
      drm/gud: Switch to drm_mode_config_create_initial_state
      drm/hisilicon/kirin: Switch to drm_mode_config_create_initial_state
      drm/imx/dc: Switch to drm_mode_config_create_initial_state
      drm/imx/dcss: Switch to drm_mode_config_create_initial_state
      drm/mcde: Switch to drm_mode_config_create_initial_state
      drm/meson: Switch to drm_mode_config_create_initial_state
      drm/lcdif: Switch to drm_mode_config_create_initial_state
      drm/mxsfb: Switch to drm_mode_config_create_initial_state
      drm/pl111: Switch to drm_mode_config_create_initial_state
      drm/rockchip: Switch to drm_mode_config_create_initial_state
      drm/ssd130x: Switch to drm_mode_config_create_initial_state
      drm/corebootdrm: Switch to drm_mode_config_create_initial_state
      drm/efidrm: Switch to drm_mode_config_create_initial_state
      drm/ofdrm: Switch to drm_mode_config_create_initial_state
      drm/simpledrm: Switch to drm_mode_config_create_initial_state
      drm/vesadrm: Switch to drm_mode_config_create_initial_state
      drm/tve200: Switch to drm_mode_config_create_initial_state
      drm/vc4: Switch to drm_mode_config_create_initial_state
      drm/vkms: Switch to drm_mode_config_create_initial_state
      drm/amd/display: Fix planes atomic_create_state implementation
      drm/sti: Switch to drm_mode_config_create_initial_state
      drm/tidss: crtc: Add atomic_print_state implementation
      drm/tidss: dispc: Improve mode checking logs
      drm/hdlcd: Fix drm_atomic_helper_shutdown() on the probe error path
      drm/hyperv: Switch to drm_mode_config_create_initial_state
      drm/rcar-du: Switch to drm_mode_config_create_initial_state
      drm/st7586: Switch to drm_mode_config_create_initial_state
      drm/st7735r: Switch to drm_mode_config_create_initial_state
      drm/st7920: Switch to drm_mode_config_create_initial_state
      drm/stm: Switch to drm_mode_config_create_initial_state
      drm/tegra: Switch to drm_mode_config_create_initial_state
      drm/ili9225: Switch to drm_mode_config_create_initial_state
      drm/adp: Switch to drm_mode_config_create_initial_state
      drm/amdgpu: Switch to drm_mode_config_create_initial_state
      drm/hdlcd: Switch to drm_mode_config_create_initial_state
      drm/armada: Switch to drm_mode_config_create_initial_state
      drm/ast: Switch to drm_mode_config_create_initial_state
      drm/exynos: Switch to drm_mode_config_create_initial_state
      drm/fsl-dcu: Switch to drm_mode_config_create_initial_state
      drm/hisilicon/hibmc: Remove hibmc_unload() from the load error path
      drm/hisilicon/hibmc: Switch to drm_mode_config_create_initial_state
      drm/imx/ipuv3: Switch to drm_mode_config_create_initial_state
      drm/ingenic: Move the private object creation before the reset
      drm/ingenic: Switch to drm_mode_config_create_initial_state
      drm/kmb: Switch to drm_mode_config_create_initial_state
      drm/logicvc: Switch to drm_mode_config_create_initial_state
      drm/mediatek: Switch to drm_mode_config_create_initial_state
      drm/mgag200: Switch to drm_mode_config_create_initial_state
      drm/msm: Switch to drm_mode_config_create_initial_state
      drm/nouveau: Switch to drm_mode_config_create_initial_state
      drm/omap: Switch to drm_mode_config_create_initial_state
      drm/qxl: Destroy the monitors object on the modeset init error path
      drm/qxl: Switch to drm_mode_config_create_initial_state
      drm/rz-du: Switch to drm_mode_config_create_initial_state
      drm/shmobile: Switch to drm_mode_config_create_initial_state
      drm/st7571: Switch to drm_mode_config_create_initial_state
      drm/sprd: Switch to drm_mode_config_create_initial_state
      drm/sti: Fix drm_atomic_helper_shutdown() on the bind error paths
      drm/sti: Move drm_mode_config_create_initial_state() before
drm_dev_register()
      drm/sun4i: Switch to drm_mode_config_create_initial_state
      drm/tests: drm_atomic_state_test: Switch to
drm_mode_config_create_initial_state
      drm/tests: drm_atomic_test: Switch to drm_mode_config_create_initial_=
state
      drm/tests: drm_bridge_test: Switch to drm_mode_config_create_initial_=
state
      drm/tests: drm_hdmi_state_helper_test: Switch to
drm_mode_config_create_initial_state
      drm/tidss: Switch to drm_mode_config_create_initial_state
      drm/arcpgu: Switch to drm_mode_config_create_initial_state
      drm/bochs: Switch to drm_mode_config_create_initial_state
      drm/cirrus-qemu: Switch to drm_mode_config_create_initial_state
      drm/gm12u320: Switch to drm_mode_config_create_initial_state
      drm/hx8357d: Switch to drm_mode_config_create_initial_state
      drm/ili9163: Switch to drm_mode_config_create_initial_state
      drm/ili9341: Switch to drm_mode_config_create_initial_state
      drm/ili9486: Switch to drm_mode_config_create_initial_state
      drm/mi0283qt: Switch to drm_mode_config_create_initial_state
      drm/panel-mipi-dbi: Switch to drm_mode_config_create_initial_state
      drm/pixpaper: Switch to drm_mode_config_create_initial_state
      drm/repaper: Switch to drm_mode_config_create_initial_state
      drm/sharp-memory: Switch to drm_mode_config_create_initial_state
      drm/udl: Switch to drm_mode_config_create_initial_state
      drm/vboxvideo: Switch to drm_mode_config_create_initial_state
      drm/verisilicon: Switch to drm_mode_config_create_initial_state
      drm/virtio: Switch to drm_mode_config_create_initial_state
      drm/xen: Switch to drm_mode_config_create_initial_state
      drm/xlnx: Switch to drm_mode_config_create_initial_state
      drm/atomic: Add drm_atomic_get_connector_for_encoder_locked()
      drm/colorop: Export drm_atomic_helper_colorop_create_state()
      drm/atomic: Fix private obj error handling
      drm/bridge: Add drm_private_obj_is_bridge()
      drm/atomic: Export drm_atomic_*_print_state
      drm/bridge-helper: Don't unlock the connection mutex after a backoff
      drm/tests: hdmi-state-helper: Handle EDEADLK in the 420-only test
      drm/tests: hdmi-state-helper: Handle EDEADLK in the color format test
      drm/atomic: Add drm_private_obj name
      drm/bridge: Switch print_state to use bridge name
      drm/tests: kunit: Add a drm_printer helper

Ma=C3=ADra Canal (17):
      drm/panthor: Replace panthor_mmu_as_fault_mask() with a macro
      drm/v3d: Validate the v71 fields of the TFU submit ioctl
      drm/v3d: Only program TFU coefficients when used on V3D 7.x
      drm/v3d: Add TFU constant colour support for V3D 7.x
      drm/vc4: Refcount vc4_exec_info
      drm/vc4: Return the seqno of the submitted job
      drm/vc4: Attach the job fences outside of job_lock
      drm/vc4: Use the inline fence lock
      drm/vc4: Signal the render fence outside of job_lock
      drm/vc4: Take job_lock only once to drain job_done_list
      drm/vc4: Protect perfmon state with a dedicated lock
      drm/vc4: Protect the hang state with a dedicated lock
      drm/vc4: Split out bin_alloc_lock
      drm/vc4: Take the IRQ number from vc4_dev in vc4_irq_install()
      drm/vc4: Use delayed_work for the BO cache timeout
      drm/v3d: Remove V3D 3.3 and 4.1 support
      dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278

Meenakshikumar Somasundaram (1):
      drm/amd/display: Support replay frame update interval

Melissa Wen (1):
      drm/amd/display: Signal PQ EOTF in FreeSync infopacket for DP HDR

Michael Burch (1):
      drm/msm/dpu: count the pending frame before kicking it off

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pip=
e

Michael J. Ruhl (19):
      platform/x86/intel/pmt: Introduce a callback for discovery data
      platform/x86/intel/pmt: Use the pre-populated header info for crashlo=
g
      drm/xe/vsec: VSEC requires soc-remapper
      drm/xe/vsec: Do not register BMG PMT for VF
      drm/xe/vsec: Correct locking order
      drm/xe/vsec: Use correct pm state get
      drm/xe/vsec: Add DOC text for VSEC
      drm/xe/vsec: Support possible hotplug exit
      drm/xe/vsec: Refactor BattleMage PMT defines
      drm/xe/vsec: Update VSEC probe order
      drm/xe/vsec: Add base_offset to allow for more flexibilty
      drm/xe/vsec: Support Crescent Island PMT
      drm/xe/vsec: Crescent Island PMT decode
      drm/xe/vsec: Crescent Island PMT callbacks
      drm/xe/vsec: Support late bind fw information
      drm/xe/vsec: Add PMT GUID internal access
      drm/xe/vsec: Update PMT internal access
      drm/xe/vsec: Refactor platform check
      drm/xe/vsec: Support survivability mode for CRI

Michael McAllister (2):
      dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      drm/msm/dsi: clear the DMA buffer pointer after freeing it

Michael Strauss (2):
      drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable
      drm/amd/display: Update cable ID precedence to match spec

Michael Trimarchi (2):
      drm/panel: synaptics-r63353: Fix the last line of the display
      drm/panel: synaptics-r63353: Fix the power off sequence

Michal Wajdeczko (5):
      drm/xe/pf: Split the bulk priority provisioning function
      drm/xe/pf: Change provisioning mode under mutex
      drm/xe/pf: Split the provisioning mode change function
      drm/xe/pf: Extract VFs enabling revert helper
      drm/xe/pf: Split VFs enabling into prepare and commit steps

Michal Wilczynski (1):
      dt-bindings: display: verisilicon: Add starfive,jh7110-dc8200

Micha=C5=82 Grzelak (7):
      drm/i915/scaler: drop unused plane_state argument
      drm/i915/scaler: s/i/scaler_id/
      drm/i915/scaler: return -EINVAL instead of -1
      drm/ttm: remove unused num_pages
      drm/i915/psr: clean function's name from typo
      drm/i915/psr: clean register macro's name from typo
      drm/ttm/tests: s/recrusive/recursive/

Mika Kahola (12):
      drm/i915/cx0: convert the PLL power save W/A to the display W/A frame=
work
      drm/i915/psr: Track all joined pipes for frontbuffer tracking
      drm/i915/psr: Exclude the joiner secondary from active_non_psr_pipes
      drm/i915/psr: Take the selective fetch area from pipe_src
      drm/i915/psr: Split the selective fetch calculation into helpers
      drm/i915/psr: Derive the alignment loop condition from the SU area
      drm/i915/psr: Merge the selective fetch area across joined pipes
      drm/i915/psr: Resolve the PSR encoders through the joiner primary
      drm/i915/psr: Allow Panel Replay and PSR2 with joiner
      drm/i915/display: Allow forcing the joiner on eDP
      drm/i915/display: Run the selective fetch update after the crtc check=
s
      drm/i915/psr: Check the transcoder for eDP Panel Replay

Mika Kuoppala (4):
      drm/xe: Remove ifdef in DRM_GPUVA_OP_DRIVER svm subop checking
      drm/xe/migrate: Keep access_memory chunks within the transfer limit
      drm/xe/tests: Cover a large write to an unaligned bo offset
      drm/xe/tests: Keep bounce buffered accesses short in access_memory te=
st

Mikhail Gavrilov (1):
      drm/amd/display: set allow_freesync before validating a new stream

Mikko Perttunen (16):
      drm/nouveau/fault: Mask off instance aperture bits in GV100
fault-buffer entries
      drm/nouveau: Add helpers for getting memory target's aperture
      drm/nouveau: Supply aperture to FECS context methods
      drm/nouveau: Allocate Volta USERD in host memory on VRAM-less GPUs
      drm/nouveau/mmu: Set cpu_coherent flag at runtime for Tegra
      drm/nouveau/instmem: Use the coherent aperture for DMA-coherent
Tegra allocations
      drm/nouveau: Use coherent firmware mappings on coherent Tegra devices
      drm/nouveau/fifo: Allow coherent host pages for USERD
      drm/nouveau/bar: Add a GPU-only BAR2 address space for GV11B
      drm/nouveau/fifo: Map Volta copy-engine method buffers in GPU-only BA=
R2
      drm/nouveau/fault: Support physical addresses for GV100 fault buffers
      drm/nouveau: Add GV11B chipset/MMU/devfreq configuration data
      drm/nouveau: Add ACR loader and PMU firmware boot on GV11B
      drm/nouveau/gr: Wait for FECS watchdog timeout init completion
      drm/nouveau: Add GR firmware and context support for GV11B
      drm/nouveau/tegra: Separate DMA mask width from the IOMMU address bit

Milan Milicevic (2):
      drm/amdgpu: clear RB_OVERFLOW bit when enabling interrupts for navi10=
_ih
      drm/amdgpu: publish IH enabled before PSP programs IH_RB_CNTL

Misha Nasledov (1):
      drm/amd/display: Drop clock requirements on DCN32 when no
displays are active

Mitul Golani (1):
      drm/i915/display: Allow port sync on PTL

Mukul Joshi (9):
      drm/amdgpu: add gfx 12.1 SDMA MQD definition
      drm/amdkfd: set SDMA MQD dummy_reg1 on GFX 12.1
      drm/amdgpu: only tear down an active UALink accelerator
      drm/amdgpu: allow sparse UALink accelerator IDs in pPod validation
      drm/amdgpu: reject errored peers in UALink local vPod integrity check
      drm/amdgpu: add remove all process queues support for MES v12.1
      drm/amdkfd: remove all queues of a process with a single MES call
      drm/amdgpu: reject UALink imports from peers outside the vPod
      drm/amdgpu: make halt_if_hws_hang a bitmask of halt points

Muzaffer Kadir (1):
      dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatibl=
e

Naladala Ramanaidu (1):
      drm/i915/gmbus: Add bit-banging debugfs control

Nareshkumar Gollakoti (7):
      drm/xe/devcoredump: Capture GT fuse registers in devcoredump
      drm/xe/devcoredump: Add GuC register snapshot to devcoredump
      drm/xe/guc: Print register addresses in capture snapshot output
      drm/xe: dump GAM page fault report registers in devcoredump
      drm/xe/guc: add TDL, SLICE gfx registers to capture list
      drm/xe: capture L3 node status registers in devcoredump
      drm/xe/guc: capture additional engine state registers

Nevenko Stupar (1):
      drm/amd/display: Update default VCO frequency

Nicholas Kazlauskas (2):
      drm/amd/display: Skip DSC padding borrow estimate for zero padding
      drm/amd/display: Drop unused DC interfaces

Niranjana Vishwanathapura (3):
      drm/xe: skip eviction of a BO with no resource
      drm/xe/tests: add regression for eviction of a BO with no resource
      drm/xe/dma-buf: Add xe_dma_buf_to_gem() self-import helper

Nishad Saraf (1):
      accel/amdxdna: Handle AIE4 firmware notifications

Nitin Gote (4):
      drm/xe/tuning: Restrict Anyhit NULL-query tuning to render engines
      drm/xe/tuning: Stop applying media CCCHKNREG1 tuning from Xe3p onward
      drm/xe/gt: Wait for context teardown between default LRC recordings
      drm/xe: Register display as the last step of probe

Nizat Mikayilli (3):
      dt-bindings: vendor-prefixes: Add Anapass
      dt-bindings: display: panel: Document Anapass ANA38407 DDIC
      drm/panel: Add driver for Anapass ANA38407 DDIC

Oarora Etimis (6):
      MAINTAINERS: Add myself as a VKMS reviewer
      drm/vkms: init vblank after modeset
      drm/vkms: use the gamma LUT of the state being composed
      drm/vkms: precompute the gamma LUT for every channel value
      drm/vkms: add a KUnit test for the precomputed LUT table
      drm/ci: drop the kms_plane pixel-format xfails for vkms

Olivier Kaloudoff (3):
      drm/amdkfd: tear down KFD processes before early fini_sw on disconnec=
t
      drm/amdkfd: stop restore retries on device unplug
      drm/amdgpu: guard VCE/UVD sched entity teardown on failed probe

Omer El Idrissi (1):
      drm/amdgpu: remove unused tracepoint

Omokefe Emmanuel Onanaroghene (1):
      drm/amd/display: remove unused cgs register accessor typedefs

Onur =C3=96zkan (1):
      drm/tyr: clear stale IRQ state before soft reset

Osama Abdelkader (4):
      drm/panel: Use devm_mipi_dsi_attach in BOE panels
      drm/panel: Use managed helpers in Novatek and Raydium panels
      drm/panel: Use managed helpers in assorted panels
      drm/panthor: Fix race when retrieving the new chunk in panthor_heap_g=
row()

Ovidiu Bunea (6):
      drm/amd/display: Fix frac_urg_bw conversion to correct U0.10 format
      drm/amd/display: Update DCN42 cstate latencies
      drm/amd/display: Add debug flag to support for different DMCUB FW loa=
ding
      drm/amd/display: Add support for more PSP footer sizes
      drm/amd/display: Only force P-State on first plane if TTU is below WM
      drm/amd/display: Use Z8 enter plus exit for vblank reserve

Pan Chuang (1):
      accel/rocket: Remove redundant dev_err()

Paul Menzel (1):
      drm/amd/display: Don't warn about vendor infoframe for non-infoframe =
sinks

Pavee Zheng (1):
      drm/amd/display: fix kernel-doc warnings in amdgpu_dm.h

Peder Bergan (4):
      rust: drm: enable standard fdinfo for Rust drivers
      drm/panic: Check QR alignment centers one axis at a time
      drm/panic: Apply the QR mask while drawing data modules
      drm/panic: Simplify QR error correction exponent reduction

Peichen Huang (1):
      drm/amd/display: block pr in mst right

Peng Fan (1):
      drm/mediatek: hdmi: Use regmap_assign_bits() for conditional set/clea=
r

Pengpeng Hou (1):
      drm/bridge: parade-ps8640: select REGMAP_I2C

Perry Yuan (14):
      drm/amdgpu: fix sched entity leak in ttm buffer entity init
      drm/amdgpu: destroy mutex when tearing down ttm buffer entity
      drm/amdgpu: fix GEM object leak on ENOMEM in userptr ioctl
      drm/amdgpu: validate the size in GEM_USERPTR ioctl
      drm/amdkfd: preempt the HWS runlist once in set_perfcount
      drm/amdgpu: add a debug flag to disable the userptr size limit
      drm/amdkfd: check CRIU SVM priv data bounds before allocating
      drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
      drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
      drm/amdkfd: fix deadlock between profiler_lock and dqm->lock
      drm/amdgpu: add ptl_format module parameter
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: Fix leaked PTL disable request on process exit
      drm/amdkfd: optimize runlist updates when eviction leaves queues unch=
anged

Peter Colberg (5):
      rust: pci: add internal SR-IOV enable and disable helpers
      rust: pci: add vtable attribute to pci::Driver trait
      rust: pci: add num_vf(), to return number of VFs
      rust: pci: add SR-IOV enable and disable callbacks
      samples: rust: add a Rust SR-IOV PF and VF driver sample

Philip Yang (4):
      drm/amdkfd: Fix svm_bo use after free in svm_range_clone
      drm/amdgpu: Reject UALink source-identification address mode
      drm/amdgpu: Enable remote TLB shootdown
      drm/amdgpu: UALink add debugfs selftest

Philipp Stanner (9):
      rust: DmaFence: Remove static lifetime
      drm/etnaviv: etnaviv_fence: Put base class first
      drm/etnaviv: Remove deprecated fence_ops->release()
      drm/amdgpu: amdgpu_fence: remove ops->release()
      rust: sync: Accept errors for Lock payload data
      dma-buf: dma-fence: Add flags parameter to dma_fence_init()
      dma-buf: Port users of dma_fence_init64()
      dma-buf: dma-fence: Remove dma_fence_init64()
      dma-buf/dma-fence: Remove dma_fence_later()

Phong LE (1):
      drm/etnaviv: add the Allwinner T527 VIP9000 hardware database entry

Pierre-Eric Pelloux-Prayer (5):
      drm/amdgpu: use a single clear entity on some chips
      drm/amdgpu: fix NULL deref in error path
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Piotr Maziarz (6):
      drm/amd/display: Gate DP_TRACE_SOURCE_SEQUENCE emission on the debug =
flag
      drm/amd/display: Resolve clk_mgr DPP DTO targets when the
sequence is built
      drm/amd/display: Resolve clk_mgr DTBCLK DTO targets when the
sequence is built
      drm/amd/display: Resolve the DCN401 DENTIST divider when the
sequence is built
      drm/amd/display: Decouple PROGRAM_CURSOR_UPDATE_NOW from dc and pipe_=
ctx
      drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS operations

Piotr Pi=C3=B3rkowski (21):
      drm/xe/guc: Split GuC ID manager into usable and shareable pools
      drm/xe/kunit: Extend GuC ID manager split-pool coverage
      drm/xe/guc: Start use explicitly usable GuC IDs for for submission
      drm/xe/pf: Explicitly use shareable GuC IDs for VFs provisioning
      drm/xe/vf: Move H2G CTB to VRAM on VF
      drm/xe/pf: Add locked variant of the fair VFs provisioning
      drm/xe/pf: Provision VFs under mutex
      drm/xe/guc: Reset TLB invalidation state in submit fini
      drm/xe/ggtt: Assert lower bound of GGTT PTE address
      drm/xe/ggtt: Introduce full GGTT range size
      drm/xe/ggtt: Split GGTT into usable and shareable pools
      drm/xe/ggtt: Initialize GGTT pools by SR-IOV mode
      drm/xe/ggtt: Add KUnit tests for usable and shareable pools
      drm/xe/vf: Don't use multi-queue if it is disabled in GuC
      drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
      drm/xe/tests: Test shareable GGTT alignment by GGTT address
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT
      drm/xe/pf: Share SR-IOV config unit helpers
      drm/xe/pf: Allow to configure execution quantum for range of VFs
      drm/xe/pf: Allow to configure preemption timeout for range of VFs
      drm/xe/pf: Extract helper to reset VFs provisioning

Prike Liang (24):
      drm/amdgpu/mes: move RS64 query buffer setup to software init
      drm/amdgpu: drop the unused firmware loading mutex
      drm/amdgpu: remove suspend/resume DRM clients during GPU recovery
      drm/amdgpu/mes: skip unmap queue notification during GPU reset
      drm/amdgpu/uvd: don't allocate or lock BOs in the direct IB test
      drm/amdgpu/userq: wait for GPU reset before mapping or unmapping queu=
es
      drm/amdgpu/gmc11: don't access the fault registers during GPU reset
      drm/amdgpu: finish GPU recovery callbacks before restarting scheduler=
s
      drm/amdgpu: stop the schedulers before preparing the GPU reset
      drm/amdgpu: save VKMS modeset state from the system PM path only
      drm/amdgpu/vce: don't allocate a scheduler fence in the direct IB tes=
t
      drm/amdgpu: stop GPU recovery wait for the JPEG/VCN idle work
      drm/amdgpu: keep reading the vblank counter in IRQ context during res=
et
      drm/amdgpu/mes: pass the process context slot to SET_SHADER_DEBUGGER
      drm/amdkfd: allocate the MES process context slot with its buffer
      drm/amdkfd: fix the MES gang context slot error paths
      drm/amdkfd: pass the gang context slot when resetting a hung MES queu=
e
      drm/amdgpu/mes: keep the RS64 context slot bitmaps across MES re-init
      drm/amdgpu/mes11: enable MES RS64 process/gang context loading again
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off
      drm/vblank: Add drm_crtc_wait_one_vblank_interruptible()
      drm/client: Make the FBIO_WAITFORVSYNC vblank wait interruptible
      drm/amdgpu: add UAPI to query user queue status
      drm/amdgpu/userq: implement the queue status query

Primoz Fiser (1):
      dt-bindings: display: panel-simple: Allow "data-mapping" for
"auo,g104sn02"

Priya Hosur (3):
      drm/amd/pm: restore the forced performance level after a reset
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Qiang Han (1):
      drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

Raag Jadav (27):
      drm/xe/ras: Fix sysctrl and drm-ras discrepancy
      drm/xe/gt: Use GT ordered workqueue for wedging
      drm/xe: Drop xe_device_set_wedged_method()
      drm/xe/hw_error: Guard csc_hw_error_work() with runtime PM
      drm/xe: Move xe_device_wedged_fini() registration to
xe_device_probe_early()
      drm/xe: Make xe_device_declare_wedged() IRQ safe
      drm/xe/pci_error: Flush GT wedge worker before bus reset
      drm/xe/amc: Guard xe_amc_work() with runtime PM
      drm/xe: Introduce xe_wedge
      drm/xe/ras: Move xe_ras_process_errors() to xe_ras
      drm: Log recovery method with wedged event
      drm/xe/hw_error: Reuse CSC worker for generic error handling
      drm/xe/hw_error: Initialize hw_error_work per tile
      drm/xe/uc_fw: Allow re-initializing firmware
      drm/xe/guc_submit: Introduce guc_exec_queue_reinit_kernel()
      drm/xe/gt: Introduce FLR helpers
      drm/xe/bo_evict: Introduce xe_bo_restore_map()
      drm/xe/exec_queue: Introduce xe_exec_queue_reinit()
      drm/xe/migrate: Introduce xe_migrate_reinit() and xe_cpu_bind_reinit(=
)
      drm/xe/pm: Introduce xe_device_suspend/resume()
      drm/xe: Introduce temporary device wedging
      drm/xe/pci: Introduce PCIe Function Level Reset
      drm/xe/doc: Wire up PCI Error Handling
      drm/xe/drm_ras: Protect against unplugged or wedged device
      drm/xe/wedge: Introduce xe_wedge_mode_is_no_reset()
      drm/xe: Unplug the drm device on probe failure
      drm/xe/ras: Distinguish between detailed and aggregate counters

Rachapalli Bandi Jagadeesh (1):
      drm/xe/pf: Reset PF scheduling defaults on auto provisioning restore

Rafal Ostrowski (11):
      drm/amd/display: HWSS Refactor - DC IP request control
      drm/amd/display: HWSS Refactor - DPP root clock control
      drm/amd/display: Decouple FAMS2 config update from dc/dc_state
and add BLS opcode
      drm/amd/display: Remove duplicate block sequence leftovers
      drm/amd/display: HWSS Refactor - Watermarks
      drm/amd/display: Fix DSC teardown gating in post-unlock BLS sequence
      drm/amd/display: Make DPP_PG_CONTROL and HUBP_PG_CONTROL BLS complian=
t
      drm/amd/display: Refactor ABM_SET_PIPE and ABM_SET_IMMEDIATE_DISABLE
      drm/amd/display: Make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
      drm/amd/display: Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE
      drm/amd/display: Remove PREPARE_BANDWIDTH block sequence opcode

Ranu Maurya (1):
      drm/xe/cri: Add new PCI IDs

Ravi Kishore Koppuravuri (2):
      drm/xe/xe_ras: Skip gpu_health sysfs commands when wedged
      drm/xe/xe_ras: Downgrade software-caused core compute errors to info

Ray Wu (10):
      drm/amd/display: Align eDP DSC link policy to minimize lane count
      drm/amd/display: Log PSR and Replay status after mode change
      drm/amd/display: Exit PSR/Replay on non-modeset full updates
      drm/amd/display: Allow DC_PSR_MASK to enable PSR without DMUB PSR cap
      drm/amd/display: Enable Replay timing sync by default
      drm/amd/display: Use panel luminance range for AUX backlight in
power module
      drm/amd/display: Read PWM back linearly with the linear backlight cur=
ve
      drm/amd/display: Add API to set brightness percent
      drm/amd/display: Pass linear brightness percent to power module
      drm/amd/display: Disable Replay when link off frame count is below 2

Riana Tauro (16):
      drm/xe: Separate drm-ras netlink data from device and firmware RAS st=
ate
      drm/xe/xe_ras: Handle page offline requests for device memory ecc err=
ors
      drm/xe/xe_ras: Add support to query page offline queue and list
      drm/xe/xe_ras: Add function to get maximum pages firmware can store
      drm/xe/xe_ttm_vram: Report max_pages reported by firmware to userspac=
e
      drm/xe/xe_ras: Track offlined pages by firmware to avoid duplicates
      drm/xe/xe_pci_error: Wait for pcode init post SBR
      drm/xe/survivability: Guard runtime survivability enable against unbi=
nd
      drm/xe/ras: Treat non-fatal PCIe errors as recovered
      drm/xe/pci: Add upstream switch port lookup helper
      drm/xe/xe_ras: Add a flag for uncorrectable internal error
      drm/xe: Add support for wa_14028434957
      drm/xe/xe_ras: Skip double-bit ECC page offlining on AER path
      drm/xe/ras: Drop SIGID logging in page offline flow
      drm/xe/ras: Drop SIGID logging for sysctrl errors
      drm/xe/ras: Add SIGID logging for fabric errors

Richard Lane (3):
      drm/amdgpu: use pitch and surface offset for GMC v7/v8 fb size
      drm/amd/display: report synced displays to PowerPlay on DCE <=3D 10
      drm/amd/display: unlock secondary tile on Apple 4K/5K iMac panels

Rob Clark (32):
      drm/msm/gem: Add some cleanup.h
      drm/msm: Hold runpm ref in set_sysprof()
      drm/msm: Resume perfcntrs after hw_init
      drm/msm: Rework IFPC disable
      drm/msm: Add cleanup help for disabling IFPC
      drm/msm/debugfs: Use cleanup.h for gpu state dump
      drm/msm: Inhibit IFPC for state snapshot
      drm/msm/gem: Deal with partial mmap's in fault path
      drm/msm: Import adreno_snapshot.h
      drm/msm/a8xx: Export aperture helpers
      drm/msm/a8xx: Add a8xx_aperture_acquire_raw()
      drm/msm/a8xx: Export slice helper
      drm/msm/a8xx: Add missing a850 ifpc reglist entries
      drm/msm/a8xx: Allow nonctx reglist to include GMU regs
      drm/msm/a8xx: Stop getting GMEM_PROTECT from nonctx list
      drm/msm/adreno: Fix PROTECT span length
      drm/msm/adreno: add temporary __maybe_unused
      drm/msm/a8xx: Import generated headers
      drm/msm/a8xx: devcoredump state capture support
      drm/msm/a8xx: Add all CP_PROTECT_PIPE to pwrup reglist
      drm/msm/a8xx: Use CP_PROTECT_PIPE regs
      drm/msm/a8xx: Switch to generated protect regs
      drm/msm/adreno: Remove temporary __maybe_unused
      drm/msm/a8xx: More nonctx list updates
      drm/msm/adreno: Improve AHB error messages
      drm/msm/a8xx: Fixup hw_err_irq messages
      drm/msm: Cleanup if pages_to_sg() fails
      drm/msm/gem: dma_map/unmap_sgtable()
      drm/msm: Extract out map/unmap helpers
      drm/msm: Convert iommu map/unmap to helpers
      drm/msm: Treat !mapped as an error
      MAINTAINERS: Tweak Adreno GPU file paths

Rob Herring (Arm) (3):
      drm/bridge: sii902x: Read "sil,i2s-data-lanes" as u32
      dt-bindings: display: rockchip: Allow single 'port' node for DP input=
 port
      dt-bindings: display: nvidia,tegra20-dc: Move 'rgb' node properties

Robert Ijtsma (1):
      drm/msm/dpu: sc8180x: restore dp_phy_intf_sel on runtime resume

Rodrigo Vivi (8):
      drm/xe: Fix build with DRM_XE=3Dy and CONFIGFS_FS=3Dm
      drm/xe: Don't ask for bug reports on force probed platforms
      drm/xe/hwmon: Unregister hwmon before the device is unplugged
      drm/ras: Do not fail an error-counter dump on a skipped last ID
      drm/ras: Check the node type in node lookups
      Merge drm/drm-next into drm-xe-next
      drm/xe/hwmon: Remove registration_lock
      drm/xe: Fix unused tjmax_fan_control_enable attribute without hwmon

Roman Demidov (1):
      drm/amd/display: Fix NULL deref in dcn401_update_clocks_update_dtb_dt=
o

Roman Li (2):
      drm/amd/display: guard DCE-only hwseq definitions
      drm/amd/display: Reset DET of HUBPs without a plane before
outstanding updates

Rosen Penev (1):
      drm/imagination: simplify pvr_fw_trace_seq_data

Ruben Wauters (1):
      drm/gud: move format init from gud_probe()

Ruijing Dong (1):
      drm/amdgpu: keep the commit padding when re-emitting submissions

Ryan Brue (1):
      drm/mediatek: dsi: Force command mode in mtk_dsi_poweron()

Ryan Zhang (1):
      drm/panthor: dummy read to discard the stale first GPU_TIMESTAMP read

Sami Tolvanen (5):
      rust: drm: gem: shmem: do not leak pages when sg_table() fails
      rust: drm/gpuvm: add GpuVa::data accessor
      rust: iommu: pgtable: add iova_to_phys
      drm/tyr: vm: expand sub-block unmaps to 2MB boundaries on remap
      drm/tyr: vm: check the remaining length in pt_unmap()

Samson Tam (6):
      drm/amd/display: handle exit LS in second ISHARP programming block
      drm/amd/display: handle UPSP chroma upsampling in DML
      drm/amd/display: Revert "Program DSC prior to OTG enable starting DCN=
60"
      drm/amd/display: Revert "Add new config_dsc hwseq function for dcn60"
      drm/amd/display: Revert "Split link_set_dsc_on_stream into
encoder and DSC components"
      drm/amd/display: add extra 0.25 line reserved for TSetup/TCalc
inefficiency

Sandor Yu (1):
      drm/imx: Add support for i.MX94 DCIF

Sanjay Yadav (2):
      drm/xe/query: Use ordered clock reads for engine cycles cpu_delta
      gpu/buddy: Prune exhausted subtrees in range-biased allocation

Sasha Levin (3):
      drm/xe/debugfs: Fix the indentation of a return statement
      drm/msm: Use designated initializers for the map_ops tables
      drm/msm: Fix the build without CONFIG_IOMMU_API

Satyanarayana K V P (5):
      drm/xe: Prevent VF memory IRQ from accessing a torn-down engine
      drm/xe/guc: Protect timeout handling from device unplug
      drm/xe/gt: Disable GT reset worker before engine teardown
      drm/xe/pf: Program LMTT directory pointer from each GT's init path
      drm/xe/pf: Use multicast writes for early-generation LMTT config

Sebastian Brzezinka (3):
      drm/i915/selftests: Fix unlocked mm.stolen in reset selftest
      drm/i915/selftests: Limit stolen reset test to usable stolen
      drm/i915/selftests: take error_mutex in stolen reset test

Shahyan Soltani (5):
      drm/amdgpu: move amdgpu_vm_bo_update() call into correct location
      drm/amdgpu: clear vm pts upon a vm->generation mismatch
      drm/amdgpu: clear root PT after setting vm->is_npa =3D true
      Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"
      drm/amdgpu: implement IOCTL specific skip resume list

Sharique Pervaiz (1):
      drm/amd/display: Add DPG force-on-flip support for SystemDisplayEnabl=
e

Shekhar Chauhan (1):
      drm/xe/xe3: Fix OAM stream broken on Xe3+

Shichao Jiang (1):
      drm/amdgpu: increase AI mailbox message poll timeout

Shivam Rawat (2):
      drm/msm/a6xx: Add Adreno 753 support
      dt-bindings: display/msm: Document Adreno 753 GPU/GMU

Shixiong Ou (1):
      drm/msm: Report primary minor index as gpu_mem_total gpu_id

Shuicheng Lin (1):
      drm/xe: Mark xe_vma_ops_alloc() noinline for error injection

Simon Song (3):
      rust: pci: add SriovEnable::enable_all(), to enable all requested VFs
      rust: pci: add reset callbacks
      rust: pci: add an error_detected callback

Sk Anirban (3):
      drm/xe: Skip OCODE late bind if already running
      drm/xe: Add debug configfs option to force OCODE load
      drm/xe/survivability: Fix infinite loop in aux info traversal

Soham Purkait (1):
      drm/xe/ras: Skip page offline processing if page offline policy
is disabled

Sreeja Golui (2):
      drm/amd/display: Include Ramless Idle in stutter relaxation
      drm/amd/display: detect static screen state and propagate

Sridevi Arvindekar (4):
      drm/amd/display: Fix upsampling for linear scaling of subsampled YUV
      drm/amd/display: Fix linear scaling and upsampling
      drm/amd/display: Reset UPSP and pre-CSC registers on DCN6 DPP reset
      drm/amd/display: Bypass chroma upsampling without the DPP cap

Srinivasan Shanmugam (4):
      drm/amd/display: Fix NULL sink dereference in USB4 bandwidth function=
s
      drm/amdgpu: Unbind SPM VMID before freeing VM page tables
      drm/amdgpu: Make first-level trap state GPUVM-owned
      drm/amdgpu: Program trap TBA/TMA for kernel-managed VMIDs

Stanley.Yang (3):
      drm/amd/ras: Fix APU platform ras block feature mask
      drm/amd/ras: Support invoke ras command
      drm/amd/ras: Add pcie bif ras aca bank info

Stuart Summers (10):
      drm/xe: Guard configfs attribute reads in getters
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
      drm/xe/configfs: Copy wa_bb out under the configfs lock
      drm/xe: Invert vram_page_offline configfs attribute
      drm/xe: Make survivability_mode configfs attribute a bitmap
      drm/xe: Sort xe_config_device fields
      drm/xe: Split out configfs data structures
      drm/xe: Add a new debug focused configfs group
      drm/xe/sysctrl: Use preallocated mailbox staging buffers
      drm/xe: Process device OOB workarounds during early info init

Sujaritha Sundaresan (1):
      drm/xe/guc: Reset GuC before unmapping its post-hwconfig buffers

Sumit Semwal (2):
      mailmap: Update Sumit Semwal's email address
      MAINTAINERS: Update Sumit Semwal's email address and cleanup

Sunil Khatri (21):
      drm/amdgpu: store the user-queue VMID mask instead of first_kfd_vmid
      drm/amdgpu: amdgpu_vmid_mgr_set_vmid_mask to set up both hubs at once
      drm/amdgpu: use the same naming scheme for kq and uq VMID masks
      drm/amdgpu: add spm_vmid and exclude it from the MES, KFD and kq pool=
s
      drm/amdgpu: reserve SPM VMID on gfx7
      drm/amdgpu: reserve SPM VMID on gfx8
      drm/amdgpu: reserve SPM VMID on gfx9
      drm/amdgpu: reserve SPM VMID on gfx10
      drm/amdgpu: reserve SPM VMID on gfx11
      drm/amdgpu: reserve SPM VMID on gfx12
      drm/amdgpu: use spm_vmid for the default RLC SPM VMID
      drm/amdgpu: use dedicated SPM VMID from the reserved path
      drm/amdgpu: remove the now-redundant runtime SPM VMID update
      drm/amdgpu: remove the unused ring parameter from update_spm_vmid()
      drm/amdgpu: fix amdgpu_vm_bo_insert_map to let bo gets update
      drm/amdgpu: identify the root PD by pointer in amdgpu_vm_bo_needs_upd=
ate
      drm/amdgpu: bind the SPM VMID's page table to the reserving VM
      drm/amdgpu: rename amdgpu_vmid_alloc/free_reserved to _spm
      drm/amdgpu/userq: use BIT(x) instead of 1 << x
      drm/amdgpu/userq: add an blank line after declaration
      drm/amdgpu/userq: remove extra blank lines

Suraj Kandpal (17):
      drm/i915/dp_mst: Drop dead ret check in
mst_stream_compute_link_for_joined_pipes()
      drm/i915/display: Limit NVL TRANS_VTOTAL.Vtotal skip to A-step
      drm/i915/dp: Limit M/N ratio for DP
      drm/i915/display_wa: Add support for Wa_14014191401
      drm/i915/display: Add bits for Wa_14021768792 for linkm/n ratio > 10
      drm/i915/display: Program Wa_14021768792 for linkm/n ratio > 10
      drm/i915/display: Read back and compare Wa_14021768792 state
      drm/i915/display: Dump bypass_m_n_ratio_limit in the crtc state dump
      drm/i915/dp: Bump the max Link M/N ratio to 22 for DISPLAY_VER >=3D 3=
5
      drm: writeback: Refactor drm_writeback_connector structure
      drm: writeback: Modify writeback init helpers
      drm: writeback: Modify drm_writeback_queue_job helper
      drm: writeback: Modify drm_writeback_signal_completion helper
      drm: writeback: Modify drm_writeback_get_out_fence helper
      drm: writeback: Modify prepare_writeback_job helper
      drm: writeback: Modify cleanup_writeback_job helper
      drm/i915/pps: Reject eDP ports whose PPS is already in use

Suresh Guttula (2):
      drm/amdgpu: bypass IMU ucode loading for GC 11 APU
      drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Svyatoslav Ryhel (3):
      dt-bindings: display: panel: Document Hitachi TX10D07VM0BAA and
LG LH400WV3 panels
      drm/panel: Add Hitachi TX10D07VM0BAA MIPI DBI Type B panel driver
      drm/panel: Add LG LH400WV3-SD04 MIPI DBI Type B panel driver

T.J. Mercier (1):
      kselftests: dmabuf-heaps: Open heap device files O_RDONLY

TAKANO Mitsuhiro (6):
      drm/amdgpu: Document parse_psp_v1_bin_descriptor
      drm/amd/display: Fix spelling mistake "pre-definied" -> "pre-defined"
      drm/amd/display: Fix three kernel-doc warnings in dc.h
      drm/amd/display: Document the return values of the dc_update_state he=
lpers
      drm/amd/display: Document the union in dc_probe_status
      drm/amd/display: Document max_gamut_remap_coeff

Taimur Hassan (18):
      drm/amd/display: Promote DC to 3.2.402
      drm/amd/display: [FW Promotion] Release 0.1.80.0
      drm/amd/display: Promote DC to 3.2.403
      drm/amd/display: [FW Promotion] Release 0.1.81.0
      drm/amd/display: Promote DC to 3.2.404
      drm/amd/display: [FW Promotion] Release 0.1.82.0
      drm/amd/display: Promote DC to 3.2.405
      drm/amd/display: [FW Promotion] Release 0.1.83.0
      drm/amd/display: Promote DC to 3.2.406
      drm/amd/display: [FW Promotion] Release 0.1.84.0
      drm/amd/display: Promote DC to 3.2.407
      drm/amd/display: [FW Promotion] Release 0.1.85.0
      drm/amd/display: Promote DC to 3.2.408
      drm/amd/display: [FW Promotion] Release 0.1.86.0
      drm/amd/display: Promote DC to 3.2.409
      drm/amd/display: Promote DC to 3.2.410
      drm/amd/display: [FW Promotion] Release 0.1.88.0
      drm/amd/display: Promote DC to 3.2.411

Tangudu Tilak Tirumalesh (7):
      drm/xe: Extend Wa_16030224309 to graphics version 35.11
      drm/xe: Add has_sem64 bit to graphics/media IP descriptors
      drm/xe/guc: Set CGP info only for multi queue primary
      drm/xe/multi_queue: Expose CGP address to debug tools via PPHWSP
      drm/xe: Add MI_SEMAPHORE_WAIT_64 instruction definition
      drm/xe: Use MI_SEMAPHORE_WAIT_64 for fake watchdog where supported
      drm/xe/guc: Enable the KLV for Wa_14028597154

Tawheed Makhdoomi (1):
      drm/panel-edp: Add LGD LP129WT112684 panel

Ted Bullock (1):
      drm/radeon: UVD GTT corruption and RV6xx coverage

Tejas Upadhyay (8):
      drm/xe: Clean up kernel-doc typos in VRAM manager
      drm/xe: Re-validate external pin under resv lock before VRAM purge
      drm/xe: Drop RCU list handling for VRAM bad-page tracking, use mgr->l=
ock
      drm/xe: Keep VRAM fault injection within the usable range
      drm/xe/nvl-p: Add Wa_14028564128
      drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM page=
s
      drm/xe/vram: don't let firmware-confirmed permanent bad pages
decay back in
      drm/xe/vram: stop decay worker from rescheduling itself forever

Terry Hsiao (1):
      drm/panel-edp: Add BOE NV116WH2-M32 V8.0, PNB601LS1-3 HW:1.2

Thadeu Lima de Souza Cascardo (3):
      drm/amdgpu: clear the entire mapping when partially unmapping
      drm/amdgpu: make amdgpu_vm_update_funcs commit return void
      drm/amdgpu: pass job id as part of amdgpu_vm_update_params

Thierry Reding (2):
      drm/nouveau: Program aperture field where necessary
      drm/nouveau/fault: Widen engine field

Thomas Hellstr=C3=B6m (19):
      drm/xe: Don't unload the driver until all drm devices are freed
      drm/xe: Route deferred xe_vma/xe_vm teardown off system_dfl_wq
      drm/xe: Route execlist exec queue teardown off system_dfl_wq
      drm/xe: Fix shrinker accounting double-subtraction on nested external=
 pins
      drm/xe: Fix stale pinned_link entry when fb-pin performs the final un=
pin
      drm/xe: Don't allow XE_VALIDATION_UNIMPLEMENTED outside of debug buil=
ds
      drm/xe: Don't transfer shrinker pages for pinned bos on
purgeable state change
      drm/xe: Bump LRU for external objects on exec and rebind
      drm/xe: Don't abort the shrinker walk on -EBUSY
      drm/xe: Track number of populated ttm_tts in the shrinker
      drm/xe: Split the bo shrinker into purgeable and non-purgeable shrink=
ers
      drm/xe: Update non-purgeable shrinker batch size based on average BO =
size
      Merge drm/drm-next into drm-xe-next
      drm/xe/dma-buf: Validate BOs on export to charge the exporter
      drm/xe: Add a per-client debugfs file reporting bo NUMA node distribu=
tion
      drm/xe/vf: Free preempt fences on rebind worker retry
      drm/xe: Requeue the rebind worker instead of retrying in-line on -EAG=
AIN
      drm/xe: Add a userptr repin timeout sysfs attribute
      drm/xe/userptr: Make the repin retry loop non-fatal

Thomas Lamprecht (1):
      drm/amd/display: Don't warn about links without an HPD GPIO

Thomas Zimmermann (10):
      drm/hyperv: Add missing include statements
      drm/kms-helper: Remove struct drm_simple_display_pipe and helpers
      drm/bridge: Do not include <drm/drm_simple_kms_helper.h>
      drm/hisilicon/hibmc: Do not include <drm/drm_simple_kms_helper.h>
      drm/tegra: Do not include <drm/drm_simple_kms_helper.h>
      drm/verisilicon: Do not include <drm/drm_simple_kms_helper.h>
      drm/vc4: Do not include <drm/drm_simple_kms_helper.h>
      Merge drm/drm-next into drm-misc-next
      Merge drm/drm-next into drm-misc-next
      firmware: sysfb: Remove CONFIG_SYSFB_SIMPLEFB

Thorsten Blum (2):
      gpu: nova-core: firmware: fwsec: use KVVec::zeroed() to zero-pad buff=
er
      drm/bridge: analogix_dp: Use str_supported_unsupported() helper

Timur Krist=C3=B3f (3):
      drm/amdgpu/uvd3.1: Fix checking whether UVD firmware keyselect
was already set
      drm/amdgpu/sdma3: Work around POLL_REGMEM / FENCE hang
      drm/amdgpu/vce1: Fix checking whether VCE1 is idle

Tobias Klauser (1):
      drm/amd/ras: omit redundant memset of already-zeroed buffers

Tom Chung (34):
      drm/amd/display: clamp AUX reply length as unsigned
      drm/amd/display: keep the DPCD read result signed in the MST ISR
      drm/amd/display: copy only the status byte on a DMUB AUX write
status retry
      drm/amd/display: test the DMUB AUX write status reply copy
      drm/amd/display: Validate link rate set index in edp_ilr_write
      drm/amd/display: Use scnprintf() in dcc_en_bits_read()
      drm/amd/display: skip writeback connectors in trigger_hpd_mst_set()
      drm/amd/display: Test the bound before dereferencing in debugfs parse=
r
      drm/amd/display: Terminate the debugfs write buffer
      drm/amd/display: End the connector list iteration in trigger_hpd_mst_=
set()
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_b=
pp()
      drm/amd/display: Test DSC fair share on 128b/132b MST links
      drm/amd/display: Offset the DSC fairness vars by link in the MST loop=
s
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Do not report a failed DSC enable DPCD write as succ=
ess
      drm/amd/display: Skip the EDID test response when no EDID was read
      drm/amd/display: Skip writeback connectors in update_phy_id_mapping()
      drm/amd/display: Clamp brightness to max in convert_brightness_to_use=
r()
      drm/amd/display: Keep the freesync mode vtotal difference signed
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
      drm/amd/display: Divide by the full divisor in add_fs_modes
      drm/amd/display: Bound the clock before the HDMI colour depth search
      drm/amd/display: Clamp out-of-order timings when filling the stream
      drm/amd/display: Compute the centring offset in signed arithmetic
      drm/amd/display: Keep the HDMI VRR max refresh within the u16 range
      drm/amd/display: Reject 10-bit and out-of-range i2c addresses
      drm/amd/display: Compute the refresh rate in 64 bits in set_master_st=
ream
      drm/amd/display: Compute the plane scale in 64 bits
      drm/amd/display: Use simple_read_from_buffer() in debugfs read handle=
rs
      drm/amd/display: Saturate the fixed refresh rate to u32
      drm/amd/display: Compute the max refresh in uHz in 64 bits
      drm/amd/display: Add KUnit tests for the connector range checks

Tom St Denis (1):
      drm/amd/amdgpu: Add missing GC 11.0.0 registers

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Tomasz Siemek (3):
      drm/amd/display: Add DC2 wrapped initialization for DCN401
      drm/amd/display: Add pipe init to core2
      drm/amd/display: Add a per-ASIC default for the DC2 selection

Tomi Valkeinen (33):
      dt-bindings: display: ti: Move ti,am62l-dss binding to a new binding =
file
      dt-bindings: display: ti,am65x-dss: Simplify binding
      dt-bindings: display: ti,am625-oldi: Add optional power-domain for OL=
DI
      drm/tidss: Remove extra pm_runtime_mark_last_busy
      drm/tidss: oldi: Remove define for unused register OLDI_LB_CTRL
      drm/tidss: Add mechanism to detect DPI output
      drm/tidss: Add support for DPIENABLE bit
      drm/tidss: oldi: Fix OLDI signal polarities
      drm/tidss: Drop WARN_ON() from tidss_runtime_put()
      drm/tidss: oldi: Fix missing of_node_put()s in error paths
      drm/tidss: Add helper to identify the AM65x OLDI video port
      drm/tidss: Stop using vp_bus_type for directly connected panels
      drm/tidss: Drop the tied off video port check from mode validation
      drm/tidss: Remove the unused vp_bus_type feat
      drm/tidss: Use the AM625 features for AM62A7
      drm/tidss: oldi: Drop unnecessary forward declaration
      drm/tidss: oldi: Fix wrong return value from tidss_oldi_mode_valid()
      drm/tidss: oldi: Fix serial clock reference leak
      drm/tidss: oldi: Fix cleanup on a failed init
      drm/tidss: oldi: Move the setup of one OLDI TX to its own function
      drm/bridge: tc358762: Clean up register defines
      drm/bridge: tc358762: Improve SYSCTRL register defines
      drm/bridge: tc358762: Improve LCDCTRL defines
      drm/bridge: tc358762: Configure SYSCTRL first
      drm/bridge: tc358762: Drop SPICMR write
      drm/bridge: tc358762: Improve DPI enable handling
      drm/bridge: tc358762: Update comment about the number of lanes
      drm/bridge: tc358762: Support VTG
      drm/bridge: tc358762: Fix sync polarities
      drm/bridge: tc358762: Move tc358762_init() into tc358762_enable()
      drm/bridge: tc358762: Drop drm_bridge_funcs.mode_set
      drm/bridge: tc358762: Set DE_POL and DCLK_POL properly
      drm/panel-simple: Fix powertip,ph800480t013-idf02 timings

Tommaso Merciai (1):
      drm: renesas: rz-du: Add suspend/resume support

Tong Liu01 (1):
      drm/amdgpu: use SMN C2PMSG registers for PSP ring control on VF

Tony Cheng (51):
      drm/amd/display: Add Core 2 initialization BLS scaffolding
      drm/amd/display: Scaffold Core2 BLS builder and executor
      drm/amd/display: Add Core 2 Workaround Manager scaffolding
      drm/amd/display: Scaffold DMUB inbox BLS dispatch
      drm/amd/display: Scaffold generic DMUB GPINT BLS dispatch
      drm/amd/display: Scaffold DMUB STOP_FW on the init BLS
      drm/amd/display: Name the init STOP_FW entry DMUB_HALT_FW
      drm/amd/display: Scaffold PSP reload, ABI query, and Initialize DCN
      drm/amd/display: Call the init BLS from Core2 hardware init
      drm/amd/display: Attach retained DMUB windows to PSP reload
      drm/amd/display: Split dcn401 init register writes into hwseq funcs
      drm/amd/display: Add dal_gpio_ddc_open_aux_once
      drm/amd/display: Dispatch the dcn401_init_hw calls from the Executor
      drm/amd/display: Narrow the DMUB-driven dcn401 init builder helpers
      drm/amd/display: Run DC2_DC1_Wrapped init as staged BLS builds
      drm/amd/display: Read DCN401 PHY reset and lane enable state
      drm/amd/display: Read cursor update lock into mpcc_state
      drm/amd/display: Add BIOS, link, DSC and cursor lock to get_hw_state
      drm/amd/display: Remove DCN401 RDPCS PHY state reads
      drm/amd/display: Dispatch commit_state_hw through dc2_funcs
      drm/amd/display: Add leaf BLS entries for a virtual commit
      drm/amd/display: Build the dcn401 virtual commit natively
      drm/amd/display: Build the dcn401 seamless update in DC2
      drm/amd/display: Read accelerated mode through a query builder
      drm/amd/display: Build the kept-plane surface update in DC2
      drm/amd/display: Skip first-enable steps on a kept plane
      drm/amd/display: Program the kept-plane scaler in DC2
      drm/amd/display: Add and remove two MPO planes in DC2
      drm/amd/display: Add DC2 state facts and split the builders
      drm/amd/display: Program DC2 commit stereo once
      drm/amd/display: Get OPP heads and DPP pipes by stream in dc_resource
      drm/amd/display: Program ODM 2:1 and 3:1 on one stream in DC2
      drm/amd/display: Let the DC2 commit replace or keep a stream
      drm/amd/display: Support two streams in the dcn401 DC2 builders
      drm/amd/display: Add a plane beside a kept plane in DC2 update
      drm/amd/display: Keep an unchanged stream in the DC2 commit
      drm/amd/display: Change the ODM and MPC layout in DC2 update
      drm/amd/display: Give the DC2 builders State pipe facts
      drm/amd/display: Carry the stream and plane update bits in update_fla=
gs
      drm/amd/display: Add the vsync flip to the DC2 seamless update
      drm/amd/display: Add the immediate flip to the DC2 seamless update
      drm/amd/display: Count planes, not pipes, in the surface check
      drm/amd/display: Program DSC on one stream in DC2
      drm/amd/display: Flip every DPP pipe of the stream in DC2
      drm/amd/display: Report a DC2 BLS step overflow behind a debug option
      drm/amd/display: Program YCbCr output in DC2
      drm/amd/display: Skip a stream with no OTG master in DC2
      drm/amd/display: Sync OTG timing in the DC2 non-seamless commit
      drm/amd/display: Move shared dcn401 builder code to its own file
      drm/amd/display: Program ODM 4:1 in DC2
      drm/amd/display: Program ODM 2:1 with MPO in DC2

Triet Hoang (2):
      accel/rocket: Check allocations before use
      drm/rocket: Keep scheduler allocation in rocket_file_priv

Tristan Madani (1):
      drm/radeon: validate ATRM return buffer type and length

Tvrtko Ursulin (9):
      drm/xe: Do not emit Wa_16010904313 twice
      drm/amdgpu: Size the buffer_funcs array by maximum number of
SDMA instances
      drm/amdgpu: Size the vm_pte_scheds array by maximum number of
SDMA instances
      drm/amdgpu: Simplify amdgpu_ring_init
      drm/sched: Reject double scheduler initialization
      drm/sched: Remove log message of questionable use
      drm/sched: Remove useless log message on memory exhaustion
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()
      drm/amdgpu: Move amdgpu_ttm_tt_is_userptr() under conditional compila=
tion

Tyler Baker (1):
      drm/msm/a6xx: fall back to MX when gmxc.lvl has no levels

Uma Shankar (1):
      drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

Umesh Nerlige Ramappa (12):
      drm/xe/guc: Handle CRASH and EXCEPTION G2H with separate helpers
      drm/xe/guc: Make ct_dead_capture available on non-debug config
      drm/xe/guc: Cleanup error codes and handling for CT errors
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe/oa: Use the drm device address_space for the OA stream fd
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
      drm/xe/oa: Wait for in-flight OA batches before stream HW teardown
      drm/xe/oa: Fence OA ioctls and mmap against device unplug and wedging
      drm/xe/oa: Free the OA buffer and the stream after the stream destroy
      drm/xe/oa: Quiesce OA streams on driver unbind and PCI reset
      drm/xe/guc: Reject a duplicate deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size

Uwe Kleine-K=C3=B6nig (The Capable Hub) (4):
      drm: Drop #include <linux/mod_devicetable.h> from
<drm/display/drm_dp_aux_bus.h>
      drm/amdgpu: Drop unused include of <drm/drm_pciids.h>
      drm/radeon: Consistently define pci_device_ids using named initialize=
rs
      drm/radeon: Fold <drm/drm_pciids.h> into its only consumer

Varun Gupta (4):
      drm/xe/guc: Demote uncorrectable local error log on CRI
      drm/xe/xe3p_lpg: Implement Wa_14028597154
      drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
      drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF

Venkat Yadlapati (4):
      dt-bindings: display: panel: Add Ilitek ILI97680A
      drm/panel: Add Ilitek ILI97680A DSC command mode panel driver
      dt-bindings: display/msm/gmu: Document Adreno 829 GMU
      drm/msm/adreno: Add Adreno 829 support

Victor Skvortsov (9):
      drm/amdgpu: Enable queue reset for sdma 7.1 VFs
      drm/amdgpu: Extract PF-VF exchange code
      drm/amdgpu: Refactor virt_xchg structures
      drm/amdgpu: Refactor amdgpu_virt_init_data_exchange
      drm/amdgpu: Store and apply PF/VF exchange region base offset
      drm/amdgpu: Refactor amdgpu_virt_init_critical_region
      drm/amdgpu: Add virt GPU_CRIT_REGION_V3 definition
      drm/amdgpu: Implement virt CRIT_REGION_V3 init logic
      drm/amdgpu: Bump REQ_GPU_INIT_DATA support to V3

Victor Zhao (2):
      drm/amdgpu/mes: Support 64-bit register reads
      drm/amdgpu: Read SMUIO GPU clock on GFX12.1 VF

Vidya Srinivas (2):
      drm/i915/display: Single scaler per pipe on WCL
      drm/i915/display: Disable pipe joiner on WCL

Ville Syrj=C3=A4l=C3=A4 (98):
      drm/i915/gmbus: Switch GMBUS fully to _fw() register accesses
      drm/i915/dp: Drop using intel_de_read_notrace()
      drm/i915/de: Nuke intel_de_{read,write}_notrace()
      drm/i915/gmbus: Stop frobbing with pin direction in .getsda()/.getscl=
()
      drm/i915/gmbus: Handle the internal pullup disable bits more sensibly
      drm/i915/gmbus: Reorder the PNV clock gating GPIO w/a
      drm/i915/gmbus: Fix i2c bit banging for PTL+
      drm/i915/gmbus: Remove the INTEL_DISPLAY_WA_16025573575 leftovers
      drm/i915: s/PIPEFRAME/PIPEFRAMEHIGH/
      drm/i915: Modernize PIPEFRAMEHIGH/PIPEFRAMEPIXEL bits
      drm/i915/de: Convert intel_de_read64_2x32_volatile() to
intel_de_read64_2x32_volatile_fw()
      drm/i915/de: Implement intel_de_rmw() by hand
      drm/i915/de: Implement intel_de_posting_read() via intel_de_read()
      drm/xe: Remove unused uncore wrappers
      drm/i915: Give up on DSB/flip queue if we fail to allocate the
color DSB buffer
      drm/i915: Check use_flipq in intel_crtc_needs_vblank_work()
      drm/i915: Don't initialize flip queue on pre-LNL
      drm/i915: Warn about use_flipq=3D=3Dtrue in MMIO commit codepaths
      drm/i915: Refine vblank evasion DSB check
      drm/i915: Make intel_crtc_needs_vblank_work() easier on the eye
      drm/i915: Extract intel_dsb_supported()
      drm/i915: Use intel_dsb_supported() to determine 'use_dsb'
      drm/i915: Extract commit_dsb_max_cmds()
      drm/i915: Introduce enum intel_commit_type
      drm/i915: Carve intel_atomic_commit_type() up a bit
      drm/i915/dsb: Add tracepoints for DSB commit
      drm/i915/dsb: Add tracepoints for flip queue
      drm/i915: Drop bogus VLV/CHV VT-d stuff
      drm/i915: Optimize VT-d w/a handling a bit
      drm/i915: Document which platforms have VT-d
      drm/i915: Use intel_de_read64_2x32_volatile_fw() for
IVB_TIMESTAMP_CTR+PIPE_FRMTMSTMP query
      drm/i915: Use intel_de_{read,write}_fw() in BDW+ irq handlers
      drm/i915: Use intel_de_{read,write}_fw() in VLV/CHV irq handlers
      drm/i915: Skip redundant frame/scanline/time reads for async flips
      drm/i915: Don't use intel_de_{read,write}_fw() in
bdw_update_{pipe,port}_irq()
      drm/i915/pfit: s/pch_pfit/pfit/
      drm/i915/pfit: s/intel_pch_pfit/ilk_pfit/
      drm/i915/pfit: Stop using HAS_PCH_SPLIT() in confusing places
      drm/i915/pfit: Introduce intel_pfit_get_config()
      drm/i915/pfit: Rename some pfit functions
      drm/i915/vrr: Fix intel_vrr_dcb_vmin_vblank_start()
      drm/i915/irq: Relocate gen11_gu_misc_irq_ack()
      drm/i915/irq:
s/gen11_gu_misc_irq_handler()/intel_display_gse_irq_handler()/
      drm/i915/irq: Extract gen11_gu_misc_irq_postinstall()
      drm/i915/irq: Keep GSE interrupts masked if display is not present
      drm/i915/irq: Reorder GU_MISC vs. display in gen11_irq_postinstall()
      drm/xe: s/xe_display_irq_enable()/xe_display_gse_irq_handler()/
      drm/xe: Extract xe_gu_misc_irq_{postinstall,reset}()
      drm/xe: Only enable the GSE interrupt when display needs it
      drm/xe: Use intel_display_gse_irq_handler()
      drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization
      drm/i915: Reject < 10 MHz dotclocks early
      drm/i915/de: Introduce dislay->mmio and intel_de_init()
      drm/i915/de: Convert intel_de_{read,write}() into vfuncs
      drm/i915/de: Introduce mmio read/write templates
      drm/i915/de: Eliminate runtime overhead from DMC wakelock on
pre-LNL platforms
      drm/i915/de: Introduce display->mmio.lock
      drm/i915/uncore: Don't meddle with mmio debug upon user forcewake
      drm/i915/de: Move unclaimed mmio detection into display code
      drm/i915: Nuke HAS_FPGA_DBG_UNCLAIMED()/.has_fpga_dbg
      drm/i915/de: Stop using intel_uncore_{read,write}()
      drm/xe: Nuke the intel_uncore_{read,write}() wrappers
      drm/i915: Move GEN11 irq registers back into i915_reg.h
      drm/i915: Clean up GEN11 irq regs
      drm/i915: Unconfuse i915_get_vblank_counter() variables
      drm/i915/pfit: Extract i965_pfit_get_config()
      drm/i915/pfit: Drop platform check for gmch_pfit.pgm_ratios
      drm/i915/pfit: Unconfuse panel_fitter_scaling()
      drm/i915/pfit: Populate crtc_state->pfit.dst on GMCH platforms
      drm/i915/pfit: Check scaling factor on GMCH
      drm/i915/pfit: Check panel fitter source size on GMCH
      drm/i915/pfit: Extract i9xx_pfit_vscale_ratio() and
i9xx_pfit_is_one_line_mode()
      drm/i915/pfit: No pfit one line mode on i965+
      drm/i915/pfit: Account for pfit downscaling in pixel rate on
GMCH platforms
      drm/i915/pfit: Allow downscaling on i966+
      drm/i915/irq: Don't call gen8_gt_irq_handler() needlessly
      drm/i915/irq: Don't call gen11_gt_irq_handler() needlessly
      drm/i915/irq: Check the master bit outside gen11_gu_misc_irq_ack()
      drm/atomic: Add the state->checked WARN to colorop state
      drm/atomic: Prefer drm_WARN_ON() over WARN_ON() in
drm_atomic_get_*_state()
      drm/i915/de: Uninline intel_de_{read,write}_fw()
      drm/i915/de: Pimp the intel_de_{read,write}_fw() docs
      drm/i915/de: Flatten the unclaimed mmio code
      drm/i915/de: Make mmio_debug lockless
      drm/i915/de: Optimize the mmio_debug checks in intel_de_{read,write}(=
)
      drm/i915/de: Make display registers unlocked for TGL+ on i915
      drm/i915/de: Move the register tracepoint to display
      drm/i915/de: Pimp the intel_reg_rw tracepoint printf format
      drm/i915/de: Convert intel_de_read_fw() into a vfunc
      drm/i915/de: Use raw readl()/writel()/etc for register access in disp=
lay
      drm/i915/de: Add intel_parent_mmio_regs() interface
      drm/xe: Nuke the compat uncore stuff
      drm/i915/de: Document intel_de_write8()'s usage restrictions
      drm/edid: Introduce drm_edid_get_displayid_product_id()
      drm/i915/bios: Attempt to match the VBT PnP ID against DisplayID firs=
t
      drm/edid: Have drm_edid_get_product_id() tell us if it found somethin=
g
      drm/i915/bios: Skip VBT PnP ID match if there is no EDID product ID
      drm/i915/bios: Use is_panel_type_valid_or_pnp() for the sanity check

Vinay Belgaumkar (3):
      drm/xe: Toggle the D3Cold enable flag at runtime resume
      drm/xe: Access GT MMIO after pcode init
      drm/xe: Memset g2g buffer on resume

Vinod Govindapillai (2):
      drm/i915/fbc: update the supported FP16 formats
      drm/i915/fbc: Apply Wa_14028723391

Vishal Moola (Fractile) (1):
      rust: drm: ioctl: fix call to unsafe function

Vladimir Zapolskiy (3):
      drm/msm/dsi: Fix TX buffer pin leak on command transfers
      drm/msm: fbdev: Unpin the framebuffer buffer object on destroy
      drm/msm: fbdev: Add the missing VMA reference of the framebuffer

Vladislav Zaharov (4):
      gpu: nova-core: move the debugfs root into the module data
      gpu: nova-core: gsp: move the log buffers into their own file
      gpu: nova-core: gsp: retain the GSP-RM log buffers after unbind
      Documentation: nova: remove completed GSP log buffer task

Wang Jiang (1):
      drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Wayne Lin (3):
      drm/amdgpu: add DCN36 OPTC RSMU underflow registers
      drm/amd/display: add missing CRC engine 1 registers
      drm/amd/display: Expect VRAM|GTT for the DMUB framebuffer

Weijie Yuan (1):
      drm/amd/display: Use a plain comment for panel polarity declarations

Wenjing Liu (11):
      drm/amd/display: Fix QoS bandwidth fields copied from DML
      drm/amd/display: Remove deprecated bandwidth Kbps fields
      drm/amd/display: Add debug option to force MPC combine
      drm/amd/display: Read DRAM channel width from SMU init table
      drm/amd/display: Report QoS latency bounds and request
      drm/amd/display: Add urgent request and assertion probes
      drm/amd/display: Preserve bandwidth floors in overrides
      drm/amd/display: Support windowed average bandwidth probes
      drm/amd/display: Pause memory latency counters in cstate
      drm/amd/display: Disallow P-state during probe measurement
      drm/amd/display: Require a stream scope for one-shot probes

Werner Sembach (1):
      drm/i915/display: Add quirk to force backlight type on some TUXEDO de=
vices

Will Aitken (3):
      drm/amdgpu: Ensure fb-sharing is enabled for xgmi same hive check
      drm/amdgpu: Abort guest trn during ras reset
      Revert "drm/amdgpu: Abort guest trn during ras reset"

William Palacek (3):
      drm/amdkfd: wait for a GPU reset before freeing a BO
      drm/amdkfd: Validate the control stack of a restored queue
      drm/amdkfd: fix eviction of a secondary context used after execve()

William WOJCIECHOWSKI (1):
      drm/amdgpu: enable fence interrupts before KFD init

Willian Oliveira (1):
      drm/amdgpu/gfx7,8: remove redundant RLC cleanup

Xiang Liu (6):
      drm/amd/ras: report threshold status after bad pages are saved
      drm/amd/ras: report the bad page threshold in every work mode
      drm/amd/ras: init reserved vram size before RAS core sw init
      drm/amd/ras: report bad page threshold only when exceeded
      drm/amd/ras: use page units in EEPROM status messages
      drm/amd/ras: tag the SOC PA lookup record with the current NPS

Xiaogang Chen (2):
      drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path
      drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_fin=
alize

Xu Qianhui (2):
      drm/msm/dpu: reject undersized gamma LUT blobs
      drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable

Yaohan Li (1):
      drm/amdkfd: invalidate destroyed events and track all active waiters

Yi-Ling Chen (1):
      drm/amd/display: Add is _odm_enabled callback to skip init_odm
on active ODM pipes

Yibiao Li (1):
      drm/amd/display: Use separate iterator for preferred mode lookup

Yifan Zha (1):
      drm/amdgpu: enable HDP flush remap on VF for nbif v7_10

Yifan Zhang (1):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prep=
ared

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yongqiang Sun (8):
      drm/amdgpu: log mes_dbgext from every MES pipe
      drm/amdgpu: send SETUP_MES_DBGEXT to the requested pipe
      drm/amdkfd: Enable IB execution for user-mode SDMA queues
      drm/amdgpu: wire mes_dbgext on mes12.1
      drm/amdgpu: setup MES DBGEXT per requested pipe
      drm/amdgpu: add per-XCC mes_dbgext state
      drm/amdgpu: restore MES12.1 mes_dbgext per XCC after XCC reset
      drm/amdkfd: reject KFD fd inherited across execve

Yongxing Mou (4):
      drm/msm/dp: skip sink requests while the mainlink clocks are off
      drm/msm/dp: add link_ready to manage link-level operations
      dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
      drm/msm/dpu: Attach CORE and INT2 power domains on Kaanapali

YuBiao Wang (1):
      drm/amdgpu: Read nv mailbox payload before acking the host

Yuho Choi (1):
      drm/nouveau/dispnv04: Fix PCI device reference leaks on nForce

Zack McKevitt (4):
      drm/drm_ras: Reference-count nodes across netlink handlers
      drm/drm_ras: Remove admin-perm flag from list-nodes operation
      drm/drm_ras: Extend DRM RAS interface to include telemetry nodes
      accel/qaic: Add callbacks for DRM RAS netlink telemetry

Zhanjun Dong (2):
      drm/xe: Remove extra newlines from LRC snapshot dump
      drm/xe/guc: Compress GuC log and CTB dump with zstd

Zhen Han (1):
      drm/amdkfd: correct vram_available calculation

Zhendong Liu (1):
      drm/msm/dsi: Fix double put of the PHY device on probe deferral

Zhi Wang (4):
      gpu: nova-core: populate GSP_VF_INFO when vGPU is enabled
      rust: pci: drop driver data before remove returns
      rust: pci: add typed SR-IOV PF registration data
      rust: pci: add SR-IOV enable and disable tokens

Zhigang Luo (7):
      Revert "drm/amdgpu: mark A+A VF VRAM mappings as system memory"
      Revert "drm/amdkfd: mark A+A VF VRAM PTEs as system memory"
      Revert "drm/amdgpu: take the A+A VF GMC aperture from SRAT"
      drm/amdgpu: set the A+A VF SYSTEM bit in the GFX 12.1 helpers
      drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde
      drm/amdgpu: align the sysvm GART start to 8GB
      drm/amdgpu: keep the A+A VF VRAM base at the SRAT address

Zhikai Zhai (1):
      drm/amd/display: Power up eDP when detect link

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Zongyao Bai (5):
      drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled
      drm/xe/guc: Drop redundant error remap in send_tlb_inval_ggtt_full()
      drm/xe/forcewake: add delayed release with hysteresis
      drm/xe/forcewake: flush delayed release at power and teardown boundar=
ies
      drm/xe/query: use delayed forcewake release for engine-cycle queries

bui duc phuc (1):
      drm: shmobile: Fix white screen after resume when LCDC is stopped

chong li (1):
      drm/amdgpu: post the ASIC after the reset done at init time

deguo (1):
      drm/amd/display: Precompute EASF lookup thresholds

laixiangwu (1):
      drm/imx/dcss: Fix clock leak on blkctl init failure

renpanpan (1):
      drm/amdgpu: Only enable HDMI audio if display supports it

saad (1):
      drm/amdgpu: use drm_gem_ttm_dumb_map_offset() for dumb_map_offset

ukrainer8 (1):
      drm/radeon: retry UVD v1 init on failure after resume

 .mailmap                                           |     3 +-
 CREDITS                                            |     7 +
 Documentation/ABI/testing/configfs-vkms            |   123 +
 .../ABI/testing/sysfs-driver-intel-xe-amc          |    24 +
 .../ABI/testing/sysfs-driver-intel-xe-cper         |    18 +
 .../ABI/testing/sysfs-driver-intel-xe-gpu          |    44 +
 .../ABI/testing/sysfs-driver-intel-xe-hwmon        |   107 +
 Documentation/accel/amdxdna/amdnpu.rst             |     2 +-
 .../display/allwinner,sun50i-h616-de33-planes.yaml |    46 +
 .../display/allwinner,sun8i-a83t-de2-mixer.yaml    |    16 +-
 .../bindings/display/bridge/fsl,ldb.yaml           |     2 +
 .../bindings/display/imx/nxp,imx94-dcif.yaml       |    90 +
 .../devicetree/bindings/display/kieweg,gpu.yaml    |    56 +
 .../bindings/display/mediatek/mediatek,dpi.yaml    |     1 +
 .../bindings/display/msm/dp-controller.yaml        |     1 +
 .../bindings/display/msm/dpu-common.yaml           |     9 +-
 .../bindings/display/msm/dsi-controller-main.yaml  |     4 +
 .../devicetree/bindings/display/msm/gmu.yaml       |    37 +-
 .../devicetree/bindings/display/msm/gpu.yaml       |     1 +
 .../bindings/display/msm/qcom,kaanapali-mdss.yaml  |     4 +-
 .../bindings/display/msm/qcom,msm8998-dpu.yaml     |     3 +
 .../bindings/display/msm/qcom,qcm2290-dpu.yaml     |     3 +
 .../bindings/display/msm/qcom,sa8775p-mdss.yaml    |     3 +-
 .../bindings/display/msm/qcom,sc7180-dpu.yaml      |     3 +
 .../bindings/display/msm/qcom,sc7280-dpu.yaml      |     3 +
 .../bindings/display/msm/qcom,sc8180x-dpu.yaml     |     3 +
 .../bindings/display/msm/qcom,sdm845-dpu.yaml      |     3 +
 .../bindings/display/msm/qcom,sm6115-dpu.yaml      |     3 +
 .../bindings/display/msm/qcom,sm6115-mdss.yaml     |     5 +-
 .../bindings/display/msm/qcom,sm6150-dpu.yaml      |     3 +
 .../bindings/display/msm/qcom,sm7150-dpu.yaml      |     3 +
 .../bindings/display/msm/qcom,sm7250-mdss.yaml     |   361 +
 .../bindings/display/msm/qcom,sm8150-dpu.yaml      |     4 +
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |    23 +
 .../bindings/display/panel/anapass,ana38407.yaml   |    68 +
 .../bindings/display/panel/anbernic,td4310.yaml    |     1 -
 .../bindings/display/panel/boe,td4320.yaml         |     1 -
 .../bindings/display/panel/boe,tv101wum-ll2.yaml   |     1 -
 .../bindings/display/panel/ebbg,ft8719.yaml        |     1 -
 .../bindings/display/panel/elida,kd35t133.yaml     |     1 -
 .../display/panel/feiyang,fy07024di26a30d.yaml     |     1 -
 .../bindings/display/panel/himax,hx8279.yaml       |    13 +
 .../bindings/display/panel/himax,hx83112a.yaml     |     1 -
 .../bindings/display/panel/himax,hx83112b.yaml     |     1 -
 .../bindings/display/panel/himax,hx8394.yaml       |     1 -
 .../bindings/display/panel/hit,tx10d07vm0baa.yaml  |    58 +
 .../bindings/display/panel/ilitek,ili7807s.yaml    |     1 -
 .../bindings/display/panel/ilitek,ili97680a.yaml   |    74 +
 .../bindings/display/panel/ilitek,ili9805.yaml     |     1 -
 .../bindings/display/panel/ilitek,ili9806e.yaml    |     2 +-
 .../bindings/display/panel/ilitek,ili9881c.yaml    |     2 +
 .../bindings/display/panel/lxd,m9189a.yaml         |     1 -
 .../bindings/display/panel/novatek,nt35532.yaml    |     1 -
 .../bindings/display/panel/novatek,nt36672a.yaml   |    10 +-
 .../bindings/display/panel/novatek,nt36672e.yaml   |     1 -
 .../bindings/display/panel/novatek,nt37705.yaml    |    71 +
 .../bindings/display/panel/novatek,nt37801.yaml    |     1 -
 .../bindings/display/panel/novatek,nt51021.yaml    |     1 -
 .../bindings/display/panel/panel-simple-dsi.yaml   |     2 +
 .../bindings/display/panel/panel-simple.yaml       |     1 +
 .../bindings/display/panel/raydium,rm67191.yaml    |     1 -
 .../bindings/display/panel/raydium,rm67200.yaml    |     1 -
 .../bindings/display/panel/raydium,rm69220.yaml    |     1 -
 .../bindings/display/panel/raydium,rm692e5.yaml    |     1 -
 .../bindings/display/panel/renesas,r61307.yaml     |     1 -
 .../bindings/display/panel/renesas,r69328.yaml     |     1 -
 .../display/panel/rocktech,jh057n00900.yaml        |     2 +
 .../bindings/display/panel/ronbo,rb070d30.yaml     |     1 -
 .../bindings/display/panel/samsung,ams581vf01.yaml |     1 -
 .../bindings/display/panel/samsung,ams639rq08.yaml |     1 -
 .../bindings/display/panel/samsung,ams644vk04.yaml |    76 +
 .../bindings/display/panel/samsung,s6e3ha8.yaml    |    52 +-
 .../bindings/display/panel/samsung,s6e63m0.yaml    |     8 +
 .../display/panel/samsung,s6e88a0-ams452ef01.yaml  |     1 -
 .../bindings/display/panel/samsung,sofef01-m.yaml  |     1 -
 .../bindings/display/panel/sony,td4353-jdi.yaml    |     1 -
 .../display/panel/sony,tulip-truly-nt35521.yaml    |     1 -
 .../display/panel/startek,kd070fhfid015.yaml       |     1 -
 .../bindings/display/panel/synaptics,r63353.yaml   |     1 -
 .../display/panel/truly,wqhd60-nt36850.yaml        |    98 +
 .../display/panel/visionox,g2647fb105.yaml         |     1 -
 .../bindings/display/panel/visionox,r66451.yaml    |     1 -
 .../bindings/display/panel/visionox,rm69299.yaml   |     1 -
 .../bindings/display/panel/visionox,rm692e5.yaml   |     1 -
 .../bindings/display/panel/visionox,vtdr6130.yaml  |     1 -
 .../bindings/display/panel/xinpeng,xpp055c272.yaml |     1 -
 .../display/rockchip/rockchip,analogix-dp.yaml     |    28 +-
 .../display/rockchip/rockchip,rk3399-cdn-dp.yaml   |    19 +-
 .../bindings/display/rockchip/rockchip-vop2.yaml   |    46 +-
 .../devicetree/bindings/display/ste,mcde.yaml      |    11 +-
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  |    43 +-
 .../bindings/display/ti/ti,am625-oldi.yaml         |     3 +
 .../bindings/display/ti/ti,am62l-dss.yaml          |   136 +
 .../bindings/display/ti/ti,am65x-dss.yaml          |   149 +-
 .../bindings/display/verisilicon,dc.yaml           |     1 +
 .../devicetree/bindings/gpu/arm,mali-gen5-am.yaml  |    63 +
 .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      |    87 +-
 .../devicetree/bindings/vendor-prefixes.yaml       |    10 +
 .../gpu/amdgpu/display/display-manager.rst         |     3 +
 Documentation/gpu/drm-mm.rst                       |     6 +
 Documentation/gpu/drm-ras.rst                      |    23 +-
 Documentation/gpu/nova/core/interrupts.rst         |     7 +-
 Documentation/gpu/nova/core/todo.rst               |    12 -
 Documentation/gpu/todo.rst                         |    19 -
 Documentation/gpu/xe/index.rst                     |     2 +
 Documentation/gpu/xe/xe_device.rst                 |     2 +-
 Documentation/gpu/xe/xe_firmware.rst               |     6 -
 Documentation/gpu/xe/xe_pci_error.rst              |     8 +
 Documentation/gpu/xe/xe_vsec.rst                   |    14 +
 Documentation/netlink/specs/drm_ras.yaml           |   170 +-
 MAINTAINERS                                        |    63 +-
 drivers/accel/amdxdna/Kconfig                      |     3 +-
 drivers/accel/amdxdna/Makefile                     |     1 +
 drivers/accel/amdxdna/aie.c                        |    33 +-
 drivers/accel/amdxdna/aie.h                        |    48 +-
 drivers/accel/amdxdna/aie2_ctx.c                   |   173 +-
 drivers/accel/amdxdna/aie2_message.c               |    12 +-
 drivers/accel/amdxdna/aie2_pci.c                   |    92 +-
 drivers/accel/amdxdna/aie2_pci.h                   |    41 +-
 drivers/accel/amdxdna/aie2_pm.c                    |    10 +-
 drivers/accel/amdxdna/aie4_ctx.c                   |  1626 +-
 drivers/accel/amdxdna/aie4_error.c                 |   560 +
 drivers/accel/amdxdna/aie4_host_queue.h            |    72 +-
 drivers/accel/amdxdna/aie4_message.c               |   318 +-
 drivers/accel/amdxdna/aie4_msg_priv.h              |   295 +-
 drivers/accel/amdxdna/aie4_pci.c                   |  1059 +-
 drivers/accel/amdxdna/aie4_pci.h                   |   182 +-
 drivers/accel/amdxdna/aie4_sriov.c                 |    66 +-
 drivers/accel/amdxdna/aie_smu.c                    |    20 +-
 drivers/accel/amdxdna/amdxdna_ctx.c                |    90 +-
 drivers/accel/amdxdna/amdxdna_ctx.h                |    34 +-
 drivers/accel/amdxdna/amdxdna_debugfs.c            |     3 +
 drivers/accel/amdxdna/amdxdna_error.h              |    10 +
 drivers/accel/amdxdna/amdxdna_gem.c                |   520 +-
 drivers/accel/amdxdna/amdxdna_gem.h                |    31 +-
 drivers/accel/amdxdna/amdxdna_mailbox.c            |    18 +
 drivers/accel/amdxdna/amdxdna_mailbox.h            |    17 +
 drivers/accel/amdxdna/amdxdna_pci_drv.c            |   100 +-
 drivers/accel/amdxdna/amdxdna_pci_drv.h            |    29 +-
 drivers/accel/amdxdna/amdxdna_pm.c                 |    26 +
 drivers/accel/amdxdna/amdxdna_pm.h                 |     2 +
 drivers/accel/amdxdna/amdxdna_sysfs.c              |     2 +-
 drivers/accel/amdxdna/amdxdna_ubuf.c               |   243 +-
 drivers/accel/amdxdna/amdxdna_ubuf.h               |     8 +-
 drivers/accel/amdxdna/npu1_regs.c                  |    20 +-
 drivers/accel/amdxdna/npu3_regs.c                  |   183 +-
 drivers/accel/amdxdna/npu4_regs.c                  |    30 +-
 drivers/accel/ethosu/ethosu_gem.c                  |     2 +-
 drivers/accel/ethosu/ethosu_job.c                  |     2 +-
 drivers/accel/ivpu/ivpu_debugfs.c                  |    29 -
 drivers/accel/ivpu/ivpu_drv.c                      |    17 +-
 drivers/accel/ivpu/ivpu_drv.h                      |    10 +-
 drivers/accel/ivpu/ivpu_fw.c                       |   175 +-
 drivers/accel/ivpu/ivpu_fw.h                       |     1 +
 drivers/accel/ivpu/ivpu_gem.c                      |    11 +-
 drivers/accel/ivpu/ivpu_gem_userptr.c              |    65 +-
 drivers/accel/ivpu/ivpu_hw.c                       |    13 -
 drivers/accel/ivpu/ivpu_hw.h                       |     1 -
 drivers/accel/ivpu/ivpu_hw_btrs.c                  |     7 +-
 drivers/accel/ivpu/ivpu_job.c                      |     5 +-
 drivers/accel/ivpu/ivpu_mmu.c                      |     6 +-
 drivers/accel/ivpu/ivpu_mmu_context.c              |    22 +-
 drivers/accel/ivpu/ivpu_mmu_context.h              |     5 +-
 drivers/accel/ivpu/ivpu_pm.c                       |     2 +-
 drivers/accel/ivpu/vpu_boot_api.h                  |    36 +-
 drivers/accel/qaic/Kconfig                         |     1 +
 drivers/accel/qaic/Makefile                        |     1 +
 drivers/accel/qaic/qaic.h                          |    19 +
 drivers/accel/qaic/qaic_control.c                  |     2 +
 drivers/accel/qaic/qaic_data.c                     |     6 +-
 drivers/accel/qaic/qaic_drv.c                      |    15 +
 drivers/accel/qaic/qaic_telemetry.c                |   564 +
 drivers/accel/qaic/qaic_telemetry.h                |    14 +
 drivers/accel/rocket/rocket_core.c                 |    21 +-
 drivers/accel/rocket/rocket_job.c                  |    38 +-
 drivers/android/binder/process.rs                  |    13 +-
 drivers/dma-buf/dma-buf.c                          |    67 +-
 drivers/dma-buf/dma-fence-array.c                  |     2 +-
 drivers/dma-buf/dma-fence-chain.c                  |     4 +-
 drivers/dma-buf/dma-fence.c                        |    60 +-
 drivers/dma-buf/st-dma-fence-chain.c               |     2 +-
 drivers/dma-buf/st-dma-fence-unwrap.c              |     2 +-
 drivers/dma-buf/st-dma-fence.c                     |     2 +-
 drivers/dma-buf/st-dma-resv.c                      |     2 +-
 drivers/dma-buf/sw_sync.c                          |     2 +-
 drivers/dma-buf/udmabuf.c                          |    13 +-
 drivers/firmware/Kconfig                           |    16 -
 drivers/firmware/Makefile                          |     1 -
 drivers/firmware/sysfb.c                           |    33 -
 drivers/firmware/sysfb_simplefb.c                  |   140 -
 drivers/gpu/buddy.c                                |   159 +-
 drivers/gpu/drm/adp/adp_drv.c                      |    17 +-
 drivers/gpu/drm/amd/amdgpu/Makefile                |    52 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |    38 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |     6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_afmt.c           |   106 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c         |    17 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h         |    10 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |    10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v11.c |    12 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12.c |    12 -
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c   |    14 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v13.c |   521 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   |    24 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c       |   416 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.h       |    10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c   |     2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c           |     4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_connectors.c     |  2063 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c             |    14 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |    12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c        |   346 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |   224 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c      |    83 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_display.c        |   670 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_display.h        |    13 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |   252 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h            |     5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_encoders.c       |   262 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c |     7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c          |    31 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c           |     4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |    45 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h            |     3 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c            |   128 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h            |    45 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |    60 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h            |     2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.h            |     1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_i2c.c            |   176 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_i2c.h            |     4 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c             |    11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c            |   180 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h            |    26 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_irq.c            |     1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h            |     1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c           |     7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c            |    32 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c          |   100 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h          |     6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c            |   547 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h            |    67 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_mode.h           |    90 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c           |   150 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.h           |    88 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c         |    71 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.h         |     3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c            |   142 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h            |     8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp_ta.c         |    17 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |    16 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |    13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_seq64.c          |     7 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_trace.h          |    16 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c           |   782 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h           |   170 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |    66 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h            |    13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |   300 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h         |    24 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c          |    12 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h          |    11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |    80 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |    10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c    |    15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c            |    20 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c            |    50 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c           |   710 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h           |    73 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c      |   796 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vkms.c           |    66 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   337 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |    58 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c         |    18 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h    |    11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |     6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c        |    26 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |     5 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c            |   128 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h            |    26 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c           |     6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.h           |     8 +-
 drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h        |     4 +
 drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c         |     4 +-
 drivers/gpu/drm/amd/amdgpu/atombios_crtc.c         |   885 -
 drivers/gpu/drm/amd/amdgpu/atombios_crtc.h         |    60 -
 drivers/gpu/drm/amd/amdgpu/atombios_dp.c           |   770 -
 drivers/gpu/drm/amd/amdgpu/atombios_dp.h           |    42 -
 drivers/gpu/drm/amd/amdgpu/atombios_encoders.c     |  2126 -
 drivers/gpu/drm/amd/amdgpu/atombios_encoders.h     |    78 -
 drivers/gpu/drm/amd/amdgpu/atombios_i2c.c          |   176 -
 drivers/gpu/drm/amd/amdgpu/cik.c                   |    18 +-
 drivers/gpu/drm/amd/amdgpu/clearstate_gfx13.h      |   121 +
 drivers/gpu/drm/amd/amdgpu/dce_v10_0.c             |  3595 --
 drivers/gpu/drm/amd/amdgpu/dce_v6_0.c              |  3502 --
 drivers/gpu/drm/amd/amdgpu/dce_v8_0.c              |  3536 --
 .../gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c |    54 -
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c             |   181 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   271 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   225 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |   156 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c             |  5814 ++
 .../drm/amd/amdgpu/{atombios_i2c.h =3D> gfx_v13_0.h} |    14 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c              |     4 +
 drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c              |    27 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c              |    27 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |    66 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c            |     5 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h            |     2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c            |   147 +-
 drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c        |    50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v12_0.c          |    50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c          |    77 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v13_0.c          |   529 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v13_0.h          |    29 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v1_0.c           |    47 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v1_2.c           |    59 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v2_0.c           |    50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v2_1.c           |    50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c           |    55 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c         |    55 +
 drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c             |    26 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v11_0.c             |    41 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c             |   100 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c             |    32 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c             |  1001 +
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.h             |    30 +
 drivers/gpu/drm/amd/amdgpu/gmc_v6_0.c              |    21 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c              |    41 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c              |    41 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c              |    43 +-
 drivers/gpu/drm/amd/amdgpu/hdp_v8_0.c              |    13 +
 drivers/gpu/drm/amd/amdgpu/imu_v13_0.c             |   289 +
 drivers/gpu/drm/amd/amdgpu/imu_v13_0.h             |    29 +
 drivers/gpu/drm/amd/amdgpu/jpeg_v1_0.c             |    12 +-
 drivers/gpu/drm/amd/amdgpu/jpeg_v2_0.c             |    11 +-
 drivers/gpu/drm/amd/amdgpu/jpeg_v4_0_3.c           |    11 +-
 drivers/gpu/drm/amd/amdgpu/jpeg_v5_0_2.c           |     2 +
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c            |     2 +
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c         |    94 +-
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c             |    35 +-
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c             |    14 +-
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             |   180 +-
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c             |  1862 +
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.h             |    29 +
 drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c          |    43 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c              |    34 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h              |     2 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c              |   115 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h              |     4 +
 drivers/gpu/drm/amd/amdgpu/nbif_v6_3_1.c           |   359 +-
 drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c            |     2 +-
 drivers/gpu/drm/amd/amdgpu/nbio_v4_3.c             |   253 +-
 drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c           |   316 +-
 drivers/gpu/drm/amd/amdgpu/nbio_v7_11_4.c          |   452 +
 .../drm/amd/amdgpu/{dce_v6_0.h =3D> nbio_v7_11_4.h}  |    12 +-
 drivers/gpu/drm/amd/amdgpu/nbio_v7_11_5.c          |   250 +-
 drivers/gpu/drm/amd/amdgpu/nbio_v7_9.c             |   373 +-
 drivers/gpu/drm/amd/amdgpu/nvd.h                   |     2 +
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h            |    14 +-
 drivers/gpu/drm/amd/amdgpu/psp_v13_0.c             |     4 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c           |    60 +-
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_8.c           |    11 +
 drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c           |     1 -
 drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c             |    39 +-
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c             |  1840 +
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.h             |    30 +
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0_0_pkt_open.h  |  3988 ++
 drivers/gpu/drm/amd/amdgpu/si.c                    |     9 +-
 drivers/gpu/drm/amd/amdgpu/soc21.c                 |     2 +
 drivers/gpu/drm/amd/amdgpu/soc24.c                 |     2 +
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.c              |     4 +-
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c              |   547 +
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.h              |    30 +
 drivers/gpu/drm/amd/amdgpu/soc_v2_0_d.h            |   680 +
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c              |     1 +
 drivers/gpu/drm/amd/amdgpu/vcn_v5_0_2.c            |     2 +
 drivers/gpu/drm/amd/amdgpu/vi.c                    |    15 +-
 drivers/gpu/drm/amd/amdkfd/Makefile                |     2 +
 drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h     |  1627 +-
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm |    67 +-
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx13.asm |  1105 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   108 +-
 drivers/gpu/drm/amd/amdkfd/kfd_crat.c              |    76 +-
 drivers/gpu/drm/amd/amdkfd/kfd_crat.h              |     2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c             |    50 +-
 drivers/gpu/drm/amd/amdkfd/kfd_debug.h             |     6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c           |    25 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |    34 +-
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  |   501 +-
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.h  |     4 +-
 .../drm/amd/amdkfd/kfd_device_queue_manager_v13.c  |    90 +
 drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c          |     4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.c            |   122 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.h            |     6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_int_process_v10.c   |     2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_int_process_v11.c   |    17 +-
 drivers/gpu/drm/amd/amdkfd/kfd_int_process_v12_1.c |     2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_int_process_v9.c    |    78 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager.c       |     2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c   |    11 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c   |    11 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c   |    18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c |   139 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c   |   459 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c    |    16 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c    |     4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |    35 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |   172 +-
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |    57 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |     6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |    68 +-
 drivers/gpu/drm/amd/amdkfd/kfd_topology.c          |    31 +-
 drivers/gpu/drm/amd/amdkfd/kfd_topology.h          |     1 +
 drivers/gpu/drm/amd/amdkfd/soc15_int.h             |     1 +
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |   417 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |    94 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.c    |   256 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.h    |     9 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_color.c    |    23 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_colorop.c  |     4 +
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |   415 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.h    |     6 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c  |    15 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c |   239 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c   |     7 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |   466 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c |    90 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c |    55 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_hdcp.c |     3 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |    86 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.h  |     6 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  |    14 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h  |     4 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_irq_params.h   |     2 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c  |    37 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    |    80 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c    |     9 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.h    |     2 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_psr.c  |    27 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_psr.h  |     2 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_replay.c   |    48 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_replay.h   |     3 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_services.c |     2 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_trace.h    |     2 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_wb.c   |    52 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_wb.h   |     4 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/dc_fpu.c     |     5 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_audio_test.c |    86 +-
 .../amdgpu_dm/tests/amdgpu_dm_backlight_test.c     |   907 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_color_test.c |    26 +-
 .../amdgpu_dm/tests/amdgpu_dm_colorop_test.c       |     2 +-
 .../amdgpu_dm/tests/amdgpu_dm_connector_test.c     |  1054 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_crc_test.c   |   135 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c  |   467 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c  |   577 +-
 .../amdgpu_dm/tests/amdgpu_dm_freesync_test.c      |    79 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_hdcp_test.c  |    31 +-
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c       |    54 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_irq_test.c   |   390 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_ism_test.c   |   110 +
 .../amdgpu_dm/tests/amdgpu_dm_kunit_helpers.c      |     4 +-
 .../amdgpu_dm/tests/amdgpu_dm_mst_types_test.c     |    90 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_psr_test.c   |    95 +-
 .../amdgpu_dm/tests/amdgpu_dm_quirks_test.c        |     6 +-
 .../amdgpu_dm/tests/amdgpu_dm_replay_test.c        |   237 +-
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_test.c   |   298 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_wb_test.c    |    19 +-
 drivers/gpu/drm/amd/display/dc/Makefile            |    15 +
 .../drm/amd/display/dc/bls_builder/bls_builder.c   |    40 +
 .../drm/amd/display/dc/bls_builder/bls_builder.h   |   155 +
 .../display/dc/bls_builder/bls_builder_internal.h  |    15 +
 .../dc/bls_builder/bls_builder_legacy_init.h       |   128 +
 .../dc/bls_builder/bls_builder_private_types.h     |   174 +
 .../dc/bls_builder/dcn401_builder_internal.c       |  1829 +
 .../dc/bls_builder/dcn401_builder_internal.h       |   201 +
 .../display/dc/bls_builder/dcn401_init_builder.c   |   535 +
 .../display/dc/bls_builder/dcn401_init_builder.h   |    26 +
 .../dc/bls_builder/dcn401_init_builder_legacy.c    |  1148 +
 .../dc/bls_builder/dcn401_init_builder_legacy.h    |    18 +
 .../dc/bls_builder/dcn401_non_seamless_builder.c   |   569 +
 .../display/dc/bls_builder/dcn401_query_builder.c  |    41 +
 .../dc/bls_builder/dcn401_seamless_builder.c       |  1371 +
 .../gpu/drm/amd/display/dc/bls_builder/dmub_abi.h  |    13 +
 .../drm/amd/display/dc/bls_executor/bls_executor.c |  1987 +
 .../drm/amd/display/dc/bls_executor/bls_executor.h |    21 +
 drivers/gpu/drm/amd/display/dc/clk_mgr/clk_mgr.c   |    83 +
 .../amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c    |     3 +
 .../amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c |    26 +-
 .../amd/display/dc/clk_mgr/dcn32/dcn32_clk_mgr.c   |     8 +-
 .../amd/display/dc/clk_mgr/dcn401/dcn401_clk_mgr.c |   170 +-
 .../amd/display/dc/clk_mgr/dcn401/dcn401_clk_mgr.h |    15 +-
 .../amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c   |    28 +-
 .../amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c |    23 +-
 .../amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.h |     1 +
 .../amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c   |   212 +-
 .../amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.h   |    14 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c           |   349 +-
 .../gpu/drm/amd/display/dc/core/dc_hw_sequencer.c  |  1277 +-
 drivers/gpu/drm/amd/display/dc/core/dc_resource.c  |   286 +-
 .../drm/amd/display/dc/core/dc_resource_helper.c   |    51 +
 drivers/gpu/drm/amd/display/dc/core/dc_state.c     |    32 +
 drivers/gpu/drm/amd/display/dc/core/dc_stream.c    |    38 +
 drivers/gpu/drm/amd/display/dc/core2/dc_core2.c    |   446 +-
 drivers/gpu/drm/amd/display/dc/core2/dc_core2.h    |    14 +-
 .../gpu/drm/amd/display/dc/core2/dc_core2_init.c   |   321 +-
 .../gpu/drm/amd/display/dc/core2/dc_core2_init.h   |     5 +-
 .../amd/display/dc/core2/dc_core2_legacy_init.c    |   236 +
 .../amd/display/dc/core2/dc_core2_legacy_init.h    |    17 +
 drivers/gpu/drm/amd/display/dc/dc.h                |   123 +-
 .../drm/amd/display/dc/dc_api_dispatch/api_shim.c  |    48 +-
 .../drm/amd/display/dc/dc_api_dispatch/api_shim.h  |    20 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c       |   141 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h       |    46 +-
 drivers/gpu/drm/amd/display/dc/dc_dp_types.h       |    11 +-
 drivers/gpu/drm/amd/display/dc/dc_dsc.h            |     1 +
 drivers/gpu/drm/amd/display/dc/dc_fused_io.c       |     4 +-
 drivers/gpu/drm/amd/display/dc/dc_hdmi_types.h     |     1 +
 drivers/gpu/drm/amd/display/dc/dc_hw_types.h       |    23 +-
 drivers/gpu/drm/amd/display/dc/dc_memory_pool.c    |     1 +
 drivers/gpu/drm/amd/display/dc/dc_memory_pool.h    |     2 +
 drivers/gpu/drm/amd/display/dc/dc_probe.h          |    74 +-
 drivers/gpu/drm/amd/display/dc/dc_spl_translate.c  |    18 +-
 drivers/gpu/drm/amd/display/dc/dc_state_priv.h     |    29 +
 drivers/gpu/drm/amd/display/dc/dc_stream.h         |    12 +
 drivers/gpu/drm/amd/display/dc/dc_types.h          |     3 +
 .../drm/amd/display/dc/dccg/dcn314/dcn314_dccg.c   |     4 +-
 .../gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.c |    21 +-
 .../gpu/drm/amd/display/dc/dccg/dcn35/dcn35_dccg.h |     3 +-
 .../gpu/drm/amd/display/dc/dccg/dcn42/dcn42_dccg.c |     2 +-
 drivers/gpu/drm/amd/display/dc/dce/dce_aux.c       |    11 +-
 drivers/gpu/drm/amd/display/dc/dce/dce_aux.h       |    18 +-
 .../gpu/drm/amd/display/dc/dce/dce_clock_source.c  |    25 +
 drivers/gpu/drm/amd/display/dc/dce/dmub_abm.c      |    66 +-
 drivers/gpu/drm/amd/display/dc/dce/dmub_abm.h      |     2 +
 drivers/gpu/drm/amd/display/dc/dce/dmub_replay.c   |     1 +
 drivers/gpu/drm/amd/display/dc/dce/dmub_replay.h   |     1 -
 .../gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c |     4 +-
 .../display/dc/dcn10/dcn10_hw_sequencer_debug.c    |   163 +
 .../gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c |     2 +
 .../dc/dio/dcn401/dcn401_dio_stream_encoder.c      |    15 +
 .../dc/dio/dcn401/dcn401_dio_stream_encoder.h      |     4 +
 .../display/dc/dio/dcn42/dcn42_dio_link_encoder.c  |    12 +-
 .../dc/dio/dcn42/dcn42_dio_stream_encoder.c        |     2 +-
 .../dc/dio/dcn60/dcn60_dio_stream_encoder.c        |     2 +-
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |     6 +-
 .../dml2_0/dml21/inc/bounding_boxes/dcn42_soc_bb.h |     8 +-
 .../dml2_0/dml21/inc/dml_top_display_cfg_types.h   |     1 +
 .../display/dc/dml2_0/dml21/inc/dml_top_types.h    |     2 +
 .../dc/dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c   |    43 +-
 .../dml21/src/dml2_core/dml2_core_dcn4_calcs.c     |     9 +-
 .../src/dml2_core/dml2_core_dcn5_calcs_dchub.c     |    74 +-
 .../dml2_core/dml2_core_dcn5_funcs_mode_support.c  |    35 +-
 .../dml21/src/dml2_core/dml2_core_dcn6_calcs.h     |     6 +-
 .../src/dml2_core/dml2_core_dcn6_calcs_dchub.c     |    75 +-
 .../src/dml2_core/dml2_core_dcn6_calcs_dchub.h     |     6 +-
 .../dml2_core/dml2_core_dcn6_funcs_initialize.c    |     3 +
 .../dml2_core_dcn6_funcs_mode_programming.c        |    59 +-
 .../dml2_core/dml2_core_dcn6_funcs_mode_support.c  |    63 +-
 .../dml21/src/dml2_core/dml2_core_shared_types.h   |     4 +
 .../dml2_0/dml21/src/dml2_core/dml2_core_utils.c   |     4 +
 .../dc/dml2_0/dml21/src/dml2_dpmm/dml2_dpmm_dcn4.c |    20 +-
 .../dc/dml2_0/dml21/src/dml2_dpmm/dml2_dpmm_dcn5.c |    13 +-
 .../dml21/src/dml2_pmo/dml2_pmo_dcn4_fams2.c       |    55 +-
 .../dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn5.h   |     4 +-
 .../dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c   |    52 +-
 .../dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.h   |     9 +-
 .../src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c  |   254 +-
 .../alternate_pstate_shared_lib.c                  |    13 +-
 .../alternate_pstate_shared_lib.h                  |     1 +
 .../src/dml2_utm_soc_bb/dml2_utm_soc_bb_dcn5.c     |     1 +
 .../src/dml2_utm_soc_bb/dml2_utm_soc_bb_dcn6.c     |    20 +-
 .../dml21/src/inc/dml2_internal_shared_types.h     |    26 +-
 .../dml21_wrapper/dml21_translation_helper.c       |    28 +-
 .../display/dc/dml2_wrapper/dml2_mall_phantom.c    |     1 -
 .../drm/amd/display/dc/dml2_wrapper/dml2_wrapper.h |     1 +
 .../amd/display/dc/dmub_messenger/dmub_messenger.c |    81 +
 .../amd/display/dc/dmub_messenger/dmub_messenger.h |    55 +
 .../gpu/drm/amd/display/dc/dpp/dcn10/dcn10_dpp.c   |     4 +-
 .../gpu/drm/amd/display/dc/dpp/dcn10/dcn10_dpp.h   |     3 +-
 .../gpu/drm/amd/display/dc/dpp/dcn20/dcn20_dpp.c   |     4 +-
 .../gpu/drm/amd/display/dc/dpp/dcn201/dcn201_dpp.c |     4 +-
 .../gpu/drm/amd/display/dc/dpp/dcn30/dcn30_dpp.c   |    76 +-
 .../gpu/drm/amd/display/dc/dpp/dcn30/dcn30_dpp.h   |     9 +-
 .../gpu/drm/amd/display/dc/dpp/dcn401/dcn401_dpp.c |     4 +-
 .../gpu/drm/amd/display/dc/dpp/dcn401/dcn401_dpp.h |    11 +-
 .../amd/display/dc/dpp/dcn401/dcn401_dpp_dscl.c    |    48 +-
 .../gpu/drm/amd/display/dc/dpp/dcn42/dcn42_dpp.c   |     4 +-
 .../gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.c   |     4 +-
 .../gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h   |     3 +-
 .../gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c   |    58 +-
 .../gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h   |    16 +-
 .../drm/amd/display/dc/dpp/dcn60/dcn60_dpp_dscl.c  |    24 +-
 drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c        |    24 +-
 .../gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c   |     1 +
 drivers/gpu/drm/amd/display/dc/dsc/dsc.h           |     1 +
 drivers/gpu/drm/amd/display/dc/gpio/gpio_service.c |    19 +
 .../drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c |     4 +-
 .../drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.h |     2 +
 .../drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c |    15 +-
 .../amd/display/dc/hubbub/dcn201/dcn201_hubbub.c   |     4 +-
 .../drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.c |     4 +-
 .../drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.h |     1 +
 .../drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.c |     8 +-
 .../drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.h |     1 +
 .../amd/display/dc/hubbub/dcn301/dcn301_hubbub.c   |     1 +
 .../drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c |    17 +-
 .../drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c |    26 +-
 .../drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c |    10 +-
 .../drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.h |     2 +
 .../amd/display/dc/hubbub/dcn401/dcn401_hubbub.c   |    15 +-
 .../amd/display/dc/hubbub/dcn401/dcn401_hubbub.h   |     3 +-
 .../drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c |    23 +-
 .../drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.h |     3 +-
 .../drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c |   120 +-
 .../gpu/drm/amd/display/dc/hubp/dcn20/dcn20_hubp.h |     3 +-
 .../gpu/drm/amd/display/dc/hubp/dcn50/dcn50_hubp.c |    52 +-
 .../gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c |    35 +
 .../gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.h |     1 +
 .../drm/amd/display/dc/hwss/dce110/dce110_hwseq.c  |    87 +-
 .../drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c    |   231 +-
 .../drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h    |    11 +-
 .../gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c |     1 +
 .../drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c    |   123 +-
 .../drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.h    |    14 +-
 .../gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c |     1 +
 .../drm/amd/display/dc/hwss/dcn201/dcn201_init.c   |     1 +
 .../drm/amd/display/dc/hwss/dcn21/dcn21_hwseq.c    |   108 +-
 .../gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c |     1 +
 .../drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c    |    34 +-
 .../drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.h    |    10 +-
 .../gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c |     1 +
 .../drm/amd/display/dc/hwss/dcn301/dcn301_init.c   |     1 +
 .../drm/amd/display/dc/hwss/dcn302/dcn302_hwseq.c  |    15 +-
 .../drm/amd/display/dc/hwss/dcn302/dcn302_hwseq.h  |     6 +-
 .../drm/amd/display/dc/hwss/dcn303/dcn303_hwseq.c  |    11 +-
 .../drm/amd/display/dc/hwss/dcn303/dcn303_hwseq.h  |     6 +-
 .../drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c    |    31 +-
 .../drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.h    |     3 +-
 .../gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c |     1 +
 .../drm/amd/display/dc/hwss/dcn314/dcn314_hwseq.c  |    35 +-
 .../drm/amd/display/dc/hwss/dcn314/dcn314_hwseq.h  |     5 +-
 .../drm/amd/display/dc/hwss/dcn314/dcn314_init.c   |     2 +
 .../drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.c    |   116 +-
 .../drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.h    |     8 +-
 .../gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c |     1 +
 .../drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c    |    37 +-
 .../drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.h    |     4 +-
 .../gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c |     2 +
 .../drm/amd/display/dc/hwss/dcn351/dcn351_init.c   |     2 +
 .../drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c  |   374 +-
 .../drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.h  |    16 +-
 .../drm/amd/display/dc/hwss/dcn401/dcn401_init.c   |     9 +-
 .../drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c    |   251 +-
 .../drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.h    |    18 +-
 .../gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c |    10 +-
 .../drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c  |     4 +-
 .../drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c    |     5 +-
 .../drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c    |   337 +-
 .../drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.h    |     3 +-
 .../gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c |     5 +-
 drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h |  1011 +-
 .../drm/amd/display/dc/hwss/hw_sequencer_private.h |    39 +-
 drivers/gpu/drm/amd/display/dc/inc/core_types.h    |    74 +-
 .../gpu/drm/amd/display/dc/inc/dc_core_interface.h |    37 +-
 drivers/gpu/drm/amd/display/dc/inc/hw/abm.h        |    10 +-
 .../drm/amd/display/dc/inc/hw/clk_mgr_internal.h   |    38 +
 drivers/gpu/drm/amd/display/dc/inc/hw/dccg.h       |     6 +-
 drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h   |    28 +-
 drivers/gpu/drm/amd/display/dc/inc/hw/dpp.h        |     3 +-
 drivers/gpu/drm/amd/display/dc/inc/hw/hubp.h       |    12 +
 drivers/gpu/drm/amd/display/dc/inc/hw/hw_shared.h  |     2 +
 drivers/gpu/drm/amd/display/dc/inc/hw/mpc.h        |     1 +
 .../drm/amd/display/dc/inc/hw/timing_generator.h   |     4 -
 drivers/gpu/drm/amd/display/dc/inc/link_service.h  |     6 +-
 .../dc/inc/link_tx.h}                              |    50 +-
 drivers/gpu/drm/amd/display/dc/inc/resource.h      |    21 +-
 .../drm/amd/display/dc/inc/soc_and_ip_translator.h |     4 +-
 drivers/gpu/drm/amd/display/dc/link/Makefile       |    20 +-
 .../amd/display/dc/link/accessories/link_dp_cts.c  |    62 +-
 .../gpu/drm/amd/display/dc/link/link_detection.c   |    33 +-
 .../dc/link/{link_dpms.c =3D> link_dpms_v1.c}        |    97 +-
 .../dc/link/{link_dpms.h =3D> link_dpms_v1.h}        |    39 +-
 drivers/gpu/drm/amd/display/dc/link/link_dpms_v2.c |   284 +
 .../dce_v8_0.h =3D> display/dc/link/link_dpms_v2.h}  |    21 +-
 drivers/gpu/drm/amd/display/dc/link/link_factory.c |   113 +-
 .../drm/amd/display/dc/link/link_hwss_hpo_frl.c    |    62 -
 .../drm/amd/display/dc/link/protocols/link_ddc.c   |     8 +-
 .../display/dc/link/protocols/link_dp_capability.c |    40 +-
 .../dc/link/protocols/link_dp_irq_handler.c        |    14 +-
 .../dc/link/protocols/link_dp_panel_replay.c       |    20 +-
 .../dc/link/protocols/link_edp_panel_control.c     |     9 +-
 .../amd/display/dc/link/protocols/link_hdmi_frl.c  |    43 +-
 .../amd/display/dc/link/protocols/link_hdmi_frl.h  |     1 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v1.c    |    55 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v1.h    |    34 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v2.c    |    83 +
 .../dc/link/tx/link_tx_v2.h}                       |    17 +-
 .../gpu/drm/amd/display/dc/mpc/dcn10/dcn10_mpc.c   |     2 +
 .../gpu/drm/amd/display/dc/mpc/dcn401/dcn401_mpc.c |     2 +-
 .../gpu/drm/amd/display/dc/mpc/dcn401/dcn401_mpc.h |     5 +
 .../gpu/drm/amd/display/dc/mpc/dcn42/dcn42_mpc.c   |    10 +-
 .../gpu/drm/amd/display/dc/mpc/dcn60/dcn60_mpc.c   |     2 +-
 drivers/gpu/drm/amd/display/dc/os_types.h          |     1 -
 .../drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c    |   218 +-
 .../drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h    |     8 +
 .../dc/pmfw_messenger/dcn401_pmfw_messenger.c      |   211 +
 .../amd/display/dc/pmfw_messenger/pmfw_messenger.c |    62 +
 .../amd/display/dc/pmfw_messenger/pmfw_messenger.h |   118 +
 .../display/dc/resource/dce100/dce100_resource.c   |     9 +
 .../amd/display/dc/resource/dcn10/dcn10_resource.c |    27 +
 .../amd/display/dc/resource/dcn10/dcn10_resource.h |     4 +
 .../amd/display/dc/resource/dcn20/dcn20_resource.c |     1 +
 .../display/dc/resource/dcn201/dcn201_resource.c   |     1 +
 .../amd/display/dc/resource/dcn21/dcn21_resource.c |     1 +
 .../amd/display/dc/resource/dcn30/dcn30_resource.c |     1 +
 .../display/dc/resource/dcn301/dcn301_resource.c   |     1 +
 .../display/dc/resource/dcn302/dcn302_resource.c   |     1 +
 .../display/dc/resource/dcn303/dcn303_resource.c   |     1 +
 .../amd/display/dc/resource/dcn31/dcn31_resource.c |     1 +
 .../display/dc/resource/dcn314/dcn314_resource.c   |     1 +
 .../display/dc/resource/dcn315/dcn315_resource.c   |     1 +
 .../display/dc/resource/dcn316/dcn316_resource.c   |     1 +
 .../amd/display/dc/resource/dcn32/dcn32_resource.c |     1 +
 .../display/dc/resource/dcn321/dcn321_resource.c   |     1 +
 .../amd/display/dc/resource/dcn35/dcn35_resource.c |     1 +
 .../display/dc/resource/dcn351/dcn351_resource.c   |     1 +
 .../amd/display/dc/resource/dcn36/dcn36_resource.c |     1 +
 .../display/dc/resource/dcn401/dcn401_resource.c   |     1 +
 .../display/dc/resource/dcn401/dcn401_resource.h   |     1 +
 .../amd/display/dc/resource/dcn42/dcn42_resource.c |     8 +-
 .../display/dc/resource/dcn42/dcn42_resource_fpu.c |    22 -
 .../display/dc/resource/dcn42/dcn42_resource_fpu.h |     1 -
 .../display/dc/resource/dcn42b/dcn42b_resource.c   |    84 +-
 .../display/dc/resource/dcn42b/dcn42b_resource.h   |     6 +
 .../amd/display/dc/resource/dcn60/dcn60_resource.c |    48 +-
 .../amd/display/dc/resource/dcn60/dcn60_resource.h |    11 +
 .../dcn401/dcn401_soc_and_ip_translator.c          |     4 +-
 .../dcn42/dcn42_soc_and_ip_translator.c            |     4 +-
 .../dcn42b/dcn42b_soc_and_ip_translator.c          |     4 +-
 .../dcn60/dcn60_soc_and_ip_translator.c            |   113 +-
 drivers/gpu/drm/amd/display/dc/sspl/dc_spl.c       |    59 +-
 .../amd/display/dc/sspl/dc_spl_scl_easf_filters.c  |   418 +-
 .../amd/display/dc/sspl/dc_spl_scl_easf_filters.h  |     3 +-
 .../drm/amd/display/dc/state_facts/state_facts.c   |   294 +
 .../drm/amd/display/dc/state_facts/state_facts.h   |   135 +
 .../dc/workaround_manager/workaround_manager.c     |   184 +
 .../dc/workaround_manager/workaround_manager.h     |    46 +
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h        |    12 +
 drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h    |   351 +-
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn401.c |    40 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn401.h |    39 +-
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn42.c  |    44 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn42.h  |    36 +-
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn42b.c |     1 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c  |    38 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.h  |    36 +-
 .../amd/display/include/gpio_service_interface.h   |     6 +
 .../drm/amd/display/include/link_service_types.h   |     2 +-
 .../drm/amd/display/modules/freesync/freesync.c    |     2 +-
 .../drm/amd/display/modules/inc/mod_info_packet.h  |     5 +
 .../gpu/drm/amd/display/modules/inc/mod_power.h    |     7 +
 .../amd/display/modules/info_packet/info_packet.c  |    38 +-
 .../gpu/drm/amd/display/modules/power/power_abm.c  |   145 +-
 .../drm/amd/display/modules/power/power_replay.c   |     2 +-
 drivers/gpu/drm/amd/include/amd_shared.h           |     5 +
 drivers/gpu/drm/amd/include/amdgpu_ptl.h           |     3 +
 .../amd/include/asic_reg/dcn/dcn_3_6_0_offset.h    |     8 +
 .../amd/include/asic_reg/dcn/dcn_3_6_0_sh_mask.h   |    36 +
 .../drm/amd/include/asic_reg/gc/gc_11_0_0_offset.h |     4 +
 .../amd/include/asic_reg/gc/gc_11_0_0_sh_mask.h    |    54 +
 .../drm/amd/include/asic_reg/gc/gc_13_0_1_offset.h | 16009 ++++++
 .../amd/include/asic_reg/gc/gc_13_0_1_sh_mask.h    | 54977 +++++++++++++++=
++++
 .../drm/amd/include/asic_reg/mp/mp_15_0_3_offset.h |     6 +
 .../amd/include/asic_reg/mp/mp_15_0_3_sh_mask.h    |     9 +
 .../amd/include/asic_reg/nbif/nbif_4_10_0_offset.h |   103 +
 .../include/asic_reg/nbif/nbif_4_10_0_sh_mask.h    |   573 +
 drivers/gpu/drm/amd/include/atomfirmware.h         |     3 +-
 drivers/gpu/drm/amd/include/cgs_common.h           |    74 +-
 drivers/gpu/drm/amd/include/discovery.h            |     5 +-
 .../amd/include/ivsrcid/gfx/irqsrcs_gfx_13_0_1.h   |    77 +
 drivers/gpu/drm/amd/include/kgd_pp_interface.h     |     3 +
 drivers/gpu/drm/amd/include/mes_v11_api_def.h      |    10 +
 drivers/gpu/drm/amd/include/mes_v12_api_def.h      |    13 +-
 drivers/gpu/drm/amd/include/mes_v13_api_def.h      |   890 +
 drivers/gpu/drm/amd/include/v12_structs.h          |   133 +
 drivers/gpu/drm/amd/include/v13_structs.h          |  2289 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c                |     7 +
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 |    31 +-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu7_hwmgr.c    |   117 +-
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c          |    64 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h      |    47 +-
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c    |    62 +-
 .../drm/amd/pm/swsmu/smu11/sienna_cichlid_ppt.c    |     2 +-
 .../gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c   |    36 +-
 .../gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_12_ppt.c  |     2 +-
 .../gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c   |     6 +-
 .../gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c   |    95 +-
 .../gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_0_ppt.c   |     2 +
 .../gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c   |     7 +-
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c   |     5 +-
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c   |    19 +-
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.h   |    28 +-
 drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c             |    40 +-
 drivers/gpu/drm/amd/ras/core/aca_v1_0.c            |     7 +
 drivers/gpu/drm/amd/ras/core/core.c                |     3 +-
 drivers/gpu/drm/amd/ras/core/eeprom.c              |     3 +-
 drivers/gpu/drm/amd/ras/core/ras.h                 |     3 +-
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c      |    48 +-
 drivers/gpu/drm/amd/ras/core/ras_mp1_v15_0.c       |    67 +
 drivers/gpu/drm/amd/ras/core/ras_psp.c             |    40 +-
 drivers/gpu/drm/amd/ras/core/ras_psp.h             |     3 +
 drivers/gpu/drm/amd/ras/core/ras_psp_v13_0.c       |    14 +-
 drivers/gpu/drm/amd/ras/core/ras_umc.c             |     9 +-
 drivers/gpu/drm/amd/ras/core/ta_if.h               |     1 +
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c   |     3 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_virt_ras_cmd.c  |    14 +-
 drivers/gpu/drm/amd/ras/ras_mgr/ras_sys.h          |     6 +
 drivers/gpu/drm/arm/Kconfig                        |     4 +-
 drivers/gpu/drm/arm/display/Kconfig                |     2 +
 drivers/gpu/drm/arm/display/komeda/komeda_crtc.c   |    19 +-
 drivers/gpu/drm/arm/display/komeda/komeda_kms.c    |    43 +-
 drivers/gpu/drm/arm/display/komeda/komeda_kms.h    |    11 +-
 .../drm/arm/display/komeda/komeda_private_obj.c    |    31 +-
 .../drm/arm/display/komeda/komeda_wb_connector.c   |    39 +-
 drivers/gpu/drm/arm/hdlcd_drv.c                    |    94 +-
 drivers/gpu/drm/arm/hdlcd_drv.h                    |     1 +
 drivers/gpu/drm/arm/malidp_crtc.c                  |     2 +-
 drivers/gpu/drm/arm/malidp_drv.c                   |     4 +-
 drivers/gpu/drm/arm/malidp_drv.h                   |     3 +-
 drivers/gpu/drm/arm/malidp_mw.c                    |    32 +-
 drivers/gpu/drm/armada/armada_drv.c                |     4 +-
 drivers/gpu/drm/armada/armada_gem.c                |    16 +-
 drivers/gpu/drm/aspeed/aspeed_gfx_drv.c            |     4 +-
 drivers/gpu/drm/aspeed/aspeed_gfx_out.c            |     2 +-
 drivers/gpu/drm/ast/ast_dp.c                       |    18 +-
 drivers/gpu/drm/ast/ast_dp501.c                    |     2 +-
 drivers/gpu/drm/ast/ast_mode.c                     |     4 +-
 drivers/gpu/drm/ast/ast_sil164.c                   |     2 +-
 drivers/gpu/drm/ast/ast_vga.c                      |     2 +-
 drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c       |     4 +-
 drivers/gpu/drm/bridge/Kconfig                     |     1 +
 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c |     2 +-
 drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c |     2 +-
 drivers/gpu/drm/bridge/analogix/analogix_dp_core.c |     4 +-
 drivers/gpu/drm/bridge/chrontel-ch7033.c           |     2 +-
 drivers/gpu/drm/bridge/fsl-ldb.c                   |    48 +-
 drivers/gpu/drm/bridge/inno-hdmi.c                 |     1 -
 drivers/gpu/drm/bridge/lvds-codec.c                |     3 +-
 drivers/gpu/drm/bridge/microchip-lvds.c            |     1 -
 drivers/gpu/drm/bridge/nxp-ptn3460.c               |     2 +-
 drivers/gpu/drm/bridge/sii902x.c                   |    22 +-
 drivers/gpu/drm/bridge/simple-bridge.c             |     2 +-
 drivers/gpu/drm/bridge/synopsys/dw-dp.c            |     1 -
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c       |    18 +-
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c          |    14 +-
 drivers/gpu/drm/bridge/tc358762.c                  |   209 +-
 drivers/gpu/drm/bridge/tc358767.c                  |    10 +-
 drivers/gpu/drm/bridge/tda998x_drv.c               |     3 +-
 drivers/gpu/drm/bridge/ti-sn65dsi86.c              |     6 +-
 drivers/gpu/drm/bridge/ti-tfp410.c                 |     2 +-
 drivers/gpu/drm/ci/drm-misc-ci.yml                 |   147 +
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt      |     2 -
 drivers/gpu/drm/clients/drm_log.c                  |    36 +-
 drivers/gpu/drm/display/drm_bridge_connector.c     |     4 +-
 drivers/gpu/drm/display/drm_dp_helper.c            |    39 +-
 drivers/gpu/drm/display/drm_dp_mst_topology.c      |     2 +-
 drivers/gpu/drm/display/drm_dp_tunnel.c            |    15 +-
 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |     9 +-
 drivers/gpu/drm/drm_atomic.c                       |   317 +-
 drivers/gpu/drm/drm_atomic_state_helper.c          |    67 +-
 drivers/gpu/drm/drm_atomic_uapi.c                  |     4 +-
 drivers/gpu/drm/drm_bridge.c                       |    34 +-
 drivers/gpu/drm/drm_bridge_helper.c                |    31 +-
 drivers/gpu/drm/drm_client_modeset.c               |    14 +-
 drivers/gpu/drm/drm_colorop.c                      |     1 +
 drivers/gpu/drm/drm_connector.c                    |    11 +-
 drivers/gpu/drm/drm_crtc.c                         |     2 +-
 drivers/gpu/drm/drm_crtc_internal.h                |     3 +
 drivers/gpu/drm/drm_displayid_internal.h           |    11 +
 drivers/gpu/drm/drm_drv.c                          |    12 +-
 drivers/gpu/drm/drm_edid.c                         |    73 +-
 drivers/gpu/drm/drm_fb_dma_helper.c                |    78 +-
 drivers/gpu/drm/drm_framebuffer.c                  |    46 +
 drivers/gpu/drm/drm_gem_atomic_helper.c            |    92 -
 drivers/gpu/drm/drm_gem_framebuffer_helper.c       |   116 +-
 drivers/gpu/drm/drm_gpusvm.c                       |    49 +-
 drivers/gpu/drm/drm_gpuvm.c                        |   518 +-
 drivers/gpu/drm/drm_internal.h                     |    14 +
 drivers/gpu/drm/drm_mipi_dbi.c                     |    48 +-
 drivers/gpu/drm/drm_mode_config.c                  |    20 +-
 drivers/gpu/drm/drm_panel.c                        |   130 +-
 drivers/gpu/drm/drm_panic_helper_qr.rs             |    59 +-
 drivers/gpu/drm/drm_prime.c                        |     6 +-
 drivers/gpu/drm/drm_ras.c                          |   863 +-
 drivers/gpu/drm/drm_ras_nl.c                       |    71 +-
 drivers/gpu/drm/drm_ras_nl.h                       |    16 +
 drivers/gpu/drm/drm_rect.c                         |    19 +-
 drivers/gpu/drm/drm_simple_kms_helper.c            |   328 -
 drivers/gpu/drm/drm_vblank.c                       |    70 +-
 drivers/gpu/drm/drm_writeback.c                    |   204 +-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c              |    12 +-
 drivers/gpu/drm/etnaviv/etnaviv_hwdb.c             |    64 +
 drivers/gpu/drm/exynos/exynos_drm_dpi.c            |     2 +-
 drivers/gpu/drm/exynos/exynos_drm_drv.c            |     4 +-
 drivers/gpu/drm/exynos/exynos_drm_vidi.c           |     2 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c               |     4 +-
 drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_kms.c          |     4 +-
 drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c          |     2 +-
 drivers/gpu/drm/gud/gud_connector.c                |    20 +-
 drivers/gpu/drm/gud/gud_drv.c                      |   190 +-
 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_dp.c     |     3 +-
 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_drv.c    |     7 +-
 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_vdac.c   |     3 +-
 drivers/gpu/drm/hisilicon/kirin/kirin_drm_drv.c    |     6 +-
 drivers/gpu/drm/hyperv/hyperv_drm.h                |    42 +-
 drivers/gpu/drm/hyperv/hyperv_drm_drv.c            |    14 +-
 drivers/gpu/drm/hyperv/hyperv_drm_modeset.c        |   174 +-
 drivers/gpu/drm/hyperv/hyperv_drm_proto.c          |   218 +-
 drivers/gpu/drm/i915/Makefile                      |     4 +-
 drivers/gpu/drm/i915/display/i9xx_plane.c          |    23 +-
 drivers/gpu/drm/i915/display/i9xx_wm.c             |    11 +-
 drivers/gpu/drm/i915/display/intel_alpm.c          |     4 +-
 drivers/gpu/drm/i915/display/intel_atomic.c        |     3 +-
 drivers/gpu/drm/i915/display/intel_backlight.h     |    11 +
 drivers/gpu/drm/i915/display/intel_bios.c          |    87 +-
 drivers/gpu/drm/i915/display/intel_bo.c            |     7 +
 drivers/gpu/drm/i915/display/intel_bo.h            |     1 +
 drivers/gpu/drm/i915/display/intel_casf.c          |    30 +-
 drivers/gpu/drm/i915/display/intel_color.c         |     7 +-
 drivers/gpu/drm/i915/display/intel_connector.c     |     6 +-
 drivers/gpu/drm/i915/display/intel_crtc.c          |    22 +-
 .../gpu/drm/i915/display/intel_crtc_state_dump.c   |    22 +-
 drivers/gpu/drm/i915/display/intel_cursor.c        |    20 +-
 drivers/gpu/drm/i915/display/intel_cx0_phy.c       |     6 +-
 drivers/gpu/drm/i915/display/intel_ddi.c           |     8 +-
 drivers/gpu/drm/i915/display/intel_de.c            |   486 +-
 drivers/gpu/drm/i915/display/intel_de.h            |   122 +-
 drivers/gpu/drm/i915/display/intel_display.c       |   389 +-
 drivers/gpu/drm/i915/display/intel_display.h       |     9 +-
 .../drm/i915/display/intel_display_clock_gating.c  |    24 +
 drivers/gpu/drm/i915/display/intel_display_core.h  |    27 +
 .../gpu/drm/i915/display/intel_display_debugfs.c   |   259 +-
 .../gpu/drm/i915/display/intel_display_device.c    |    18 +-
 .../gpu/drm/i915/display/intel_display_device.h    |     2 -
 .../gpu/drm/i915/display/intel_display_driver.c    |    35 +
 .../gpu/drm/i915/display/intel_display_driver.h    |     3 +
 drivers/gpu/drm/i915/display/intel_display_irq.c   |   109 +-
 drivers/gpu/drm/i915/display/intel_display_irq.h   |     3 +-
 .../gpu/drm/i915/display/intel_display_params.c    |     4 +
 .../gpu/drm/i915/display/intel_display_params.h    |     1 +
 drivers/gpu/drm/i915/display/intel_display_power.c |    10 +-
 .../drm/i915/display/intel_display_power_well.c    |    31 +-
 .../gpu/drm/i915/display/intel_display_reg_defs.h  |     4 +-
 drivers/gpu/drm/i915/display/intel_display_regs.h  |    34 +-
 drivers/gpu/drm/i915/display/intel_display_reset.c |     4 +-
 drivers/gpu/drm/i915/display/intel_display_trace.h |   136 +
 drivers/gpu/drm/i915/display/intel_display_types.h |    35 +-
 drivers/gpu/drm/i915/display/intel_display_utils.c |     6 +
 drivers/gpu/drm/i915/display/intel_display_wa.c    |    26 +-
 drivers/gpu/drm/i915/display/intel_display_wa.h    |     4 +-
 drivers/gpu/drm/i915/display/intel_dmc.c           |    11 +-
 drivers/gpu/drm/i915/display/intel_dmc_wl.c        |     6 +-
 drivers/gpu/drm/i915/display/intel_dp.c            |   263 +-
 drivers/gpu/drm/i915/display/intel_dp.h            |     8 +
 drivers/gpu/drm/i915/display/intel_dp_aux.c        |   103 +-
 drivers/gpu/drm/i915/display/intel_dp_hdcp.c       |     4 +-
 drivers/gpu/drm/i915/display/intel_dp_mst.c        |    10 +-
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c      |     4 +-
 drivers/gpu/drm/i915/display/intel_dsb.c           |    18 +-
 drivers/gpu/drm/i915/display/intel_dsb.h           |     1 +
 .../gpu/drm/i915/display/intel_dsi_dcs_backlight.c |     1 +
 drivers/gpu/drm/i915/display/intel_encoder.c       |     4 +-
 drivers/gpu/drm/i915/display/intel_fb.c            |    36 +
 drivers/gpu/drm/i915/display/intel_fb.h            |     2 +
 drivers/gpu/drm/i915/display/intel_fbc.c           |    44 +-
 drivers/gpu/drm/i915/display/intel_fbc_regs.h      |     7 -
 drivers/gpu/drm/i915/display/intel_fbdev.c         |    63 +-
 drivers/gpu/drm/i915/display/intel_fdi.c           |     3 +-
 drivers/gpu/drm/i915/display/intel_flipq.c         |    10 +-
 drivers/gpu/drm/i915/display/intel_gmbus.c         |   224 +-
 drivers/gpu/drm/i915/display/intel_gmbus.h         |     2 +
 drivers/gpu/drm/i915/display/intel_hdcp.c          |    27 +-
 drivers/gpu/drm/i915/display/intel_hdcp.h          |     4 +-
 drivers/gpu/drm/i915/display/intel_hdmi.c          |   131 +-
 drivers/gpu/drm/i915/display/intel_hdmi.h          |     5 +
 drivers/gpu/drm/i915/display/intel_hotplug.c       |     4 +-
 drivers/gpu/drm/i915/display/intel_hotplug_irq.c   |    26 +-
 drivers/gpu/drm/i915/display/intel_initial_plane.c |     4 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |    24 +-
 drivers/gpu/drm/i915/display/intel_modeset_setup.h |     1 +
 drivers/gpu/drm/i915/display/intel_overlay.c       |    31 +-
 drivers/gpu/drm/i915/display/intel_parent.c        |     5 +
 drivers/gpu/drm/i915/display/intel_parent.h        |     1 +
 drivers/gpu/drm/i915/display/intel_pch_refclk.c    |   144 +-
 drivers/gpu/drm/i915/display/intel_pfit.c          |   462 +-
 drivers/gpu/drm/i915/display/intel_pfit.h          |     8 +-
 drivers/gpu/drm/i915/display/intel_pfit_regs.h     |     4 +-
 drivers/gpu/drm/i915/display/intel_pps.c           |     2 +-
 drivers/gpu/drm/i915/display/intel_psr.c           |   382 +-
 drivers/gpu/drm/i915/display/intel_psr_regs.h      |     4 +-
 drivers/gpu/drm/i915/display/intel_sbi.c           |    12 +
 drivers/gpu/drm/i915/display/intel_sbi.h           |     2 +
 drivers/gpu/drm/i915/display/intel_sdvo.c          |     6 +-
 drivers/gpu/drm/i915/display/intel_sprite.c        |    27 +-
 drivers/gpu/drm/i915/display/intel_vblank.c        |    73 +-
 drivers/gpu/drm/i915/display/skl_scaler.c          |    59 +-
 drivers/gpu/drm/i915/display/skl_universal_plane.c |     3 +-
 drivers/gpu/drm/i915/gem/i915_gem_create.c         |     2 +-
 drivers/gpu/drm/i915/gem/i915_gem_dmabuf.c         |     8 +-
 drivers/gpu/drm/i915/gem/i915_gem_object.c         |     2 +-
 drivers/gpu/drm/i915/gem/i915_gem_object.h         |     4 +-
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          |   158 +-
 drivers/gpu/drm/i915/gem/i915_gem_ttm_move.c       |     2 +-
 .../gpu/drm/i915/gem/selftests/i915_gem_dmabuf.c   |     4 +-
 drivers/gpu/drm/i915/gt/intel_gt_irq.h             |     3 +
 drivers/gpu/drm/i915/gt/intel_gt_pm_debugfs.c      |    14 +-
 drivers/gpu/drm/i915/gt/intel_gt_regs.h            |     7 +
 drivers/gpu/drm/i915/gt/intel_reset.c              |     4 +
 drivers/gpu/drm/i915/gt/intel_workarounds.c        |     2 -
 drivers/gpu/drm/i915/gt/selftest_migrate.c         |     9 +-
 drivers/gpu/drm/i915/gt/selftest_reset.c           |    52 +-
 drivers/gpu/drm/i915/gvt/Makefile                  |    48 +-
 .../gpu/drm/i915/gvt/{kvmgt.c =3D> kvmgt_module.c}   |     0
 drivers/gpu/drm/i915/i915_bo.c                     |    14 +-
 drivers/gpu/drm/i915/i915_bo.h                     |     6 -
 drivers/gpu/drm/i915/i915_driver.c                 |    28 +-
 drivers/gpu/drm/i915/i915_drv.h                    |     1 -
 drivers/gpu/drm/i915/i915_gem.c                    |     9 +-
 drivers/gpu/drm/i915/i915_initial_plane.c          |    15 -
 drivers/gpu/drm/i915/i915_irq.c                    |    58 +-
 drivers/gpu/drm/i915/i915_params.c                 |     4 -
 drivers/gpu/drm/i915/i915_params.h                 |     1 -
 drivers/gpu/drm/i915/i915_reg.h                    |    46 +-
 drivers/gpu/drm/i915/i915_request.c                |     2 +-
 drivers/gpu/drm/i915/i915_request.h                |     4 +-
 drivers/gpu/drm/i915/i915_sw_fence_work.c          |     2 +-
 drivers/gpu/drm/i915/i915_vma_resource.c           |     2 +-
 drivers/gpu/drm/i915/intel_clock_gating.c          |    81 +-
 drivers/gpu/drm/i915/intel_clock_gating.h          |     1 +
 drivers/gpu/drm/i915/intel_uncore.c                |   266 +-
 drivers/gpu/drm/i915/intel_uncore.h                |    36 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |     7 +-
 drivers/gpu/drm/i915/selftests/i915_sw_fence.c     |     2 +-
 drivers/gpu/drm/imagination/pvr_ccb.c              |     2 +-
 drivers/gpu/drm/imagination/pvr_device.c           |    43 +-
 drivers/gpu/drm/imagination/pvr_device.h           |    28 +
 drivers/gpu/drm/imagination/pvr_drv.c              |     5 +
 drivers/gpu/drm/imagination/pvr_drv.h              |    37 +-
 drivers/gpu/drm/imagination/pvr_free_list.c        |    15 +-
 drivers/gpu/drm/imagination/pvr_fw.c               |    53 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |    29 +
 drivers/gpu/drm/imagination/pvr_fw_meta.c          |   109 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.h          |    14 -
 .../{pvr_rogue_meta.h =3D> pvr_fw_meta_internal.h}   |   173 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c          |     1 +
 drivers/gpu/drm/imagination/pvr_fw_riscv.c         |    13 +-
 .../gpu/drm/imagination/pvr_fw_riscv_internal.h    |    43 +
 drivers/gpu/drm/imagination/pvr_fw_startstop.c     |    98 +-
 drivers/gpu/drm/imagination/pvr_fw_trace.c         |    25 +-
 drivers/gpu/drm/imagination/pvr_gem.h              |     3 +-
 .../{pvr_rogue_heap_config.h =3D> pvr_heap_config.h} |    26 +-
 drivers/gpu/drm/imagination/pvr_hwrt.c             |    12 +-
 drivers/gpu/drm/imagination/pvr_mmu.c              |    93 +-
 drivers/gpu/drm/imagination/pvr_mmu.h              |     2 +-
 drivers/gpu/drm/imagination/pvr_queue.c            |     2 +-
 drivers/gpu/drm/imagination/pvr_rogue_mmu_defs.h   |   206 +-
 drivers/gpu/drm/imagination/pvr_rogue_riscv.h      |    39 -
 drivers/gpu/drm/imagination/pvr_vm.c               |    72 +-
 drivers/gpu/drm/imagination/pvr_vm.h               |     2 -
 drivers/gpu/drm/imx/Kconfig                        |     1 +
 drivers/gpu/drm/imx/Makefile                       |     1 +
 drivers/gpu/drm/imx/dc/dc-kms.c                    |     4 +-
 drivers/gpu/drm/imx/dcif/Kconfig                   |    15 +
 drivers/gpu/drm/imx/dcif/Makefile                  |     5 +
 drivers/gpu/drm/imx/dcif/dcif-crc.c                |   238 +
 drivers/gpu/drm/imx/dcif/dcif-crc.h                |    54 +
 drivers/gpu/drm/imx/dcif/dcif-crtc.c               |   710 +
 drivers/gpu/drm/imx/dcif/dcif-drv.c                |   250 +
 drivers/gpu/drm/imx/dcif/dcif-drv.h                |    90 +
 drivers/gpu/drm/imx/dcif/dcif-kms.c                |   181 +
 drivers/gpu/drm/imx/dcif/dcif-plane.c              |   300 +
 drivers/gpu/drm/imx/dcif/dcif-reg.h                |   270 +
 drivers/gpu/drm/imx/dcss/dcss-dev.c                |    26 +-
 drivers/gpu/drm/imx/dcss/dcss-kms.c                |     4 +-
 drivers/gpu/drm/imx/ipuv3/imx-drm-core.c           |     4 +-
 drivers/gpu/drm/imx/ipuv3/imx-tve.c                |    12 +-
 drivers/gpu/drm/imx/lcdc/imx-lcdc.c                |     2 +-
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c          |    57 +-
 drivers/gpu/drm/ingenic/ingenic-ipu.c              |     1 +
 drivers/gpu/drm/kmb/kmb_drv.c                      |     3 +-
 drivers/gpu/drm/lima/lima_sched.c                  |     2 +-
 drivers/gpu/drm/logicvc/logicvc_interface.c        |     2 +-
 drivers/gpu/drm/logicvc/logicvc_mode.c             |     4 +-
 drivers/gpu/drm/loongson/lsdc_output_7a1000.c      |     2 +-
 drivers/gpu/drm/loongson/lsdc_output_7a2000.c      |     4 +-
 drivers/gpu/drm/mcde/mcde_clk_div.c                |     4 +-
 drivers/gpu/drm/mcde/mcde_display.c                |    13 +-
 drivers/gpu/drm/mcde/mcde_drm.h                    |     1 -
 drivers/gpu/drm/mcde/mcde_drv.c                    |    63 +-
 drivers/gpu/drm/mcde/mcde_dsi.c                    |     1 -
 drivers/gpu/drm/mediatek/mtk_dpi.c                 |    23 +
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |    10 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |     9 +
 drivers/gpu/drm/mediatek/mtk_hdmi_v2.c             |    46 +-
 drivers/gpu/drm/meson/meson_crtc.c                 |   208 +-
 drivers/gpu/drm/meson/meson_drv.c                  |   142 +-
 drivers/gpu/drm/meson/meson_drv.h                  |    46 +-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c         |     3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c          |     2 +
 drivers/gpu/drm/meson/meson_encoder_hdmi.c         |    12 +-
 drivers/gpu/drm/meson/meson_osd_afbcd.c            |    36 +-
 drivers/gpu/drm/meson/meson_overlay.c              |     5 +-
 drivers/gpu/drm/meson/meson_plane.c                |   422 +-
 drivers/gpu/drm/meson/meson_plane.h                |     2 +-
 drivers/gpu/drm/meson/meson_registers.h            |     5 +
 drivers/gpu/drm/meson/meson_vclk.c                 |     6 +-
 drivers/gpu/drm/meson/meson_viu.c                  |    57 +-
 drivers/gpu/drm/meson/meson_vpp.c                  |     3 +-
 drivers/gpu/drm/mgag200/mgag200_g200.c             |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200eh.c           |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200eh3.c          |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200eh5.c          |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200er.c           |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200ev.c           |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200ew3.c          |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200se.c           |     4 +-
 drivers/gpu/drm/mgag200/mgag200_g200wb.c           |     4 +-
 drivers/gpu/drm/mgag200/mgag200_vga.c              |     2 +-
 drivers/gpu/drm/mgag200/mgag200_vga_bmc.c          |     2 +-
 drivers/gpu/drm/msm/Makefile                       |     6 +-
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |    37 +-
 drivers/gpu/drm/msm/adreno/a5xx_preempt.c          |     3 +-
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c          |     1 +
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |   164 +-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |   116 +-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |    20 +-
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c          |    32 +-
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |    35 +
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c          |   509 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |   148 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c        |  1409 +
 drivers/gpu/drm/msm/adreno/adreno_device.c         |    49 +-
 drivers/gpu/drm/msm/adreno/adreno_gen8_snapshot.h  |   576 +
 drivers/gpu/drm/msm/adreno/adreno_gpu.c            |     4 +-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            |    14 +
 drivers/gpu/drm/msm/adreno/adreno_snapshot.h       |   531 +
 drivers/gpu/drm/msm/adreno/catalog/adreno_glymur.h |  2307 +
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h   |  2387 +
 .../gpu/drm/msm/adreno/catalog/adreno_kaanapali.h  |  2317 +
 drivers/gpu/drm/msm/adreno/catalog/adreno_maili.h  |  1882 +
 drivers/gpu/drm/msm/adreno/catalog/adreno_milos.h  |  1977 +
 drivers/gpu/drm/msm/adreno/catalog/adreno_pakala.h |  2161 +
 .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |     4 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h |   309 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           |    38 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c        |    12 +-
 .../gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c    |     9 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_formats.c        |    84 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |     2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |     1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   143 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h            |     1 -
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c          |     8 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |    12 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.h      |     4 +-
 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c           |    71 +-
 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.h           |     2 -
 drivers/gpu/drm/msm/disp/mdp5/mdp5_kms.c           |    62 +-
 drivers/gpu/drm/msm/disp/mdp5/mdp5_kms.h           |     2 -
 drivers/gpu/drm/msm/disp/mdp_format.c              |   113 +-
 drivers/gpu/drm/msm/disp/msm_disp_snapshot.c       |    14 +-
 drivers/gpu/drm/msm/disp/msm_disp_snapshot_util.c  |     6 +-
 drivers/gpu/drm/msm/dp/dp_audio.c                  |     2 +-
 drivers/gpu/drm/msm/dp/dp_aux.c                    |     9 +-
 drivers/gpu/drm/msm/dp/dp_ctrl.c                   |   365 +-
 drivers/gpu/drm/msm/dp/dp_ctrl.h                   |     8 +-
 drivers/gpu/drm/msm/dp/dp_display.c                |   289 +-
 drivers/gpu/drm/msm/dp/dp_display.h                |    18 +-
 drivers/gpu/drm/msm/dp/dp_drm.c                    |    29 +-
 drivers/gpu/drm/msm/dp/dp_panel.c                  |    12 +
 drivers/gpu/drm/msm/dp/dp_panel.h                  |     8 +
 drivers/gpu/drm/msm/dp/dp_reg.h                    |    17 +
 drivers/gpu/drm/msm/dsi/dsi.c                      |    11 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 |    15 +-
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c              |   136 +-
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.h              |     4 +
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c          |     1 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |     4 +-
 drivers/gpu/drm/msm/hdmi/hdmi_hpd.c                |    11 +-
 drivers/gpu/drm/msm/msm_atomic.c                   |     1 +
 drivers/gpu/drm/msm/msm_debugfs.c                  |    32 +-
 drivers/gpu/drm/msm/msm_drv.c                      |   185 +-
 drivers/gpu/drm/msm/msm_drv.h                      |    12 +-
 drivers/gpu/drm/msm/msm_fb.c                       |    37 +-
 drivers/gpu/drm/msm/msm_fbdev.c                    |     8 +-
 drivers/gpu/drm/msm/msm_fence.c                    |     2 +-
 drivers/gpu/drm/msm/msm_gem.c                      |   144 +-
 drivers/gpu/drm/msm/msm_gem.h                      |     5 +-
 drivers/gpu/drm/msm/msm_gem_submit.c               |   114 +-
 drivers/gpu/drm/msm/msm_gem_vma.c                  |    62 +-
 drivers/gpu/drm/msm/msm_gpu.c                      |    82 +-
 drivers/gpu/drm/msm/msm_gpu.h                      |    46 +-
 drivers/gpu/drm/msm/msm_gpu_devfreq.c              |     5 +
 drivers/gpu/drm/msm/msm_iommu.c                    |   232 +-
 drivers/gpu/drm/msm/msm_kms.c                      |    84 +-
 drivers/gpu/drm/msm/msm_kms.h                      |    19 +-
 drivers/gpu/drm/msm/msm_mdss.c                     |     1 +
 drivers/gpu/drm/msm/msm_perfcntr.c                 |    17 +-
 drivers/gpu/drm/msm/msm_ringbuffer.h               |    10 +
 drivers/gpu/drm/msm/msm_submitqueue.c              |    20 +-
 drivers/gpu/drm/msm/registers/adreno/a6xx.xml      |    31 +-
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml  |     1 +
 drivers/gpu/drm/mxsfb/lcdif_drv.c                  |    26 +-
 drivers/gpu/drm/mxsfb/mxsfb_drv.c                  |     7 +-
 drivers/gpu/drm/nouveau/Kconfig                    |    24 +
 drivers/gpu/drm/nouveau/dispnv04/arb.c             |     6 +-
 drivers/gpu/drm/nouveau/dispnv04/hw.c              |    13 +-
 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c         |     1 +
 drivers/gpu/drm/nouveau/dispnv50/disp.c            |    25 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/device.h |     2 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/memory.h |     6 +
 drivers/gpu/drm/nouveau/include/nvkm/core/pci.h    |     6 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |     1 +
 drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h   |     1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h  |     1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h  |     1 +
 .../gpu/drm/nouveau/include/nvkm/subdev/fault.h    |     2 +-
 drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h  |     1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h  |     1 +
 drivers/gpu/drm/nouveau/nouveau_chan.c             |     4 +-
 drivers/gpu/drm/nouveau/nouveau_connector.c        |   134 +-
 drivers/gpu/drm/nouveau/nouveau_connector.h        |     3 +-
 drivers/gpu/drm/nouveau/nouveau_display.c          |     4 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c              |    11 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |     4 +-
 drivers/gpu/drm/nouveau/nouveau_platform.c         |     3 +
 drivers/gpu/drm/nouveau/nvkm/core/firmware.c       |     4 +-
 drivers/gpu/drm/nouveau/nvkm/core/memory.c         |    25 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  |    94 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c   |    13 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c |    11 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c    |     4 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h    |     1 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c   |     8 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c   |    15 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c   |    28 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild      |     1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c  |     5 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h  |     1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c  |     2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c     |    15 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h     |     1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c     |   113 +
 drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c        |    11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild     |     1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c    |    11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c    |    71 +
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h     |     1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c    |    15 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h    |     2 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c    |     2 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c    |    28 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |     1 +
 .../drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c    |    12 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c   |     1 -
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c  |    19 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c   |     3 +
 .../gpu/drm/nouveau/nvkm/subdev/iccsense/base.c    |     5 +-
 .../gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c    |    17 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c     |     3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c    |    17 +
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c      |    63 +
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c |    35 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c  |    42 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild     |     1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c    |     6 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c    |     3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c    |   185 +
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h     |     5 +
 drivers/gpu/drm/nova/driver.rs                     |     5 +-
 drivers/gpu/drm/nova/file.rs                       |    16 +-
 drivers/gpu/drm/nova/gem.rs                        |     8 +-
 drivers/gpu/drm/nova/nova_drm_unstable.h           |   212 +
 drivers/gpu/drm/omapdrm/dss/hdmi4.c                |     7 +-
 drivers/gpu/drm/omapdrm/dss/hdmi4_cec.c            |     5 +
 drivers/gpu/drm/omapdrm/dss/hdmi4_cec.h            |     5 +
 drivers/gpu/drm/omapdrm/omap_drv.c                 |     5 +-
 drivers/gpu/drm/omapdrm/omap_gem_dmabuf.c          |     4 +-
 drivers/gpu/drm/panel/Kconfig                      |    97 +
 drivers/gpu/drm/panel/Makefile                     |     7 +
 drivers/gpu/drm/panel/panel-anapass-ana38407.c     |   320 +
 .../gpu/drm/panel/panel-asus-z00t-tm5p5-n35596.c   |    20 +-
 drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c     |    19 +-
 drivers/gpu/drm/panel/panel-boe-himax8279d.c       |    23 +-
 drivers/gpu/drm/panel/panel-boe-td4320.c           |    23 +-
 .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c   |    24 +-
 drivers/gpu/drm/panel/panel-boe-tv101wum-ll2.c     |    23 +-
 drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c     |    24 +-
 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c  |    20 +-
 drivers/gpu/drm/panel/panel-ebbg-ft8719.c          |    20 +-
 drivers/gpu/drm/panel/panel-edp.c                  |   228 +-
 drivers/gpu/drm/panel/panel-elida-kd35t133.c       |    20 +-
 drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c  |    19 +-
 .../gpu/drm/panel/panel-feiyang-fy07024di26a30d.c  |   100 +-
 drivers/gpu/drm/panel/panel-himax-hx8279.c         |     3 +-
 .../gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c    |   297 +
 drivers/gpu/drm/panel/panel-hydis-hv101hd1.c       |    24 +-
 drivers/gpu/drm/panel/panel-ilitek-ili97680a.c     |   495 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      |   438 +
 drivers/gpu/drm/panel/panel-innolux-p079zca.c      |    76 +-
 drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c   |    19 +-
 drivers/gpu/drm/panel/panel-khadas-ts050.c         |    23 +-
 drivers/gpu/drm/panel/panel-kingdisplay-kd097d04.c |   325 +-
 drivers/gpu/drm/panel/panel-leadtek-ltk500hd1829.c |   466 +-
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c          |   236 +
 drivers/gpu/drm/panel/panel-lg-sw43408.c           |    22 +-
 drivers/gpu/drm/panel/panel-lincolntech-lcd197.c   |    20 +-
 drivers/gpu/drm/panel/panel-lxd-m9189a.c           |    26 +-
 drivers/gpu/drm/panel/panel-mantix-mlaf057we51.c   |    16 +-
 drivers/gpu/drm/panel/panel-newvision-nv3051d.c    |   445 +-
 drivers/gpu/drm/panel/panel-novatek-nt35510.c      |    13 +-
 drivers/gpu/drm/panel/panel-novatek-nt35532.c      |    23 +-
 drivers/gpu/drm/panel/panel-novatek-nt35560.c      |    19 +-
 drivers/gpu/drm/panel/panel-novatek-nt36672a.c     |   598 +-
 drivers/gpu/drm/panel/panel-novatek-nt36672e.c     |    21 +-
 drivers/gpu/drm/panel/panel-novatek-nt36850.c      |   350 +
 drivers/gpu/drm/panel/panel-novatek-nt37700f.c     |    23 +-
 drivers/gpu/drm/panel/panel-novatek-nt37705.c      |   396 +
 drivers/gpu/drm/panel/panel-novatek-nt37801.c      |    23 +-
 drivers/gpu/drm/panel/panel-orisetech-otm8009a.c   |    16 +-
 drivers/gpu/drm/panel/panel-osd-osd101t2587-53ts.c |    23 +-
 .../gpu/drm/panel/panel-panasonic-vvx10f034n00.c   |    31 +-
 drivers/gpu/drm/panel/panel-raydium-rm67191.c      |    22 +-
 drivers/gpu/drm/panel/panel-raydium-rm67200.c      |    23 +-
 drivers/gpu/drm/panel/panel-raydium-rm68200.c      |   297 +-
 drivers/gpu/drm/panel/panel-raydium-rm692e5.c      |    20 +-
 drivers/gpu/drm/panel/panel-ronbo-rb070d30.c       |    19 +-
 drivers/gpu/drm/panel/panel-samsung-ams644vk04.c   |   356 +
 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c      |   286 +-
 drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c      |   304 +-
 drivers/gpu/drm/panel/panel-seiko-43wvf1g.c        |    18 -
 drivers/gpu/drm/panel/panel-simple.c               |    78 +-
 drivers/gpu/drm/panel/panel-sitronix-st7701.c      |    13 +-
 drivers/gpu/drm/panel/panel-sitronix-st7703.c      |   131 +-
 .../gpu/drm/panel/panel-startek-kd070fhfid015.c    |    24 +-
 drivers/gpu/drm/panel/panel-summit.c               |    15 +-
 drivers/gpu/drm/panel/panel-synaptics-r63353.c     |    36 +-
 drivers/gpu/drm/panel/panel-tdo-tl070wsh30.c       |    19 +-
 drivers/gpu/drm/panel/panel-xinpeng-xpp055c272.c   |    20 +-
 drivers/gpu/drm/panfrost/panfrost_drv.c            |     1 +
 drivers/gpu/drm/panfrost/panfrost_job.c            |     2 +-
 drivers/gpu/drm/panthor/panthor_devfreq.c          |     9 +-
 drivers/gpu/drm/panthor/panthor_device.h           |   105 +-
 drivers/gpu/drm/panthor/panthor_device_io.h        |    83 +
 drivers/gpu/drm/panthor/panthor_drv.c              |    19 +-
 drivers/gpu/drm/panthor/panthor_fw.c               |     7 +-
 drivers/gpu/drm/panthor/panthor_fw_regs.h          |     2 -
 drivers/gpu/drm/panthor/panthor_gpu.c              |    13 +-
 .../gpu/drm/panthor/panthor_gpu_discover_regs.h    |    42 +
 drivers/gpu/drm/panthor/panthor_gpu_regs.h         |     3 +-
 drivers/gpu/drm/panthor/panthor_heap.c             |    42 +-
 drivers/gpu/drm/panthor/panthor_hw.c               |   203 +-
 drivers/gpu/drm/panthor/panthor_hw.h               |    63 +-
 drivers/gpu/drm/panthor/panthor_mmu.c              |   119 +-
 drivers/gpu/drm/panthor/panthor_mmu_regs.h         |    24 +-
 drivers/gpu/drm/panthor/panthor_pwr.c              |    31 +-
 drivers/gpu/drm/panthor/panthor_pwr_regs.h         |     9 +-
 drivers/gpu/drm/panthor/panthor_sched.c            |     2 +-
 drivers/gpu/drm/pl111/pl111_drv.c                  |     7 +-
 drivers/gpu/drm/qxl/qxl_display.c                  |    13 +-
 drivers/gpu/drm/qxl/qxl_release.c                  |     2 +-
 drivers/gpu/drm/radeon/evergreen.c                 |    14 +
 drivers/gpu/drm/radeon/radeon_bios.c               |     9 +-
 drivers/gpu/drm/radeon/radeon_cs.c                 |     9 +-
 drivers/gpu/drm/radeon/radeon_drv.c                |   702 +-
 drivers/gpu/drm/radeon/radeon_fence.c              |     2 +-
 drivers/gpu/drm/radeon/si.c                        |    14 +
 drivers/gpu/drm/radeon/sid.h                       |     2 +
 drivers/gpu/drm/radeon/uvd_v1_0.c                  |    52 +-
 drivers/gpu/drm/radeon/vce_v1_0.c                  |     9 +
 drivers/gpu/drm/renesas/rcar-du/rcar_du_crtc.h     |     8 +-
 drivers/gpu/drm/renesas/rcar-du/rcar_du_encoder.c  |     5 +-
 drivers/gpu/drm/renesas/rcar-du/rcar_du_kms.c      |     4 +-
 .../gpu/drm/renesas/rcar-du/rcar_du_writeback.c    |    58 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c       |    22 +
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c   |     5 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c       |     4 +-
 drivers/gpu/drm/renesas/rz-du/rzg2l_mipi_dsi.c     |     1 -
 drivers/gpu/drm/renesas/shmobile/shmob_drm_crtc.c  |     2 +-
 drivers/gpu/drm/renesas/shmobile/shmob_drm_kms.c   |     4 +-
 drivers/gpu/drm/renesas/shmobile/shmob_drm_plane.c |    17 +-
 drivers/gpu/drm/rockchip/analogix_dp-rockchip.c    |    24 +-
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     |    27 +-
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c        |     4 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c       |   231 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h       |    10 +
 drivers/gpu/drm/rockchip/rockchip_lvds.c           |     2 +-
 drivers/gpu/drm/rockchip/rockchip_rgb.c            |     3 +-
 drivers/gpu/drm/scheduler/sched_fence.c            |     4 +-
 drivers/gpu/drm/scheduler/sched_main.c             |    22 +-
 drivers/gpu/drm/scheduler/tests/mock_scheduler.c   |     2 +-
 drivers/gpu/drm/sitronix/st7571.c                  |     6 +-
 drivers/gpu/drm/sitronix/st7586.c                  |     4 +-
 drivers/gpu/drm/sitronix/st7735r.c                 |     4 +-
 drivers/gpu/drm/sitronix/st7920.c                  |     6 +-
 drivers/gpu/drm/solomon/ssd130x.c                  |     7 +-
 drivers/gpu/drm/sprd/sprd_drm.c                    |     6 +-
 drivers/gpu/drm/sti/sti_drv.c                      |     8 +-
 drivers/gpu/drm/sti/sti_dvo.c                      |     2 +-
 drivers/gpu/drm/sti/sti_hda.c                      |     2 +-
 drivers/gpu/drm/sti/sti_hdmi.c                     |     6 +-
 drivers/gpu/drm/stm/drv.c                          |     6 +-
 drivers/gpu/drm/stm/lvds.c                         |     2 +-
 drivers/gpu/drm/sun4i/Makefile                     |     3 +-
 drivers/gpu/drm/sun4i/sun4i_drv.c                  |     4 +-
 drivers/gpu/drm/sun4i/sun4i_framebuffer.c          |     6 +-
 drivers/gpu/drm/sun4i/sun4i_framebuffer.h          |     2 +-
 drivers/gpu/drm/sun4i/sun4i_hdmi_enc.c             |    17 +-
 drivers/gpu/drm/sun4i/sun4i_lvds.c                 |     2 +-
 drivers/gpu/drm/sun4i/sun4i_rgb.c                  |     2 +-
 drivers/gpu/drm/sun4i/sun4i_tv.c                   |    16 +-
 drivers/gpu/drm/sun4i/sun50i_planes.c              |   209 +
 drivers/gpu/drm/sun4i/sun50i_planes.h              |    43 +
 drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c             |     2 +-
 drivers/gpu/drm/sun4i/sun8i_csc.c                  |    71 +
 drivers/gpu/drm/sun4i/sun8i_csc.h                  |     5 +
 drivers/gpu/drm/sun4i/sun8i_dw_hdmi.c              |     1 +
 drivers/gpu/drm/sun4i/sun8i_mixer.c                |   191 +-
 drivers/gpu/drm/sun4i/sun8i_mixer.h                |    11 +-
 drivers/gpu/drm/sun4i/sun8i_ui_layer.c             |    26 +-
 drivers/gpu/drm/sun4i/sun8i_vi_layer.c             |   112 +-
 drivers/gpu/drm/sysfb/Kconfig                      |     4 +-
 drivers/gpu/drm/sysfb/corebootdrm.c                |     4 +-
 drivers/gpu/drm/sysfb/efidrm.c                     |     4 +-
 drivers/gpu/drm/sysfb/ofdrm.c                      |     4 +-
 drivers/gpu/drm/sysfb/simpledrm.c                  |     4 +-
 drivers/gpu/drm/sysfb/vesadrm.c                    |     4 +-
 drivers/gpu/drm/tegra/drm.c                        |     4 +-
 drivers/gpu/drm/tegra/dsi.c                        |    17 +-
 drivers/gpu/drm/tegra/gem.c                        |    14 +-
 drivers/gpu/drm/tegra/gr2d.c                       |     1 +
 drivers/gpu/drm/tegra/gr3d.c                       |     1 +
 drivers/gpu/drm/tegra/hdmi.c                       |     4 +-
 drivers/gpu/drm/tegra/hub.c                        |     1 +
 drivers/gpu/drm/tegra/nvdec.c                      |     1 +
 drivers/gpu/drm/tegra/output.c                     |     1 -
 drivers/gpu/drm/tegra/sor.c                        |    13 +-
 drivers/gpu/drm/tests/drm_atomic_commit_test.c     |     5 +-
 drivers/gpu/drm/tests/drm_atomic_test.c            |     6 +-
 drivers/gpu/drm/tests/drm_bridge_test.c            |    12 +-
 drivers/gpu/drm/tests/drm_connector_test.c         |     4 +-
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c |    50 +-
 drivers/gpu/drm/tests/drm_kunit_helpers.c          |    78 +
 drivers/gpu/drm/tests/drm_probe_helper_test.c      |     2 +-
 drivers/gpu/drm/tests/drm_rect_test.c              |    29 +
 drivers/gpu/drm/tidss/tidss_crtc.c                 |    20 +-
 drivers/gpu/drm/tidss/tidss_crtc.h                 |     4 +-
 drivers/gpu/drm/tidss/tidss_dispc.c                |   151 +-
 drivers/gpu/drm/tidss/tidss_dispc.h                |    23 +-
 drivers/gpu/drm/tidss/tidss_dispc_regs.h           |     1 +
 drivers/gpu/drm/tidss/tidss_drv.c                  |    15 +-
 drivers/gpu/drm/tidss/tidss_kms.c                  |    85 +-
 drivers/gpu/drm/tidss/tidss_oldi.c                 |   322 +-
 drivers/gpu/drm/tidss/tidss_oldi.h                 |     3 -
 drivers/gpu/drm/tiny/Kconfig                       |    11 +
 drivers/gpu/drm/tiny/Makefile                      |     1 +
 drivers/gpu/drm/tiny/appletbdrm.c                  |     4 +-
 drivers/gpu/drm/tiny/arcpgu.c                      |     6 +-
 drivers/gpu/drm/tiny/bochs.c                       |     6 +-
 drivers/gpu/drm/tiny/cirrus-qemu.c                 |     6 +-
 drivers/gpu/drm/tiny/glandagpu.c                   |   634 +
 drivers/gpu/drm/tiny/gm12u320.c                    |     6 +-
 drivers/gpu/drm/tiny/hx8357d.c                     |     4 +-
 drivers/gpu/drm/tiny/ili9163.c                     |     4 +-
 drivers/gpu/drm/tiny/ili9225.c                     |     4 +-
 drivers/gpu/drm/tiny/ili9341.c                     |     4 +-
 drivers/gpu/drm/tiny/ili9486.c                     |     4 +-
 drivers/gpu/drm/tiny/mi0283qt.c                    |     4 +-
 drivers/gpu/drm/tiny/panel-mipi-dbi.c              |     4 +-
 drivers/gpu/drm/tiny/pixpaper.c                    |     6 +-
 drivers/gpu/drm/tiny/repaper.c                     |     6 +-
 drivers/gpu/drm/tiny/sharp-memory.c                |     6 +-
 drivers/gpu/drm/ttm/tests/ttm_bo_test.c            |     2 +-
 drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c   |     6 +-
 drivers/gpu/drm/ttm/ttm_bo_util.c                  |    19 +
 drivers/gpu/drm/ttm/ttm_device.c                   |     2 +-
 drivers/gpu/drm/ttm/ttm_pool.c                     |     4 +-
 drivers/gpu/drm/ttm/ttm_resource.c                 |    33 +-
 drivers/gpu/drm/tve200/tve200_drv.c                |     4 +-
 drivers/gpu/drm/tyr/driver.rs                      |    46 +-
 drivers/gpu/drm/tyr/file.rs                        |    65 +-
 drivers/gpu/drm/tyr/fw.rs                          |   142 +-
 drivers/gpu/drm/tyr/fw/parser.rs                   |    62 +-
 drivers/gpu/drm/tyr/gem.rs                         |    15 +-
 drivers/gpu/drm/tyr/gpu.rs                         |    30 +-
 drivers/gpu/drm/tyr/mmu.rs                         |    69 +-
 drivers/gpu/drm/tyr/mmu/address_space.rs           |   134 +-
 drivers/gpu/drm/tyr/regs.rs                        |    56 +-
 drivers/gpu/drm/tyr/slot.rs                        |    23 +-
 drivers/gpu/drm/tyr/tyr.rs                         |     9 +
 drivers/gpu/drm/tyr/vm.rs                          |   393 +-
 drivers/gpu/drm/udl/udl_modeset.c                  |     6 +-
 drivers/gpu/drm/v3d/Kconfig                        |     6 +-
 drivers/gpu/drm/v3d/v3d_debugfs.c                  |   150 +-
 drivers/gpu/drm/v3d/v3d_drv.c                      |    49 +-
 drivers/gpu/drm/v3d/v3d_drv.h                      |    23 +-
 drivers/gpu/drm/v3d/v3d_fence.c                    |     2 +-
 drivers/gpu/drm/v3d/v3d_gem.c                      |   120 +-
 drivers/gpu/drm/v3d/v3d_irq.c                      |    17 +-
 drivers/gpu/drm/v3d/v3d_perfmon.c                  |    10 +-
 drivers/gpu/drm/v3d/v3d_power.c                    |     1 -
 drivers/gpu/drm/v3d/v3d_regs.h                     |    67 +-
 drivers/gpu/drm/v3d/v3d_sched.c                    |    62 +-
 drivers/gpu/drm/v3d/v3d_submit.c                   |    22 +-
 drivers/gpu/drm/vboxvideo/vbox_mode.c              |     7 +-
 drivers/gpu/drm/vc4/vc4_bo.c                       |    24 +-
 drivers/gpu/drm/vc4/vc4_dpi.c                      |    11 +-
 drivers/gpu/drm/vc4/vc4_drv.h                      |    25 +-
 drivers/gpu/drm/vc4/vc4_dsi.c                      |    30 +-
 drivers/gpu/drm/vc4/vc4_gem.c                      |   108 +-
 drivers/gpu/drm/vc4/vc4_hdmi.c                     |   400 +-
 drivers/gpu/drm/vc4/vc4_hdmi.h                     |    36 +-
 drivers/gpu/drm/vc4/vc4_irq.c                      |    87 +-
 drivers/gpu/drm/vc4/vc4_kms.c                      |     7 +-
 drivers/gpu/drm/vc4/vc4_perfmon.c                  |    40 +-
 drivers/gpu/drm/vc4/vc4_txp.c                      |    16 +-
 drivers/gpu/drm/vc4/vc4_v3d.c                      |     4 +-
 drivers/gpu/drm/vc4/vc4_vec.c                      |    17 +-
 drivers/gpu/drm/verisilicon/vs_bridge.c            |     1 -
 drivers/gpu/drm/verisilicon/vs_drm.c               |     4 +-
 drivers/gpu/drm/vgem/vgem_fence.c                  |     2 +-
 drivers/gpu/drm/virtio/virtgpu_display.c           |     5 +-
 drivers/gpu/drm/virtio/virtgpu_fence.c             |     2 +-
 drivers/gpu/drm/virtio/virtgpu_prime.c             |     8 +-
 drivers/gpu/drm/vkms/scripts/color-curve-lut.py    |   573 +
 drivers/gpu/drm/vkms/tests/vkms_color_test.c       |   102 +-
 drivers/gpu/drm/vkms/vkms_composer.c               |   170 +-
 drivers/gpu/drm/vkms/vkms_composer.h               |     5 +-
 drivers/gpu/drm/vkms/vkms_config.c                 |    25 +-
 drivers/gpu/drm/vkms/vkms_config.h                 |     8 +-
 drivers/gpu/drm/vkms/vkms_configfs.c               |    12 +-
 drivers/gpu/drm/vkms/vkms_connector.c              |     2 +-
 drivers/gpu/drm/vkms/vkms_connector.h              |     2 +-
 drivers/gpu/drm/vkms/vkms_crtc.c                   |    28 +-
 drivers/gpu/drm/vkms/vkms_drv.c                    |    21 +-
 drivers/gpu/drm/vkms/vkms_drv.h                    |    40 +-
 drivers/gpu/drm/vkms/vkms_formats.c                |    10 +
 drivers/gpu/drm/vkms/vkms_luts.c                   |  1473 +-
 drivers/gpu/drm/vkms/vkms_luts.h                   |     3 -
 drivers/gpu/drm/vkms/vkms_output.c                 |     4 +-
 drivers/gpu/drm/vkms/vkms_writeback.c              |    18 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_fence.c              |     2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |    23 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.h                |     3 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c                |     2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_scrn.c               |     2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c               |     2 +-
 drivers/gpu/drm/xe/Kconfig                         |    15 +
 drivers/gpu/drm/xe/Kconfig.profile                 |    27 +
 drivers/gpu/drm/xe/Makefile                        |    10 +-
 drivers/gpu/drm/xe/abi/guc_actions_abi.h           |     1 +
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h              |    12 +
 drivers/gpu/drm/xe/abi/uc_fw_abi.h                 |    11 +-
 drivers/gpu/drm/xe/abi/xe_sigid_abi.h              |    16 +-
 .../xe/compat-i915-headers/intel_clock_gating.h    |    14 -
 .../gpu/drm/xe/compat-i915-headers/intel_uncore.h  |   139 -
 .../xe/compat-i915-headers/intel_uncore_trace.h    |     6 -
 drivers/gpu/drm/xe/display/xe_display.c            |    36 +-
 drivers/gpu/drm/xe/display/xe_display.h            |     6 +-
 drivers/gpu/drm/xe/display/xe_display_bo.c         |    71 +-
 drivers/gpu/drm/xe/display/xe_display_bo.h         |     6 -
 drivers/gpu/drm/xe/display/xe_initial_plane.c      |     8 -
 drivers/gpu/drm/xe/instructions/xe_mi_commands.h   |     5 +
 drivers/gpu/drm/xe/regs/xe_engine_regs.h           |    24 +
 drivers/gpu/drm/xe/regs/xe_gt_regs.h               |    22 +-
 drivers/gpu/drm/xe/regs/xe_guc_regs.h              |     5 +
 drivers/gpu/drm/xe/regs/xe_mert_regs.h             |     4 +
 drivers/gpu/drm/xe/regs/xe_pcode_regs.h            |     4 +
 drivers/gpu/drm/xe/regs/xe_pmt.h                   |    17 +-
 drivers/gpu/drm/xe/tests/xe_bo.c                   |     2 +-
 drivers/gpu/drm/xe/tests/xe_dma_buf.c              |    89 +
 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c           |   356 +
 .../gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c |     5 +
 drivers/gpu/drm/xe/tests/xe_guc_id_mgr_test.c      |   689 +-
 drivers/gpu/drm/xe/tests/xe_kunit_helpers.c        |     3 +-
 drivers/gpu/drm/xe/tests/xe_log_kunit.c            |   103 +-
 drivers/gpu/drm/xe/tests/xe_migrate.c              |   378 +-
 drivers/gpu/drm/xe/xe_amc.c                        |    92 +-
 drivers/gpu/drm/xe/xe_bb.c                         |    88 +-
 drivers/gpu/drm/xe/xe_bb.h                         |     3 -
 drivers/gpu/drm/xe/xe_bo.c                         |   283 +-
 drivers/gpu/drm/xe/xe_bo.h                         |    11 +
 drivers/gpu/drm/xe/xe_bo_evict.c                   |   109 +-
 drivers/gpu/drm/xe/xe_bo_evict.h                   |     1 +
 drivers/gpu/drm/xe/xe_bo_types.h                   |    16 +-
 drivers/gpu/drm/xe/xe_configfs.c                   |  1483 +-
 drivers/gpu/drm/xe/xe_configfs.h                   |    37 +-
 drivers/gpu/drm/xe/xe_configfs_debug.c             |    14 +
 drivers/gpu/drm/xe/xe_configfs_debug.h             |    13 +
 drivers/gpu/drm/xe/xe_configfs_types.h             |    60 +
 drivers/gpu/drm/xe/xe_cper.c                       |   622 +
 drivers/gpu/drm/xe/xe_cper.h                       |    34 +
 drivers/gpu/drm/xe/xe_cper_types.h                 |   197 +
 drivers/gpu/drm/xe/xe_cpu_bind.c                   |    11 +
 drivers/gpu/drm/xe/xe_cpu_bind.h                   |     1 +
 drivers/gpu/drm/xe/xe_debugfs.c                    |   274 +-
 drivers/gpu/drm/xe/xe_debugfs.h                    |     3 +
 drivers/gpu/drm/xe/xe_devcoredump.c                |   353 +-
 drivers/gpu/drm/xe/xe_devcoredump_types.h          |    67 +
 drivers/gpu/drm/xe/xe_device.c                     |   474 +-
 drivers/gpu/drm/xe/xe_device.h                     |    16 +-
 drivers/gpu/drm/xe/xe_device_sysfs.c               |   204 +
 drivers/gpu/drm/xe/xe_device_types.h               |    99 +-
 drivers/gpu/drm/xe/xe_device_wa_oob.rules          |     3 +-
 drivers/gpu/drm/xe/xe_dma_buf.c                    |    38 +-
 drivers/gpu/drm/xe/xe_dma_buf.h                    |     2 +
 drivers/gpu/drm/xe/xe_drm_ras.c                    |   187 +-
 drivers/gpu/drm/xe/xe_drm_ras.h                    |     1 +
 drivers/gpu/drm/xe/xe_drm_ras_types.h              |     3 -
 drivers/gpu/drm/xe/xe_eu_stall.c                   |     6 +-
 drivers/gpu/drm/xe/xe_exec.c                       |    32 +-
 drivers/gpu/drm/xe/xe_exec_queue.c                 |    54 +-
 drivers/gpu/drm/xe/xe_exec_queue.h                 |     1 +
 drivers/gpu/drm/xe/xe_exec_queue_types.h           |     2 +
 drivers/gpu/drm/xe/xe_execlist.c                   |    12 +-
 drivers/gpu/drm/xe/xe_force_wake.c                 |   273 +-
 drivers/gpu/drm/xe/xe_force_wake.h                 |    43 +-
 drivers/gpu/drm/xe/xe_force_wake_types.h           |    48 +
 drivers/gpu/drm/xe/xe_ggtt.c                       |   764 +-
 drivers/gpu/drm/xe/xe_ggtt.h                       |     8 +-
 drivers/gpu/drm/xe/xe_gpu_scheduler.c              |    17 +
 drivers/gpu/drm/xe/xe_gpu_scheduler.h              |     1 +
 drivers/gpu/drm/xe/xe_gpu_scheduler_types.h        |     5 +
 drivers/gpu/drm/xe/xe_gsc.c                        |    19 +-
 drivers/gpu/drm/xe/xe_gsc.h                        |     1 +
 drivers/gpu/drm/xe/xe_gt.c                         |   140 +-
 drivers/gpu/drm/xe/xe_gt.h                         |    15 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c         |   195 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h         |    22 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c        |     1 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c                |    79 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h                |     1 +
 drivers/gpu/drm/xe/xe_gt_types.h                   |     2 +
 drivers/gpu/drm/xe/xe_guc.c                        |   167 +-
 drivers/gpu/drm/xe/xe_guc.h                        |     5 +-
 drivers/gpu/drm/xe/xe_guc_ads.c                    |    41 +-
 drivers/gpu/drm/xe/xe_guc_buf.c                    |     2 +-
 drivers/gpu/drm/xe/xe_guc_capture.c                |    89 +-
 drivers/gpu/drm/xe/xe_guc_ct.c                     |   359 +-
 drivers/gpu/drm/xe/xe_guc_ct.h                     |     4 +-
 drivers/gpu/drm/xe/xe_guc_ct_types.h               |     3 +
 drivers/gpu/drm/xe/xe_guc_id_mgr.c                 |   469 +-
 drivers/gpu/drm/xe/xe_guc_id_mgr.h                 |    31 +-
 drivers/gpu/drm/xe/xe_guc_log.c                    |   222 +-
 drivers/gpu/drm/xe/xe_guc_log.h                    |    11 +-
 drivers/gpu/drm/xe/xe_guc_log_types.h              |    20 +
 drivers/gpu/drm/xe/xe_guc_pc.c                     |    11 +-
 drivers/gpu/drm/xe/xe_guc_rc.c                     |     5 +-
 drivers/gpu/drm/xe/xe_guc_submit.c                 |   133 +-
 drivers/gpu/drm/xe/xe_guc_submit.h                 |     5 +-
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c              |    16 +-
 drivers/gpu/drm/xe/xe_guc_types.h                  |     8 +-
 drivers/gpu/drm/xe/xe_huc.c                        |    14 +
 drivers/gpu/drm/xe/xe_huc.h                        |     1 +
 drivers/gpu/drm/xe/xe_hw_engine.c                  |   204 +-
 drivers/gpu/drm/xe/xe_hw_error.c                   |    71 +-
 drivers/gpu/drm/xe/xe_hw_error.h                   |     1 +
 drivers/gpu/drm/xe/xe_hw_fence.c                   |     2 +-
 drivers/gpu/drm/xe/xe_hwmon.c                      |  1851 +-
 drivers/gpu/drm/xe/xe_hwmon.h                      |     6 +
 drivers/gpu/drm/xe/xe_irq.c                        |    29 +-
 drivers/gpu/drm/xe/xe_late_bind_fw.c               |   150 +-
 drivers/gpu/drm/xe/xe_late_bind_fw.h               |     4 +-
 drivers/gpu/drm/xe/xe_late_bind_fw_types.h         |     8 +-
 drivers/gpu/drm/xe/xe_lmtt.c                       |    18 +-
 drivers/gpu/drm/xe/xe_log.c                        |     5 +-
 drivers/gpu/drm/xe/xe_lrc.c                        |    84 +-
 drivers/gpu/drm/xe/xe_lrc.h                        |     3 +
 drivers/gpu/drm/xe/xe_memirq.c                     |     7 +-
 drivers/gpu/drm/xe/xe_mert.c                       |     7 +-
 drivers/gpu/drm/xe/xe_migrate.c                    |   424 +-
 drivers/gpu/drm/xe/xe_migrate.h                    |     8 +-
 drivers/gpu/drm/xe/xe_mmio.c                       |    12 +-
 drivers/gpu/drm/xe/xe_module.c                     |    24 +-
 drivers/gpu/drm/xe/xe_nvm.c                        |    13 +-
 drivers/gpu/drm/xe/xe_oa.c                         |   289 +-
 drivers/gpu/drm/xe/xe_oa_types.h                   |     3 +
 drivers/gpu/drm/xe/xe_observation.c                |    20 +-
 drivers/gpu/drm/xe/xe_pagefault.c                  |    15 +-
 drivers/gpu/drm/xe/xe_pagefault_types.h            |     3 -
 drivers/gpu/drm/xe/xe_pat.c                        |   147 +-
 drivers/gpu/drm/xe/xe_pat.h                        |    25 +-
 drivers/gpu/drm/xe/xe_pci.c                        |   112 +-
 drivers/gpu/drm/xe/xe_pci.h                        |     1 +
 drivers/gpu/drm/xe/xe_pci_error.c                  |   219 +-
 drivers/gpu/drm/xe/xe_pci_sriov.c                  |    90 +-
 drivers/gpu/drm/xe/xe_pci_types.h                  |     7 +-
 drivers/gpu/drm/xe/xe_pcode.c                      |    59 +-
 drivers/gpu/drm/xe/xe_pcode.h                      |    12 +
 drivers/gpu/drm/xe/xe_pcode_api.h                  |    17 +-
 drivers/gpu/drm/xe/xe_pm.c                         |   147 +-
 drivers/gpu/drm/xe/xe_pm.h                         |     3 +-
 drivers/gpu/drm/xe/xe_preempt_fence.c              |    21 +-
 drivers/gpu/drm/xe/xe_preempt_fence_types.h        |     4 +-
 drivers/gpu/drm/xe/xe_pt.c                         |     2 -
 drivers/gpu/drm/xe/xe_query.c                      |     2 +-
 drivers/gpu/drm/xe/xe_ras.c                        |   737 +-
 drivers/gpu/drm/xe/xe_ras.h                        |    15 +-
 drivers/gpu/drm/xe/xe_ras_types.h                  |   209 +-
 drivers/gpu/drm/xe/xe_reg_sr.c                     |    11 +-
 drivers/gpu/drm/xe/xe_ring_ops.c                   |    23 +-
 drivers/gpu/drm/xe/xe_sa.c                         |   103 +-
 drivers/gpu/drm/xe/xe_sa.h                         |    22 +-
 drivers/gpu/drm/xe/xe_sa_types.h                   |     3 -
 drivers/gpu/drm/xe/xe_shrinker.c                   |   373 +-
 drivers/gpu/drm/xe/xe_shrinker.h                   |    10 +-
 drivers/gpu/drm/xe/xe_sriov.c                      |    31 +
 drivers/gpu/drm/xe/xe_sriov.h                      |     1 +
 drivers/gpu/drm/xe/xe_sriov_pf.c                   |     3 +-
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h           |    37 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c         |   113 +-
 drivers/gpu/drm/xe/xe_survivability_mode.c         |    20 +-
 drivers/gpu/drm/xe/xe_sysctrl.c                    |    32 +
 drivers/gpu/drm/xe/xe_sysctrl.h                    |     1 +
 drivers/gpu/drm/xe/xe_sysctrl_debugfs.c            |   500 +
 drivers/gpu/drm/xe/xe_sysctrl_debugfs.h            |    14 +
 drivers/gpu/drm/xe/xe_sysctrl_event.c              |    14 +-
 drivers/gpu/drm/xe/xe_sysctrl_mailbox.c            |   192 +-
 drivers/gpu/drm/xe/xe_sysctrl_mailbox.h            |     6 +-
 drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h      |    57 +
 drivers/gpu/drm/xe/xe_sysctrl_types.h              |    58 +
 drivers/gpu/drm/xe/xe_tile.c                       |    61 +
 drivers/gpu/drm/xe/xe_tile.h                       |     3 +
 drivers/gpu/drm/xe/xe_tile_sriov_vf.c              |     1 -
 drivers/gpu/drm/xe/xe_tile_sysfs.c                 |     4 +-
 drivers/gpu/drm/xe/xe_tile_types.h                 |     7 +-
 drivers/gpu/drm/xe/xe_tlb_inval.c                  |     2 +-
 drivers/gpu/drm/xe/xe_trace.h                      |     5 +
 drivers/gpu/drm/xe/xe_trace_cper.c                 |     9 +
 drivers/gpu/drm/xe/xe_trace_cper.h                 |    65 +
 drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c             |    53 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c               |   176 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h               |     4 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h         |    20 +-
 drivers/gpu/drm/xe/xe_tuning.c                     |     2 +-
 drivers/gpu/drm/xe/xe_uc.c                         |   229 +-
 drivers/gpu/drm/xe/xe_uc.h                         |     5 +-
 drivers/gpu/drm/xe/xe_uc_fw.c                      |   100 +-
 drivers/gpu/drm/xe/xe_uc_fw.h                      |     1 +
 drivers/gpu/drm/xe/xe_uc_types.h                   |    17 +-
 drivers/gpu/drm/xe/xe_userptr.c                    |    47 +-
 drivers/gpu/drm/xe/xe_userptr.h                    |    53 +
 drivers/gpu/drm/xe/xe_validation.h                 |     2 +
 drivers/gpu/drm/xe/xe_vm.c                         |   182 +-
 drivers/gpu/drm/xe/xe_vm.h                         |     9 +-
 drivers/gpu/drm/xe/xe_vm_madvise.c                 |    35 +-
 drivers/gpu/drm/xe/xe_vm_types.h                   |    16 +
 drivers/gpu/drm/xe/xe_vram.c                       |    40 +-
 drivers/gpu/drm/xe/xe_vram_config.c                |   217 +
 drivers/gpu/drm/xe/xe_vram_config.h                |    13 +
 drivers/gpu/drm/xe/xe_vram_freq.c                  |   123 -
 drivers/gpu/drm/xe/xe_vram_freq.h                  |    13 -
 drivers/gpu/drm/xe/xe_vsec.c                       |   666 +-
 drivers/gpu/drm/xe/xe_vsec.h                       |     2 +
 drivers/gpu/drm/xe/xe_wa.c                         |     7 +
 drivers/gpu/drm/xe/xe_wa_oob.rules                 |    12 +-
 drivers/gpu/drm/xe/xe_wedge.c                      |   322 +
 drivers/gpu/drm/xe/xe_wedge.h                      |    40 +
 drivers/gpu/drm/xe/xe_wedge_types.h                |    53 +
 drivers/gpu/drm/xe/xe_wopcm.c                      |   287 -
 drivers/gpu/drm/xe/xe_wopcm.h                      |    16 -
 drivers/gpu/drm/xe/xe_wopcm_types.h                |    26 -
 drivers/gpu/drm/xen/xen_drm_front_conn.c           |     2 +-
 drivers/gpu/drm/xen/xen_drm_front_kms.c            |     4 +-
 drivers/gpu/drm/xlnx/zynqmp_disp.c                 |     2 +-
 drivers/gpu/drm/xlnx/zynqmp_kms.c                  |     6 +-
 drivers/gpu/host1x/fence.c                         |     2 +-
 drivers/gpu/host1x/hw/intr_hw.c                    |     2 +-
 drivers/gpu/nova-core/api.rs                       |    21 +-
 drivers/gpu/nova-core/debugfs.rs                   |    45 +
 drivers/gpu/nova-core/driver.rs                    |    58 +-
 drivers/gpu/nova-core/falcon.rs                    |   490 +-
 drivers/gpu/nova-core/falcon/fsp.rs                |     4 +-
 drivers/gpu/nova-core/falcon/gsp.rs                |    22 +
 drivers/gpu/nova-core/fb.rs                        |    12 +-
 drivers/gpu/nova-core/fb/hal/gb100.rs              |     4 +-
 drivers/gpu/nova-core/firmware.rs                  |    79 +-
 drivers/gpu/nova-core/firmware/booter.rs           |   122 +-
 drivers/gpu/nova-core/firmware/fwsec.rs            |    59 +-
 drivers/gpu/nova-core/firmware/fwsec/bootloader.rs |   253 +-
 drivers/gpu/nova-core/firmware/gen_bootloader.rs   |   268 +
 drivers/gpu/nova-core/firmware/gsp.rs              |    15 +-
 drivers/gpu/nova-core/firmware/radix3.rs           |     6 +-
 drivers/gpu/nova-core/firmware/tlv.rs              |    55 +-
 drivers/gpu/nova-core/fsp.rs                       |    23 +-
 drivers/gpu/nova-core/fsp/hal.rs                   |     7 +-
 drivers/gpu/nova-core/fsp/hal/gh100.rs             |     5 +
 drivers/gpu/nova-core/fsp/regs.rs                  |    31 +
 drivers/gpu/nova-core/gpu.rs                       |    91 +-
 drivers/gpu/nova-core/gpu/channel.rs               |   192 +
 drivers/gpu/nova-core/gsp.rs                       |   147 +-
 drivers/gpu/nova-core/gsp/boot.rs                  |    41 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                  |   765 +-
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              |   453 +
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              |   407 +
 .../nova-core/gsp/cmdq/{ =3D> rpc}/continuation.rs   |     0
 drivers/gpu/nova-core/gsp/commands.rs              |   291 +-
 drivers/gpu/nova-core/gsp/commands/rpc.rs          |   284 +
 drivers/gpu/nova-core/gsp/fw.rs                    |   486 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs           |   237 +-
 drivers/gpu/nova-core/gsp/fw/r000_00.rs            |    29 +
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs   |   207 +
 drivers/gpu/nova-core/gsp/hal/tu102.rs             |    14 +-
 drivers/gpu/nova-core/gsp/load_exec.rs             |   511 +
 drivers/gpu/nova-core/gsp/logbuffer.rs             |   300 +
 drivers/gpu/nova-core/gsp/nvkv.rs                  |   133 +
 drivers/gpu/nova-core/gsp/nvkv/decode.rs           |  1204 +
 drivers/gpu/nova-core/gsp/nvkv/encode.rs           |   465 +
 drivers/gpu/nova-core/gsp/regs.rs                  |    22 +-
 drivers/gpu/nova-core/gsp/sequencer.rs             |    50 +-
 drivers/gpu/nova-core/irq/interrupt_tree.rs        |    20 +-
 drivers/gpu/nova-core/mctp.rs                      |    32 +-
 drivers/gpu/nova-core/mm.rs                        |    66 +-
 drivers/gpu/nova-core/mm/bar_user.rs               |    72 +-
 drivers/gpu/nova-core/mm/pagetable/map.rs          |    77 +-
 drivers/gpu/nova-core/mm/pagetable/walk.rs         |    30 +-
 drivers/gpu/nova-core/mm/pramin.rs                 |    13 +-
 drivers/gpu/nova-core/mm/tlb.rs                    |    78 +-
 drivers/gpu/nova-core/mm/vmm.rs                    |    27 +-
 drivers/gpu/nova-core/nova_core.rs                 |    95 +-
 drivers/gpu/nova-core/num.rs                       |   211 -
 drivers/gpu/nova-core/regs.rs                      |    28 +-
 drivers/gpu/nova-core/sbuffer.rs                   |     1 -
 drivers/gpu/nova-core/timer.rs                     |    40 +
 drivers/gpu/nova-core/timer/hal.rs                 |    39 +
 drivers/gpu/nova-core/timer/hal/gh100.rs           |    71 +
 drivers/gpu/nova-core/timer/hal/tu102.rs           |    49 +
 drivers/gpu/nova-core/timer/regs.rs                |   103 +
 drivers/gpu/nova-core/vbios.rs                     |     9 +-
 drivers/gpu/tests/gpu_buddy_test.c                 |    93 +
 drivers/iio/industrialio-buffer.c                  |     8 +-
 drivers/infiniband/core/umem_dmabuf.c              |     8 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |     2 +-
 .../media/common/videobuf2/videobuf2-dma-contig.c  |     8 +-
 drivers/media/common/videobuf2/videobuf2-dma-sg.c  |     4 +-
 .../media/platform/nvidia/tegra-vde/dmabuf-cache.c |     6 +-
 drivers/misc/fastrpc.c                             |     6 +-
 drivers/mtd/devices/mtd_intel_dg.c                 |    65 +-
 drivers/nvme/host/pci-dmabuf.c                     |     6 +-
 drivers/platform/x86/intel/pmt/class.c             |    18 +-
 drivers/platform/x86/intel/pmt/crashlog.c          |    24 +-
 drivers/staging/fbtft/TODO                         |     4 +-
 drivers/usb/gadget/function/f_fs.c                 |     6 +-
 drivers/xen/gntdev-dmabuf.c                        |     8 +-
 include/drm/bridge/analogix_dp.h                   |     2 +
 include/drm/display/drm_dp.h                       |     2 +-
 include/drm/display/drm_dp_aux_bus.h               |     1 -
 include/drm/display/drm_dp_helper.h                |     3 +-
 include/drm/display/drm_hdmi_state_helper.h        |     4 +-
 include/drm/drm_atomic.h                           |     9 +
 include/drm/drm_atomic_state_helper.h              |     9 +-
 include/drm/drm_bridge.h                           |     4 +
 include/drm/drm_connector.h                        |    88 +-
 include/drm/drm_edid.h                             |    14 +-
 include/drm/drm_exec.h                             |     2 +-
 include/drm/drm_fb_dma_helper.h                    |     4 +
 include/drm/drm_framebuffer.h                      |     3 +
 include/drm/drm_gem.h                              |     2 +-
 include/drm/drm_gem_atomic_helper.h                |    28 -
 include/drm/drm_gem_framebuffer_helper.h           |     3 +
 include/drm/drm_gpusvm.h                           |    29 +
 include/drm/drm_gpuvm.h                            |   139 +-
 include/drm/drm_kunit_helpers.h                    |     4 +
 include/drm/drm_mipi_dbi.h                         |     2 +-
 include/drm/drm_mode_config.h                      |     3 +
 include/drm/drm_modeset_helper_vtables.h           |     4 +-
 include/drm/drm_panel.h                            |    36 -
 include/drm/drm_pciids.h                           |   702 -
 include/drm/drm_ras.h                              |   166 +
 include/drm/drm_simple_kms_helper.h                |    56 +-
 include/drm/drm_vma_manager.h                      |    13 +-
 include/drm/drm_writeback.h                        |    98 +-
 include/drm/intel/display_parent_interface.h       |     4 +
 include/drm/intel/intel_gmd_interrupt_regs.h       |    33 +-
 include/drm/intel/pciids.h                         |     9 +-
 include/drm/ttm/ttm_bo.h                           |     2 +
 include/drm/ttm/ttm_pool.h                         |     2 +-
 include/drm/ttm/ttm_resource.h                     |     1 +
 include/linux/dma-buf.h                            |    26 +-
 include/linux/dma-fence.h                          |    40 +-
 include/linux/gpu_buddy.h                          |     7 +
 include/linux/intel_dg_nvm_aux.h                   |     1 +
 include/linux/intel_vsec.h                         |    10 +
 include/linux/pci.h                                |     7 +
 include/linux/sysfb.h                              |    25 -
 include/uapi/drm/amdgpu_drm.h                      |    22 +-
 include/uapi/drm/amdxdna_accel.h                   |    51 +
 include/uapi/drm/drm_ras.h                         |    59 +-
 include/uapi/drm/nova_drm.h                        |   204 +-
 include/uapi/drm/panthor_drm.h                     |    23 +-
 include/uapi/drm/pvr_drm.h                         |   113 +-
 include/uapi/drm/qaic_accel.h                      |    28 +
 include/uapi/drm/v3d_drm.h                         |     5 +
 include/uapi/linux/kfd_ioctl.h                     |    17 +-
 io_uring/zcrx.c                                    |     6 +-
 net/core/devmem.c                                  |     8 +-
 rust/Makefile                                      |    24 +-
 rust/bindgen_parameters                            |     3 +
 rust/helpers/fs.c                                  |     5 +
 rust/helpers/pci.c                                 |    26 +
 rust/helpers/uaccess.c                             |     6 +
 rust/kernel/Kconfig.test                           |    10 +
 rust/kernel/alloc.rs                               |     3 +
 rust/kernel/alloc/arrayvec.rs                      |   351 +
 rust/kernel/alloc/kvec.rs                          |    86 +-
 rust/kernel/alloc/kvec/errors.rs                   |    32 +-
 rust/kernel/bitfield.rs                            |     3 +
 rust/kernel/dma_buf/dma_fence.rs                   |    18 +-
 rust/kernel/drm/device.rs                          |   269 +-
 rust/kernel/drm/driver.rs                          |   116 +-
 rust/kernel/drm/file.rs                            |   162 +-
 rust/kernel/drm/gem/mod.rs                         |    80 +-
 rust/kernel/drm/gem/shmem.rs                       |    40 +-
 rust/kernel/drm/gpuvm/mod.rs                       |     4 +-
 rust/kernel/drm/gpuvm/sm_ops.rs                    |     6 +-
 rust/kernel/drm/gpuvm/va.rs                        |     6 +
 rust/kernel/drm/ioctl.rs                           |    20 +-
 rust/kernel/drm/mod.rs                             |     2 +-
 rust/kernel/gpu/buddy.rs                           |    48 +-
 rust/kernel/id_pool.rs                             |    38 +-
 rust/kernel/io/register.rs                         |     9 +
 rust/kernel/iommu/pgtable.rs                       |    23 +
 rust/kernel/pci.rs                                 |   350 +-
 rust/kernel/pci/iov.rs                             |   481 +
 rust/kernel/sync.rs                                |     8 +
 rust/kernel/sync/condvar.rs                        |   165 +-
 rust/kernel/sync/lock.rs                           |    28 +-
 rust/kernel/sync/lock/spinlock.rs                  |     5 +-
 rust/kernel/sync/poll.rs                           |    19 +-
 rust/kernel/sync/wait.rs                           |   548 +
 rust/kernel/task.rs                                |    24 +
 rust/kernel/time.rs                                |     3 +-
 rust/kernel/uaccess.rs                             |    32 +
 rust/uapi/uapi_helper.h                            |     2 +
 samples/rust/Kconfig                               |    11 +
 samples/rust/Makefile                              |     1 +
 samples/rust/rust_dma.rs                           |     1 +
 samples/rust/rust_driver_auxiliary.rs              |     1 +
 samples/rust/rust_driver_pci.rs                    |     1 +
 samples/rust/rust_driver_sriov/Makefile            |     2 +
 samples/rust/rust_driver_sriov/pf.rs               |   131 +
 .../rust/rust_driver_sriov/rust_driver_sriov.rs    |    52 +
 samples/rust/rust_driver_sriov/vf.rs               |    51 +
 scripts/generate_rust_analyzer.py                  |     4 +-
 tools/testing/selftests/dmabuf-heaps/dmabuf-heap.c |     4 +-
 1956 files changed, 206783 insertions(+), 48080 deletions(-)
 create mode 100644 Documentation/ABI/testing/configfs-vkms
 create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-amc
 create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-cper
 create mode 100644
Documentation/devicetree/bindings/display/allwinner,sun50i-h616-de33-planes=
.yaml
 create mode 100644
Documentation/devicetree/bindings/display/imx/nxp,imx94-dcif.yaml
 create mode 100644 Documentation/devicetree/bindings/display/kieweg,gpu.ya=
ml
 create mode 100644
Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml
 create mode 100644
Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
 create mode 100644
Documentation/devicetree/bindings/display/panel/hit,tx10d07vm0baa.yaml
 create mode 100644
Documentation/devicetree/bindings/display/panel/ilitek,ili97680a.yaml
 create mode 100644
Documentation/devicetree/bindings/display/panel/novatek,nt37705.yaml
 create mode 100644
Documentation/devicetree/bindings/display/panel/samsung,ams644vk04.yaml
 create mode 100644
Documentation/devicetree/bindings/display/panel/truly,wqhd60-nt36850.yaml
 create mode 100644
Documentation/devicetree/bindings/display/ti/ti,am62l-dss.yaml
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am.=
yaml
 create mode 100644 Documentation/gpu/xe/xe_pci_error.rst
 create mode 100644 Documentation/gpu/xe/xe_vsec.rst
 create mode 100644 drivers/accel/amdxdna/aie4_error.c
 create mode 100644 drivers/accel/qaic/qaic_telemetry.c
 create mode 100644 drivers/accel/qaic/qaic_telemetry.h
 delete mode 100644 drivers/firmware/sysfb_simplefb.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_afmt.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v13.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_connectors.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_encoders.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_crtc.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_crtc.h
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_dp.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_dp.h
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_encoders.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_encoders.h
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/atombios_i2c.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/clearstate_gfx13.h
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dce_v10_0.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dce_v6_0.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dce_v8_0.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
 rename drivers/gpu/drm/amd/amdgpu/{atombios_i2c.h =3D> gfx_v13_0.h} (74%)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/gfxhub_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/gfxhub_v13_0.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/imu_v13_0.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/mes_v13_0.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/nbio_v7_11_4.c
 rename drivers/gpu/drm/amd/amdgpu/{dce_v6_0.h =3D> nbio_v7_11_4.h} (80%)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/sdma_v8_0_0_pkt_open.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/soc_v2_0.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/soc_v2_0_d.h
 create mode 100755 drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx13.asm
 create mode 100644 drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v13=
.c
 create mode 100644 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.=
c
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder.=
h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_internal.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_legacy_init.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder_legacy.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_init_builder_legacy.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_query_builder.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_builder/dmub_abi.h
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_executor/bls_executo=
r.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_executor/bls_executo=
r.h
 create mode 100644 drivers/gpu/drm/amd/display/dc/core/dc_resource_helper.=
c
 create mode 100644 drivers/gpu/drm/amd/display/dc/core2/dc_core2_legacy_in=
it.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/core2/dc_core2_legacy_in=
it.h
 create mode 100644
drivers/gpu/drm/amd/display/dc/dmub_messenger/dmub_messenger.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/dmub_messenger/dmub_messenger.h
 rename drivers/gpu/drm/amd/{amdgpu/amdgpu_connectors.h =3D>
display/dc/inc/link_tx.h} (59%)
 rename drivers/gpu/drm/amd/display/dc/link/{link_dpms.c =3D>
link_dpms_v1.c} (97%)
 rename drivers/gpu/drm/amd/display/dc/link/{link_dpms.h =3D>
link_dpms_v1.h} (57%)
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/link_dpms_v2.c
 rename drivers/gpu/drm/amd/{amdgpu/dce_v8_0.h =3D>
display/dc/link/link_dpms_v2.h} (70%)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v1.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v1.h
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v2.c
 rename drivers/gpu/drm/amd/{amdgpu/dce_v10_0.h =3D>
display/dc/link/tx/link_tx_v2.h} (79%)
 create mode 100644
drivers/gpu/drm/amd/display/dc/pmfw_messenger/dcn401_pmfw_messenger.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/pmfw_messenger/pmfw_messenger.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/pmfw_messenger/pmfw_messenger.h
 create mode 100644 drivers/gpu/drm/amd/display/dc/state_facts/state_facts.=
c
 create mode 100644 drivers/gpu/drm/amd/display/dc/state_facts/state_facts.=
h
 create mode 100644
drivers/gpu/drm/amd/display/dc/workaround_manager/workaround_manager.c
 create mode 100644
drivers/gpu/drm/amd/display/dc/workaround_manager/workaround_manager.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/gc/gc_13_0_1_offse=
t.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/gc/gc_13_0_1_sh_ma=
sk.h
 create mode 100644
drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_4_10_0_offset.h
 create mode 100644
drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_4_10_0_sh_mask.h
 create mode 100644 drivers/gpu/drm/amd/include/ivsrcid/gfx/irqsrcs_gfx_13_=
0_1.h
 create mode 100644 drivers/gpu/drm/amd/include/mes_v13_api_def.h
 create mode 100644 drivers/gpu/drm/amd/include/v13_structs.h
 create mode 100644 drivers/gpu/drm/ci/drm-misc-ci.yml
 rename drivers/gpu/drm/i915/gvt/{kvmgt.c =3D> kvmgt_module.c} (100%)
 delete mode 100644 drivers/gpu/drm/imagination/pvr_fw_meta.h
 rename drivers/gpu/drm/imagination/{pvr_rogue_meta.h =3D>
pvr_fw_meta_internal.h} (69%)
 create mode 100644 drivers/gpu/drm/imagination/pvr_fw_riscv_internal.h
 rename drivers/gpu/drm/imagination/{pvr_rogue_heap_config.h =3D>
pvr_heap_config.h} (85%)
 delete mode 100644 drivers/gpu/drm/imagination/pvr_rogue_riscv.h
 create mode 100644 drivers/gpu/drm/imx/dcif/Kconfig
 create mode 100644 drivers/gpu/drm/imx/dcif/Makefile
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-crc.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-crc.h
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-crtc.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-drv.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-drv.h
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-kms.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-plane.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-reg.h
 create mode 100644 drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c
 create mode 100644 drivers/gpu/drm/msm/adreno/adreno_gen8_snapshot.h
 create mode 100644 drivers/gpu/drm/msm/adreno/adreno_snapshot.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_glymur.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_kaanapali.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_maili.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_milos.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_pakala.h
 create mode 100644 drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c
 create mode 100644 drivers/gpu/drm/nova/nova_drm_unstable.h
 create mode 100644 drivers/gpu/drm/panel/panel-anapass-ana38407.c
 create mode 100644 drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
 create mode 100644 drivers/gpu/drm/panel/panel-ilitek-ili97680a.c
 create mode 100644 drivers/gpu/drm/panel/panel-lg-lh400wv3.c
 create mode 100644 drivers/gpu/drm/panel/panel-novatek-nt36850.c
 create mode 100644 drivers/gpu/drm/panel/panel-novatek-nt37705.c
 create mode 100644 drivers/gpu/drm/panel/panel-samsung-ams644vk04.c
 create mode 100644 drivers/gpu/drm/panthor/panthor_device_io.h
 create mode 100644 drivers/gpu/drm/panthor/panthor_gpu_discover_regs.h
 create mode 100644 drivers/gpu/drm/sun4i/sun50i_planes.c
 create mode 100644 drivers/gpu/drm/sun4i/sun50i_planes.h
 create mode 100644 drivers/gpu/drm/tiny/glandagpu.c
 create mode 100644 drivers/gpu/drm/vkms/scripts/color-curve-lut.py
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_clock_gati=
ng.h
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_tra=
ce.h
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.c
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.h
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_types.h
 create mode 100644 drivers/gpu/drm/xe/xe_cper.c
 create mode 100644 drivers/gpu/drm/xe/xe_cper.h
 create mode 100644 drivers/gpu/drm/xe/xe_cper_types.h
 create mode 100644 drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
 create mode 100644 drivers/gpu/drm/xe/xe_sysctrl_debugfs.h
 create mode 100644 drivers/gpu/drm/xe/xe_trace_cper.c
 create mode 100644 drivers/gpu/drm/xe/xe_trace_cper.h
 create mode 100644 drivers/gpu/drm/xe/xe_vram_config.c
 create mode 100644 drivers/gpu/drm/xe/xe_vram_config.h
 delete mode 100644 drivers/gpu/drm/xe/xe_vram_freq.c
 delete mode 100644 drivers/gpu/drm/xe/xe_vram_freq.h
 create mode 100644 drivers/gpu/drm/xe/xe_wedge.c
 create mode 100644 drivers/gpu/drm/xe/xe_wedge.h
 create mode 100644 drivers/gpu/drm/xe/xe_wedge_types.h
 delete mode 100644 drivers/gpu/drm/xe/xe_wopcm.c
 delete mode 100644 drivers/gpu/drm/xe/xe_wopcm.h
 delete mode 100644 drivers/gpu/drm/xe/xe_wopcm_types.h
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
 delete mode 100644 include/drm/drm_pciids.h
 create mode 100644 rust/kernel/alloc/arrayvec.rs
 create mode 100644 rust/kernel/pci/iov.rs
 create mode 100644 rust/kernel/sync/wait.rs
 create mode 100644 samples/rust/rust_driver_sriov/Makefile
 create mode 100644 samples/rust/rust_driver_sriov/pf.rs
 create mode 100644 samples/rust/rust_driver_sriov/rust_driver_sriov.rs
 create mode 100644 samples/rust/rust_driver_sriov/vf.rs
