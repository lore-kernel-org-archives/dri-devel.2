Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1021606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y3jtUYgQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 213D510E083;
	Thu,  3 Dec 2026 03:46:13 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A30110E713
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 03:46:07 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cd69954c755so10058244a12.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 19:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796269566; x=1796874366; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zdBgydxm8WyxJNEJwnCmVDFz1vPJsAVXGdEhJ33r2/c=;
 b=Y3jtUYgQBYDmbzprj4jyX1i5xUp/1pgjBxz5MEjnbt4/n8hbRTqa4TDcYm3OMoy/Sn
 MNJQh9C32rPvzonP/Ru7DRQZspmKupfH4Rq8i2CFVDKU8klGvKazPB1U11vXnDa/IFSV
 trUclcwOA/g1JyVHdGqRfcbAqLbkRG/v8S+GgF5fdEcU4+UxSt8tNhW9/9wKHJqqZn1Q
 wrQn8nbZ3oUeEZqgXH8PamQ7D/7atWmDxx4r53+NR7KDNEO/XVg82veyNReBvP2ltiWf
 YFGdEMKDdwYyioQ53Ms3samQakzUtzb6wg92o+1FhtLg5aHfq9N00FdVLKkiSBwwfmUW
 jPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796269566; x=1796874366;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zdBgydxm8WyxJNEJwnCmVDFz1vPJsAVXGdEhJ33r2/c=;
 b=Ew01PRY8DRZs0Iz8CwWLUNHDg+ciaoSS4J3OI0L3CRdSjq2WWYOmiPiNBICnwPKPFY
 i3k+XKsCaHJOkj6OftAdy8ud8wAPOXYIJ7O610x/QIc4coshTRasSIHI/pDR9WLViNrT
 65Q1oF8SSqVsjicWBHh8oOEuBpLCagVw+Yk/iV2gq+qxI5k7Ivpg1lAk16cwIa6UtCRK
 W53KFEzaQcA5zH+AjKK3PVc6myYhcMOaP7kTPheeSs2hrIbPj9BnK6hieMmABO5EszR/
 4fFBjlNdcdgx4fpH+Tq+p+W5tU3TBUktgyJ2O7gRDnCss3D0bEltP2miORfEc2Svkukw
 E3mg==
X-Gm-Message-State: APuU4Z9xEok9MBJE8z7XfoaxRyHOp7yto596FZJyGaG0i8kIXgWlwiwn
 gOgq02TJ73NYWysmuqLRjS0tsDFinEmJlhAopzI7xMtQMmvxKA6XfRRNB2XgrWRv5pMvPV81ZWN
 o65pOeBc=
X-Gm-Gg: AZFdTZfHxH6pwLGFMsuGMT9KZzAD7hqqJpUrHo4nG5iqaFI9vMj6bYhTAn69990o3/C
 a/tUax24toSgaCiFgcYdukxhVA3sfxHZ5y4zeault6DOwhTHau4+1szAQEpL3Xbanf32SEkE13p
 OSn2DKe9ojG1Cp9Kzo0DXljKGrlyw7DCr8m2/B4GqEVE3A5SwjOZPTdELXUc2mK06Vi95Gp7/do
 +XPvEJhI30VuUm0OnBUbvX5NMYCsU0TiT3ZNCiki/4CIIC0gAKOX9YCNaBkbCWlam5O3mKd/tRJ
 c/qNbHSwIAPfvcZZUqQOl9A5sV+eIb6/i7Jub0hQIV8Lsd1iRxCzuY0b3giqJD7lTx/UyWgf/fw
 3v6CYlSNENWj61b9qk2zbxPm+3JwTYZHRryveEcGHnWU365CopJgc28uEdURQu6kWE1o5ahYVaM
 eoJKD0As6TA7P05bTdmo/82N+QSOnWpyOJ7D1tCcXSt13QvTaQKEy0yypi830RXpLgftFVWcub6
 HKpvl6SQyUGgJnKwoC344u7xJtzCtdAZaq7MVzeqml5wzUN5Fw9p9m08LcRXTkg/wxEDU1dq5g6
 7OlEtLsz2qegqENBdr5m9m1FCKS15BbmNCGvlgmewtNXi/1PgWYJFpTBkCxHKIU=
X-Received: by 2002:a17:90b:2651:b0:3ab:c80:9370 with SMTP id
 98e67ed59e1d1-3b4dd2defcbmr19595502a91.20.1796269566455; 
 Wed, 02 Dec 2026 19:46:06 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b828ab9sm25713721a91.2.2026.12.02.19.46.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 19:46:06 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: dri-devel@lists.freedesktop.org
Cc: dri-misc@lists.freedesktop.org,
 Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v2] drm/edid: prefer highest refresh mode within native
 resolution on eDP
Date: Thu,  3 Dec 2026 11:46:01 +0800
Message-Id: <20261203034601.675116-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
refresh rate among the detailed timings that share the resolution of the
original preferred mode, for eDP connectors. This keeps the native
resolution selected by the EDID untouched, and only resolves which refresh
rate within that resolution is reported as preferred. The mode ordering
and the panel fixed-mode anchor userspace sees then match the panel's
capability.

Only detailed modes are considered. Inferred, CVT, standard timing and
DisplayID modes are not derived from the panel's own timing descriptors,
so they can never replace the panel timing as preferred. If the EDID does
not mark any mode preferred there is nothing to re-point and the mode list
is left untouched.

This mirrors what vendors ship as an EDID override for such panels, but
handles it generically in the kernel so panels cannot regress on a
factory EDID update.

Tested on eDP panels that report a 60Hz preferred timing while also
supporting 120Hz at the same native resolution, and on panels that already
report 120Hz as preferred: userspace reports the 120Hz mode as preferred
in both cases.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
Changes in v2:
 - Only modes that carry DRM_MODE_TYPE_DRIVER are considered, both when
   selecting the candidate and when clearing the flag, so inferred, CVT,
   standard timing and DisplayID modes can never replace the panel timing.
 - Return early when the EDID marks no mode preferred instead of falling
   back to the first mode in the list and forcing PREFERRED onto it.
 - Scan the whole mode list for the preferred mode instead of breaking out
   on the first hit, so mode lists with several PREFERRED bits converge.
 - Clear the old PREFERRED bit only after a different candidate has been
   confirmed, leaving the mode list untouched when the highest refresh mode
   is already the preferred one.
 drivers/gpu/drm/drm_edid.c | 76 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..13c5a4d099b0 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -3076,6 +3076,79 @@ static void edid_fixup_preferred(struct drm_connector *connector)
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 }
 
+/* Only modes parsed from detailed timings describe the panel itself. */
+static bool is_detailed_mode(const struct drm_display_mode *mode)
+{
+	return mode->type & DRM_MODE_TYPE_DRIVER;
+}
+
+/*
+ * Walk the mode list for connector and re-point the preferred status to the
+ * mode with the highest vertical refresh rate among the detailed modes that
+ * share the resolution of the current preferred mode.
+ *
+ * Only detailed timings are considered: inferred, CVT and standard timing
+ * modes are not derived from the panel's own timing descriptors and must not
+ * replace it as preferred.
+ */
+static void edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode = NULL;
+	struct drm_display_mode *candidate_mode = NULL;
+	int hdisplay, vdisplay;
+
+	/* Nothing to do if the EDID does not mark any mode preferred. */
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
+		}
+	}
+
+	if (!preferred_mode)
+		return;
+
+	if (!is_detailed_mode(preferred_mode))
+		return;
+
+	/* The preferred mode defines the native resolution. */
+	hdisplay = preferred_mode->hdisplay;
+	vdisplay = preferred_mode->vdisplay;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (!is_detailed_mode(cur_mode))
+			continue;
+
+		if (cur_mode->hdisplay != hdisplay ||
+		    cur_mode->vdisplay != vdisplay)
+			continue;
+
+		if (!candidate_mode ||
+		    drm_mode_vrefresh(cur_mode) > drm_mode_vrefresh(candidate_mode))
+			candidate_mode = cur_mode;
+	}
+
+	if (!candidate_mode || candidate_mode == preferred_mode)
+		return;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (!is_detailed_mode(cur_mode))
+			continue;
+
+		if (cur_mode->hdisplay != hdisplay ||
+		    cur_mode->vdisplay != vdisplay)
+			continue;
+
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+	}
+
+	candidate_mode->type |= DRM_MODE_TYPE_PREFERRED;
+
+	drm_dbg_kms(connector->dev, "[CONNECTOR:%d:%s] preferred mode: "
+		    DRM_MODE_FMT "\n", connector->base.id, connector->name,
+		    DRM_MODE_ARG(candidate_mode));
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7242,6 +7315,9 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	    drm_edid_has_internal_quirk(connector, EDID_QUIRK_PREFER_LARGE_75))
 		edid_fixup_preferred(connector);
 
+	if (connector->connector_type == DRM_MODE_CONNECTOR_eDP)
+		edid_fixup_preferred_max_vrefresh(connector);
+
 	return num_modes;
 }
 
