Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA43606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xLBZW/4K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 119E110F2BD;
	Mon,  7 Dec 2026 12:03:15 +0000 (UTC)
Received: from out30-132.freemail.mail.aliyun.com
 (out30-132.freemail.mail.aliyun.com [115.124.30.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60FF210F2AE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1796644982; h=From:To:Subject:Date:Message-ID:MIME-Version;
 bh=sd1tP2JDIsoqQQJQLC0OSjgAOQ0EVUa9/V43IiSD0cU=;
 b=xLBZW/4K3bJxJIWKk/Q5NEgxL87VWzmOCKyoWg1q7kcCGllzVwFsrUUGrJu1hkp3HrjrzxwTgCXacaf2bw9DFrqfyes6TnWNEDEB5Vvx9glWFY4lhkSMbmr9GVvxTVlni6q2NOoY5gZBu5YoZkdZfxqgIp7Gd3/tCHBq8sivSog=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R141e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033045144198;
 MF=guanghuifeng@linux.alibaba.com; NM=1; PH=DS; RN=29; SR=0;
 TI=SMTPD_---0XGVpuJ8_1796644677; 
Received: from
 VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com
 fp:SMTPD_---0XGVpuJ8_1796644677 cluster:ay36) by smtp.aliyun-inc.com;
 Mon, 07 Dec 2026 19:57:58 +0800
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
Subject: [PATCH v4 26/33] iommufd/selftest: add kunit tests for
 iommu_iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:44 +0800
Message-ID: <20261207115651.989223-27-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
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

Add kunit tests to the iommupt selftest to cover various scenarios of
the new iommu_iova_to_phys_length() interface: an unaligned iova
translates with the intra-granule offset applied to the physical address
and the length counted from the unaligned iova, the contiguous length is
truncated at the first physical discontiguity, is clamped to last_iova
when the mapping is contiguous beyond the requested range, and an
unmapped iova returns PHYS_ADDR_MAX with mapped_length reset to 0.

The tests create a mock iommu domain through mock_domain_alloc_pgtable()
and map the test ranges with iommu_map(), so the mock generic_pt page
table drives the domain ops implementation.

The iommufd_test_md_check_pa() conversion from ops->iova_to_phys to
iommu_iova_to_phys() was already done in the generic_pt commit for
bisectability.

Add a separate IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST config that depends on
IOMMUFD_TEST and on KUNIT=y, so the kunit symbols are always available at
link time while IOMMUFD_TEST itself no longer drags in KUNIT and the fault
injection based selftests stay usable without it. The kunit code is
compiled under #ifdef CONFIG_IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST, which
excludes it when KUNIT is built as a module. The unmapped test preloads
mapped_length with SIZE_MAX so that it actually proves the core resets the
output parameter to 0 on failure instead of passing on a stale zero. Guard
test_exit against NULL priv to prevent a crash if test_init fails partway
through.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/iommufd/Kconfig    |  13 +++
 drivers/iommu/iommufd/selftest.c | 181 ++++++++++++++++++++++++++++++-
 2 files changed, 193 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/Kconfig b/drivers/iommu/iommufd/Kconfig
index 6c3bea83631b..c8283067ce48 100644
--- a/drivers/iommu/iommufd/Kconfig
+++ b/drivers/iommu/iommufd/Kconfig
@@ -60,4 +60,17 @@ config IOMMUFD_TEST
 	help
 	  This is dangerous, do not enable unless running
 	  tools/testing/selftests/iommu
+
+config IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST
+	bool "IOMMUFD iova_to_phys_length KUnit tests"
+	depends on IOMMUFD_TEST
+	depends on KUNIT=y
+	default n
+	help
+	  Enable KUnit tests for the iova_to_phys_length API using the
+	  IOMMUFD mock domain, covering unaligned iova, truncation at a
+	  physical discontiguity, clamping to last_iova and unmapped iova.
+	  Requires KUNIT to be built-in.
+
+	  If unsure, say N.
 endif
diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 7182759996d0..62191fdc6168 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -743,7 +743,7 @@ static int mock_hw_queue_init_phys(struct iommufd_hw_queue *hw_queue, u32 index,
 
 	/*
 	 * Test to catch a kernel bug if the core converted the physical address
-	 * incorrectly. Let mock_domain_iova_to_phys() WARN_ON if it fails.
+	 * incorrectly. Let iommu_iova_to_phys() WARN_ON if it fails.
 	 */
 	if (base_addr_pa != iommu_iova_to_phys(&mock_viommu->s2_parent->domain,
 					       hw_queue->base_addr)) {
@@ -2270,3 +2270,182 @@ void iommufd_test_exit(void)
 }
 
 MODULE_IMPORT_NS("GENERIC_PT_IOMMU");
+
+#ifdef CONFIG_IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST
+#include <kunit/test.h>
+
+#define IOVA_TO_PHYS_LENGTH_IOVA	MOCK_APERTURE_START
+#define IOVA_TO_PHYS_LENGTH_PA		((phys_addr_t)0x10000000ULL)
+
+struct iova_to_phys_length_priv {
+	struct mock_iommu_domain *mock;
+};
+
+static int iova_to_phys_length_test_init(struct kunit *test)
+{
+	struct iommu_hwpt_selftest cfg = {
+		.pagetable_type = MOCK_IOMMUPT_DEFAULT,
+	};
+	struct iova_to_phys_length_priv *priv;
+
+	priv = kunit_kzalloc(test, sizeof(*priv), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv);
+
+	priv->mock = mock_domain_alloc_pgtable(NULL, &cfg, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv->mock);
+
+	test->priv = priv;
+	return 0;
+}
+
+static void iova_to_phys_length_test_exit(struct kunit *test)
+{
+	struct iova_to_phys_length_priv *priv = test->priv;
+
+	if (!priv)
+		return;
+
+	mock_domain_free(&priv->mock->domain);
+}
+
+/*
+ * An unaligned iova still translates, the physical address carries the
+ * intra-granule offset and the length counts from the unaligned iova to
+ * the end of the contiguous segment. Passing NULL as mapped_length skips
+ * the accumulation and only translates the single entry.
+ */
+static void iova_to_phys_length_unaligned_test(struct kunit *test)
+{
+	struct iova_to_phys_length_priv *priv = test->priv;
+	struct iommu_domain *domain = &priv->mock->domain;
+	dma_addr_t iova = IOVA_TO_PHYS_LENGTH_IOVA;
+	dma_addr_t unaligned = iova + MOCK_PAGE_SIZE / 2;
+	dma_addr_t last = iova + 2 * PAGE_SIZE - 1;
+	size_t len = 0;
+	phys_addr_t phys;
+
+	KUNIT_ASSERT_EQ(test, iommu_map(domain, iova,
+					IOVA_TO_PHYS_LENGTH_PA,
+					2 * PAGE_SIZE,
+					IOMMU_READ | IOMMU_WRITE,
+					GFP_KERNEL),
+			0);
+
+	phys = iommu_iova_to_phys_length(domain, unaligned, last, &len);
+	KUNIT_EXPECT_EQ(test, phys,
+			IOVA_TO_PHYS_LENGTH_PA + MOCK_PAGE_SIZE / 2);
+	KUNIT_EXPECT_EQ(test, len, 2 * PAGE_SIZE - MOCK_PAGE_SIZE / 2);
+
+	phys = iommu_iova_to_phys_length(domain, unaligned, last, NULL);
+	KUNIT_EXPECT_EQ(test, phys,
+			IOVA_TO_PHYS_LENGTH_PA + MOCK_PAGE_SIZE / 2);
+
+	KUNIT_EXPECT_EQ(test, iommu_unmap(domain, iova, 2 * PAGE_SIZE),
+			2 * PAGE_SIZE);
+}
+
+/*
+ * The contiguous length stops at the first physical discontiguity, and
+ * the next query resumes on the far side of the discontinuity.
+ */
+static void iova_to_phys_length_discontig_test(struct kunit *test)
+{
+	struct iova_to_phys_length_priv *priv = test->priv;
+	struct iommu_domain *domain = &priv->mock->domain;
+	dma_addr_t iova = IOVA_TO_PHYS_LENGTH_IOVA;
+	size_t len = 0;
+	phys_addr_t phys;
+
+	KUNIT_ASSERT_EQ(test, iommu_map(domain, iova,
+					IOVA_TO_PHYS_LENGTH_PA, PAGE_SIZE,
+					IOMMU_READ | IOMMU_WRITE,
+					GFP_KERNEL),
+			0);
+	/* Leave a granule sized gap in the physical addresses. */
+	KUNIT_ASSERT_EQ(test, iommu_map(domain, iova + PAGE_SIZE,
+					IOVA_TO_PHYS_LENGTH_PA +
+						PAGE_SIZE + MOCK_PAGE_SIZE,
+					PAGE_SIZE, IOMMU_READ | IOMMU_WRITE,
+					GFP_KERNEL),
+			0);
+
+	phys = iommu_iova_to_phys_length(domain, iova,
+					 iova + 2 * PAGE_SIZE - 1, &len);
+	KUNIT_EXPECT_EQ(test, phys, IOVA_TO_PHYS_LENGTH_PA);
+	KUNIT_EXPECT_EQ(test, len, PAGE_SIZE);
+
+	phys = iommu_iova_to_phys_length(domain, iova + PAGE_SIZE,
+					 iova + 2 * PAGE_SIZE - 1, &len);
+	KUNIT_EXPECT_EQ(test, phys,
+			IOVA_TO_PHYS_LENGTH_PA + PAGE_SIZE + MOCK_PAGE_SIZE);
+	KUNIT_EXPECT_EQ(test, len, PAGE_SIZE);
+
+	KUNIT_EXPECT_EQ(test, iommu_unmap(domain, iova, 2 * PAGE_SIZE),
+			2 * PAGE_SIZE);
+}
+
+/*
+ * The contiguous length is clamped to last_iova when the mapping is
+ * physically contiguous beyond the requested range.
+ */
+static void iova_to_phys_length_clamp_test(struct kunit *test)
+{
+	struct iova_to_phys_length_priv *priv = test->priv;
+	struct iommu_domain *domain = &priv->mock->domain;
+	dma_addr_t iova = IOVA_TO_PHYS_LENGTH_IOVA;
+	dma_addr_t last = iova + 2 * PAGE_SIZE - 1;
+	size_t len = 0;
+	phys_addr_t phys;
+
+	KUNIT_ASSERT_EQ(test, iommu_map(domain, iova,
+					IOVA_TO_PHYS_LENGTH_PA,
+					4 * PAGE_SIZE,
+					IOMMU_READ | IOMMU_WRITE,
+					GFP_KERNEL),
+			0);
+
+	phys = iommu_iova_to_phys_length(domain, iova, last, &len);
+	KUNIT_EXPECT_EQ(test, phys, IOVA_TO_PHYS_LENGTH_PA);
+	KUNIT_EXPECT_EQ(test, len, 2 * PAGE_SIZE);
+
+	KUNIT_EXPECT_EQ(test, iommu_unmap(domain, iova, 4 * PAGE_SIZE),
+			4 * PAGE_SIZE);
+}
+
+/*
+ * An iova that the domain cannot translate returns PHYS_ADDR_MAX and resets
+ * mapped_length to 0. Preload it with a non-zero value so the reset is
+ * actually observed.
+ */
+static void iova_to_phys_length_unmapped_test(struct kunit *test)
+{
+	struct iova_to_phys_length_priv *priv = test->priv;
+	struct iommu_domain *domain = &priv->mock->domain;
+	dma_addr_t iova = IOVA_TO_PHYS_LENGTH_IOVA;
+	dma_addr_t last = iova + PAGE_SIZE - 1;
+	size_t len = SIZE_MAX;
+	phys_addr_t phys;
+
+	phys = iommu_iova_to_phys_length(domain, iova, last, &len);
+	KUNIT_EXPECT_EQ(test, phys, PHYS_ADDR_MAX);
+	KUNIT_EXPECT_EQ(test, len, 0);
+}
+
+static struct kunit_case iova_to_phys_length_test_cases[] = {
+	KUNIT_CASE(iova_to_phys_length_unaligned_test),
+	KUNIT_CASE(iova_to_phys_length_discontig_test),
+	KUNIT_CASE(iova_to_phys_length_clamp_test),
+	KUNIT_CASE(iova_to_phys_length_unmapped_test),
+	{}
+};
+
+static struct kunit_suite iova_to_phys_length_test_suite = {
+	.name = "iommufd_iova_to_phys_length",
+	.init = iova_to_phys_length_test_init,
+	.exit = iova_to_phys_length_test_exit,
+	.test_cases = iova_to_phys_length_test_cases,
+};
+
+kunit_test_suite(iova_to_phys_length_test_suite);
+
+#endif /* CONFIG_IOMMUFD_IOVA_TO_PHYS_KUNIT_TEST */
-- 
2.43.7

