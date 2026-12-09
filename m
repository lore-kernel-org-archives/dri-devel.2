Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B9C606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzQwDjr4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D08E210EBBC;
	Wed,  9 Dec 2026 06:36:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4298210EB01
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:36:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 276184131C;
 Wed,  9 Dec 2026 06:36:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796798190;
 b=vbwIBl5L0e3buN+fbrUWCHXKNbO4djoM8a+HDyC63MAhsq8MYcxaLviik5aPh/FG5iFj
 1aIDbmJ3cawXcaXW+m5ReAtjBiYK2MLtGJO8I5vAtD7ixq3KW2WWU4ZaD3DeTZsJafLf5
 TeIjzB5rrzixPeQo1X2wMWNvpstl9ICXCFlo8qUUNIzjLP9bCLSJ7tVJibIPJ18KPKoVJ
 1h5YF1r2DSVDhT8DTLKjzljzkKZnZubSx9lZPo3kiX9wfydBRKcKHZ9VJar/ABtCA51Fy
 ZIENM657O66EtsI3l4BD8YXAeYcb12/eUNrQwZzl+VOBr96Rt4EK9ZoZ/+FQC9lkf4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796798190;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=PQsg8LC1eTWNCqTgvqhxvD2csQBKporL5lx7xktxoog=;
 b=ySRzzWuv6Kl84wdtybVG6zBt+c4tR5lQvpfaPe5ecURuHvEOW6OdwH+JX4k23NLZpIfw
 /xhwCkFByD3+e1D0rGnl+FbI95DhjXfzAinJTKAN4cxM94LY+VNbs0F0h6/VCkcNvbL8V
 VPX21LX+1gE9/9YNhw9n2ZYdQs25iK9L9MVSFoRa2C5zS695qTg3fab2ovYM63Koo+dK7
 0F+8PcJtMyPfj2mwuH969TiFDTHcHbWsZUX6OjCMPCo5/JEhLpM9aq9TlKPVw6P2wS3M5
 Fm884naOD1aoHEKox+4zHEuNDFOQkG4cH62NK1qIxPUO9RpmR7CKN2c2BHA04C6aLTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E984F1F00936;
 Wed,  9 Dec 2026 06:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798190;
 bh=PQsg8LC1eTWNCqTgvqhxvD2csQBKporL5lx7xktxoog=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YzQwDjr4v/yYmQHx2vyxjrVS2akGotEn6aik2TnVr8XUUAIneNrAvsQKuh/j0AdxN
 Yi2ghxFDgdKPiH38+LmMpKyat+5MpCoByL/gdzj3gTPtbifGshjFP3v1ZusdYwrDXE
 o0bAVWGafvQ81K9SVEzj41bCKFBZvFzZ3lVnBCpxta8WX4wQrJK0sUCiozePrwodvw
 U5oKxs6pGbxfN6WNyjRI8y/stoVTJ7Lhn8NX/mugPvhCa2/ondllVYT/knWLpNazZ9
 n8hoRYeOkkL1yAKF0afttwxpo8HyrG8avV3z4G4pHTCe/zzWDkE5XL0mKVDUGIDURj
 NJRq2oBn5ieGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 78FE951772;
 Wed,  9 Dec 2026 06:36:28 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 06:36:27 +0000
Subject: [PATCH RFC 1/2] accel/amdxdna: Only show other processes' hardware
 contexts with CAP_PERFMON
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-amdxdna-query-perm-v1-1-1eef72bd1564@gmail.com>
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
In-Reply-To: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
To: ogabbay@kernel.org, lizhi.hou@amd.com, mamin506@gmail.com
Cc: superm1@kernel.org, linux-kernel@vger.kernel.org, max.zhen@amd.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796798186; l=6860;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=oDaAukA45ip+DDrd7r0jr5fE42paS1a9HifiiOZ4RmA=;
 b=x22kPXnXSWgkHefSF2JB6X6iIg2Sx41ZeRRqC3vF6UgnHED9E7Z6s1zD4gmDnlmFd9KdhImhb
 0XZxfJGlleCBv8XCV/qGKC79V3Yp4444x04zM8RE77gV6rBDdbfF+qD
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

DRM_AMDXDNA_QUERY_HW_CONTEXTS (DRM_IOCTL_AMDXDNA_GET_INFO) and
DRM_AMDXDNA_HW_CONTEXT_ALL (DRM_IOCTL_AMDXDNA_GET_ARRAY) walk every
client of the device:

	list_for_each_entry(tmp_client, &xdna->client_list, node) {
		ret = amdxdna_hwctx_walk(tmp_client, &array_args,
					 aie2_hwctx_status_cb);

Both queries return the context IDs, PIDs and command counters of the
contexts of all processes. The GET_ARRAY query also returns their
PASIDs, heap usage, QoS settings and, when available, the firmware
health report with the context and exception program counters. Neither
needs any privilege, so any user who can open the accel node can watch
the NPU work of all other users.

Only return the contexts of other processes to callers with CAP_PERFMON
or CAP_SYS_ADMIN, and update the uAPI comment. Other callers get the
contexts of their own process.

client->pid is the PID number of the process that opened the file, and
it stays the same when the file is inherited or passed on, and when the
number is reused. Compare drm_file->pid, which drm_ioctl() keeps at the
last process that used the file, with the TGID of the caller instead.
Set client->filp before the client is added to client_list, so that the
queries can use it.

Found with a static analysis tool and checked by hand.

Fixes: 850d71f6bf4c ("accel/amdxdna: Add query functions")
Fixes: 2f509fe6a42c ("accel/amdxdna: Add ioctl DRM_IOCTL_AMDXDNA_GET_ARRAY")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Found by code inspection; compile tested only (W=1, sparse), not tested
on hardware.
---
 drivers/accel/amdxdna/aie2_pci.c        | 11 +++++++++++
 drivers/accel/amdxdna/amdxdna_pci_drv.c |  4 +++-
 drivers/accel/amdxdna/amdxdna_pci_drv.h | 14 ++++++++++++++
 include/uapi/drm/amdxdna_accel.h        |  4 +++-
 4 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/aie2_pci.c b/drivers/accel/amdxdna/aie2_pci.c
index 6c1bed08f34a..277234f073eb 100644
--- a/drivers/accel/amdxdna/aie2_pci.c
+++ b/drivers/accel/amdxdna/aie2_pci.c
@@ -11,6 +11,7 @@
 #include <drm/drm_print.h>
 #include <drm/gpu_scheduler.h>
 #include <linux/amd-pmf-io.h>
+#include <linux/capability.h>
 #include <linux/cleanup.h>
 #include <linux/errno.h>
 #include <linux/firmware.h>
@@ -846,6 +847,7 @@ static int aie2_hwctx_status_cb(struct amdxdna_hwctx *hwctx, void *arg)
 static int aie2_get_hwctx_status(struct amdxdna_client *client,
 				 struct amdxdna_drm_get_info *args)
 {
+	bool all = perfmon_capable();
 	struct amdxdna_drm_get_array array_args;
 	struct amdxdna_dev *xdna = client->xdna;
 	struct amdxdna_client *tmp_client;
@@ -857,6 +859,10 @@ static int aie2_get_hwctx_status(struct amdxdna_client *client,
 	array_args.buffer = args->buffer;
 	array_args.num_element = args->buffer_size / array_args.element_size;
 	list_for_each_entry(tmp_client, &xdna->client_list, node) {
+		/* Contexts of other processes need CAP_PERFMON */
+		if (!all && !amdxdna_client_is_current(tmp_client))
+			continue;
+
 		ret = amdxdna_hwctx_walk(tmp_client, &array_args,
 					 aie2_hwctx_status_cb);
 		if (ret)
@@ -1044,6 +1050,7 @@ static int aie2_get_info(struct amdxdna_client *client, struct amdxdna_drm_get_i
 static int aie2_query_ctx_status_array(struct amdxdna_client *client,
 				       struct amdxdna_drm_get_array *args)
 {
+	bool all = perfmon_capable();
 	struct amdxdna_drm_get_array array_args;
 	struct amdxdna_dev *xdna = client->xdna;
 	struct amdxdna_client *tmp_client;
@@ -1063,6 +1070,10 @@ static int aie2_query_ctx_status_array(struct amdxdna_client *client,
 	array_args.num_element = args->num_element * args->element_size /
 				array_args.element_size;
 	list_for_each_entry(tmp_client, &xdna->client_list, node) {
+		/* Contexts of other processes need CAP_PERFMON */
+		if (!all && !amdxdna_client_is_current(tmp_client))
+			continue;
+
 		ret = amdxdna_hwctx_walk(tmp_client, &array_args,
 					 aie2_hwctx_status_cb);
 		if (ret)
diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.c b/drivers/accel/amdxdna/amdxdna_pci_drv.c
index e4688d7c77e1..5f5c4af19127 100644
--- a/drivers/accel/amdxdna/amdxdna_pci_drv.c
+++ b/drivers/accel/amdxdna/amdxdna_pci_drv.c
@@ -184,6 +184,9 @@ static int amdxdna_drm_open(struct drm_device *ddev, struct drm_file *filp)
 			    xdna->dev_info->dev_heap_max_size);
 	mutex_init(&client->mm_lock);
 
+	/* Queries walking client_list use client->filp */
+	client->filp = filp;
+
 	mutex_lock(&xdna->client_lock);
 	mutex_lock(&xdna->dev_lock);
 	list_add_tail(&client->node, &xdna->client_list);
@@ -191,7 +194,6 @@ static int amdxdna_drm_open(struct drm_device *ddev, struct drm_file *filp)
 	mutex_unlock(&xdna->client_lock);
 
 	filp->driver_priv = client;
-	client->filp = filp;
 
 	spin_lock_init(&client->io_stats.lock);
 
diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.h b/drivers/accel/amdxdna/amdxdna_pci_drv.h
index 8a19ac7812fa..7250027baaff 100644
--- a/drivers/accel/amdxdna/amdxdna_pci_drv.h
+++ b/drivers/accel/amdxdna/amdxdna_pci_drv.h
@@ -7,11 +7,14 @@
 #define _AMDXDNA_PCI_DRV_H_
 
 #include <drm/amdxdna_accel.h>
+#include <drm/drm_file.h>
 #include <drm/drm_gpusvm.h>
 #include <drm/drm_mm.h>
 #include <drm/drm_print.h>
 #include <linux/iommu.h>
 #include <linux/iova.h>
+#include <linux/pid.h>
+#include <linux/sched.h>
 #include <linux/workqueue.h>
 #include <linux/xarray.h>
 
@@ -177,6 +180,17 @@ struct amdxdna_client {
 	struct amdxdna_io_stats		io_stats;
 };
 
+/*
+ * True if the client's file was last used by the calling process.
+ * drm_ioctl() keeps drm_file->pid at the TGID of the last process that
+ * issued an ioctl on the file, and holds a reference to it, so this
+ * does not match a later process that reuses the PID number.
+ */
+static inline bool amdxdna_client_is_current(struct amdxdna_client *client)
+{
+	return rcu_access_pointer(client->filp->pid) == task_tgid(current);
+}
+
 #define amdxdna_for_each_hwctx(client, hwctx_id, entry)		\
 	xa_for_each(&(client)->hwctx_xa, hwctx_id, entry)
 
diff --git a/include/uapi/drm/amdxdna_accel.h b/include/uapi/drm/amdxdna_accel.h
index 6369d82e5067..9e0b44e65004 100644
--- a/include/uapi/drm/amdxdna_accel.h
+++ b/include/uapi/drm/amdxdna_accel.h
@@ -703,7 +703,9 @@ struct amdxdna_drm_get_array {
 	 * Supported params:
 	 *
 	 * %DRM_AMDXDNA_HW_CONTEXT_ALL:
-	 * Returns all created hardware contexts.
+	 * Returns the hardware contexts of the calling process, or the
+	 * hardware contexts of all processes if the caller has CAP_PERFMON
+	 * or CAP_SYS_ADMIN.
 	 *
 	 * %DRM_AMDXDNA_HW_LAST_ASYNC_ERR:
 	 * Returns last async error.

-- 
2.34.1


