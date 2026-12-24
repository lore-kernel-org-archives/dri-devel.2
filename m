Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CC9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OAIFiU1o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4524810F888;
	Thu, 24 Dec 2026 07:52:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ADBB10E08C;
 Thu, 24 Dec 2026 07:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798098716; x=1829634716;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/8pHxWzB2ABsy1OSgt295EtxmEoeXB/3l8yTz9Su1Dg=;
 b=OAIFiU1oDnGMpDq/hD4ud9qOyZhQA3HYEAaukWOqp+wWA3stLRnbKFxS
 dSRgbGMbvtWDWU66Cp5uy+wXDgitXUf+fD4p0S/ChWgNqxfP7uxDharHc
 yoVzHfQMt4XOGRsLTahIYUynADxkcstLdUSlmtRzDn8YGEzZnnZAClMoL
 zbQRIIYPk8N722D2A7PPZa60QbR1x24eZCqGBS8f6Qdqn+KgsiYKKUKPq
 7g3lTcAN0pDzQuiWfQBefef3tbr4sOJLu/QJAm228+buSmMQoNYJmQwFs
 7029nmY/oPk4xENcDk/XXyZBwxGyXUQQ2/A7kyt5U51Cj/YqsillHLHrf g==;
X-CSE-ConnectionGUID: wu8Hzq60QZS4vd/fDnf0WQ==
X-CSE-MsgGUID: /tUpw0uFTi2Otu27o3k8Dg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1965130"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1965130"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:51:55 -0800
X-CSE-ConnectionGUID: M1wCUsTMR5KMbs2HbapE1Q==
X-CSE-MsgGUID: vt4L3kKnTHqI2mPxzjldTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19820668"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 23:51:52 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH 3/3] drm/client: Step outputs down when the driver rejects the
 configuration
Date: Thu, 24 Dec 2026 13:21:33 +0530
Message-Id: <20261224075133.3183419-4-suraj.kandpal@intel.com>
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

The client picks a mode for each connector, usually the one with the
highest refresh rate, without knowing the hardware's limits. Each mode
may be fine on its own while the combination needs more pipes or
bandwidth than there is. The commit then fails and the console never
comes up, e.g. when a 240 Hz panel needs two pipes joined and the
client puts a second monitor on one of them.

If an atomic driver rejects the configuration with -EINVAL or -ENOSPC
after a probe, step the most demanding output down to its next lower
refresh rate and try again, until the driver accepts it or there is
nothing left to try. Keep what the driver accepts until the next probe.
If the driver rejects every step, go back to the picked modes and
return the original error.

This stops once a commit after the probe got a definite answer: the
driver accepted an active configuration or rejected every step. That
bounds the cost, and later commits failing for other reasons don't
change the modes. Check-only commits don't step down. The lower modes
have the same size, so the framebuffer and the console stay as they
are.

Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/drm_client_modeset.c | 119 ++++++++++++++++++++++++++-
 include/drm/drm_client.h             |  10 +++
 2 files changed, 126 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_client_modeset.c b/drivers/gpu/drm/drm_client_modeset.c
index ac7285a774f8..1823019a6f6e 100644
--- a/drivers/gpu/drm/drm_client_modeset.c
+++ b/drivers/gpu/drm/drm_client_modeset.c
@@ -898,7 +898,8 @@ static void drm_client_pick_lower_modes(struct drm_device *dev,
  * This function sets up display pipelines for enabled connectors and stores the
  * config in the client's modeset array. For atomic drivers it also stores, for
  * each output driven by a single connector, the modes of the same size at lower
- * refresh rates.
+ * refresh rates to step down to if the driver rejects the configuration, see
+ * drm_client_modeset_commit_locked().
  *
  * Returns:
  * Zero on success or negative error code on failure.
@@ -1032,6 +1033,8 @@ int drm_client_modeset_probe(struct drm_client_dev *client, unsigned int width,
 		}
 	}
 
+	client->may_degrade = drm_drv_uses_atomic_modeset(dev);
+
 	mutex_unlock(&client->modeset_mutex);
 out:
 	kfree(crtcs);
@@ -1141,6 +1144,11 @@ bool drm_client_rotation(struct drm_mode_set *modeset, unsigned int *rotation)
 }
 EXPORT_SYMBOL(drm_client_rotation);
 
+struct drm_client_degrade {
+	bool exhausted;
+	int ret;
+};
+
 static int drm_client_modeset_build_state(struct drm_client_dev *client,
 					  struct drm_atomic_commit *state,
 					  bool active)
@@ -1199,8 +1207,89 @@ static int drm_client_modeset_build_state(struct drm_client_dev *client,
 	return 0;
 }
 
+static struct drm_display_mode *
+drm_client_modeset_next_lower(struct drm_client_dev *client,
+			      const struct drm_mode_set *mode_set)
+{
+	struct list_head *lower_modes = &client->lower_modes[mode_set - client->modesets];
+	struct drm_display_mode *lower;
+
+	list_for_each_entry(lower, lower_modes, head) {
+		if (drm_mode_vrefresh(lower) < drm_mode_vrefresh(mode_set->mode))
+			return lower;
+	}
+
+	return NULL;
+}
+
+static bool drm_client_modeset_degrade(struct drm_client_dev *client,
+				       struct drm_client_degrade *degrade)
+{
+	struct drm_display_mode *lower, *step_lower = NULL;
+	struct drm_mode_set *mode_set, *step = NULL;
+
+	drm_client_for_each_modeset(mode_set, client) {
+		if (!mode_set->mode)
+			continue;
+
+		if (!mode_set->fb)
+			return false;
+
+		lower = drm_client_modeset_next_lower(client, mode_set);
+		if (!lower)
+			continue;
+
+		if (!step || mode_set->mode->clock > step->mode->clock) {
+			step = mode_set;
+			step_lower = lower;
+		}
+	}
+
+	if (!step) {
+		degrade->exhausted = true;
+		return false;
+	}
+
+	list_replace(&step_lower->head, &step->mode->head);
+	step->mode = step_lower;
+
+	drm_dbg_kms(client->dev,
+		    "[CONNECTOR:%d:%s] configuration rejected, trying " DRM_MODE_FMT "\n",
+		    step->connectors[0]->base.id, step->connectors[0]->name,
+		    DRM_MODE_ARG(step->mode));
+	return true;
+}
+
+static void drm_client_modeset_degrade_done(struct drm_client_dev *client,
+					    const struct drm_client_degrade *degrade,
+					    bool active, int ret)
+{
+	struct drm_mode_set *mode_set;
+
+	drm_client_for_each_modeset(mode_set, client) {
+		struct list_head *lower_modes =
+			&client->lower_modes[mode_set - client->modesets];
+		struct drm_display_mode *picked;
+
+		if (!ret || !mode_set->mode || list_empty(lower_modes))
+			continue;
+
+		picked = list_first_entry(lower_modes, struct drm_display_mode, head);
+		if (drm_mode_vrefresh(picked) <= drm_mode_vrefresh(mode_set->mode))
+			continue;
+
+		list_replace(&picked->head, &mode_set->mode->head);
+		mode_set->mode = picked;
+		list_sort(NULL, lower_modes, drm_client_lower_mode_cmp);
+	}
+
+	if ((!ret && active) || degrade->exhausted)
+		client->may_degrade = false;
+}
+
 static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool active, bool check)
 {
+	struct drm_client_degrade degrade = {};
 	struct drm_device *dev = client->dev;
 	struct drm_atomic_commit *state;
 	struct drm_modeset_acquire_ctx ctx;
@@ -1225,10 +1314,24 @@ static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool
 	else
 		ret = drm_atomic_commit(state);
 
+	if ((ret == -EINVAL || ret == -ENOSPC) && !check && client->may_degrade &&
+	    drm_client_modeset_degrade(client, &degrade)) {
+		if (!degrade.ret)
+			degrade.ret = ret;
+		drm_atomic_commit_clear(state);
+		goto retry;
+	}
+
 out_state:
 	if (ret == -EDEADLK)
 		goto backoff;
 
+	if (!check && client->may_degrade) {
+		drm_client_modeset_degrade_done(client, &degrade, active, ret);
+		if (degrade.ret && (ret == -EINVAL || ret == -ENOSPC))
+			ret = degrade.ret;
+	}
+
 	drm_atomic_commit_put(state);
 out_ctx:
 	drm_modeset_drop_locks(&ctx);
@@ -1288,7 +1391,8 @@ static int drm_client_modeset_commit_legacy(struct drm_client_dev *client)
  * drm_client_modeset_check() - Check modeset configuration
  * @client: DRM client
  *
- * Check modeset configuration.
+ * Check modeset configuration. Unlike drm_client_modeset_commit_locked(), this
+ * doesn't step outputs down if the driver rejects the configuration.
  *
  * Returns:
  * Zero on success or negative error code on failure.
@@ -1316,6 +1420,13 @@ EXPORT_SYMBOL(drm_client_modeset_check);
  * master. The assumption is that the caller already holds an internal DRM
  * master reference acquired with drm_master_internal_acquire().
  *
+ * For atomic drivers, if the driver rejects the configuration with -EINVAL or
+ * -ENOSPC after drm_client_modeset_probe(), the most demanding output is stepped
+ * down to its next lower refresh rate of the same size until the driver accepts
+ * the configuration or there is nothing left to try. This stops once a commit
+ * after the probe got a definite answer, and whatever the driver accepts is kept
+ * until the next probe.
+ *
  * Returns:
  * Zero on success or negative error code on failure.
  */
@@ -1390,7 +1501,9 @@ static void drm_client_modeset_dpms_legacy(struct drm_client_dev *client, int dp
  * @client: DRM client
  * @mode: DPMS mode
  *
- * Note: For atomic drivers @mode is reduced to on/off.
+ * Note: For atomic drivers @mode is reduced to on/off. Like
+ * drm_client_modeset_commit_locked(), it may step outputs down if the driver
+ * rejects the configuration.
  *
  * Returns:
  * Zero on success or negative error code on failure.
diff --git a/include/drm/drm_client.h b/include/drm/drm_client.h
index 846a270337bb..91c8925b433f 100644
--- a/include/drm/drm_client.h
+++ b/include/drm/drm_client.h
@@ -160,6 +160,16 @@ struct drm_client_dev {
 	 */
 	struct list_head *lower_modes;
 
+	/**
+	 * @may_degrade:
+	 *
+	 * Set by drm_client_modeset_probe() for atomic drivers. Until a commit
+	 * after the probe gets a definite answer, i.e. the driver accepts an
+	 * active configuration or rejects every step down, a rejected commit
+	 * steps outputs down. Protected by @modeset_mutex.
+	 */
+	bool may_degrade;
+
 	/**
 	 * @suspended:
 	 *
-- 
2.34.1

