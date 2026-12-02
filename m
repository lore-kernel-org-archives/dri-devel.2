Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E3606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pobq8uB/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67938112694;
	Wed,  2 Dec 2026 23:47:20 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6AA911268A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:47:13 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so140779875e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255232; x=1796860032; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
 b=pobq8uB/h6gJ32ccLdrYez6GbeYYOJ01yAecm6IIV21A4kLY/BWjBzOAVygkkHT3Zq
 VDVSyDKO1LKNnJFCXWnWVluiDkMOPN+SG9wDc6rpGhqss+mvTkJ4PLHqigWW472b93Lv
 8F/c40TmRCvFPckBKASjhP0+wM2m6qv9b1F9fLnvHDuZPBHxjsKzcremGVwX5RWuNtmq
 W21gYxoslZbLzW48ykSuZIiS8T4vRRmTaMAZ9lsQ7oYw+QBwruZsUQ9RrWrQL3PGSs7c
 KS1TupN1EJVqutxQ1zY/Fch2/Xf7nqwFYsAIBvcEwv/WCwCvrjhs/mYiiMN0kVIZJoHJ
 OjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255232; x=1796860032;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
 b=qfecpOScW3X2dR+7zdeozc9zfi37B1Jcp/21OavMMWCxfQAp1HTPByCzo5qfRMsOsd
 nYTG46chnwOwh+P8xXE8q+hocf4Rwl1lIUhfacKOHQxZwa0mUCt5rjVtWGNm1kzZ5knO
 rxL1A4D3ubAY2PFOqtzCv6gM3hAO1Ur6wRU/tjLbbGMJjlwAvZ6vEj0RvCykR3ppJ2as
 quinvCQS52hAnoVGbIypLu6p4cx2nrredLQaNJgpvlhDR0pbnhJI/3g/CYGhIy1vSuGJ
 g9NkFGcRQcd+Wy19GNFSZXrMvOP7wKzdqyBLoivvkdZ3rYWUF9tAmtWlb0PC4oGrln9A
 RS/w==
X-Forwarded-Encrypted: i=1;
 AL+hErEIPqZuuQgWCUJzMqi9D3MvH2HF3kqLBQ80Ve+fORs9ZKrebdRxFXznxIPjDN3RRSypZxGTayjuLg4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+TdlR3EmvGc4lDVXyzt/qAFQAT0bLstQMDyCQ2ZeYtrrjH/eet
 uxTGrgBWEdj321JYsffsbx5ezHFcNL3PwqILbwwgvqC6QH4oBdFbw+k=
X-Gm-Gg: AZFdTZe3BuCvF4cY62QIpLcah4NtLEd0Ax6IK3IrFxHBXLuMs8uekTT/t1w0tdbVrpD
 w/bCz4Xk8lIiE5luHyidfXDzWL/nHe/vkbKkUCJPfC7sxSh2C503ATnmkERBXhscHP4cndKhYmK
 ZMYOH508eeZ9seK9y8QwMUObIaCCBjgtLaNH9buRZGBrJ045dLU7chNvDEz6SHr9crWZCzqCb07
 4JK0S4dgvpvnbGSGLaIFQxznjg73AQH3pTgvalMzwwxnDDYt8Ll16tUetZF9zwAjHKxLQ2wjK9r
 f3xPfKyI2/m19xlHspaAwwYnkvEI4yohQ8PMTZKv9CIvIyh7DrZNNWtrdZJkXuo4roVNEZAHqcF
 m37YLbdtrlqXesdPJBDezEJVnm/gL8A4RQmD4woMaO4uFpCZKViGBMePVhPpuDVjHAGug8MKeHs
 dGSI1RKroEqZsd4IzpBjwgz/ZNaa/vbh5dvpCtgUMC/DLB+MMnBtAxXkBDDinLUcKSZegfvf3re
 p8eK3tODyAnyubIc3a6tJuuLcRynYlAkUTNYxKBVFMdIvbUvFfaXfO3suW35UCAHjD9jeuVLJF7
 3Ec4l77dHOcpJoXdxS/GgdlOxgql9hxRQo2nUV/X9CSyow9I6Qm9oYs9ryYtIJyrSUQnCmDdBEF
 zDNgAfWXq/ftLKpg=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id
 5b1f17b1804b1-4bb88820687mr945816635e9.29.1796255232131; 
 Wed, 02 Dec 2026 15:47:12 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:47:11 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 09/11] drm/msm/dp: re-read EDID on demand in get_modes when
 blob is missing
Date: Thu,  3 Dec 2026 00:46:38 +0100
Message-Id: <20261202234640.9379-10-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index 9e3d81ffbe03..b83de4c3d234 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -291,7 +291,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
+		if (connector->force != DRM_FORCE_OFF)
+			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
 		if (!msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
@@ -864,6 +865,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 int msm_dp_display_get_modes(struct msm_dp *dp)
 {
 	struct msm_dp_display_private *msm_dp_display;
+	struct drm_connector *connector;
 
 	if (!dp) {
 		DRM_ERROR("invalid params\n");
@@ -871,8 +873,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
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
2.25.1

