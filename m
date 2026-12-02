Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD5B606A68B
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ju2VRXKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D47E10E161;
	Wed,  2 Dec 2026 12:02:12 +0000 (UTC)
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com
 [209.85.215.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2996810E161
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:02:06 +0000 (UTC)
Received: by mail-pg1-f182.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso5449615a12.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 04:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796212926; x=1796817726; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BHqR9BEIVwwHccRp2eVTohk7UqTmMflgaYwny2fotbQ=;
 b=Ju2VRXKIQeqmny7A2Bc+hN20hS3xMTcngUNqgvFa3xaa5yPT0BhJStWOUgo+82/73V
 +i5uway6mLavELCW56gVQ71eE94MeCW+n+NTjUZJI2Zf5eC3ushn8llDbuMW+PFqhC89
 XehUIhpvUMX1qLPDRO+eUKOo7xVnOoMaFxkUXi/rPEpGx3HWLp2NP7mx9HFIUAOr8PxL
 L27A+PEhcN+QC7KK4nkf2oAu/euL0lcaMBIPyrNixpcmJoM2KJvWGCRsUQZcL8+hM2Fc
 YTYGU7f2N0gN5ez3IAmF9pl0i0gMql/BfUbB+wuKRLlkLdBtvTZKkhjA+Zrmr8qBuKVS
 x0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212926; x=1796817726;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BHqR9BEIVwwHccRp2eVTohk7UqTmMflgaYwny2fotbQ=;
 b=iswzqJisQ5M/6jmTsXpK7h6YHw6PqZlpjQ4as5G8e+uvSbCXzCBhmL/tx7VUo1qGPr
 vHcx70Y+xaN8Pr5Hg3igUJydwl7FQ5jRJxWJ8FOdAWZaK+6Xc3O1lTfGt+FyeoV+0PRV
 778KggiPDP73LHW8uOzFclQ8B/6XYL6kPGi54nfGcioq8lK1OGeB/7cex1PZQBlXeEUu
 I71QLfqL0c7HQlXCMKgyZ0xcgdXilUsQs1+7FseXqbNclnHMKgmH/t4sljimXwDDaNht
 Y2Qm3mFlW0PpEsCScqyPxbz0vv6HCbHnyK3SVEcb9DzSTAYfGgJNa3d6ehQX16ZyRIW1
 YYTQ==
X-Gm-Message-State: APuU4Z9QzNhOk+Qfhp4RVlPPiWOVCboPxVBYSWqQsiEGyOl8VvMqDOVk
 R9c7Ayu6kePBA0zJCEmvYwLb0TZch6rbWhx4oWZvyr1bddfEE+oLqClVQVDvZn0ZHA4k3Nev5gh
 9UUUwDcM=
X-Gm-Gg: AZFdTZdUpEMpKVvZ8KOKmQUUnbsu/5ozZofQIGr4r9c52E39nMizpI06Kfmu/hFHjDD
 hQXnhEaj6nRBEnolEIUb4TdGYFIzOQ/aKXYFGg4vlnXEgqwF06pT+LsFhoM++ace+n8emxd/W33
 Llsl/WGEoyygVqMkvvTuuR1H9mxRafBIkmThcWEw1vR6YwfDLfqRcwYNiyoMHARcUcqtcpC4DpY
 VzHrjZe2gFH7F5Z5J7LDoAM+ySrZlFvKbG305Es1M6B74Pm9rk3n0609Yu7wtvAvu3lFwUjZmGO
 DF4dFMYgnouQbDQexexKM2Sxp3aKlcwjSZBTMGw35xCqwa1pIOOO6wdF3kphRqOBgLQ7Pn/+vqr
 8aVcYUzMzCrAV7Kj3HBmsI0Onaq/T/JG326gWCN6cQ+GJuadrJU+K8bZA7Q6CUieIu6ZJY8ItSc
 0b4A0Ph8g+YYJeAriaH54aRorVWVWM9cmzveNHlQZ/87em45XNWzsqPbnc/y0W70eo0YsADwNmH
 ClPLyPBL5SRC71Pf3DWXiaaEMxePLvF8CoDHHOXgwmSHpWPiNR2CL3jLOVOIWvLmt+tsTNM5Vqg
 CPJNYFXjSoykearscn+uZrFktzbBe8QN5825W2V3/vsCnlgnRE5xWt7iTT60ogI=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:92b2:2e74 with SMTP id
 98e67ed59e1d1-3b41c994355mr35866747a91.62.1796212925361; 
 Wed, 02 Dec 2026 04:02:05 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm3328981a91.15.2026.12.02.04.02.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:02:04 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org,
 Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH] drm/edid: prefer highest refresh mode within native
 resolution on eDP
Date: Wed,  2 Dec 2026 20:01:53 +0800
Message-Id: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

Some eDP panels advertise the same native resolution at multiple refresh
rates, but mark the lowest refresh rate (typically 60Hz) as the preferred
mode in their EDID. The panel is capable of multi-refresh-rate operation
and is meant to be driven at its highest refresh rate by default, so the
kernel hands userspace a preferred mode below the panel capability. The
compositor then picks a non-preferred mode, or keeps the panel at its
lowest refresh rate until userspace makes an explicit choice.

Re-point DRM_MODE_TYPE_PREFERRED to the mode with the highest vertical
refresh rate among the modes sharing the resolution of the original
preferred mode, for eDP connectors. This keeps the native resolution
selected by the EDID untouched, and only resolves which refresh rate
within that resolution is reported as preferred. The mode ordering and
the panel fixed-mode anchor userspace sees then match the panel's
capability.

This mirrors what vendors ship as an EDID override for such panels, but
handles it generically in the kernel so panels cannot regress on a
factory EDID update.

Tested on eDP panels that report a 60Hz preferred timing while also
supporting 120Hz at the same native resolution: userspace now reports
the 120Hz mode as preferred.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 50 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..e8a6bdc00e32 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -3076,6 +3076,53 @@ static void edid_fixup_preferred(struct drm_connector *connector)
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 }
 
+/*
+ * Walk the mode list for connector and re-point the preferred status to the
+ * mode with the highest vertical refresh rate among the modes that share the
+ * resolution of the current preferred mode.
+ */
+static void edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode;
+	int hdisplay, vdisplay;
+
+	if (list_empty(&connector->probed_modes))
+		return;
+
+	preferred_mode = list_first_entry(&connector->probed_modes,
+					  struct drm_display_mode, head);
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
+		}
+	}
+
+	hdisplay = preferred_mode->hdisplay;
+	vdisplay = preferred_mode->vdisplay;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->hdisplay != hdisplay || cur_mode->vdisplay != vdisplay)
+			continue;
+
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+	}
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->hdisplay != hdisplay || cur_mode->vdisplay != vdisplay)
+			continue;
+
+		if (drm_mode_vrefresh(cur_mode) > drm_mode_vrefresh(preferred_mode))
+			preferred_mode = cur_mode;
+	}
+
+	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
+
+	drm_dbg_kms(connector->dev, "[CONNECTOR:%d:%s] preferred mode: "
+		    DRM_MODE_FMT "\n", connector->base.id, connector->name,
+		    DRM_MODE_ARG(preferred_mode));
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7242,6 +7289,9 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	    drm_edid_has_internal_quirk(connector, EDID_QUIRK_PREFER_LARGE_75))
 		edid_fixup_preferred(connector);
 
+	if (connector->connector_type == DRM_MODE_CONNECTOR_eDP)
+		edid_fixup_preferred_max_vrefresh(connector);
+
 	return num_modes;
 }
 
-- 
2.34.1

