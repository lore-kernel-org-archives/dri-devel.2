Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FF7606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTtD50mb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C689F10F8E3;
	Tue, 29 Dec 2026 20:36:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1629010F8DB;
 Tue, 29 Dec 2026 20:36:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A440618AB;
 Tue, 29 Dec 2026 20:36:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798576593;
 b=ufN/ubSK4WMZ4QuQrpbQlbOOAfXWprNJ+GxSkKMjcz4J7APeqiGuxAoyz6MiTwVfd0eX
 Mav6AhwIgct62EzoKbjxN26kh6v1XqgKunoKW7DvhKGPBD+Qd0JX08+bXZ0NSA404TCzX
 3qcbrKlWw2r6SXoRJ5KCeHVsdFTN2YCoCthM8CFUXYKGz8Z5tzcoOBIpq991DMCtk9tmD
 v3iLW+vWELiXgMjVCnnqB1XCzXCCIN0ctneaUh6BHmpz4Sp9uUKgQVshFGDOUHimsn0UA
 gmh4EhjKFEomMHJVU/Oksjj1PSrUPTyQMHhoBXffnlRkdpVUieFu51dOp0t+oTtCEdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798576593;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=e74UOqFFKKGkb1a9mVvSYe/rw8SOh36ADOzYtWg6FwE=;
 b=SGNfAeBySNtxxWxp9NiyG/j6ESFHQu6CkJ9QjcRWCqsfB8epR2E38Ej7mwB4mQy/qybF
 b/AA6L/dQb5bLTLqOYPAbjDFk+rMCZLVXHzx5KISyU+aaDoJklZznp0o6oc8cGPKyQhXn
 07fmMIOcLSGtN/rcAL/LtNh/ICv8t8eaAWiJ+HqJpTs1u1XtbvOEAvnfKMKOyltFLDnxy
 zSaXy8buq+rK9+8FvK5BRCLPq/JkQBZ7kNZVCd6z/cfQMyp+tVrZlaeD8DujmxVBpOW/A
 If7kExeACI6LUonqjsmBFLicd17fzJkP3yTWceaZ+OAafBKUqK8P18UFE5v/z5YTVug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8A4B31F000DE;
 Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576593;
 bh=e74UOqFFKKGkb1a9mVvSYe/rw8SOh36ADOzYtWg6FwE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=oTtD50mb0bXWsX1oG1R1+gPDWVlkRDQLIQbNNDrIaqVO5HYH+H9OpXD9s1DV9MKcX
 XDh/UAACHAo3vzcvBtlEMGxeC+qdyc6FnVyb1scYDB8t1S1ZC6lMTKP+b6jz2t8vwm
 PV5nH0FhudzkuN4zSrUucFrlwBslPanaIR7Av2nKFisg8dX5RZhbhbEyAb/Aj1B2SB
 3O6gruYQYg23T/lguWU3xWVaQEBJngmZ4kiHnMrox8vaENT8lXl6QbA11+loPj2Ljn
 feLf9D667bdGV0wwMRKxEYotpEJCQvQWXssgPDK/tw5JiwhyWzCq0bkULjphujXwrO
 6hJZm0TeYifzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 122ED588BE;
 Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:36:29 -0600
Subject: [PATCH v2 4/6] drm/nouveau/dp: restart lost links with a modeset
 on GSP-RM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-relink-v2-4-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576588; l=9143;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=JynHY72DUgVSSacL4yY9QLyRzmbqzXTE+8VdKVNCmFA=;
 b=oHCl+KJ5u13SghSnO1GMjeIoppXr44X04dZkEPcDrlghb4tNfkeQi/gzY/+mbKBFb4D4hwech
 uuopYcS2MZVAgqoNk6IKjQHVRQ8OGRWyUsuDQS3EdwN5pqfKJBWtB8G
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Content-Transfer-Encoding: 7bit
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
Reply-To: linuxdev844@thelittleman.net
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David R. Hedges" <linuxdev844@thelittleman.net>

When a sink reports through IRQ_HPD that its link has lost lock,
nouveau_dp_link_check() retrains the link in place while the stream
keeps running.  Without GSP-RM, nvkm_dp_train() has a path for that
which leaves the source configuration alone.  On GSP-RM,
r535_dp_train() ignores its retrain argument and issues the same
NV0073_CTRL_CMD_DP_CTRL as for a new link.  NVIDIA's own DisplayPort
library never retrains an active link like that: it puts the SOR into
flush mode, retrains, configures the stream again and takes the SOR
out of flush mode, and warns that skipping part of that sequence can
hang the display engine.

That holds on a GA102 with GSP-RM 570.144.  After an experimental
patch retrained an active 4 x HBR2 link in place, the picture came
back with horizontal artefacts, and the next modeset, a refresh rate
change, never completed: "core notifier timeout", after which GSP
stopped answering RPCs.

nouveau doesn't implement flush mode, so on GSP-RM restart the pipe
with a full modeset of the CRTC driving the connector instead, using
drm_atomic_helper_reset_crtc().  That trains the link, configures the
stream and attaches the SOR in the same order as any other modeset,
which is also how i915 retrains a link.  The HPD worker does this after
dropping mode_config.mutex, so that probing isn't held up while it
runs.  If the sink now advertises less than the mode needs, the
modeset fails atomic check, and the connector's link-status is set to
BAD and a hotplug event sent, as when a DPMS on finds the same.
Link-status is set while the connection mutex is still held, so that
userspace can't see the HPD worker's own hotplug event first.

The link check is only reached once the connector's DP encoder has
been cached, which on nv50+ it currently never is, so this has no
effect until the next patch.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 78 ++++++++++++++++++++++++++++++-
 drivers/gpu/drm/nouveau/nouveau_dp.c      | 21 +++++++--
 drivers/gpu/drm/nouveau/nouveau_encoder.h |  2 +-
 3 files changed, 95 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index bcafecbe4e3c..ae4f1dfe6380 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -418,6 +418,66 @@ nouveau_display_hpd_resume(struct nouveau_drm *drm)
 	schedule_work(&drm->hpd_work);
 }
 
+/* Restart the pipe driving @connector with a full modeset, so that its link is
+ * trained again along with everything else.
+ */
+static void
+nouveau_display_relink(struct drm_connector *connector)
+{
+	struct drm_device *dev = connector->dev;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_crtc *crtc;
+	bool link_bad = false;
+	int ret;
+
+	drm_modeset_acquire_init(&ctx, 0);
+retry:
+	ret = drm_modeset_lock(&dev->mode_config.connection_mutex, &ctx);
+	if (ret)
+		goto out;
+
+	crtc = connector->state->crtc;
+	if (!crtc)
+		goto out;
+
+	ret = drm_modeset_lock(&crtc->mutex, &ctx);
+	if (ret)
+		goto out;
+
+	if (crtc->state->active) {
+		drm_dbg_kms(dev, "[CONNECTOR:%d:%s] restarting link\n",
+			    connector->base.id, connector->name);
+		ret = drm_atomic_helper_reset_crtc(crtc, &ctx);
+
+		/* The sink may now advertise less than the mode needs.  Mark
+		 * the link bad while holding the connection mutex, as
+		 * drm_connector_set_link_status_property() would, so that it's
+		 * done before any hotplug event goes out.
+		 */
+		if (ret == -EINVAL) {
+			connector->state->link_status = DRM_LINK_STATUS_BAD;
+			link_bad = true;
+		}
+	}
+out:
+	if (ret == -EDEADLK) {
+		drm_modeset_backoff(&ctx);
+		goto retry;
+	}
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+
+	if (link_bad) {
+		drm_dbg_kms(dev, "[CONNECTOR:%d:%s] link-status bad\n",
+			    connector->base.id, connector->name);
+		drm_kms_helper_connector_hotplug_event(connector);
+	} else if (ret) {
+		NV_ERROR(nouveau_drm(dev), "%s: failed to restart link: %d\n",
+			 connector->name, ret);
+	}
+}
+
 static void
 nouveau_display_hpd_work(struct work_struct *work)
 {
@@ -425,7 +485,7 @@ nouveau_display_hpd_work(struct work_struct *work)
 	struct drm_device *dev = drm->dev;
 	struct drm_connector *connector;
 	struct drm_connector_list_iter conn_iter;
-	u32 pending;
+	u32 pending, relink = 0;
 	int changed = 0;
 	struct drm_connector *first_changed_connector = NULL;
 
@@ -447,6 +507,7 @@ nouveau_display_hpd_work(struct work_struct *work)
 		struct nouveau_connector *nv_connector = nouveau_connector(connector);
 		enum drm_connector_status old_status = connector->status;
 		u64 bits, old_epoch_counter = connector->epoch_counter;
+		bool modeset = false;
 
 		if (!(pending & drm_connector_mask(connector)))
 			continue;
@@ -468,11 +529,14 @@ nouveau_display_hpd_work(struct work_struct *work)
 		 */
 		if ((bits & NVIF_CONN_EVENT_V0_IRQ) &&
 		    !(bits & (NVIF_CONN_EVENT_V0_PLUG | NVIF_CONN_EVENT_V0_UNPLUG))) {
-			if (nouveau_dp_link_check(nv_connector))
+			if (nouveau_dp_link_check(nv_connector, &modeset))
 				continue;
 		}
 
 		connector->status = drm_helper_probe_detect(connector, NULL, false);
+		if (modeset && connector->status == connector_status_connected)
+			relink |= drm_connector_mask(connector);
+
 		if (old_epoch_counter == connector->epoch_counter)
 			continue;
 
@@ -492,6 +556,16 @@ nouveau_display_hpd_work(struct work_struct *work)
 	drm_connector_list_iter_end(&conn_iter);
 	mutex_unlock(&dev->mode_config.mutex);
 
+	/* A restart is a full modeset, so don't hold up probing while it runs. */
+	if (relink) {
+		drm_connector_list_iter_begin(dev, &conn_iter);
+		nouveau_for_each_non_mst_connector_iter(connector, &conn_iter) {
+			if (relink & drm_connector_mask(connector))
+				nouveau_display_relink(connector);
+		}
+		drm_connector_list_iter_end(&conn_iter);
+	}
+
 	if (changed == 1)
 		drm_kms_helper_connector_hotplug_event(first_changed_connector);
 	else if (changed > 0)
diff --git a/drivers/gpu/drm/nouveau/nouveau_dp.c b/drivers/gpu/drm/nouveau/nouveau_dp.c
index 96a3ef5c82b5..71d1d15812b6 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dp.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dp.c
@@ -31,6 +31,8 @@
 
 #include <nvif/if0011.h>
 
+#include <subdev/gsp.h>
+
 MODULE_PARM_DESC(mst, "Enable DisplayPort multi-stream (default: enabled)");
 static int nouveau_mst = 1;
 module_param_named(mst, nouveau_mst, int, 0400);
@@ -453,7 +455,7 @@ nouveau_dp_train(struct nouveau_encoder *outp, bool mst, u32 khz, u8 bpc)
 }
 
 static bool
-nouveau_dp_link_check_locked(struct nouveau_encoder *outp)
+nouveau_dp_link_check_locked(struct nouveau_encoder *outp, bool *modeset)
 {
 	u8 link_status[DP_LINK_STATUS_SIZE];
 
@@ -466,11 +468,24 @@ nouveau_dp_link_check_locked(struct nouveau_encoder *outp)
 	if (drm_dp_channel_eq_ok(link_status, outp->dp.lt.nr))
 		return true;
 
+	/* NVIDIA's own DisplayPort library only retrains an active link with
+	 * the SOR in flush mode, which we don't implement, and retraining it
+	 * without that on GSP-RM can hang the display engine.  Leave the link
+	 * to be restarted with a modeset instead.
+	 */
+	if (nvkm_gsp_rm(nvxx_device(nouveau_drm(outp->base.base.dev))->gsp)) {
+		*modeset = true;
+		return false;
+	}
+
 	return nouveau_dp_train_link(outp, true);
 }
 
+/* Returns false if the link has been lost, setting *modeset if it has to be
+ * restarted with a modeset rather than having been retrained here.
+ */
 bool
-nouveau_dp_link_check(struct nouveau_connector *nv_connector)
+nouveau_dp_link_check(struct nouveau_connector *nv_connector, bool *modeset)
 {
 	struct nouveau_encoder *outp = nv_connector->dp_encoder;
 	bool link_ok = true;
@@ -478,7 +493,7 @@ nouveau_dp_link_check(struct nouveau_connector *nv_connector)
 	if (outp) {
 		mutex_lock(&outp->dp.hpd_irq_lock);
 		if (outp->dp.lt.nr)
-			link_ok = nouveau_dp_link_check_locked(outp);
+			link_ok = nouveau_dp_link_check_locked(outp, modeset);
 		mutex_unlock(&outp->dp.hpd_irq_lock);
 	}
 
diff --git a/drivers/gpu/drm/nouveau/nouveau_encoder.h b/drivers/gpu/drm/nouveau/nouveau_encoder.h
index 9366678e7d05..1639b7e41c1d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_encoder.h
+++ b/drivers/gpu/drm/nouveau/nouveau_encoder.h
@@ -158,7 +158,7 @@ enum nouveau_dp_status {
 int nouveau_dp_detect(struct nouveau_connector *, struct nouveau_encoder *);
 int nouveau_dp_train(struct nouveau_encoder *outp, bool mst, u32 khz, u8 bpc);
 void nouveau_dp_power_down(struct nouveau_encoder *);
-bool nouveau_dp_link_check(struct nouveau_connector *);
+bool nouveau_dp_link_check(struct nouveau_connector *nv_connector, bool *modeset);
 void nouveau_dp_irq(struct work_struct *);
 enum drm_mode_status nv50_dp_mode_valid(struct nouveau_encoder *,
 					const struct drm_display_mode *,

-- 
2.55.0


