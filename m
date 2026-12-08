Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2069606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iBUjs4g+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10F9E10F8AF;
	Tue,  8 Dec 2026 09:53:24 +0000 (UTC)
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50CD010E52F
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
 s=smtp-int; t=1796723181;
 bh=c361/oLMwHOwpanxvd5n/2YdXMM1RwzY+dEs/dExQ6w=;
 h=From:To:Cc:Subject:Date:From;
 b=iBUjs4g+uRoAnmNqC5znAUDhm9xkVzMbNbxpe1EiRSKHidWaIzdOaOgZyBvaano2+
 8tlWrJ9lXkKsA4lH9ZEImaE85ymXTRU5triJCVtJxlvrGOMHdMWWr6CYnpuBSdF8+P
 0UoCWBfY8zFwJcdAzmstbCRX9ezsiLIDo15Edv/9mQvDyb8vVpk45IQvMqWxEwEnYm
 rBQOirnKLZEuEsuN+ALREvalTxVkPoHaFIbIU5tw7wMMQy2Vy3/xdoovmztavw1cVQ
 KrAjNOOUIbRP2bOkhHhSCEZUmzEJz5Hnrpisf2fUevEDWDmcYjdtQmRXXrCqA1fMoF
 OXWoZ1Ri7JL5w==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com, steven.price@arm.com, liviu.dudau@arm.com,
 will@kernel.org, robin.murphy@arm.com, joro@8bytes.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
 fugang.duan@cixtech.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org
Cc: akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
 chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 robin.wang@cixtech.com, cunyuan.liu@cixtech.com
Subject: [PATCH v4 0/6] Add initial Mali GPU support for CIX Sky1
Date: Tue,  8 Dec 2026 17:44:14 +0800
Message-ID: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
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

The GPU requires an external reset before the driver first accesses
the hardware. Add optional reset support to Panthor to perform this
reset during initialization.

This initial version keeps the PM firmware default clock settings and
disables devfreq via struct panthor_soc_data. It does not read firmware
OPPs or request a performance level. The clocks remain provided by
SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
governor or GPU cooling device is registered in this configuration.

On Sky1, devices on the MMHUB bus (such as the display controller)
cannot access the system-level cache (SLC). Without special handling,
GPU display output is corrupted. Following review feedback on v3, drop
the DT-based SYSC_ALLOC configuration and use Page-Based Hardware
Attributes (PBHA) instead:
  - Extend ARM_64_LPAE_S1 in io-pgtable-arm to support 4-bit PBHA in
    PTE bits [62:59].
  - When imported_bo_no_sysc is set in struct panthor_soc_data,
    configure SYSC_PBHA_OVERRIDE3 before L2 power-on so PBHA=15 uses
    the NEVER_ALLOC policy.
  - On user VMs (excluding the firmware MCU VM), set PBHA=15 only for
    imported dma-bufs (drm_gem_is_imported()), so they bypass the SLC
    while keeping GPU L2 caching. Normal GPU buffers keep PBHA=0 and
    continue to use the SLC as usual.

With the arm,sysc-alloc property removed from DT, the Sky1 binding
patch matches v2 again and Conor Dooley's Acked-by is restored.

The series contains six patches:
[1/6] iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
[2/6] drm/panthor: Add optional external reset support
[3/6] drm/panthor: Support disabling system cache for imported BOs
[4/6] dt-bindings: gpu: Add CIX Sky1 Mali support
[5/6] drm/panthor: Add CIX Sky1 compatible
[6/6] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Tested on Radxa Orion O6:
  - Driver probe and offscreen rendering with pixel readback
  - SYSC_PBHA_OVERRIDE3 register readback and PTE PBHA check
  - kmscube and glmark2 at 1080p (using local Komeda display support)
  - Runtime suspend and resume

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

Link to v3:
https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
Link to v2:
https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
Link to v1:
https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/


Best regards,
Cunyuan

Cunyuan Liu (6):
  iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
  drm/panthor: Add optional external reset support
  drm/panthor: Support disabling system cache for imported BOs
  dt-bindings: gpu: Add CIX Sky1 Mali support
  drm/panthor: Add CIX Sky1 compatible
  arm64: dts: cix: Add GPU support for Sky1 Orion O6

 .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
 arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
 drivers/gpu/drm/panthor/panthor_device.c      | 13 +++++
 drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
 drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
 drivers/gpu/drm/panthor/panthor_gpu.c         | 17 +++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 14 +++++
 drivers/gpu/drm/panthor/panthor_hw.h          | 33 ++++++++++++
 drivers/gpu/drm/panthor/panthor_mmu.c         |  7 +++
 drivers/iommu/io-pgtable-arm.c                | 21 +++++++-
 include/linux/io-pgtable.h                    | 13 +++++
 12 files changed, 205 insertions(+), 1 deletion(-)


base-commit: 215a33db83473a5e9826301b7648084d1568092d
-- 
2.53.0

