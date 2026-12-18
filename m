Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6F1606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ogy/07Zh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 384361139B8;
	Fri, 18 Dec 2026 18:31:39 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 866E51139B8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:31:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 56CFB1A1B3C;
 Fri, 18 Dec 2026 18:31:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 228C16044E;
 Fri, 18 Dec 2026 18:31:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C1ED7103C1945; Fri, 18 Dec 2026 19:31:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618689; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=cG6OAcqTHWOQ7LVwXs87LSmdA2zeGfGNiY1QZ/mkZgg=;
 b=ogy/07ZhLdpIAaT7vEhWLwEfA16wkLLg4tdv/SG1HgxZqNTeKVIsOUi2kcSFXp6d11REmv
 eysVMGaNq4mPqWwmZ6YyhXDCSoxOEv8U2+mR9vaUD/Dn3tV/mU8rwr2iKJ174I+zJyYZOQ
 lY1K7iJqU6M3R2d8K9mR7VlEHVvIngE9OTZptLw5NMWqoHY0QSvtYFajRkO7pmtuj1Paak
 UIfTSebYk9w3WGtjq+Ki6cIqi9uZ1IxaITj5BknFqUlw/cqDCQNfrFGWtsniijXZ4x1tmu
 m6dxEhrNA8i0C1Y6ZURhw6Wt1v9zTmLCnvT/D1+SdO40ZcSKRq99PPprzs7vDA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:14 +0100
Subject: [PATCH v8 25/42] drm/vkms: Properly render plane using their zpos
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3938;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=1jJ6qY2/5MUUc/yRYGcAkPZe9seIozTF/83Wg0vNQJM=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs5MY7zO4GzjQUNB0FYIH4IzfvS9VX4aJXh5
 27uj7wBUaWJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7ORsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLNlBAArhn8ndFmJJovdy+1PeI12d1IHOLu9SA
 wjF89nG8fA9g3+kk1t86KArGxTEISii82w9g1GT8KK8Q8aBpDpPMNOip00iI3H3lDMlB6SgyqZH
 Yko+tUfIQiPzZZpHJ1MNQE9ozx347LI84JZ5xDetHYXAhGbVOqkH5bxborC6aE0aUFjyk8W2mdR
 qtT+tqmubcW0pwpxFN3wYS4t9SFCxlUNREXXzQALRtoncDkvkuq50wL1Z8TraRvKNpeRgWKYNUs
 PqgqzqYfxcwMxAfghtc1X8h0x1rvGfyAZciDXbHLYVVKlnxc0qjKWGynGj9oe5+cFAiMEVImdeU
 nztUDb59C+6qCPknqzf567xH3NBwm/UyA3C+94DiCUMwnz4qzUpDIiOulN4IDMIRwwQUSeXdsIn
 EVl0O0rQvdRabbt/+CpkWetgO/DD5asVxE6LneeQtT0S6bTDcYswB2HHfPEDqBQMwvhgIb7EPKu
 uic5+iDOvRLiaaUALRmpdcMYysT6MpsZqLqdQpD6rnfNpvEFxzkP4MjBjCg68fq8DggfT4Fl9t6
 sQUf5uufPxrrvGhmLwv3MHpt8akcnGpRHHTetijupfAdlnT0MrgaQqmdXn3ccdswEH4GAcwiXR6
 DNelEZJ9ixYTkvvnX/m4yc8w94Hx1kvC9LLr2q55j49cndL6rvzA=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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

Currently planes are rendered in creation order. This is not an issue, but
with the introduction of new zpos configuration, it is required to
properly render planes.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_composer.c | 15 ++++++++++++---
 drivers/gpu/drm/vkms/vkms_crtc.c     | 16 ++++++++--------
 drivers/gpu/drm/vkms/vkms_drv.c      |  2 ++
 3 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 6ef98984183d..6f955f4932ec 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -608,7 +608,8 @@ static void blend(struct vkms_writeback_job *wb,
 
 		/* The active planes are composed associatively in z-order. */
 		for (size_t i = 0; i < n_active_planes; i++) {
-			blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
+			if (plane[i])
+				blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
 		}
 
 		apply_lut(crtc_state, output_buffer);
@@ -626,9 +627,13 @@ static int check_format_funcs(struct vkms_crtc_state *crtc_state,
 	struct vkms_plane_state **planes = crtc_state->active_planes;
 	u32 n_active_planes = crtc_state->num_active_planes;
 
-	for (size_t i = 0; i < n_active_planes; i++)
+	for (size_t i = 0; i < n_active_planes; i++) {
+		/* Invisible planes are stored as NULL entries */
+		if (!planes[i])
+			continue;
 		if (!planes[i]->pixel_read_line)
 			return -1;
+	}
 
 	if (active_wb && !active_wb->pixel_write)
 		return -1;
@@ -641,9 +646,13 @@ static int check_iosys_map(struct vkms_crtc_state *crtc_state)
 	struct vkms_plane_state **plane_state = crtc_state->active_planes;
 	u32 n_active_planes = crtc_state->num_active_planes;
 
-	for (size_t i = 0; i < n_active_planes; i++)
+	for (size_t i = 0; i < n_active_planes; i++) {
+		/* Invisible planes are stored as NULL entries */
+		if (!plane_state[i])
+			continue;
 		if (iosys_map_is_null(&plane_state[i]->frame_info.map[0]))
 			return -1;
+	}
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..4e8e70385ad8 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -134,9 +134,6 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 		WARN_ON(!plane_state);
 
-		if (!plane_state->visible)
-			continue;
-
 		i++;
 	}
 
@@ -145,15 +142,18 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 		return -ENOMEM;
 	vkms_state->num_active_planes = i;
 
-	i = 0;
 	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 
+		/*
+		 * normalized_zpos is computed by the DRM core and is unique
+		 * in the range 0..n_planes-1: use it to index the array.
+		 */
 		if (!plane_state->visible)
-			continue;
-
-		vkms_state->active_planes[i++] =
-			to_vkms_plane_state(plane_state);
+			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
+		else
+			vkms_state->active_planes[plane_state->normalized_zpos] =
+				to_vkms_plane_state(plane_state);
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index acce85230544..816fcf7af24b 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -151,6 +151,8 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	dev->mode_config.preferred_depth = 24;
 	dev->mode_config.helper_private = &vkms_mode_config_helpers;
 
+	dev->mode_config.normalize_zpos = true;
+
 	return vkms_output_init(vkmsdev);
 }
 

-- 
2.56.0

