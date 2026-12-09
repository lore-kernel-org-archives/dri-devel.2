Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D24606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyuRRz/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7761810EB01;
	Wed,  9 Dec 2026 06:36:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7361610EB9C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:36:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 584DA44F85;
 Wed,  9 Dec 2026 06:36:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796798190;
 b=SBnvz9FtpDnX6fcTWQFp+/lCsvi5sLx2P6+Djt/Kz7lElnWPwsl8Km9v1pd6WyXu2fOt
 MmTyLZM6t7pqY55KtlWOuY0EyMIeoALTogAvAsW/AWNm+gLc4I0SXjQ6Zf3FxGX8hidEO
 6lWoXl/As9bOxWVxcbFtthkY/d7R2snBRO91AFfwmLZsBCCcaOadntkMxZh0s7zlqGfb9
 Py3mb2yQ9LCjO4/2aESRbEBFNEg59L4e+R110HWrcKZjYbkNY6lP60TmsolEvkJ2Mh8Xo
 06tV/pKZvXnZi8s7XDQ7uUXyiysIMGgceieXQdwnn6ePRT2NzZA7mg2x5RgB0hgC2dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796798190;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=1eX6tM/Zplh2xiMeNDVKSxLOBZ/3RhRYj9X73sylwvw=;
 b=ELg6rUchyJHdXP5EQ3StAsoAOK0AXFGybxG2n5NBgYAmLxOcWcYjaOQzoEEwoidJFVdD
 nw50taJXrx9C9cedH8/4xneo1EsUb7fYVUVipnXRyPCRkZmlebufoNRhaCJHPG7BkBrUk
 GnO03gokagMO3W+bDeLvDapoK6NEKURms4rd1bx7mHiIc3hvaA2CUQMQ3JAFsgSIEjzbv
 N7RJQ0LKosmo0jWJU7IK8qHxN3KCjhCy34tjiXtKR08gt4zbthFxrYgComhqOFbRYVyYh
 xR+3qlV3mzGutCIXU1yO5CY+O5FgKYqO7ywZjMbm43mBp7QxXSdBt3FIFlUbFpS/wSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 25B291F00A04;
 Wed,  9 Dec 2026 06:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798190;
 bh=1eX6tM/Zplh2xiMeNDVKSxLOBZ/3RhRYj9X73sylwvw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=NyuRRz/JT4qJWi9463gx19rvORI2EUNk2Q7XGzMIAqNx1KqGwhEXZFGX2JZIQwRRZ
 o8q9+3ttZ5RwuvliDveeXLQA/qVlRpl0eX2P6LAuyYG6pKzxDG77EGNZYlCLnjzF1V
 NeB1ITEDN5yr7DltGb8xbHs9jbmkAEaZ/6zKJEb8Qn8nWQy/smk9uLGdrsA/diqHs1
 1KNqeDeLiufFnHxiZRqGx7v9t4BlOSuPQDoNuZnox6E1vquT2ITCC+zTADX/ZRL5w6
 JgFsNsV/+bmVK9nKycZUfvtBPFWo8LLc8qLMCkrgXGhAUfEAnxscsabfeyfQqOMjSQ
 DZg615wCzUulA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A482B51773;
 Wed,  9 Dec 2026 06:36:28 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 06:36:28 +0000
Subject: [PATCH RFC 2/2] accel/amdxdna: Don't report another process's BO
 usage without CAP_PERFMON
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-amdxdna-query-perm-v1-2-1eef72bd1564@gmail.com>
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
In-Reply-To: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
To: ogabbay@kernel.org, lizhi.hou@amd.com, mamin506@gmail.com
Cc: superm1@kernel.org, linux-kernel@vger.kernel.org, max.zhen@amd.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796798186; l=3364;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=JUFy+Eapq1pPjCsyAa6BsFGLT2heq2vH7U/SQWns2WM=;
 b=UVjg4EMf+fu83f3i5R0hNoyCuC/3PUTymSmrD8WbTfOXtcbKrg1EfkTK/6xusI7Zm5tY5++GD
 SMdIuYxuBhsA6twWs8kh5LcX7Vs0Qt0zqJNXr+dWKywOv915QJcHGwZ
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

DRM_AMDXDNA_BO_USAGE takes a PID from the caller and returns the BO
memory used by that process:

	list_for_each_entry(tmp_client, &xdna->client_list, node) {
		if (tmp.pid != tmp_client->pid)
			continue;
		...
		tmp.total_usage += tmp_client->total_bo_usage;

There is no check that the PID is the caller's own, so any user who can
open the accel node can read the NPU memory use of any other process,
including processes of other users.

Return -EPERM for a PID other than the caller's unless the caller has
CAP_PERFMON or CAP_SYS_ADMIN, and update the uAPI comment. For an
unprivileged caller, only count the clients whose file was last used by
the caller, as the previous patch does, rather than matching the PID
number that was recorded when each file was opened.

Found with a static analysis tool and checked by hand.

Fixes: 1f513a3ec3a9 ("accel/amdxdna: Add per-process BO memory usage query support")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Found by code inspection; compile tested only (W=1, sparse), not tested
on hardware.
---
 drivers/accel/amdxdna/amdxdna_gem.c | 9 ++++++++-
 include/uapi/drm/amdxdna_accel.h    | 4 +++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index 3de8e1b55aea..1bb671e21362 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -10,6 +10,7 @@
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_print.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/capability.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-direct.h>
 #include <linux/dma-resv.h>
@@ -1602,6 +1603,7 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
 	size_t min_sz = min(args->element_size, sizeof(struct amdxdna_drm_bo_usage));
 	char __user *buf = u64_to_user_ptr(args->buffer);
 	struct amdxdna_dev *xdna = to_xdna_dev(dev);
+	bool all = perfmon_capable();
 	struct amdxdna_client *tmp_client;
 	struct amdxdna_drm_bo_usage tmp;
 
@@ -1616,12 +1618,17 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
 	if (!tmp.pid)
 		return -EINVAL;
 
+	/* Other processes need CAP_PERFMON */
+	if (!all && tmp.pid != task_tgid_nr(current))
+		return -EPERM;
+
 	tmp.total_usage = 0;
 	tmp.internal_usage = 0;
 	tmp.heap_usage = 0;
 
 	list_for_each_entry(tmp_client, &xdna->client_list, node) {
-		if (tmp.pid != tmp_client->pid)
+		if (all ? tmp.pid != tmp_client->pid :
+			  !amdxdna_client_is_current(tmp_client))
 			continue;
 
 		mutex_lock(&tmp_client->mm_lock);
diff --git a/include/uapi/drm/amdxdna_accel.h b/include/uapi/drm/amdxdna_accel.h
index 9e0b44e65004..bfca829e0f7b 100644
--- a/include/uapi/drm/amdxdna_accel.h
+++ b/include/uapi/drm/amdxdna_accel.h
@@ -711,7 +711,9 @@ struct amdxdna_drm_get_array {
 	 * Returns last async error.
 	 *
 	 * %DRM_AMDXDNA_BO_USAGE:
-	 * Returns usage of heap/internal/external BOs.
+	 * Returns usage of heap/internal/external BOs. Querying a process
+	 * other than the caller needs CAP_PERFMON or CAP_SYS_ADMIN, otherwise
+	 * -EPERM is returned.
 	 */
 	__u32 param;
 	/**

-- 
2.34.1


