Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDFE606A685
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSciOZ6E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0569D10E3A8;
	Fri, 18 Dec 2026 21:17:04 +0000 (UTC)
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com
 [209.85.219.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A972A10E3A8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:16:57 +0000 (UTC)
Received: by mail-qv1-f41.google.com with SMTP id
 6a1803df08f44-92123971d1bso23196226d6.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797628616; cv=none;
 d=google.com; s=arc-20260327;
 b=V8rqKAIsQa5Y+ONcuZmU/6oG8eQfy0sNQr5t5hkE4rC94IpWeKmOSHw9FIshMdiOUi
 x2SSV3BsnjzGlD26BJvkWfIJ9EBxcvqxPhHcx6U6kAn1kMhJOz/tm9IrmWgyAyAIIUzo
 v8wrlpP+rOAWrlIPLXpsApBHbtjNNKnL+m5l/1J40N5EAyTR7hLp056xRYD7PM/d4U35
 Xza1my5ZzLx8uROnMxnjt0F5M/sPGrNgvCba3DcTUIcD715I41fV8NxH8JwXJjy/hOWE
 Zx0ng99fjzq/dycGZ7JvTQWw1wRN/+jEJeK8pe0DMQEXLQpbq9UuX8kZHsYPDx752JVu
 7NyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
 fh=HQwGS/tgfrjuEQ8NZOhWLiLZo088fJVbEezIgNGsHOo=;
 b=Uz3OxQaWfAWL06iV27GXqJOUfDZpozGZBnFv+oMll6qogGLFwHlSUEC51WQcpzMx7j
 +uU/XCqoNs/4a5DVbiMYD/vutflkaAbwLT7lu61zy4njATHBYKXl1/3eF8RGBRO9jKDZ
 fv2u66OxPUdln27/Wp4Q8xfz/HONjuqzDiVejadS/AP78JO7JQTFUQbdkrBwptnYShNL
 nIstQUZlw2s5tbdRndFdugzt+lBaCgZ3kkUwLX3mo2DL4U0qgbESYyh+HGWbidLPg0Kw
 hurLgqJigqLxiD+W45XTJ1M5FyQg8u9FBX6VR+6QPRHT6zanhdgq68Oh/XqJ5pKl/X6D
 70hw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797628616; x=1798233416; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
 b=sSciOZ6EvKcEpVwo488H8IVf/ZUI39l/FnHcErpORRrhLlwPeN8KA8Ifd+Q6mG9pKz
 CeQcOb/i4jHXbzSo3u5mODSgazpGNUyuUr0OKv2ft8XPrkUIplR7aL8guGkZkH1sc/64
 uUsfSLtoCPACxaUi1Lg8XUk2LCMPA1xXBbVYKCiwbEow6sGYB2W/8XLmjvlXsbr5sdrT
 CKD8GOJ59h+Mpd56uJrl5YQbljV963XaVZG845qnOuG1UxJr58EAIr9GwCQm88Ji3zgu
 qJuDbgLfVeYdfLzYFZAA5PkuBEUpNtHGirbiO8Oo4kP2/40harx3rBDEuyKkRaQXpTyE
 Xqig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797628616; x=1798233416;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZwezznxtNv2JhGaQWz2uCcPVYmIfVW28IP06ApPSMyI=;
 b=DCPpAihl2zsqA0P7+9Vcldno91ElBtRBk41Lnuj4jPj756JhvwgoBcI9IRZzC0Q1hb
 /T8ibp84Elb1g0dbUQNQ6ZqwNzWWmhTAzT8+Ft0E+3xglz3KVc7HXxvbsLnLWJXjIpzX
 Vsc3mEDFu4ImKVFfKrENwC7uRC6fbbRQNXlNUbzJMHpFZqZKX9pgieeuOaZGoGlvf6kM
 MYddy9Ni5I9BX3fdOKZ5Q+GzQSdAv0VD98VapZtflPQwfKkbh03CtLIwAmvX0bWGy45n
 QUazcP+7cODlO1tFCiUhjQE1DjX4Ck4cpviswFMomFbvScMdRetvMf/ZNl7GXN10KANH
 ZMew==
X-Gm-Message-State: AB4q+uFqN+EdmfxaA/thoTzBgmmOckL8GEc4vhm5VKV6hvYXUwcq9Naw
 hY2F0rVlgwrZXgPoN/5ghyzaj2tkQVhmzt3NwaHeXgo0Ntcd/1lZRfkvSrePnDYme4hi5TQLhov
 DBXv0DEjKEN9V4GrSvtTMwfnIgvUHr+A=
X-Gm-Gg: AZFdTZfmEkdE3ysoVMMoW3y2vmIf8l7SMY0S7cOUBXLcFGYmZV1SZom5xnsp8/E1LkB
 2x2UcydjKDCZOFRZJDhJew0VCEjsL5miW3o5F2FAniOaQkQwZ61vZLThroP/V+Ht+2c9TCDdC7C
 qzlqprZhpJxZKHYWbSpxZc8U+WwoOGZIYxK/qbqw5u9DgYWx2DFO8i7exi+txjm1YHP2T7NcrK6
 5FNfsfSHVmUAv8tcyJmO6jFz58doxNlXnrog7x03POY5ZtPo/GqaeBDtEAb338dIrkFbBPXZAfr
 2lT8CJ0c4fnghCylnqRtJmitRzU1JITUpkXpVFC8mtJGcCwwsh5hjcD5ZAYVrAN7RSely6amPAJ
 v0hU98nJFUCamXa96RgL7sywOQ/cD4zrEQq91/+5klBy1DIG5ByT8FVluKiL7lNeVVcWDcPJlFJ
 5ZDcDcK91pl03+o19mPud1OZli/Tar7cfzVdRXmCp3oSU=
X-Received: by 2002:a05:6214:1bc9:b0:919:557c:f0a1 with SMTP id
 6a1803df08f44-9246045e6d7mr66576596d6.24.1797628616323; Fri, 18 Dec 2026
 13:16:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 19 Dec 2026 07:16:43 +1000
X-Gm-Features: Aa3M54rL9bfjwGlnea3aHvwiazdrSkyJy1t987TosxoyrzRo0aDFGUZIMhDHpHU
Message-ID: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
Subject: [git pull] drm fixes for 7.4 final
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>,
 LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

This is the final set of fixes for 7.4. I missed some earlier exynos
fixes so they might be a bit out of place but there were some later
fixes so I just took them, otherwise amdgpu is most of this, with a
couple of minor core changes and some small driver fixes otherwise.

I'll try and get my next pull requests done a bit earlier to avoid
Christmas rush!

Dave.

drm-fixes-2026-12-19:
drm fixes for 7.4 final

exynos:
- hdmi: Free the EDID when the HDMI connector update fails.
- Release the scaler runtime PM reference when reset fails.
- Release panel node references after lookup and on DPI parse errors.
- fimd: Switch the FIMD-to-DP pipe clock in the encoder enable and
disable callbacks to restore video after system resume.
- plane: Reject a zero destination width or height during atomic plane
validation to prevent division by zero.
- fimc: Embed each formats array in its driver context as a flexible
array member annotated with __counted_by for bounds checking.
- gem: Remove the duplicate 0x prefix from DMA address output.

i915:
- Fix for perf memory leak on error path and stream open/disable race
- YUV420 mode limit check fix for scaler

xe:
- xe_late_bind_fw: Correct fan count parsing
- restore TDR timeout for kernel queue
- A couple GuC log fixes related to memory pressure

amdgpu:
- UALink fixes
- Reset fixes
- hwmon power reporting fix
- Ctx stable pstate fix
- usrptr fix
- DP MST fixes
- DMCUB fix
- DCN 3.1.5 fix
- Mutex ordering fixes
- GC 11 pipe 1 fix
- GART cleanuo fix
- GC 12.1 fix
- MacbookPro16,1 fix
- RAS fix

amdkfd:
- Profiler fixes
- Fix firmware version reporting
- Fix MQD update flags
- execve() fixes
- APU memory reporting fixes
- GC 12 fixes

bridge:
- ite-it66121: Fix probe regression

core:
- edid: Fix polarity of VESA DMT mode
- vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

qaic:
- Hold dma-resv lock when mapping imported buffers

vkms:
- Avoid overflow in format block-size calculation
The following changes since commit 41f000256e9545e9a06aa412cc62e796953ce694:

  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
(2026-12-16 11:25:22 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-19

for you to fetch changes up to ae0542ad5667fc4714d3ccb02556e741411656e1:

  Merge tag 'drm-xe-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes
(2026-12-19 06:25:30 +1000)

----------------------------------------------------------------
drm fixes for 7.4 final

exynos:
- hdmi: Free the EDID when the HDMI connector update fails.
- Release the scaler runtime PM reference when reset fails.
- Release panel node references after lookup and on DPI parse errors.
- fimd: Switch the FIMD-to-DP pipe clock in the encoder enable and
disable callbacks to restore video after system resume.
- plane: Reject a zero destination width or height during atomic plane
validation to prevent division by zero.
- fimc: Embed each formats array in its driver context as a flexible
array member annotated with __counted_by for bounds checking.
- gem: Remove the duplicate 0x prefix from DMA address output.

i915:
- Fix for perf memory leak on error path and stream open/disable race
- YUV420 mode limit check fix for scaler

xe:
- xe_late_bind_fw: Correct fan count parsing
- restore TDR timeout for kernel queue
- A couple GuC log fixes related to memory pressure

amdgpu:
- UALink fixes
- Reset fixes
- hwmon power reporting fix
- Ctx stable pstate fix
- usrptr fix
- DP MST fixes
- DMCUB fix
- DCN 3.1.5 fix
- Mutex ordering fixes
- GC 11 pipe 1 fix
- GART cleanuo fix
- GC 12.1 fix
- MacbookPro16,1 fix
- RAS fix

amdkfd:
- Profiler fixes
- Fix firmware version reporting
- Fix MQD update flags
- execve() fixes
- APU memory reporting fixes
- GC 12 fixes

bridge:
- ite-it66121: Fix probe regression

core:
- edid: Fix polarity of VESA DMT mode
- vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

qaic:
- Hold dma-resv lock when mapping imported buffers

vkms:
- Avoid overflow in format block-size calculation

----------------------------------------------------------------
Alex Deucher (1):
      drm/amdgpu/gfx11: disable gfx pipe1 support

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Arun R Murthy (1):
      drm/i915/scaler: Prune YUV420 modes against the max source width

Asad Kamal (1):
      drm/amd/pm: fix hwmon power1_input above 2147 W

Avi Weiss (2):
      drm/exynos: hdmi: free EDID on connector update failure
      drm/exynos: hdmi: free EDID on connector update failure

Ce Sun (1):
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled

Chen-Yu Tsai (1):
      drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Dave Airlie (6):
      Merge tag 'exynos-drm-fixes-for-v7.4-rc3' of
git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos into
drm-fixes
      Merge tag 'exynos-drm-fixes-for-v7.4' of
git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos into
drm-fixes
      Merge tag 'drm-intel-fixes-2026-12-16' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-fixes
      Merge tag 'drm-misc-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
      Merge tag 'amd-drm-fixes-7.4-2026-12-17' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-fixes
      Merge tag 'drm-xe-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Frank Min (3):
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading

Haoran Wang (1):
      accel/qaic: hold dma_resv lock when mapping imported buffers

Himal Prasad Ghimiray (1):
      drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset

Jernej Skrabec (1):
      drm/edid: Fix sync polarity of DMT 1920x1080@60Hz

Jesse Zhang (3):
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Jiale Yao (2):
      drm/exynos: fimd: handle runtime resume failure for DP clock
      drm/exynos: fimd: handle runtime resume failure for DP clock

Karthik Poosa (1):
      drm/xe/xe_late_bind_fw: Correct fan count parsing

Luca Ceresoli (1):
      drm/bridge: ite-it66121: fix silent probe regression due to reset timing

Marek Szyprowski (1):
      drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pipe

Mukul Joshi (1):
      drm/amdgpu: reject UALink imports from peers outside the vPod

Oarora Etimis (1):
      drm/vkms: widen the packed pixel offset to size_t

Pierre-Eric Pelloux-Prayer (3):
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Prike Liang (1):
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Rosen Penev (2):
      drm/exynos: fimc: allocate formats as a flexible array member
      drm/exynos: gsc: allocate formats as a flexible array member

Ryan Neph (2):
      drm/xe/guc: Fix chunk boundary overrun in crash dump check
      drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

Shirong Zhao (1):
      drm/exynos: reject zero-sized plane destination

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Tom Chung (6):
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
      drm/amd/display: Offset the DSC fairness vars by link in the MST loops
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn

Tvrtko Ursulin (1):
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()

Umesh Nerlige Ramappa (2):
      drm/i915/perf: Enable the stream before installing its fd
      drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

Wentao Liang (2):
      drm/exynos: dpi: fix panel node reference leak
      drm/exynos: dpi: fix panel node reference leak

William Palacek (1):
      drm/amdkfd: fix eviction of a secondary context used after execve()

Xiangwu Lai (2):
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yongqiang Sun (1):
      drm/amdkfd: reject KFD fd inherited across execve

 drivers/accel/qaic/qaic_data.c                     |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c         | 15 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h         | 10 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |  8 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   | 24 +++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            | 12 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c           |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |  3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         | 21 ++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             | 23 ++----
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |  2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |  2 +-
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             |  2 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           | 19 +++--
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c   |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c   |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c   |  7 ++
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c    |  8 +--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c    |  4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              | 17 ++---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |  8 +++
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  2 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |  9 ++-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |  6 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    | 64 ++++++++++-------
 .../amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c | 26 ++++++-
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 | 31 ++++----
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c    | 56 +++++++++++++++
 drivers/gpu/drm/bridge/ite-it66121.c               |  2 +
 drivers/gpu/drm/drm_edid.c                         |  2 +-
 drivers/gpu/drm/drm_vblank.c                       | 16 ++++-
 drivers/gpu/drm/exynos/exynos_dp.c                 | 41 +++--------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c            |  7 +-
 drivers/gpu/drm/exynos/exynos_drm_fimc.c           | 16 ++---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c           | 10 ++-
 drivers/gpu/drm/exynos/exynos_drm_gem.c            |  2 +-
 drivers/gpu/drm/exynos/exynos_drm_gsc.c            | 17 ++---
 drivers/gpu/drm/exynos/exynos_drm_plane.c          |  7 ++
 drivers/gpu/drm/exynos/exynos_drm_scaler.c         |  4 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c               |  4 +-
 drivers/gpu/drm/i915/display/skl_scaler.c          |  2 +-
 drivers/gpu/drm/i915/i915_perf.c                   | 24 +++++--
 drivers/gpu/drm/vkms/vkms_formats.c                | 11 +--
 drivers/gpu/drm/xe/xe_guc_log.c                    | 83 +++++++++++++---------
 drivers/gpu/drm/xe/xe_guc_submit.c                 | 12 +++-
 drivers/gpu/drm/xe/xe_late_bind_fw.c               | 12 +++-
 50 files changed, 461 insertions(+), 215 deletions(-)
