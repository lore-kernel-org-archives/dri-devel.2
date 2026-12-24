Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D5B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OaTM1++G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79CBE10E993;
	Thu, 24 Dec 2026 07:52:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFE8410E13D;
 Thu, 24 Dec 2026 07:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798098713; x=1829634713;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QO39bZigSOcydjzAw4xVmsl6Gc1fBan5ekPwfw33J44=;
 b=OaTM1++G4dIqRZ9A7W5X5bDiNPqB7UCIJosTMNnRdiY6u7vWyJrsJNOB
 d2NHIq6twWd6BXkx145CSAmgCXWHJkDOi0ULLFAcFAqeO6CgTazsI8vEX
 zLW5cqXcljA2fTB361lwk9FBoHb81HLU2JUS8Al066AhGYz/jBk6H18Gn
 NfyqPmp/R0mQefdnZKlBWyrAn/FWZe6qcfvHxN5L/NwgazqbV0pFilpfO
 DqpcbNiSDiEne4wzkzibrCgTN8VIHD7X5RhVQTQCGODUABYkPTFBsWSko
 QpiuXEHAjWAfxbyBHeIK1BfaAYdUxvLKq1oEmjr2Ikh2zO4+txkIYqIPF g==;
X-CSE-ConnectionGUID: rhNvC4eIRyi2AyyHv7dtww==
X-CSE-MsgGUID: rN5ny8d/RR2PvmPEeTg8Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1965125"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1965125"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:51:52 -0800
X-CSE-ConnectionGUID: +aomRY3OQES0qGb5b3UoDQ==
X-CSE-MsgGUID: dssC3dDtTQa4aeL2E0xyUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19820658"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 23:51:49 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH 2/3] drm/client: Pick lower refresh rates of each output when
 probing
Date: Thu, 24 Dec 2026 13:21:32 +0530
Message-Id: <20261224075133.3183419-3-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224075133.3183419-1-suraj.kandpal@intel.com>
References: <20261224075133.3183419-1-suraj.kandpal@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When probing, also pick for each connector the modes of the same size
at lower refresh rates, highest refresh rate first, and keep them with
the modeset. The next commit steps the output down to them if the
driver rejects the configuration.

A lower mode has the same size and interlace/3D flags, no conflicting
picture aspect ratio, a refresh rate at least 2 Hz below the picked
mode and a lower clock than the modes before it. Only the lowest clock
is kept for each refresh rate. Tiled and cloned outputs, outputs whose
command line mode sets a refresh rate, and non-atomic drivers don't get
any.

No functional change yet.

Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/drm_client_modeset.c | 116 ++++++++++++++++++++++++++-
 include/drm/drm_client.h             |   9 +++
 2 files changed, 122 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_client_modeset.c b/drivers/gpu/drm/drm_client_modeset.c
index ba33440f156b..ac7285a774f8 100644
--- a/drivers/gpu/drm/drm_client_modeset.c
+++ b/drivers/gpu/drm/drm_client_modeset.c
@@ -10,6 +10,7 @@
 #include "drm/drm_modeset_lock.h"
 
 #include <linux/export.h>
+#include <linux/list_sort.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
@@ -48,10 +49,18 @@ int drm_client_modeset_create(struct drm_client_dev *client)
 	if (!client->modesets)
 		return -ENOMEM;
 
+	client->lower_modes = kzalloc_objs(*client->lower_modes, num_crtc);
+	if (!client->lower_modes) {
+		kfree(client->modesets);
+		return -ENOMEM;
+	}
+
 	mutex_init(&client->modeset_mutex);
 
-	drm_for_each_crtc(crtc, dev)
+	drm_for_each_crtc(crtc, dev) {
+		INIT_LIST_HEAD(&client->lower_modes[i]);
 		client->modesets[i++].crtc = crtc;
+	}
 
 	/* Cloning is only supported in the single crtc case. */
 	if (num_crtc == 1)
@@ -72,6 +81,16 @@ int drm_client_modeset_create(struct drm_client_dev *client)
 	return -ENOMEM;
 }
 
+static void mode_list_destroy(struct drm_device *dev, struct list_head *modes)
+{
+	struct drm_display_mode *mode, *tmp;
+
+	list_for_each_entry_safe(mode, tmp, modes, head) {
+		list_del(&mode->head);
+		drm_mode_destroy(dev, mode);
+	}
+}
+
 static void drm_client_modeset_release(struct drm_client_dev *client)
 {
 	struct drm_mode_set *modeset;
@@ -83,6 +102,9 @@ static void drm_client_modeset_release(struct drm_client_dev *client)
 		modeset->mode = NULL;
 		modeset->fb = NULL;
 
+		mode_list_destroy(client->dev,
+				  &client->lower_modes[modeset - client->modesets]);
+
 		for (i = 0; i < modeset->num_connectors; i++) {
 			drm_connector_put(modeset->connectors[i]);
 			modeset->connectors[i] = NULL;
@@ -105,6 +127,7 @@ void drm_client_modeset_free(struct drm_client_dev *client)
 	mutex_unlock(&client->modeset_mutex);
 
 	mutex_destroy(&client->modeset_mutex);
+	kfree(client->lower_modes);
 	kfree(client->modesets);
 }
 
@@ -802,6 +825,70 @@ static bool drm_client_firmware_config(struct drm_client_dev *client,
 	return ret;
 }
 
+static int drm_client_lower_mode_cmp(void *priv, const struct list_head *lh_a,
+				     const struct list_head *lh_b)
+{
+	const struct drm_display_mode *a = list_entry(lh_a, struct drm_display_mode, head);
+	const struct drm_display_mode *b = list_entry(lh_b, struct drm_display_mode, head);
+
+	if (drm_mode_vrefresh(a) != drm_mode_vrefresh(b))
+		return drm_mode_vrefresh(b) - drm_mode_vrefresh(a);
+
+	return a->clock - b->clock;
+}
+
+static void drm_client_pick_lower_modes(struct drm_device *dev,
+					struct drm_connector *connectors[],
+					unsigned int connector_count,
+					const struct drm_display_mode *modes[],
+					struct list_head lower_modes[])
+{
+	unsigned int i;
+
+	for (i = 0; i < connector_count; i++) {
+		struct drm_connector *connector = connectors[i];
+		const struct drm_display_mode *mode = modes[i];
+		const struct drm_display_mode *probed;
+		struct drm_display_mode *lower, *tmp;
+		int clock;
+
+		if (!mode || connector->has_tile ||
+		    (connector->cmdline_mode.specified &&
+		     connector->cmdline_mode.refresh_specified))
+			continue;
+
+		list_for_each_entry(probed, &connector->modes, head) {
+			if (probed->hdisplay != mode->hdisplay ||
+			    probed->vdisplay != mode->vdisplay ||
+			    (probed->flags ^ mode->flags) &
+			    (DRM_MODE_FLAG_INTERLACE | DRM_MODE_FLAG_3D_MASK) ||
+			    (probed->picture_aspect_ratio != mode->picture_aspect_ratio &&
+			     probed->picture_aspect_ratio != HDMI_PICTURE_ASPECT_NONE &&
+			     mode->picture_aspect_ratio != HDMI_PICTURE_ASPECT_NONE) ||
+			    drm_mode_vrefresh(probed) + 1 >= drm_mode_vrefresh(mode) ||
+			    probed->clock >= mode->clock)
+				continue;
+
+			lower = drm_mode_duplicate(dev, probed);
+			if (lower)
+				list_add_tail(&lower->head, &lower_modes[i]);
+		}
+
+		list_sort(NULL, &lower_modes[i], drm_client_lower_mode_cmp);
+
+		clock = mode->clock;
+		list_for_each_entry_safe(lower, tmp, &lower_modes[i], head) {
+			if (lower->clock < clock) {
+				clock = lower->clock;
+				continue;
+			}
+
+			list_del(&lower->head);
+			drm_mode_destroy(dev, lower);
+		}
+	}
+}
+
 /**
  * drm_client_modeset_probe() - Probe for displays
  * @client: DRM client
@@ -809,7 +896,9 @@ static bool drm_client_firmware_config(struct drm_client_dev *client,
  * @height: Maximum display mode height (optional)
  *
  * This function sets up display pipelines for enabled connectors and stores the
- * config in the client's modeset array.
+ * config in the client's modeset array. For atomic drivers it also stores, for
+ * each output driven by a single connector, the modes of the same size at lower
+ * refresh rates.
  *
  * Returns:
  * Zero on success or negative error code on failure.
@@ -823,6 +912,7 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 	struct drm_client_offset *offsets;
 	unsigned int connector_count = 0;
 	const struct drm_display_mode **modes;
+	struct list_head *lower_modes;
 	struct drm_crtc **crtcs;
 	int i, ret = 0;
 	bool *enabled;
@@ -855,9 +945,14 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 
 	crtcs = kzalloc_objs(*crtcs, connector_count);
 	modes = kzalloc_objs(*modes, connector_count);
+	lower_modes = kzalloc_objs(*lower_modes, connector_count);
+	if (lower_modes) {
+		for (i = 0; i < connector_count; i++)
+			INIT_LIST_HEAD(&lower_modes[i]);
+	}
 	offsets = kzalloc_objs(*offsets, connector_count);
 	enabled = kzalloc_objs(bool, connector_count);
-	if (!crtcs || !modes || !enabled || !offsets) {
+	if (!crtcs || !modes || !lower_modes || !enabled || !offsets) {
 		ret = -ENOMEM;
 		goto out;
 	}
@@ -890,6 +985,10 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 				      crtcs, modes, 0, width, height);
 	}
 
+	if (drm_drv_uses_atomic_modeset(dev))
+		drm_client_pick_lower_modes(dev, connectors, connector_count,
+					    modes, lower_modes);
+
 	mutex_unlock(&dev->mode_config.mutex);
 
 	drm_client_modeset_release(client);
@@ -902,6 +1001,7 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 		if (mode && crtc) {
 			struct drm_mode_set *modeset = drm_client_find_modeset(client, crtc);
 			struct drm_connector *connector = connectors[i];
+			struct list_head *lower;
 
 			drm_dbg_kms(dev, "[CRTC:%d:%s] desired mode %s set (%d,%d)\n",
 				    crtc->base.id, crtc->name,
@@ -924,6 +1024,11 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 			modeset->connectors[modeset->num_connectors++] = connector;
 			modeset->x = offset->x;
 			modeset->y = offset->y;
+
+			lower = &client->lower_modes[modeset - client->modesets];
+			mode_list_destroy(dev, lower);
+			if (modeset->num_connectors == 1)
+				list_splice_init(&lower_modes[i], lower);
 		}
 	}
 
@@ -933,6 +1038,11 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 	if (modes)
 		modes_destroy(dev, modes, connector_count);
 	kfree(modes);
+	if (lower_modes) {
+		for (i = 0; i < connector_count; i++)
+			mode_list_destroy(dev, &lower_modes[i]);
+	}
+	kfree(lower_modes);
 	kfree(offsets);
 	kfree(enabled);
 free_connectors:
diff --git a/include/drm/drm_client.h b/include/drm/drm_client.h
index 10a0cae3e48f..846a270337bb 100644
--- a/include/drm/drm_client.h
+++ b/include/drm/drm_client.h
@@ -151,6 +151,15 @@ struct drm_client_dev {
 	 */
 	struct drm_mode_set *modesets;
 
+	/**
+	 * @lower_modes:
+	 *
+	 * For each of @modesets, the modes of the same size at lower refresh
+	 * rates, highest refresh rate first, to step down to if the driver
+	 * rejects the configuration. Protected by @modeset_mutex.
+	 */
+	struct list_head *lower_modes;
+
 	/**
 	 * @suspended:
 	 *
-- 
2.34.1

