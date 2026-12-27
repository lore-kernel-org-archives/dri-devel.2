Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434F2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:19:56 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DBBE10E002;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
X-Greylist: delayed 2117 seconds by postgrey-1.36 at gabe;
 Sun, 27 Dec 2026 02:58:57 UTC
Received: from curry.farside.org.uk (unknown [217.169.28.144])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1CC410E280;
 Sun, 27 Dec 2026 02:58:57 +0000 (UTC)
Received: from malcolm by curry.farside.org.uk with local (Exim 4.98.2)
 (envelope-from <malcolm@farside.org.uk>) id 1xhdv8-00000000WK1-1j2c;
 Sun, 27 Dec 2026 02:23:38 +0000
Date: Sun, 27 Dec 2026 02:23:38 +0000
From: Malcolm Rowe <malcolm@farside.org.uk>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/nouveau: wait for BO idle before remapping VMAs
Message-ID: <azB2qiujbpJPMac3@curry.farside.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nouveau_bo_move(), nouveau_bo_move_ntfy() is currently called before
ttm_bo_wait_ctx(). When migrating buffer objects between VRAM and GART,
nouveau_bo_move_ntfy() can remap the GPU VMA immediately (if the page sizes
match) without waiting for in-flight GPU work to complete.

If a GPU write to the buffer object is still queued when migration starts,
ttm_bo_wait_ctx() blocks while the GPU executes that write through the
remapped VMA into the new location (new_reg), and nouveau_bo_move_m2mf()
then overwrites that with the stale contents of old_reg.

This is visible when using the sway compositor. Due to an interaction
between sway's hardware mouse cursor buffers and a separate bug in Mesa
that causes those buffers to bounce between VRAM and GART, under GPU load,
this can cause the mouse cursor to stick on a stale shape or disappear.

Fix this by waiting for the buffer object to go idle before taking any
action to change the existing VMA. This means that pending GPU writes
complete against old_reg first, before the page tables are updated or
old_reg is copied to new_reg.

Diagnosis, reproduction, and initial patch drafting were assisted by Google
Antigravity (Gemini Neon), with an independent review pass using Claude
Opus 5.5.

Fixes: a6f76dcd02f3 ("drm/ttm: drop wait for idle in ttm_bo_move_buffer")
Fixes: 17d33bc9d6ef ("drm/ttm: drop waiting for idle in ttm_bo_evict.")
Cc: stable@vger.kernel.org
Signed-off-by: Malcolm Rowe <malcolm@farside.org.uk>
---
Testing notes: reproduced and tested (using a standalone reproduction tool,
sent privately to the maintainers) on an NVIDIA GeForce GTX 970 (GM204 /
NV124) with stock upstream v6.12.122 (and Debian 6.12.122-1, which carries
no nouveau or TTM patches). Not built or booted on current mainline, where
nouveau_bo_move() is unchanged at commit 204d9a62039b.

 drivers/gpu/drm/nouveau/nouveau_bo.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..783a755cb568 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1154,6 +1154,10 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	struct nouveau_drm_tile *new_tile = NULL;
 	int ret = 0;
 
+	ret = ttm_bo_wait_ctx(bo, ctx);
+	if (ret)
+		return ret;
+
 	if (new_reg->mem_type == TTM_PL_TT) {
 		ret = nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
 		if (ret)
@@ -1162,9 +1166,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
