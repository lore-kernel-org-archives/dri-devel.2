Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72712606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FGquRL3J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24EC510FBD7;
	Tue,  8 Dec 2026 15:43:46 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8033410E6EC
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 13:31:32 +0000 (UTC)
Received: from user.localdomain (unknown [223.80.110.101])
 by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e4d91;
 Fri, 4 Dec 2026 21:31:28 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: zhenyuw.linux@gmail.com
Cc: zhi.wang.linux@gmail.com, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ping.a.gao@intel.com, intel-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.auld@intel.com, thomas.hellstrom@linux.intel.com
Subject: [PATCH 2/2] drm/i915/selftests: Fix potential instance ID leak
Date: Fri,  4 Dec 2026 21:31:12 +0800
Message-Id: <20261204133112.1953285-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
References: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24140b26003a2kunm2a13d2ba44894
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCH0oYVh9KThhCTRgYGU1DHVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
 Y+
DKIM-Signature: a=rsa-sha256;
 b=FGquRL3Jl4RBxctmaNIjswBHTSKuORVdIWX5KrBOx70gfPwKIssvvqn+bQw/JqgRdmx6nlHUhnRCkdYNC4US5vIwMQGTqopX6F7v+srD49pWm8ZGUdQxUZkN5F7I6v+zZxsY+GMYUtvozSnWOhnA++Ar8Z7cQPcBh5nFz8kgPck=;
 c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1; 
 bh=JbvKBVvXmC+fqfZazh2JtNjU6ue3bk0Yw+FqCA+nLTs=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mock_region_create() reserves an ID before creating the memory region.
Early construction failures do not call the release callback, leaking
that ID. Later memtest failures do call release, so unconditionally
freeing the ID again in the caller would double-free it.

Keep ID ownership in the caller during construction and transfer it to
the normal release callback only after successful creation.

This issue was found by our static analysis tool under development.

Fixes: d148738923fd ("drm/i915/ttm Initialize the ttm device and memory managers")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/gpu/drm/i915/selftests/mock_region.c | 22 ++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/selftests/mock_region.c b/drivers/gpu/drm/i915/selftests/mock_region.c
index 6324eb32d4dd..debc1ba29d40 100644
--- a/drivers/gpu/drm/i915/selftests/mock_region.c
+++ b/drivers/gpu/drm/i915/selftests/mock_region.c
@@ -102,6 +102,13 @@ static const struct intel_memory_region_ops mock_region_ops = {
 	.init_object = mock_object_init,
 };
 
+/* Construction failures must leave the instance ID with the caller. */
+static const struct intel_memory_region_ops mock_region_create_ops = {
+	.init = intel_region_ttm_init,
+	.release = intel_region_ttm_fini,
+	.init_object = mock_object_init,
+};
+
 struct intel_memory_region *
 mock_region_create(struct drm_i915_private *i915,
 		   resource_size_t start,
@@ -110,6 +117,7 @@ mock_region_create(struct drm_i915_private *i915,
 		   resource_size_t io_start,
 		   resource_size_t io_size)
 {
+	struct intel_memory_region *mem;
 	int instance = ida_alloc_max(&i915->selftest.mock_region_instances,
 				     TTM_NUM_MEM_TYPES - TTM_PL_PRIV - 1,
 				     GFP_KERNEL);
@@ -117,8 +125,14 @@ mock_region_create(struct drm_i915_private *i915,
 	if (instance < 0)
 		return ERR_PTR(instance);
 
-	return intel_memory_region_create(i915, start, size, min_page_size,
-					  io_start, io_size,
-					  INTEL_MEMORY_MOCK, instance,
-					  &mock_region_ops);
+	mem = intel_memory_region_create(i915, start, size, min_page_size,
+					 io_start, io_size,
+					 INTEL_MEMORY_MOCK, instance,
+					 &mock_region_create_ops);
+	if (IS_ERR(mem))
+		ida_free(&i915->selftest.mock_region_instances, instance);
+	else
+		mem->ops = &mock_region_ops;
+
+	return mem;
 }
-- 
2.34.1

