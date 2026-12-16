Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49312606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k1wKvVhn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OpchuI6a;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k1wKvVhn;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OpchuI6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3567112A88;
	Wed, 16 Dec 2026 16:04:32 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F0EF112A86
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:04:14 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id B2E3821E4E;
 Wed, 16 Dec 2026 16:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437021; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
 b=k1wKvVhnUUyMJha5j3zesHM01EBKQV0z2yZd8APi6bT6C0sj+v13ok18o+p/Ne3QH0rfyt
 pD2f54iF5G+I5IMRyAerGBDG5EoUdoa70kKKncM2+QhqR7NpxyLBiig0QFHSpAfPpcwdlA
 Oa6F68X3p80tM6aGzfgd6m6lPLEPKAw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437021;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
 b=OpchuI6aQ7x67t76Hh8rG4H/NZ1MlbcNlVoX56F0WmSuaS8za69Su8gx+FsKECJ8t+HwND
 TAhc50frVcWtaqAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437021; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
 b=k1wKvVhnUUyMJha5j3zesHM01EBKQV0z2yZd8APi6bT6C0sj+v13ok18o+p/Ne3QH0rfyt
 pD2f54iF5G+I5IMRyAerGBDG5EoUdoa70kKKncM2+QhqR7NpxyLBiig0QFHSpAfPpcwdlA
 Oa6F68X3p80tM6aGzfgd6m6lPLEPKAw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437021;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
 b=OpchuI6aQ7x67t76Hh8rG4H/NZ1MlbcNlVoX56F0WmSuaS8za69Su8gx+FsKECJ8t+HwND
 TAhc50frVcWtaqAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 16E131350B;
 Wed, 16 Dec 2026 16:03:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RZC8LVm2ImutBgAAD6G6ig:T8
 (envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:41 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: airlied@redhat.com, jfalempe@redhat.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, airlied@gmail.com, simona@ffwll.ch,
 shiyongbang@huawei.com, tiantao6@hisilicon.com,
 kong.kongxinwei@hisilicon.com, kraxel@redhat.com, javierm@redhat.com,
 ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 7/8] drm/hisilicon/hibmc: Use framebuffer damage iterator
Date: Wed, 16 Dec 2026 16:53:48 +0100
Message-ID: <20261216160334.63561-8-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160334.63561-1-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
 FROM_HAS_DN(0.00)[]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; RCPT_COUNT_TWELVE(0.00)[15];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
 FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
 RCVD_COUNT_TWO(0.00)[2];
 R_RATELIMIT(0.00)[to_ip_from(RLqirfcw6gnbcr9a9yhi49fhi6)];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use struct drm_atomic_helper_fb_damage_iter and helpers when updating
the framebuffer data in video memory. Replace the current plane damage
iterator.

The hibmc driver keeps a copy of the framebuffer data in video memory
for scanout. It updates the data for the current frame in each plane's
atomic_update function. When the plane damage iterator clips the
framebuffer damage areas against the plane geometry, invisible areas
get lost. The framebuffer data in video memory is then out of date.

The plane damage iterator therefore reports the entire plane as damaged
when the plane changes its source area. This triggers an update of the
video memory, but breaks fast hardware panning.

Framebuffer damage iterators solve this by ignoring plane state. The
driver now transfers all framebuffer damage areas in atomic_update.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
---
 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
index 7849abd0488e..bf1a934eb201 100644
--- a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
+++ b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
@@ -107,7 +107,6 @@ static void hibmc_plane_atomic_update(struct drm_plane *plane,
 	struct drm_plane_state *new_state = drm_atomic_get_new_plane_state(state, plane);
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(new_state);
 	struct drm_framebuffer *fb = new_state->fb;
-	struct drm_plane_state *old_state = drm_atomic_get_old_plane_state(state, plane);
 	u32 gpu_addr = 0;
 	u32 reg;
 	u32 line_l;
@@ -117,10 +116,10 @@ static void hibmc_plane_atomic_update(struct drm_plane *plane,
 
 	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE) == 0) {
 		struct drm_rect damage;
-		struct drm_atomic_helper_damage_iter iter;
+		struct drm_atomic_helper_fb_damage_iter iter;
 
-		drm_atomic_helper_damage_iter_init(&iter, old_state, new_state);
-		drm_atomic_for_each_plane_damage(&iter, &damage) {
+		drm_atomic_helper_fb_damage_iter_init(&iter, new_state);
+		drm_atomic_for_each_fb_damage(&iter, &damage) {
 			struct iosys_map dst[DRM_FORMAT_MAX_PLANES] = {
 				IOSYS_MAP_INIT_VADDR_IOMEM(priv->vram + gpu_addr),
 			};
-- 
2.56.1

