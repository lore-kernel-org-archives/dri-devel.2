Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FF2606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mwq1cn0n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 885CE10E4B2;
	Sat, 19 Dec 2026 12:29:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2452910E4B2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 12:29:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE3894093D;
 Sat, 19 Dec 2026 12:29:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797683363;
 b=ZIQFe7MSJjLkHVncM6JxeuUs/2nlqdxt34nz9aB+iqyKtmRCKCrBS5N9H8t0CDhUrntG
 mEN1IdpD0SzdNvwyTxfyvb0BBPZnDzOmjbxNJENXyuPQYm4LgPPCLNgvpF2VrRusMx2/E
 S8uFgeOtYBuiVqzZ6vuXV5K8jRiGyz2z4OGXD9CxVYRRm+4Wi9HHvZvT9YLEMuakWkASL
 AjObBILbDQ5YAbKsODw7MZGo2DGq7BDCMZ0uYEaqTZJkGid/CtTmjPovb+SCVfvWdn754
 yXagHylon8fLXFqsy0HDx/yDu4yeax2c+xOc0siN8H/DGKb4cB6Nknjgju30HdiwuCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797683363;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=jBjnbmKME0Cr+pi2xsgCWnaKybpTxRQ8Y9xqHy2YNLg=;
 b=2yAYgskLK6bw06MBOxc99P6lVOUbod1b3TTvh5ubJtva/r5XIjRT28bkZSgX/A5f0x8E
 HW9rC/YIOoybHiapSESaQaInMCaj2hRpBhvcSt+lb8X+gcnKxmIiL22l+8AvcwYEb0GZI
 srRmBL07YjcQQo1JEbf/SLj+PBQi91uGEZs6p+Kbp7hFfi1N2I87v+r1F2oSeuFioGrwn
 cUe8QW31TW1q5b5TiXWouDEoOatu59wMH7f1zLVP9SRZVDgLSpx75vyIZ2+yrgrtGHQTi
 JGca22OjLqVAGEmqfEScXK2mX+AjDdMOXAjbYs8dOpSp/jbq335KpxItx7qTEV0hkzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 473851F000D9;
 Sat, 19 Dec 2026 12:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797683363;
 bh=jBjnbmKME0Cr+pi2xsgCWnaKybpTxRQ8Y9xqHy2YNLg=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Mwq1cn0n2uevWbsazxH/XAlShcyWXGE6gL48g1XtrB/ynuvoXrw1wYGDY6SCp7HW9
 A7Cl8zgZACcrtHs1p6ZRBM01DVQz0r1hZ+b3w5PQ7DhOeqS1neU4Egj6SFBlfFk/3q
 LLiuUjPbrz/F6IvnLDRypI9joEyWow39xQZNaD1JWzlgB7PIijNgff4T8jWLNTDfJF
 ax6Ztzk+R9xVeP2w8467nKKQB/R3CIqxsWI0Ppmhh0X274hE9iPsj5Fy3cX/+HHsb/
 jInx8olb21XL2Pd8xcKII7YTCfSSrYOcFZddJNRDwu+dlKhjEEJ5DqEhHBpEzSPuWV
 xrpv0DW6WIZDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9B16F55866;
 Sat, 19 Dec 2026 12:29:22 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:29:21 +0000
Subject: [PATCH v2] accel/amdxdna: Require CAP_SYS_NICE for real-time
 hardware contexts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-amdxdna-rt-prio-v2-1-c103eb40603e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKB4JmsC/yXMQQ5AMBBA0avIrE2ijQiuIhalU0aiZIpIxN0Vy
 7f4/4JAwhSgTi4QOjjw4iN0mkA/Gj8Qso0GnelCaVWhme1pvUHZcBVesCpz6owj5QoLsVqFHJ/
 fsWl/h72bqN/eDdz3A7QVVEBzAAAA
X-Change-ID: 20261219-amdxdna-rt-prio-984ebafe1f6d
To: ogabbay@kernel.org, lizhi.hou@amd.com, mamin506@gmail.com
Cc: dri-devel@lists.freedesktop.org, superm1@kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797683361; l=2878;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=zEmWcJml2aca/qlhMVbEjoK300IXzvijmlEu+Kmhn3o=;
 b=Ub5Er7VScsUxVoKJ642PKqaCdXzcDlL9Nr5yELGPzbWFAKNM0Hz7eIaNfOlbPdhHk+AWT6WVs
 AZPij3pxRNxCfhqM+ei0NQhlBIBFYDIy+ghuBCOD5AHM2fLOpfewfXl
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

amdxdna_drm_create_hwctx_ioctl() copies the QoS settings, including the
priority, from the caller and uses them as they are:

	if (copy_from_user(&hwctx->qos, u64_to_user_ptr(args->qos_p),
			   sizeof(hwctx->qos))) {

On AIE2 firmware with the AIE2_PREEMPT feature, the priority mapping
introduced by commit 332070795bd9 ("accel/amdxdna: Enable hardware
context priority") translates AMDXDNA_QOS_REALTIME_PRIORITY to
PRIORITY_REALTIME. AIE4 maps the same request to
AIE4_CONTEXT_PRIORITY_BAND_REAL_TIME.

Neither path requires an additional privilege check, so an
unprivileged caller with access to the accel node can request the
firmware's real-time scheduling class.

GPU drivers keep elevated scheduling priorities for privileged users,
for example commit 5f7762042f8a ("drm/panthor: Restrict high
priorities on group_create") requires CAP_SYS_NICE or DRM master. An
accel node has no DRM master, so require CAP_SYS_NICE for real-time
contexts and return -EPERM otherwise. AMDXDNA_QOS_HIGH_PRIORITY is
what AIE2 uses when no priority is given, so it is left alone.

Found with a static analysis tool and checked by hand.

Fixes: 332070795bd9 ("accel/amdxdna: Enable hardware context priority")
Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v2:
- Not an RFC any more. No code change.
- Add Lizhi's Reviewed-by.

The check applies to the requested priority on all devices, so explicit
REALTIME requests on AIE2 firmware without AIE2_PREEMPT, which used to
fall back to HIGH, now need CAP_SYS_NICE as well. Compile tested only
(W=1, sparse), not tested on hardware.

v1: https://lore.kernel.org/dri-devel/20261209-amdxdna-rt-prio-v1-1-0771c08130a3@gmail.com/
---
 drivers/accel/amdxdna/amdxdna_ctx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
index 341392139bab..97ef6f2a4f32 100644
--- a/drivers/accel/amdxdna/amdxdna_ctx.c
+++ b/drivers/accel/amdxdna/amdxdna_ctx.c
@@ -11,6 +11,7 @@
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_print.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/capability.h>
 #include <linux/xarray.h>
 #include <trace/events/amdxdna.h>
 
@@ -246,6 +247,14 @@ int amdxdna_drm_create_hwctx_ioctl(struct drm_device *dev, void *data, struct dr
 		return -EFAULT;
 	}
 
+	/* Reserve real-time priority for privileged callers */
+	if (hwctx->qos.priority == AMDXDNA_QOS_REALTIME_PRIORITY &&
+	    !capable(CAP_SYS_NICE)) {
+		XDNA_DBG(xdna, "Real-time priority needs CAP_SYS_NICE");
+		kfree(hwctx);
+		return -EPERM;
+	}
+
 	hwctx->client = client;
 	hwctx->fw_ctx_id = -1;
 	hwctx->num_tiles = args->num_tiles;




