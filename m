Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E7E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PbHd7UuX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE4F210EA86;
	Sun, 27 Dec 2026 17:20:05 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A0510E08E;
 Fri, 25 Dec 2026 10:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lV
 3+WkO29A9YRN4UnIrsAnwg6j11lB0feMVO/+hKZyI=; b=PbHd7UuXFnerRT0c1G
 gEQB0O8+RK746xq1Kbt5UwMv75vFrJE3q8f0Wy1LgbEZLn6bzpijahdsfZu9DQNo
 ZrSOiyURN+z+Womod05KlBp6XqS/Jq1fXTADidLuWu6wSMeles2H+bfho7d4rrVA
 LcS99QH0Q8eG6PO7tkz2yIl9o=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wDXXxXlRy5rZTf5RQ--.20344S2; 
 Fri, 25 Dec 2026 18:39:34 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: l.stach@pengutronix.de
Cc: linux+etnaviv@armlinux.org.uk, christian.gmeiner@gmail.com,
 airlied@gmail.com, simona@ffwll.ch, etnaviv@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm/etnaviv: validate perfmon result offsets
Date: Fri, 25 Dec 2026 10:39:33 +0000
Message-Id: <20261225103933.2552855-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXXxXlRy5rZTf5RQ--.20344S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFW7uw4DWw4UWF4rWrW3Wrg_yoW7AFyfpF
 ZxAFyjyr4xZa4jgw47JFn5ZFy3GwnrWFyvk34qgws0vw4YyF1UCayqkFZ8Gr98Jrn5CFW3
 twsxKF13WF1UArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jaksgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QZxf2suR+ZTeQAA33
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMR read_offset is a u32 index, but submit_perfmon_validate() compares
it with the BO size in bytes. For a 4 KiB BO, offset 1024 passes the check
and the later u32 store lands at byte 4096, beyond the mapping.

Compare the index with the number of u32 entries in the BO. Keep the zero
offset invalid because it is reserved for the sequence number.

Fixes: c8e4a7fdea98 ("drm/etnaviv: copy pmrs from userspace")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Make the KUnit test built-in only and require DRM_ETNAVIV=y so it cannot
  be linked as a module without MODULE_LICENSE() or MODULE_DESCRIPTION().
- Correct the Fixes commit to the change that copied PMR offsets from
  userspace.

Tested: x86_64 KUnit run of etnaviv-perfmon-offset (1 test passed);
        x86_64 defconfig-derived builds of etnaviv_gem_submit.o and
        etnaviv_perfmon_test.o.
diff --git a/drivers/gpu/drm/etnaviv/Kconfig b/drivers/gpu/drm/etnaviv/Kconfig
index faa7fc68b0093..35ff544828750 100644
--- a/drivers/gpu/drm/etnaviv/Kconfig
+++ b/drivers/gpu/drm/etnaviv/Kconfig
@@ -22,3 +22,13 @@ config DRM_ETNAVIV_THERMAL
 	help
 	  Compile in support for thermal throttling.
 	  Say Y unless you want to risk burning your SoC.
+
+config DRM_ETNAVIV_KUNIT_TEST
+	bool "KUnit tests for etnaviv" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && DRM_ETNAVIV=y
+	default KUNIT_ALL_TESTS
+	help
+	  This option enables KUnit tests for the Etnaviv DRM driver.
+	  The tests exercise perfmon result-buffer offset validation and vmap
+	  guard-page handling.
+	  The tests run without Etnaviv hardware.
diff --git a/drivers/gpu/drm/etnaviv/Makefile b/drivers/gpu/drm/etnaviv/Makefile
index 903101e8751a1..660fef1657169 100644
--- a/drivers/gpu/drm/etnaviv/Makefile
+++ b/drivers/gpu/drm/etnaviv/Makefile
@@ -18,3 +18,4 @@ etnaviv-y := \
 	etnaviv_sched.o
 
 obj-$(CONFIG_DRM_ETNAVIV)	+= etnaviv.o
+obj-$(CONFIG_DRM_ETNAVIV_KUNIT_TEST) += etnaviv_perfmon_test.o
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c b/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
index 1a77a09b3377e..f0359b96aa1e6 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
@@ -328,8 +328,10 @@ static int submit_perfmon_validate(struct etnaviv_gem_submit *submit,
 			return -EINVAL;
 		}
 
-		if (r->read_offset >= bo->obj->base.size - sizeof(u32)) {
-			DRM_ERROR("perfmon request: offset %u outside object", i);
+		if (!etnaviv_pm_offset_in_bounds(bo->obj->base.size,
+						 r->read_offset)) {
+			DRM_ERROR("perfmon request: offset %u outside object",
+				  r->read_offset);
 			return -EINVAL;
 		}
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_perfmon.h b/drivers/gpu/drm/etnaviv/etnaviv_perfmon.h
index 4a9d508f6e10c..e9f24cccc86f4 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_perfmon.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_perfmon.h
@@ -7,9 +7,12 @@
 #ifndef __ETNAVIV_PERFMON_H__
 #define __ETNAVIV_PERFMON_H__
 
+#include <linux/types.h>
+
 struct etnaviv_gpu;
 struct drm_etnaviv_pm_domain;
 struct drm_etnaviv_pm_signal;
+struct drm_etnaviv_gem_submit_pmr;
 
 struct etnaviv_perfmon_request
 {
@@ -20,9 +23,15 @@ struct etnaviv_perfmon_request
 
 	/* bo to store a value */
 	u32 *bo_vma;
-	u32 offset;
+	u32 offset;	/* index of a u32 result in bo_vma */
 };
 
+static inline bool etnaviv_pm_offset_in_bounds(size_t bo_size, u32 offset)
+{
+	/* PMR offsets count u32 slots, not bytes. */
+	return offset < bo_size / sizeof(u32);
+}
+
 int etnaviv_pm_query_dom(struct etnaviv_gpu *gpu,
 	struct drm_etnaviv_pm_domain *domain);
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c b/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c
new file mode 100644
index 0000000000000..128d573e2d0e5
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <kunit/test.h>
+#include <linux/mm.h>
+#include <linux/uaccess.h>
+#include <linux/vmalloc.h>
+
+#include "etnaviv_perfmon.h"
+
+static void etnaviv_perfmon_offset_bounds_test(struct kunit *test)
+{
+	const u32 offset = PAGE_SIZE / sizeof(u32);
+	struct page *page;
+	struct page *pages[1];
+	u32 value = 1;
+	void *vaddr;
+	int ret;
+
+	page = alloc_page(GFP_KERNEL | __GFP_ZERO);
+	if (!page) {
+		KUNIT_FAIL(test, "failed to allocate backing page");
+		return;
+	}
+
+	pages[0] = page;
+	vaddr = vmap(pages, ARRAY_SIZE(pages), VM_MAP, PAGE_KERNEL);
+	if (!vaddr) {
+		__free_page(page);
+		KUNIT_FAIL(test, "failed to map backing page");
+		return;
+	}
+
+	KUNIT_EXPECT_FALSE(test, etnaviv_pm_offset_in_bounds(PAGE_SIZE, offset));
+	KUNIT_EXPECT_TRUE(test,
+			  etnaviv_pm_offset_in_bounds(PAGE_SIZE, offset - 1));
+
+	ret = copy_to_kernel_nofault((u32 *)vaddr + offset, &value, sizeof(value));
+	KUNIT_EXPECT_EQ(test, ret, -EFAULT);
+
+	vunmap(vaddr);
+	__free_page(page);
+}
+
+static struct kunit_case etnaviv_perfmon_test_cases[] = {
+	KUNIT_CASE(etnaviv_perfmon_offset_bounds_test),
+	{}
+};
+
+static struct kunit_suite etnaviv_perfmon_test_suite = {
+	.name = "etnaviv-perfmon-offset",
+	.test_cases = etnaviv_perfmon_test_cases,
+};
+
+kunit_test_suite(etnaviv_perfmon_test_suite);

