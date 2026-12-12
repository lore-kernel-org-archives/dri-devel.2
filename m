Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D686606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaICGSwo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85C6610EB86;
	Sat, 12 Dec 2026 16:36:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 011AB10EB86
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:36:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3D0A36128B;
 Sat, 12 Dec 2026 16:36:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797093379;
 b=vf3GHe/BO0J3RJ5rXbsWXMKskoWN2dkBeUlC7ADRZ1FgxqjkoEwOxCJVi4+mFo56JgAu
 9205LC+ifTheWAomwcnH8qH2UroJQt1UPlsEo2AQ/rlT6luk7QDdfcvMBr+jCB2eIe6bu
 AzcfMlitdUubEDxA3X5gODVtK5Oo2+zj+7JUXUZ1PUBqVzfrwOfXzOw0onV87VDXR3p0L
 pYwLtYrAhnUYgqTgLyYoPxPtzSzJC8ka5T2LZUrmGO28rUhAIPXnxIWzZr0c6IpgKJLZC
 OGKRoZfFzjm2TJHCUw1DMzAuIiSr9UkK0tKGuvadB361gsO1Tg2ifjERgX5fH1gsjaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797093379;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=Je0PROKHcv5NSXN8XBBrAbpVgunRRJdlTFSOtZvrK8c=;
 b=FLS7fG0RIpM2g9JtFuLRt5kdm087IJtleZxwi8FrVqm3qOJab0QXCqz2E+rJ90VCzgZ9
 NbiSgt/oZ/W313SueNcTUyzXhHWUXA1KI4jPD6JKCsB3fI9+4vczMDLlUmAzpSY9zLNlr
 sg/13m/DXpIssnR/BhB/Iu/MraEp2e3CVrGmzG4FIkLpdmotM/CT2hMGnvbsA4MzPD1GG
 HTRj/HlKWPxhdzIev3C6FSc6GcdiTm9qkmH9UankaMKkLeGAz/S3IJcnoKrHDg4isk0pn
 RoUqSa8RBcembpwHlcfkwbBXOTAnWKMMbQZgaAiho/EnOwk9SCTQnrwgZGr5S/5DuZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6293F1F01562;
 Sat, 12 Dec 2026 16:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797093379;
 bh=Je0PROKHcv5NSXN8XBBrAbpVgunRRJdlTFSOtZvrK8c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=TaICGSwoBsKgiZSjmB/JKTiJ3lvp39z6stauKZiO5OVMD04s78AGEEQrdXMwBh7YH
 kw70IQDnqL+VaPzxb9bMF2aRtVnhPFEfvTtLy2pNwuxsoYtowt4MkwpamiJW6IpLVi
 UpNrcw/h3M7L089N5Rz1jQPTgct19taASo7+Kvy5ISEg6WRFHydvHhjawAOW+PB5tT
 cH77On+KaYc5q2Or3WvogRifbHXR9WfpUiaim03t5FlfDKeg+OqPF++JSKOXoiCBnI
 iMr3CW0hWIdxvsgo7IToNG4NBbn70A4cA26ADHWm4sXr9WmAeTVqM2FiEfBSkB67/1
 buG8aZSMC65dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E36D752F93;
 Sat, 12 Dec 2026 16:36:18 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 16:27:45 +0000
Subject: [PATCH 6.12.y 1/2] drm/v3d: Fix return if scheduler initialization
 fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-v3d-612-v1-1-7c9ae84142aa@certik.com>
References: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
In-Reply-To: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
To: stable@vger.kernel.org
Cc: mcanal@igalia.com, mwen@igalia.com, itoral@igalia.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797092864; l=1688;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Oy+Q8+jLRfFbUbgGMfN7/h/NKcz5ld0aanDsKaBMAnE=;
 b=2sa3CLz+R/3uWYfmZLu/3bcKQ4BRM72ys6RZQSvTdmDEFEA5DbDhepslucp1wyLyiS9OaPGnW
 B11m+PQAlrjD4bCLBqwRt5H7fEC+yz+iLkJFN82rl7x/FkQsF03RR4k
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maíra Canal <mcanal@igalia.com>

commit 56cf76ed784fe5347c9305f7f0f3d0f9cb8d8a3b upstream.

If the scheduler initialization fails, GEM initialization must fail as
well. Therefore, if `v3d_sched_init()` fails, free the DMA memory
allocated and return the error value in `v3d_gem_init()`.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240923141348.2422499-4-mcanal@igalia.com
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Prerequisite for the next patch: without it, 6.12.y's v3d_sched_init()
would drop the error if allocating the ordered timeout workqueue fails.
Applies cleanly.

Tested on v6.12.121: allmodconfig W=1 build (COMPILE_TEST, DRM_V3D=m)
of drivers/gpu/drm/v3d, base vs patched, no new warnings. Boots under
QEMU/KVM; the guest has no V3D device, so the timeout path itself is
build-only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/gpu/drm/v3d/v3d_gem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/v3d/v3d_gem.c b/drivers/gpu/drm/v3d/v3d_gem.c
index 175304977daf3..a94faf42d9b3b 100644
--- a/drivers/gpu/drm/v3d/v3d_gem.c
+++ b/drivers/gpu/drm/v3d/v3d_gem.c
@@ -294,8 +294,9 @@ v3d_gem_init(struct drm_device *dev)
 	ret = v3d_sched_init(v3d);
 	if (ret) {
 		drm_mm_takedown(&v3d->mm);
-		dma_free_coherent(v3d->drm.dev, 4096 * 1024, (void *)v3d->pt,
+		dma_free_coherent(v3d->drm.dev, pt_size, (void *)v3d->pt,
 				  v3d->pt_paddr);
+		return ret;
 	}
 
 	return 0;

-- 
2.43.0


