Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0648C606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJUBb5kf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CF2410E892;
	Fri, 25 Dec 2026 23:30:12 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6471F10E89D
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:29:55 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so27085495e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241394; x=1798846194; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
 b=tJUBb5kfWUYX2s374QiTm41WdxiP7AdAm8iN+NpJH3ErgtnY1rLHH4NgVra+d5TAHr
 qLOR6ZJh8BSDp32qZ2H77LhC4xjzvFa5Oj+Bjz/GE94O3n2Uu6N4UaYk/nQtX1EjhWLB
 gyrC9DEdxAihKbC1WQTbWfJll7gSeWqcXlAQ3Njc4XmM3TnqXy021NLKhMI4A0/b39wt
 oG7b5DkHSvlKKWE3eVzvscii5XkqwmBuqko9WKIbooFcEb450hg7gyLadHBfxkguUxNS
 ZQqjKFQIL7xG9wqNyllLNjN03nzmu/FsllIJ5eCDj4tSIYCWV/mkZaOA2i0xAdPFRjN9
 6Jew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241394; x=1798846194;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
 b=RXXFgCNPkKyJjbvlZvcQWWLEEGVoz/FTq3tCayBLB+TFYPwrsvVCoidnmUFiNHgX+p
 yDl5JzkZBPopJOFZGvyO4Nhd5Tdnuaqjm+M2x43R8vcGuqbzLXBEWXeps3VrExl7W0xj
 XU9MPkeRNE1OyHqEdhm9RfdmvDxZt68jHjZMQX2lVdGh5EcsHJUco9/Xj6SfsQWNm6BN
 r3OKmEBX4kEuk3ISgbOCrq3gjCc/sXJREcLs/xtSFwB0M5WIP0bXgi8wKqKWlvAuRb8b
 zxjYYUr+PFpMSzKxQ7jSRGx5khbdjGU/teTLqQGVS9j6xhshG6aj7ZZ4TswEzsg8jl/7
 qfrw==
X-Forwarded-Encrypted: i=1;
 AL+hErFaXoL/IjDsaiBv8a35/Yhx3wvnISvhUisvKYNB0YbtAzqfx9GQRYpu6Mji1Moc17r+ySsfmGg1jhE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjjdSBi3wztY2Sp3+cWqdTrQzGhbUEyaMF+xO3HDx1fAh2CbAj
 jMX7aGqeYjzY/OVsDTF8beS6TAmaU/iQTS+70Bg2wi/O+ElqLKVcTvk=
X-Gm-Gg: AZFdTZfrwHd6E0g82S+UWzE4Mwmv5JtU9fgAp2cBAlPqzAhgckL0J3Lcljp4adua9iU
 /qdRPv+oIRN9tsQBEUzpG8KbnweXe3LQ/oSHpn2b3lzBqpOcaBGCMpH8IUFOLR6D6J5yat7VuDd
 FLyfT7YDJiVMas+muydrox/Bv8Y/qoZil/FzHnHmGDf5x6Y8Y7kbPKGNUDFz7EC9GrBqmLopmkk
 9L3id8Rbow8ezHPOJAoGNNtOX1AzbnkQYAMqnMtEPb4FlZdjZoNgp7A24XhxcCg8n9awkacy1/s
 8pKHrRXlbrC8d3tKJbfvKjVzo2KaGVrk+ClecBrMVd2Iuxz7TzncyebZyJtCu2ptY083KWzSTDH
 OKCSqcIw8OOPUFpxIrKKPeUvjT/Rdl1TabZILTrtJNir+7AmtqiYXtFjWvnzd8A/j6bgsctk3SO
 uqfg/zdyCVLKrXTACcmKUejZKPFim/hFkc4M5XSMb3jkd2ypZ0VUylx9WqOsh2Me6MbdBjjd8gl
 6GOc1X/2xeUErBqRaY63/wRm3TKlhueEzf8JlFvyjbcluBU9Eh0QMUVbxJSDUZjBXAnN8zRELuw
 oBPU88UCYelS30s4ZWUZyqp2Nh0PYGNhG/VpZEOZLPkMPScStO8fN333xgAplayN0gbfCQod9iD
 nJvPUJ03CB/miRH7QtA==
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bdcf8a0cddmr215874105e9.12.1798241393679; 
 Fri, 25 Dec 2026 15:29:53 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:53 -0800 (PST)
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
Subject: [PATCH v4 4/6] drm/msm/dp: re-read EDID on demand in get_modes when
 blob is missing
Date: Sat, 26 Dec 2026 00:29:34 +0100
Message-ID: <20261225232936.23323-5-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort connector is forced off (DRM_FORCE_OFF),
drm_helper_probe_single_connector_modes() clears
connector->edid_blob_ptr, and drm_edid_read_ddc() returns NULL if HPD
plug runs while the connector is forced off.

Since commit db6f98b9515f ("drm/msm/dp: remove cached drm_edid from
panel"), msm_dp_display_get_modes() only calls
drm_edid_connector_add_modes() on the existing edid_blob_ptr, so
re-enabling detection without physically replugging the cable falls back
to 640x480.

Re-read EDID via drm_edid_read_ddc() in msm_dp_display_get_modes() when
a sink is plugged in with a NULL edid_blob_ptr, and suppress the false
"panel edid read failed" error log when connector->force is
DRM_FORCE_OFF.

Fixes: db6f98b9515f ("drm/msm/dp: remove cached drm_edid from panel")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index fdaf91bcfbc9..3f8fca1bb274 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
+		if (connector->force != DRM_FORCE_OFF)
+			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
 		if (!msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
@@ -929,6 +930,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 int msm_dp_display_get_modes(struct msm_dp *dp)
 {
 	struct msm_dp_display_private *msm_dp_display;
+	struct drm_connector *connector;
 
 	if (!dp) {
 		DRM_ERROR("invalid params\n");
@@ -936,8 +938,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	connector = msm_dp_display->panel->connector;
 
-	return drm_edid_connector_add_modes(msm_dp_display->panel->connector);
+	guard(mutex)(&msm_dp_display->plugged_lock);
+
+	if (msm_dp_display->plugged && msm_dp_display->link->sink_count &&
+	    !connector->edid_blob_ptr) {
+		const struct drm_edid *drm_edid;
+
+		drm_edid = drm_edid_read_ddc(connector, &msm_dp_display->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+		msm_dp_display->audio_supported = connector->display_info.has_audio;
+		drm_edid_free(drm_edid);
+	}
+
+	return drm_edid_connector_add_modes(connector);
 }
 
 bool msm_dp_display_check_video_test(struct msm_dp *dp)
-- 
2.50.1

