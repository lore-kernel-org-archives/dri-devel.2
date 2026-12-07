Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644E7606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KDuye3l3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9F3210E587;
	Mon,  7 Dec 2026 12:02:45 +0000 (UTC)
X-Greylist: delayed 303 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 12:02:39 UTC
Received: from out30-113.freemail.mail.aliyun.com
 (out30-113.freemail.mail.aliyun.com [115.124.30.113])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABE1810E861
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1796644956; h=From:To:Subject:Date:Message-ID:MIME-Version;
 bh=TtgnK0oWYhqnep+ROG02B7V7r2NoZXjQlwp6mXdkCrs=;
 b=KDuye3l3rhSxXK2dc/NoSFlY8ZpqGDWOo8wcg/RDA8pFWmZwM2EQttYg04zAgI8hdzgBqXjL5J+li2covYsRmfT+YD3v/1fGFqqerQG8igiwyJfvDTBMR/g0WvhK7HinFXMLrp5afT/36OfTtBeC156/aZBl6mrTElWFU5cR1Ec=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R111e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033045144198;
 MF=guanghuifeng@linux.alibaba.com; NM=1; PH=DS; RN=29; SR=0;
 TI=SMTPD_---0XGVptLa_1796644611; 
Received: from
 VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com
 fp:SMTPD_---0XGVptLa_1796644611 cluster:ay36) by smtp.aliyun-inc.com;
 Mon, 07 Dec 2026 19:57:31 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 dwmw2@infradead.org, iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, robin.murphy@arm.com,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Date: Mon,  7 Dec 2026 19:56:18 +0800
Message-ID: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
that returns both the physical address and the length of the maximal
physically contiguous mapping starting at a given IOVA, bounded by a
caller-supplied endpoint. This allows VFIO and iommufd to efficiently
traverse large IOVA ranges by actual mapping granularity instead of
fixed PAGE_SIZE steps.

The core IOMMU layer accumulates across entries for drivers that only
report single-entry lengths, so callers always get the maximal
contiguous range from a single call.

Key design decisions per review feedback:
- New callback takes an inclusive last_iova endpoint parameter
- Errors return PHYS_ADDR_MAX (not 0); iommu_iova_to_phys() wrapper
  preserves the legacy 0-on-failure semantic
- generic_pt walker stops at physical discontiguity (like unmap)
- phys includes intra-granule offset; length measured from iova
- iommufd uses batch_add_pfn_num() with u32 segment clamping
- cond_resched() in the core accumulation loop
- Zero-length from a backend is treated as a driver bug (fail closed)

Patches 01-05: Core API, io-pgtable backends, generic_pt
Patches 06-23: Per-driver implementations (18 drivers)
Patches 24-28: Caller conversions (vfio, iommufd, selftest, GPU)
Patches 29-33: Remove deprecated wrappers and old ops members

Changes from v3:
- API now takes last_iova endpoint (per JGG review)
- Core accumulates across entries for non-iommupt drivers
- generic_pt walk restructured to stop at discontiguity
- phys carries intra-granule offset; length accounts for alignment
- Added iommu_iova_range_len() helper for safe inclusive range calc
- Zero-length backend response fails closed (no PAGE_SIZE fallback)
- iommufd reader uses real area endpoint (iopt_area_index_to_iova_last)
- iommufd reader normalizes PA by page_offset after translation
- VFIO replay paths converted (no more open-coded merge loops)
- iopt_get_phys() converted to single-call
- arm-smmu hardware path reports SZ_4K remaining (not PAGE_SIZE)
- mtk_iommu_v1 checks F_DESC_VALID before PA extraction
- KUnit tests added (unaligned/discontig/clamp/unmapped)
- IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST config split from IOMMUFD_TEST
- generic_pt scan bounded by last_iova (endpoint early-stop)
- BCM2712 top-level leaf no longer triggers false assertion
- Legacy ops fallback in first commit for bisectability
- commit messages updated to match actual implementation

Changes from v2:
- generic_pt accumulates contiguous entries (per JGG)
- vfio/iommufd split into independent patches
- iommufd selftest, io-pgtable selftests, panfrost/panthor added
- Old iova_to_phys removal patches appended (29-32)

Changes from v1:
- Error return changed from 0 to PHYS_ADDR_MAX
- Invalid domain detection via ops (not domain->type)
- iommu_iova_to_phys() becomes thin wrapper
- generic_pt uses log2_to_int()
- One patch per driver

Test results (7.4.0-rc5+, x86_64, Intel VT-d):
- KUnit iommufd_iova_to_phys_length: 4/4 pass
- iommufd selftest: 246/246 pass (241 pass, 5 skip)
- iommufd_fail_nth: 8/8 pass (fault injection active)
- dmesg WARNING/BUG from IOMMU: 0
- lockdep violations (PROVE_LOCKING=y): 0
- checkpatch --strict: 0 errors, 0 warnings

Link: https://lore.kernel.org/all/20260603151804.1963871-1-guanghuifeng@linux.alibaba.com/

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Guanghui Feng (33):
  iommu: introduce iova_to_phys_length in iommu_domain_ops
  iommu/io-pgtable-arm: add iova_to_phys_length in io_pgtable_ops
  iommu/io-pgtable-arm-v7s: add iova_to_phys_length in io_pgtable_ops
  iommu/io-pgtable-dart: add iova_to_phys_length in io_pgtable_ops
  iommu/generic_pt: implement iova_to_phys_length
  iommu/arm-smmu-v3: implement iova_to_phys_length
  iommu/arm-smmu: implement iova_to_phys_length
  iommu/qcom_iommu: implement iova_to_phys_length
  iommu/apple-dart: implement iova_to_phys_length
  iommu/ipmmu-vmsa: implement iova_to_phys_length
  iommu/mtk_iommu: implement iova_to_phys_length
  iommu/exynos: implement iova_to_phys_length
  iommu/fsl_pamu: implement iova_to_phys_length
  iommu/msm: implement iova_to_phys_length
  iommu/mtk_v1: implement iova_to_phys_length
  iommu/omap: implement iova_to_phys_length
  iommu/rockchip: implement iova_to_phys_length
  iommu/s390: implement iova_to_phys_length
  iommu/sprd: implement iova_to_phys_length
  iommu/sun50i: implement iova_to_phys_length
  iommu/tegra-smmu: implement iova_to_phys_length
  iommu/virtio: implement iova_to_phys_length
  iommu/vsi-iommu: implement iova_to_phys_length
  vfio: use iova_to_phys_length for efficient unmap and replay
  iommufd: use iova_to_phys_length for efficient unmap and phys lookup
  iommufd/selftest: add kunit tests for iommu_iova_to_phys_length
  drm/panfrost: switch to iova_to_phys_length
  drm/panthor: switch to iova_to_phys_length
  iommu/io-pgtable: selftests switch to iova_to_phys_length
  iommu/io-pgtable-arm: remove deprecated iova_to_phys wrapper
  iommu/io-pgtable-arm-v7s: remove deprecated iova_to_phys wrapper
  iommu/io-pgtable-dart: remove deprecated iova_to_phys wrapper
  iommu: remove iova_to_phys from domain_ops and io_pgtable_ops

 drivers/gpu/drm/panfrost/panfrost_mmu.c       |   4 +-
 drivers/gpu/drm/panthor/panthor_mmu.c         |   7 +-
 drivers/iommu/apple-dart.c                    |  24 +-
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c   |   9 +-
 .../iommu/arm/arm-smmu/arm-smmu-qcom-debug.c  |   4 +-
 drivers/iommu/arm/arm-smmu/arm-smmu.c         |  38 ++-
 drivers/iommu/arm/arm-smmu/qcom_iommu.c       |  12 +-
 drivers/iommu/exynos-iommu.c                  |  27 +-
 drivers/iommu/fsl_pamu_domain.c               |  30 ++-
 drivers/iommu/generic_pt/iommu_pt.h           | 128 +++++++--
 drivers/iommu/io-pgtable-arm-selftests.c      |  22 +-
 drivers/iommu/io-pgtable-arm-v7s.c            |  40 ++-
 drivers/iommu/io-pgtable-arm.c                |  26 +-
 drivers/iommu/io-pgtable-dart.c               |  25 +-
 drivers/iommu/iommu.c                         | 128 ++++++++-
 drivers/iommu/iommufd/Kconfig                 |  13 +
 drivers/iommu/iommufd/io_pagetable.c          |  51 ++--
 drivers/iommu/iommufd/pages.c                 | 242 ++++++++++++++----
 drivers/iommu/iommufd/selftest.c              | 183 ++++++++++++-
 drivers/iommu/ipmmu-vmsa.c                    |  11 +-
 drivers/iommu/msm_iommu.c                     |  33 ++-
 drivers/iommu/mtk_iommu.c                     |  26 +-
 drivers/iommu/mtk_iommu_v1.c                  |  23 +-
 drivers/iommu/omap-iommu.c                    |  44 +++-
 drivers/iommu/rockchip-iommu.c                |  19 +-
 drivers/iommu/s390-iommu.c                    |  31 ++-
 drivers/iommu/sprd-iommu.c                    |  27 +-
 drivers/iommu/sun50i-iommu.c                  |  26 +-
 drivers/iommu/tegra-smmu.c                    |  22 +-
 drivers/iommu/virtio-iommu.c                  |  19 +-
 drivers/iommu/vsi-iommu.c                     |  26 +-
 drivers/vfio/vfio_iommu_type1.c               | 109 +++++---
 include/linux/generic_pt/iommu.h              |  13 +-
 include/linux/io-pgtable.h                    |  16 +-
 include/linux/iommu.h                         |  58 ++++-
 35 files changed, 1218 insertions(+), 298 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.43.7

