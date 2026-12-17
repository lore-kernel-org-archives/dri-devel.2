Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBCD606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k3W1W2SQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D538112D49;
	Fri, 18 Dec 2026 08:36:39 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20C8010EE64;
 Thu, 17 Dec 2026 15:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Mc
 suC+kGr4kPvpfxpz/9QZR+ktpstQ+S60HYS81yS+I=; b=k3W1W2SQslB8q8dB++
 8M9uhSrlogSJnp1ikk8x7b1AOo0banFItJFOiY+FkUqCmZ5zVlQunFb547KXG6gl
 N/Q369/m9MzOg5b1FzFQNbdPvdRkk5LHAgl3Rl/lgFMEbpBpbI0s0YpXncGxeWMD
 s0lFVz/H9i8XTaVLl/1Xuf8ls=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wD3v8gu+CNrsPPGPQ--.1337S2; 
 Thu, 17 Dec 2026 22:56:47 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/etnaviv: validate perfmon result offsets
Date: Thu, 17 Dec 2026 14:56:46 +0000
Message-Id: <20261217145646.3923510-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3v8gu+CNrsPPGPQ--.1337S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr1UZF4UAr45tr4kXw1kZrb_yoW7tF1UpF
 ZxAFyYyr1xZFyjgw47JFn5ZFy3Gwn7WFWvk3sFgws0vw4YyF1UCas0ka98Gr98Jr1fCrW3
 twsxKF13WF1UArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jc0edUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0A-s+msj+C9MzwAA3V
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The perfmon request's read_offset is an index into a u32 result buffer, but
submit_perfmon_validate() compares it with the BO size in bytes. For a 4 KiB
BO, read_offset 1024 passes validation. etnaviv_perfmon_process() uses the
value as a u32 index, so the store is at byte offset 4096, immediately beyond
the mapped object. Etnaviv creates the mapping with VM_MAP, so sampling this
request faults on the guard page.

Compare read_offset with the number of u32 slots in the BO. Keep the separate
zero-offset rejection because that slot is reserved for the sequence number.

Fixes: 249300c740e5 ("drm/etnaviv: add performance monitor request processing")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: KUnit on x86-64/QEMU with KASAN: baseline accepts offset 1024, the
direct-store test faults at the VM_MAP guard page, and patched KUnit passes.
Reproducer: https://gist.github.com/shaos26/615dfceb1a3830860830e0594b698bfa

 drivers/gpu/drm/etnaviv/Kconfig                | 10 +++++
 drivers/gpu/drm/etnaviv/Makefile               |  1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c   |  6 ++-
 drivers/gpu/drm/etnaviv/etnaviv_perfmon.h      | 11 +++++-
 drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c | 54 ++++++++++++++++++++++++++
 5 files changed, 79 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/Kconfig b/drivers/gpu/drm/etnaviv/Kconfig
index faa7fc68b0093..c02c5785e3385 100644
--- a/drivers/gpu/drm/etnaviv/Kconfig
+++ b/drivers/gpu/drm/etnaviv/Kconfig
@@ -22,3 +22,13 @@ config DRM_ETNAVIV_THERMAL
 	help
 	  Compile in support for thermal throttling.
 	  Say Y unless you want to risk burning your SoC.
+
+config DRM_ETNAVIV_KUNIT_TEST
+	tristate "KUnit tests for etnaviv" if !KUNIT_ALL_TESTS
+	depends on DRM_ETNAVIV && KUNIT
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
-- 
2.34.1

