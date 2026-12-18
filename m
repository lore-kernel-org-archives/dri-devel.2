Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134FC606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dx323DEE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35E291135FA;
	Fri, 18 Dec 2026 11:33:15 +0000 (UTC)
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD9131135F1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
 s=smtp-int; t=1797593689;
 bh=TCeVZoG3Hw7mOlmuBOHthlPMIT3IGgm27jjhFYFtFiM=;
 h=From:To:Cc:Subject:Date:From;
 b=dx323DEEif64vavtrPBpdXfWF3mMXA3zCfPZVAELzN89X01favPOC65FpvMylFArM
 /q2qCl1KCafPDGjEIB532YCIy9OHSNA07FAe6tURKN9vQ/gHmAR+PoQ4csKOmEDeuq
 GwfmOxHQKRjV1mBtJ5rRYnKdUdB4pUSbfI+E780srPEZ3SXpbAYneZf2D9labT2+Wt
 EwV8rD/B7Q1YgtiB1e2hfdj6VUbWrBhOWXe7uOucYzxd2cp4xoGYvIQdtzD6BS0eTO
 hE2LG9/5w39eij+qxuqueRTptoWxfVc99dlKyuKFVZTdLmISao0SbiBSjSiCRoLpSh
 ILrIS+3yiffhw==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com, steven.price@arm.com, liviu.dudau@arm.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 gary.yang@cixtech.com, fugang.duan@cixtech.com,
 daniel.almeida@collabora.com, aliceryhl@google.com, p.zabel@pengutronix.de,
 daniel@fooishbar.org
Cc: akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
 chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com,
 cunyuan.liu@cixtech.com
Subject: [PATCH v6 0/5] Add initial Mali GPU support for CIX Sky1
Date: Fri, 18 Dec 2026 19:32:40 +0800
Message-ID: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the Mali GPU on CIX Sky1 and
enables it on the Radxa Orion O6 board.

The series is based on drm-misc-next (commit 215a33db8347).

The GPU requires an external reset before the driver accesses the
hardware. Add optional reset support to Panthor to perform this
reset after enabling clocks in panthor_device_resume().

This initial version keeps the PM firmware default clock settings and
disables devfreq via struct panthor_soc_data. It does not read firmware
OPPs or request a performance level. The clocks remain provided by
SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
governor or GPU cooling device is registered in this configuration.

On Sky1, devices on the MMHUB bus (such as the display controller)
cannot access the system-level cache (SLC). Without special handling,
GPU display output is corrupted. Following Will Deacon's feedback on v4,
drop the io-pgtable-arm PBHA patch and instead disable system-level
cache allocation inside Panthor for Sky1:
  - Add sysc_never_alloc to struct panthor_soc_data and enable it
    for cix,sky1-mali.
  - Program all SYSC_ALLOC registers to NEVER_ALLOC before L2 power-on
    in panthor_gpu_l2_power_on(), keeping GPU L2 caching enabled while
    avoiding SLC allocation.

With the arm,sysc-alloc property removed from DT, the Sky1 binding
patch matches v2 again and Conor Dooley's Acked-by is restored.

The series contains five patches:
[1/5] drm/panthor: Add optional external reset support
[2/5] drm/panthor: Support disabling system cache allocation
[3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
[4/5] drm/panthor: Add CIX Sky1 compatible
[5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Tested on Radxa Orion O6:
  - Driver probe and offscreen rendering with pixel readback
  - SYSC_ALLOC register readback (0x22222222 across SYSC_ALLOC0..7)
  - kmscube and glmark2 at 1080p (using local Komeda display support)
  - Runtime suspend and resume (including post-resume SYSC_ALLOC check)

Changes in v6:
  - Address Liviu Dudau's review comments on patch 2/5:
    - Rename sysc_alloc_disabled to sysc_never_alloc and sync patch 4/5.
    - Move GPU_SYSC_ALLOC_COUNT before GPU_SYSC_ALLOC(n) and drop extra
      spacing after #define.
    - Drop drm_err_once() and <drm/drm_print.h> from panthor_hw.h.
  - Collect Reviewed-by tags from Liviu Dudau on patches 1, 2 and 4.

Changes in v5:
  - Drop the io-pgtable-arm PBHA patch and PBHA PTE tagging following
    Will Deacon's feedback on v4.
  - Configure all SYSC_ALLOC registers to NEVER_ALLOC before L2
    power-on when sysc_alloc_disabled is set in struct panthor_soc_data
    (enabled for cix,sky1-mali).
  - Apply the optional external reset on every panthor_device_resume()
    instead of only during initial probe, so the GPU recovers cleanly
    across system suspend/resume.

Changes in v4:
  - Rebase onto drm-misc-next and use devfreq_disabled in
    panthor_soc_data instead of the v3 no-OPP fallback patch.
  - Drop the arm,sysc-alloc DT binding and SYSC_ALLOC policy register
    support.
  - Add PBHA support to io-pgtable-arm and bypass the SLC for imported
    dma-bufs on Sky1 via SYSC_PBHA_OVERRIDE3 and PBHA=15.
  - Restore the v2 Sky1 dt-bindings patch and Conor Dooley's Acked-by.

Changes in v3:
  - Split optional reset, no-OPP operation and system-cache support into
    separate patches, as suggested by Liviu Dudau.
  - Move system-cache policies to DT and use separate read/write values,
    as suggested by Liviu Dudau and Daniel Stone.
  - Drop Conor Dooley's Acked-by because the Sky1 binding added
    arm,sysc-alloc.

Changes in v2:
  - Use devm_reset_control_get_optional_exclusive() unconditionally,
    remove the redundant NULL check before reset_control_reset(), and
    drop needs_external_reset, as suggested by Philipp Zabel.
  - Add Conor Dooley's Acked-by to the then-unchanged binding patch.

Link to v5:
https://lore.kernel.org/all/20261216123226.1848422-1-cunyuan.liu@cixtech.com/
Link to v4:
https://lore.kernel.org/all/20261208094420.1363742-1-cunyuan.liu@cixtech.com/
Link to v3:
https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
Link to v2:
https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
Link to v1:
https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/


Best regards,
Cunyuan

Cunyuan Liu (5):
  drm/panthor: Add optional external reset support
  drm/panthor: Support disabling system cache allocation
  dt-bindings: gpu: Add CIX Sky1 Mali support
  drm/panthor: Add CIX Sky1 compatible
  arm64: dts: cix: Add GPU support for Sky1 Orion O6

 .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
 arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
 drivers/gpu/drm/panthor/panthor_device.c      | 11 ++++
 drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
 drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
 drivers/gpu/drm/panthor/panthor_gpu.c         | 15 ++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 12 +++++
 drivers/gpu/drm/panthor/panthor_hw.h          | 23 +++++++++
 9 files changed, 149 insertions(+)


base-commit: 215a33db83473a5e9826301b7648084d1568092d
-- 
2.53.0

