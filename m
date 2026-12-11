Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C2606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRjNBO/k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1884210E308;
	Fri, 11 Dec 2026 13:47:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F2D710E3CF;
 Fri, 11 Dec 2026 13:46:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3324940336;
 Fri, 11 Dec 2026 13:46:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796996818;
 b=B/PlmwkCaS7oQ5UhhntnSXJtVFzGszVeibre8fZdpqJ//qeBKzj5iIaTq/gy7t0F3MY0
 0DcETC3E5a65pxYxqM+60gtUtl1ex975ipinHb9xYNi5Vg4jsm9NHPcJ6fQcwAgxa8R1o
 H+YAcBrpDidyigfqKg6mNzoM+X0I3gszKf/+eiU1rEiLoDriemndnPqg+wpRZuYjHDSaV
 91p2fU14XiNlTDl7qPwOjZk+fJHgTJSJlvgSa5PDksLxrpjwxImicX8btUcuMfbGPLxWC
 4z/+fcZcO4GHxpCqJ+WpPYT5VXhZen77kaes71LpzDhQMreaI5UKY5Q6oNREL/oxKag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796996818;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=2wdWo6GtVgAqyoBQb4jzDMfZN2K1tP3icpnl4EZccfA=;
 b=t8PVzvSUi4Xl/z68x4xXN1pAHZ4joMESeBhKazZi3TrorJ4Uf7pMB0fxewxpbzHXpOGX
 w8JdYW+KMKnTq6JNDg/suGxHmSfMQcvn2OkH92k4dwAdPa9qrkzuDpUwN8GzkTpokm8Aj
 J6epXYs7CECv1Fzr/wi3IHg2Txf/IPPaLS3l3YRDr6Gc/FV9S40LYt8oN+ReJZbd1mvPq
 sLY+9an7mTUQ7YueB3lkdOVnigE01ugKf+BHhYV8XFJQTyUoowpcSfhUX3uMpr6GJI8h8
 Kc/k+PJOqd44/Hjm/N77zEOMIghPyXHgap96Bj16x/AqBBeM27dOXWgpc2jI6ff0yQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 890021F0092B;
 Fri, 11 Dec 2026 13:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796996818;
 bh=2wdWo6GtVgAqyoBQb4jzDMfZN2K1tP3icpnl4EZccfA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=mRjNBO/k3rMp81Dw94pzh3L6N2nX/rp1o/K8QmZhZYAoNi2TDj6kSr1Z1spuAH5m0
 fJHFDF6rfUaiqgOExhsj/z4d6L7r+tbKTBiiqbq+YsMGBc8jhuUCH/JS1ZOzGzVgEA
 dQrLsX0H8kyRHB9fWQFT5temU846VnSga9VLwTRrJ+gTn20++H3CGk8BFNvx67Kfgq
 BH4BNhlrrrGmSW5rpP4JqHuBuAQhYZsmmvSQKH4X9vqivaOiI20Eybhcov4CiSyhxg
 I3gd7WuaLtz4OXD7srfdFM+AtjbpsFXz0KzqAn9JVj+1DRwH8J8nfyzXxAw+/4m5nw
 qjdnonozMs00g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D672E52846;
 Fri, 11 Dec 2026 13:46:56 +0000 (UTC)
From: =?utf-8?q?=C5=81ukasz_Sobala_via_B4_Relay?=
 <devnull+lsobala1.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:46:48 +0100
Subject: [PATCH] drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-xe-pm-vf-evict-v1-1-7e4f71637384@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAMAzAviI9W7BlKvoV8SCzag/q2GQMZH93e
 AwkeSGIVwkwVi94iRr0vgpQXYE9lmsX1LUwcMMdMREmQXdi3LDI9kE2xpA0g+W2hxI5L5umfzj
 NOX8y21eTYAAAAA==
X-Change-ID: 20261211-xe-pm-vf-evict-24441e09c257
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthew Auld <matthew.auld@intel.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 =?utf-8?q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796996816; l=2158;
 i=lsobala1@gmail.com; s=20261210; h=from:subject:message-id;
 bh=3flo7qJ/xmddQXacw+/q2gtFiEqzTVcdKE5Ov8MuDqw=;
 b=aRzlxH5FfdJdISBq8yn2UX963AsmjXcclk/cEUKdhcDwt/TBldLuRcKY+a8N+9CtJDTtTZZoH
 wopbtwSEejYAdVuOgt5mzUjxpHrT/wrt5vd0Wpf8tpTxkSKl64zzEFk
X-Developer-Key: i=lsobala1@gmail.com; a=ed25519;
 pk=nfAcY66GdE+B34/xZ5p4WSzVNGCNw6apXNJuPuTZXgY=
X-Endpoint-Received: by B4 Relay for lsobala1@gmail.com/20261210 with
 auth_id=1828
X-Original-From: =?utf-8?q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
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
Reply-To: lsobala1@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Łukasz Sobala <lsobala1@gmail.com>

Commit be082ef8157b ("drm/xe/pm: skip BO eviction on iGPU for
non-hibernation sleep") skips BO eviction on iGPU unless entering
hibernation, since system RAM and stolen memory keep their contents.

A VF needs the eviction anyway. On suspend the GuC is soft reset, which
drops the CCS save/restore contexts the VF registered for migration.
They are only registered again on resume. If the VM is migrated in
between, the flat CCS state of BOs left in TT is not saved and is lost.

Keep evicting on VFs, as before that commit.

The Sashiko AI review found this issue in an earlier patch of mine [1]
that made a similar change. An AI coding assistant (Claude Code, Claude
Opus 5.5) wrote the code change. I reviewed it and tested drm-tip with
it on a Lunar Lake laptop, where it has no effect. I have no means
to test the VF case myself.

Link: https://lore.kernel.org/all/sashiko-outbox-262182@kernel.org/ [1]
Fixes: be082ef8157b ("drm/xe/pm: skip BO eviction on iGPU for non-hibernation sleep")
Suggested-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Łukasz Sobala <lsobala1@gmail.com>
---
Follow-up to my earlie patch, which should be dropped, as suggested
by Matthew Auld:
https://lore.kernel.org/all/20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com/
---
 drivers/gpu/drm/xe/xe_pm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index 19a46f3907fa..8bac2d3301b2 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -175,7 +175,11 @@ static void xe_rpm_lockmap_release(const struct xe_device *xe)
  */
 bool xe_pm_needs_bo_evict(struct xe_device *xe, bool hibernate)
 {
-	return IS_DGFX(xe) || hibernate;
+	/*
+	 * A VF loses its GuC CCS save/restore contexts on suspend, so the
+	 * flat CCS state would be lost if the VM were migrated meanwhile.
+	 */
+	return IS_DGFX(xe) || hibernate || IS_SRIOV_VF(xe);
 }
 
 /**

---
base-commit: c5778c6366dde1c876e72d116475178242030578
change-id: 20261211-xe-pm-vf-evict-24441e09c257

Best regards,
-- 
Łukasz Sobala <lsobala1@gmail.com>


