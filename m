Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54667606A324
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2wVM5m8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A254B10E8B1;
	Fri, 25 Dec 2026 23:30:01 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9130E10E88D
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:29:48 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so23504145e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241387; x=1798846187; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UrAUxACZCkE2k0ZDTGYTQrYYeCqgBb/6Dplvl7oWGps=;
 b=W2wVM5m8lmNxDaThkUX3E9beiDqD/GLkcOM2mq355xL9RgemiKtybQ6fjE5ORr5swg
 i6qQowNz5YxEMPke1Nxwz2oo8mPCM6ehR4h89hGU63fVLHUAPUb8DmRLAaWjEBa8gfrI
 WLW4LQuYLbtZSmLsIhYbDbXQFNQmsojqToNlqKn4MVRcNUJvGXvXEljQbe88keKZI6dM
 raQ9+N9qZbYsAT0sZvhVcSDbhwIQprWpB2LbGyunxuWFl4k1plLcEhuB5GhbrF/IPkng
 rSPHeRvAtpsPZMgr2afsI3PEzH0VVOrp5cHO5Roc7ftNJnqlOEYZMnkgfhAPqfxOZjGp
 yfBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241387; x=1798846187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UrAUxACZCkE2k0ZDTGYTQrYYeCqgBb/6Dplvl7oWGps=;
 b=P3kfDhFoc2U0whcZxEZhn6mGyjKRS0bsvMC1JMyvXxL6ozi0kmeGKm36Vn9u+6IAQs
 PPk/h274nNgGs4/ICb7/DQ7dDBAPvlO7qda5UEDqfZW/EG9dTokkrJnJ465kBPBKtMW4
 hPEM3D6M5Fv1RbGzSECBqAUN4egCwlumpxCquyuCwTY385KPWww7rsVk2KaB36QU6kwD
 0cLz3iq1dFDNUv20gpoOPjn92mKeC0mwGcbnsNUz6UyNdcVZ72ADsSUetqlf0NM8CW9J
 /bPWMIzsGlE01qyyUUJ1e27LkawaN5KnKBb9RqZR5nmYmzsuByI7L5VJEeKDW88cUY9T
 4ejw==
X-Forwarded-Encrypted: i=1;
 AL+hErEdiGhzRg6SlaNEms94pfpWBGnO61KpZdgdHlbGp5y8M+n49iCo+UTfRNASbOwsYXFwh1B/uebr9rE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECuZfIAU9xdCYTeifN9RCDge4Csb2Fqp6vt4uOmjTX0nUTYecN
 nyXk8xw+aOpzB2f9MEQBS9xQ/O7RoSNfo50u4Tzaa7IM1x+Md9aXCapRi75Z
X-Gm-Gg: AZFdTZccUv+8cOtFW6O6qQdD77hh/dLHDTjuIcAEUCv1Cpo0USQv5VK2Qsy3hruZ9km
 fRN+c+1yXcdgNsls65Sbdz9/g6MYwAZVdCF54CHHcka69KLzL5jBx9bKV2O/89hO15fBmqJWxXn
 2uqcufYn5ocXhVDpr8lBSuACw4ZN4gdZUFo+zovUGQtorEARTPRjlOtok/Jy6xM1QNI6ppesIsN
 8uF+JoE4OSSRH3bI029sdEHmK4T2Rx8j6w7Jb4bJqsgmfAFnPtyi7OrfVAU2BFt3Dn+uxT1tqYE
 PwTiZfORI+UlA5nBlhFCShlqXHGERHiA9GKWhQ4Dr1FQ6RTanBEmvgN/0q+KcJTFw7a6BFTqHtf
 p1oSpNDThf1HQpihuOPQ7HjRU7VLOe+E0mX2vGLVejeKyYplO4lQGSKv67Be/NRDUtWyqp8gsbh
 Ng04ST8SswNhLP2hDpxy5MBlVdAQmrcvmUnO1pv6pK6/WJxItDizY+FC4o8j78/5E3SjYPyt+nE
 hfpIbcUZiPNvFVJkeT0uYiAuR0QYYnCUKo/C4WAA8MGYq25i2iXJYnEBYxe1U+5j4i8AjPXAGT1
 7SaJxeAxjgOQFUsBQroba/9Ym5JNgfBKH9Xw2uhqtMJMqGd5RnBNKKLluF2Afq1E7ymhUIGuiG9
 g60G88/K/+ngX9dCHow==
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id
 5b1f17b1804b1-4bdcf8d9d75mr229136915e9.26.1798241386889; 
 Fri, 25 Dec 2026 15:29:46 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:45 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Stephen Boyd <swboyd@chromium.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 1/6] drm/msm/dp: track DP_SINK_COUNT capability and sync
 prev_sink_count
Date: Sat, 26 Dec 2026 00:29:31 +0100
Message-ID: <20261225232936.23323-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_dp_panel_read_link_caps() only reads DP_SINK_COUNT on branch devices
and ignores AUX errors or non-zero sink counts, while
msm_dp_link_parse_sink_status_field() unconditionally reads
DP_SINK_COUNT on every sink.

On SST monitors that do not implement DP_SINK_COUNT and return 0 at
DPCD 0x200, sink_count stays 0 on plug or flips between 1 and 0 on
subsequent IRQ_HPD events. That causes msm_dp_display_prepare_link() to
fail with -ENOTCONN and msm_dp_link_process_ds_port_status_change() to
mistake link-maintenance pulses for downstream port status changes.

Record drm_dp_read_sink_count_cap() in link->has_sink_count during
msm_dp_panel_read_link_caps(), default sinks without DP_SINK_COUNT
support to sink_count = 1, keep sink_count and prev_sink_count in sync
via msm_dp_link_set_sink_count(), and reset both on unplug or failed
plug bring-up.

Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets")
Fixes: b7ba5db9c863 ("drm/msm/dp: Use drm_dp_read_sink_count() helper")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 11 +++++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    | 26 +++++++++++++++++++++-----
 drivers/gpu/drm/msm/dp/dp_link.h    |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c   | 19 +++++++++++++++----
 4 files changed, 47 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index f0b8170bf17b..9925eae78ebe 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -292,8 +292,10 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (!drm_edid) {
 		DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+			rc = -ETIMEDOUT;
+			goto end;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -318,6 +320,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
 end:
+	if (rc)
+		msm_dp_link_set_sink_count(dp->link, 0);
 	drm_edid_free(drm_edid);
 	return rc;
 }
@@ -493,6 +497,9 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	if (dp->link->sink_count == 0)
 		msm_dp_display_host_phy_exit(dp);
 
+	dp->link->has_sink_count = false;
+	msm_dp_link_set_sink_count(dp->link, 0);
+
 	/*
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
diff --git a/drivers/gpu/drm/msm/dp/dp_link.c b/drivers/gpu/drm/msm/dp/dp_link.c
index d5b3d6c526e6..e4054931e8fa 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.c
+++ b/drivers/gpu/drm/msm/dp/dp_link.c
@@ -720,12 +720,16 @@ static int msm_dp_link_parse_sink_status_field(struct msm_dp_link_private *link)
 	int ret;
 
 	link->prev_sink_count = link->msm_dp_link.sink_count;
-	ret = drm_dp_read_sink_count(link->aux);
-	if (ret < 0) {
-		DRM_ERROR("DP parse sink count failed\n");
-		return ret;
+	if (link->msm_dp_link.has_sink_count) {
+		ret = drm_dp_read_sink_count(link->aux);
+		if (ret < 0) {
+			DRM_ERROR("DP parse sink count failed\n");
+			return ret;
+		}
+		link->msm_dp_link.sink_count = ret;
+	} else {
+		link->msm_dp_link.sink_count = 1;
 	}
-	link->msm_dp_link.sink_count = ret;
 
 	ret = drm_dp_dpcd_read_link_status(link->aux,
 					   link->link_status);
@@ -1358,3 +1362,15 @@ struct msm_dp_link *msm_dp_link_get(struct device *dev, struct drm_dp_aux *aux)
 
 	return msm_dp_link;
 }
+
+void msm_dp_link_set_sink_count(struct msm_dp_link *msm_dp_link, u8 sink_count)
+{
+	struct msm_dp_link_private *link;
+
+	if (!msm_dp_link)
+		return;
+
+	link = container_of(msm_dp_link, struct msm_dp_link_private, msm_dp_link);
+	msm_dp_link->sink_count = sink_count;
+	link->prev_sink_count = sink_count;
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 8fcd47e39baf..06c846923ab2 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -72,6 +72,7 @@ struct msm_dp_link {
 	u32 test_response;
 
 	u8 sink_count;
+	bool has_sink_count;
 	struct msm_dp_link_test_video test_video;
 	struct msm_dp_link_test_audio test_audio;
 	struct msm_dp_link_phy_params phy_params;
@@ -113,6 +114,7 @@ static inline u32 msm_dp_link_bit_depth_to_bpp(u32 tbd)
 
 void msm_dp_link_reset_phy_params_vx_px(struct msm_dp_link *msm_dp_link);
 void msm_dp_link_apply_test_link_params(struct msm_dp_link *msm_dp_link);
+void msm_dp_link_set_sink_count(struct msm_dp_link *msm_dp_link, u8 sink_count);
 u32 msm_dp_link_get_test_bits_depth(struct msm_dp_link *msm_dp_link, u32 bpp);
 int msm_dp_link_process_request(struct msm_dp_link *msm_dp_link);
 int msm_dp_link_get_colorimetry_config(struct msm_dp_link *msm_dp_link);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index fb494efa7c7f..981635a583da 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -332,6 +332,7 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 {
 	int rc, bw_code;
 	int count;
+	struct drm_dp_desc desc;
 	struct msm_dp_panel_private *panel;
 
 	if (!msm_dp_panel || !connector) {
@@ -356,12 +357,22 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
-	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
+	rc = drm_dp_read_desc(panel->aux, &desc, drm_dp_is_branch(msm_dp_panel->dpcd));
+	if (rc)
+		return rc;
+
+	panel->link->has_sink_count =
+		drm_dp_read_sink_count_cap(connector, msm_dp_panel->dpcd, &desc);
+
+	if (panel->link->has_sink_count) {
 		count = drm_dp_read_sink_count(panel->aux);
-		if (!count) {
-			panel->link->sink_count = 0;
-			return -ENOTCONN;
+		if (count <= 0) {
+			msm_dp_link_set_sink_count(panel->link, 0);
+			return count < 0 ? count : -ENOTCONN;
 		}
+		msm_dp_link_set_sink_count(panel->link, count);
+	} else {
+		msm_dp_link_set_sink_count(panel->link, 1);
 	}
 
 	rc = drm_dp_read_downstream_info(panel->aux, msm_dp_panel->dpcd,
-- 
2.50.1

