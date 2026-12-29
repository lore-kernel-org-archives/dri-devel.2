Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1FF606A69D
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3Ym8hvr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E16D10F8A0;
	Tue, 29 Dec 2026 20:21:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D191110F8AB;
 Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B56E344684;
 Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798575666;
 b=fvsgFfHSTZpFnnrLtNgTR+W/Ummjz7IL3xowy3l9saMKjuLW+98Mu/nBZ2NQyW9HMcQE
 WFyLCpSR9De8rYaooiUNZHlQlu4wb+kyh0H78UXEYqLfuTBrO+Ws+zTqiitgr+Y0t/etC
 MF5KHPtrKZYZUFZAHqmjQbFwJqp0HQKIdXUuVmXwrj7Y+P2yu4JocETFumkyixQucDA7e
 9bzgVUOXwXGeaXfEfr7TnD+jS9t4zed4Nk8pq50InBTSBYHVMRJuZrcOnb/tIrrulN8MN
 3zBSbLkOwlLXLuzrSg35ojkVLbjMijViUGV9p3v991Vmx5/RNp3VuD5yWKR7TobM6Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798575666;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=H5XqMe4DE8NW/45O22BuOD+Xd4KVo9it6FezUS2tzSM=;
 b=ErhnRLT7L46PDIKVvANaloVevrsp+goUZ+Nt8BORhi6DCFxGzFCOMOYQaTtYpf+ge/3S
 UOI5dRtq94RIkTwko6wMiD32IhZFLO18T+82GapLqKPg3KcUTBIw6q7DSj06UJIRCyzoW
 jP/3BIy54pEA3PT4/5t61+KesvxFURwXHvcZQTGSkfVrDYxkIOIVhZek3ZbDCJ9IeOVtl
 8sXJk3Y9oLuUkUfOrsU6fwmL1bAbk38b3m40mXuGYXGZMGIpVJYUv+0tFeYCho4mhZYGr
 ZP81J2OrUKcy64CivV9Hw2XTeEpaZ8iWbUvEfk7vTD12QKlWZTRxbl8ahnxAeXYy+Eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BBEEE1F000DE;
 Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798575666;
 bh=H5XqMe4DE8NW/45O22BuOD+Xd4KVo9it6FezUS2tzSM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=m3Ym8hvrQm792607NBgeJ7Q9sUsPS7lmrkrRg1QivXw3K07qF1va2M5UkzLZAJd14
 kBWZ4m3csaJ/Alak8iGKq4yEj37FzYPEmNEn8Kn4z5YXD2ErSNMbdNg0RG/D+tX54I
 Uv/ER4DGOwHzPNdp3ZGZXVJtyZrbnjvqY56lrvFVwEVUPW0JCrgASijimZUOYKGK8B
 +fOrDQL8BmXz5EG/3ePYRpebO7YzKvvWR5ZmO5i5h5vi1qrE6GW8ZZegVPiIHLE8pd
 7hOPu4i5vpBfrJNYMSKwAPzBB5mug4dmGm3LJQQmZQt6YCmrjavk62lTMrl2P2Wnpm
 DjwNEjvDsNqig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3CE39588A0;
 Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:13 -0600
Subject: [PATCH v2 4/6] drm/nouveau/kms/nv50-: don't drive outputs at 0 bpc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-fixes-v2-4-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=3520;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=PRKZnnDeDSN5+8wRGRnsFHHifgTOcsiSHgH1e/zeIRU=;
 b=jYngnOvzHdkopa0Ng3uP0tRAKwVdK1X4H8W/HHKcNczZWJ2nA9CdagIYRHsE6MNpP1xFO5/hv
 ToqSnum408xD5liBToau66sZNItTXj8upGIDY9VnKFIaHXkvFOh9zkR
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

->detect() replaces the connector's EDID on every probe, which resets
display_info.bpc, and leaves it at 0 if the EDID doesn't give a colour
depth or couldn't be read.  A default is only filled back in by
nouveau_connector_detect_depth(), from ->get_modes(), so if userspace
commits a modeset after a probe from the HPD worker and before it next
fetches the mode list, nv50_outp_atomic_check() sets or.bpc to 0.

For DP, nouveau_dp_train() then computes a minimum link rate of 0, and
nv50_sor_dp_watermark_sst() computes 0 symbols per line and fires

  WARNING: drivers/gpu/drm/nouveau/dispnv50/disp.c:1678 at nv50_sor_dp_watermark_sst.isra.0+0x2ab/0x2c0 [nouveau]

This was seen on a GA102 right after "DDC responded, but no EDID for
DP-3" from the HPD worker, while replugging a DP monitor.

Fall back to the defaults nouveau_connector_detect_depth() starts from
when the connector doesn't provide a value: 6 bpc for eDP and LVDS
panels and 8 bpc for everything else.  On LVDS, 6 bpc leaves the choice
between 18 and 24 bits to the VBIOS straps, as 0 did.  Do the same in
nv50_msto_atomic_check(), which takes or.bpc from the MST connector the
same way.  Calling nouveau_connector_detect_depth() from ->detect()
instead isn't an option, as for LVDS it depends on the native mode that
->get_modes() sets up.

Fixes: ac2d9275f371 ("drm/nouveau/kms/nv50-: Store the bpc we're using in nv50_head_atom")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index 7634147c01ac..7d592f2b1886 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -402,6 +402,27 @@ nv50_outp_atomic_fix_depth(struct drm_encoder *encoder, struct drm_crtc_state *c
 	}
 }
 
+/* ->detect() replaces the EDID on every probe, which leaves display_info.bpc
+ * at 0 if the EDID doesn't give a colour depth, until ->get_modes() has
+ * nouveau_connector_detect_depth() fill in a default.  Fall back to the
+ * defaults it starts from.  On LVDS, 6 bpc leaves the choice between 18 and
+ * 24 bits to the VBIOS straps.
+ */
+static u8
+nv50_outp_bpc(struct drm_connector *connector)
+{
+	if (connector->display_info.bpc)
+		return connector->display_info.bpc;
+
+	switch (connector->connector_type) {
+	case DRM_MODE_CONNECTOR_eDP:
+	case DRM_MODE_CONNECTOR_LVDS:
+		return 6;
+	default:
+		return 8;
+	}
+}
+
 static int
 nv50_outp_atomic_check(struct drm_encoder *encoder,
 		       struct drm_crtc_state *crtc_state,
@@ -418,7 +439,7 @@ nv50_outp_atomic_check(struct drm_encoder *encoder,
 		return ret;
 
 	if (crtc_state->mode_changed || crtc_state->connectors_changed)
-		asyh->or.bpc = connector->display_info.bpc;
+		asyh->or.bpc = nv50_outp_bpc(connector);
 
 	/* We might have to reduce the bpc */
 	nv50_outp_atomic_fix_depth(encoder, crtc_state);
@@ -988,7 +1009,7 @@ nv50_msto_atomic_check(struct drm_encoder *encoder,
 	if (!state->duplicated) {
 		const int clock = crtc_state->adjusted_mode.clock;
 
-		asyh->or.bpc = connector->display_info.bpc;
+		asyh->or.bpc = nv50_outp_bpc(connector);
 		asyh->dp.pbn = drm_dp_calc_pbn_mode(clock, asyh->or.bpc * 3 << 4);
 	}
 

-- 
2.55.0


