Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8598D606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMSgZQ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D053311267F;
	Wed,  2 Dec 2026 23:47:22 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC0D5112682
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:47:16 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so113906105e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255235; x=1796860035; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
 b=xmMSgZQ1tyAq7oX1HXdOEn7a8J8e5W4ugKyQgJTBD86aWhI4xv1zAdnDhfBQHYDkKt
 U7pHoKhXQUOfXNS0eBmVVXMaKbtIUfzHecRkqjRfO4BzNfC3B6N4Gy8tKslSwJhC7jml
 2Rg9N6RrP110APYp1aHD7sfab2flRyvB++EYCCWk2ucuABdjBMgecZjgGzd1FQ//q4ni
 wgu5ZuA24glI32OKMe3rOBLpWoMmjAvDkTdgx53BdgVuXjOTA1RWOlLrT86c3oePjv3O
 kqfhmy3p4ReuK+hnJLux/+vQLPTFCtetabSn3EWyGz+8A3U4QorsaR76LmeJu0/pzvNR
 yS0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255235; x=1796860035;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
 b=sIJyhYvxmnt9msKaiesqwHSlZtRrBPN8d+b9SKfuzAwhQ8beP9535LS2aMrSiLfkcK
 O6s86KBlHnuHJCACOmMob5AztOGwyz9ezgUJAq7ErdUWbTcPS+wmr6NPZ5je1gI8kM2E
 IVyhWUbIJKe1awuuh7yQfpa98F97WwFgrS6HeW+j5IyqpjpBFRoErshuvfKai0X3kOs6
 CTuiAvDxa482W+yf/hJVf2ONjY38Nh4Mq7loIqJ+t7gY9c41DcCs8Xt2ewIExg2hbKkG
 0YnfcK2XanqR8gEeLg6cZbphpkF5Fda8a5J2onFmFm6whbpV5Fgl2FPPFVXR6J1StGlD
 RaWw==
X-Forwarded-Encrypted: i=1;
 AL+hErHeZ2MUCJQX9L57KDV1Lrqu5OrXMlqBQjP8rawdU5HlPThpB0VBYX+f2u5bZvhFDFKmO2/Gyt6RHHk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8YYMUhOglOUBIkT+0OfCtABrEUoaLFosYZQC4ejBJ4dSQ9iVzx
 /zexdRW5Mt8UGbSOisECZ043Fv40NkYyrkqIKpd2/4bUypnTkTp85xQ=
X-Gm-Gg: AZFdTZfDxGf39kyayVp24Db2r+VqzPAPXOMX0mVfo4g4w9wkT3A4GTBlxOG4je7WFZJ
 bFri+xRzqVLo8IHFrgyO2gDTw6wsAb08MgNfhDlZLqaoecF+m+kV8IICu2yuKXuvN++VVI7z/D8
 t4ZPSGzBkFzNC5WdBYX2Tqoo3SHHufg8cdiSePOtNsvbvGWj3Z7dV/iyQfSOTDWvwubJ0o7orHY
 dRyHsedVd4ozyqO3+Z0ANpscPVhHFkz04afwmZNejL7qLgtPcz9cuiM+/wYgHV/RycO0OEaqwFW
 A02dKasXn9cKEFp/v3D1db3ARDzdC/6Bnfh205VzaQxz9YIc4+ArvTOkU12+iP/XbK4jnOcTKyY
 Sas/lYsEdyAo6FJXQqMUHe0oxB4GLOdMkExh5NhbvcCsd9WgHYUs7TY7TxQxa9QA1hX2wZWAI42
 WCK7JGcWgaaqAqAqJT3GPSR4J2obT+EFE5nn+EDFs/wp9t3505KMGnzd8OSqRMBa1Tf2IO+Q9Fr
 +VGrOTqS+gJlNZoo5xpDGttRlQWF5DMQctk1DBz7X1Olun8Go/YC27NlbnYedaiZP9MLCH13Vso
 ai2Gd2r1Hrt17z+03cTJD1r7oEqehLIwJXs3arHRhFnz8U4ouBQq+2cRqtKE2q4aR9ArR5uXAcz
 zEb7uQ7Qm6UNzJnc=
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id
 5b1f17b1804b1-4bb8880eecbmr881165925e9.12.1796255235018; 
 Wed, 02 Dec 2026 15:47:15 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:47:14 -0800 (PST)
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
Subject: [PATCH v3 10/11] drm/msm/dp: guard internal HPD state checks when
 external HPD is used
Date: Thu,  3 Dec 2026 00:46:39 +0100
Message-Id: <20261202234640.9379-11-gianfranco.mariotti94@gmail.com>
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

When DisplayPort HPD is handled by a downstream bridge (such as USB
Type-C AltMode or display-connector with hpd-gpios, including behind a
QMP combo PHY drm_aux_bridge), msm_dp_bridge_hpd_enable() is never
called and REG_DP_DP_HPD_CTRL remains disabled. As a result,
msm_dp_aux_is_link_connected() unconditionally reads 0
(ISR_DISCONNECTED) even while a sink is physically connected:

- In msm_dp_ctrl_on_link(), failing DP_TRAINING_1 or DP_TRAINING_2
  immediately breaks out of the training loop instead of downshifting
  the link rate or lane count; in addition, the return value of
  drm_dp_dpcd_read_link_status() was unchecked, leaving link_status
  uninitialized on AUX errors.
- In msm_dp_display_process_hpd_high(), a failed EDID read falsely
  treats the link as unplugged and aborts with -ETIMEDOUT.
- In msm_dp_aux_transfer(), AUX timeouts skip msm_dp_aux_reset().

Track whether the controller's internal HPD block is enabled via
msm_dp_aux_is_hpd_enabled(), gate those internal HPD state checks on it
(also returning false immediately in msm_dp_display_is_dongle_plugged()
when internal HPD is enabled and reports ISR_DISCONNECTED), and check
drm_dp_dpcd_read_link_status() <= 0 in msm_dp_ctrl_on_link(). Keep the
!priv->plugged && !ret guard in msm_dp_bridge_detect() unconditional so
USB Type-C connectors using drm_aux_hpd_bridge stay disconnected until
AltMode mux and orientation setup notify HPD.

Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 13 ++++++++++++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 14 ++++++++++----
 drivers/gpu/drm/msm/dp/dp_display.c |  7 ++++++-
 4 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 3825a2fb48e2..74a90d8de167 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -40,6 +40,7 @@ struct msm_dp_aux_private {
 	bool initted;
 	bool is_edp;
 	bool enable_xfers;
+	bool hpd_enabled;
 	u32 offset;
 	u32 segment;
 
@@ -412,7 +413,7 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 				phy_calibrate(aux->phy);
 		}
 		/* reset aux if link is in connected state */
-		if (msm_dp_aux_is_link_connected(msm_dp_aux))
+		if (!aux->hpd_enabled || msm_dp_aux_is_link_connected(msm_dp_aux))
 			msm_dp_aux_reset(aux);
 	} else {
 		aux->retry_cnt = 0;
@@ -606,6 +607,7 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
+	aux->hpd_enabled = true;
 }
 
 void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
@@ -614,6 +616,7 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	aux->hpd_enabled = false;
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
@@ -679,6 +682,14 @@ u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux)
 	return status;
 }
 
+bool msm_dp_aux_is_hpd_enabled(struct drm_dp_aux *msm_dp_aux)
+{
+	struct msm_dp_aux_private *aux =
+		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
+
+	return aux->hpd_enabled;
+}
+
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..d3cf281f159a 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -22,6 +22,7 @@ void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux);
 void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux);
+bool msm_dp_aux_is_hpd_enabled(struct drm_dp_aux *msm_dp_aux);
 
 struct phy;
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index ceff9a99147f..36fc9c6bd9f4 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2435,10 +2435,13 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			break;
 		} else if (training_step == DP_TRAINING_1) {
 			/* link train_1 failed */
-			if (!msm_dp_aux_is_link_connected(ctrl->aux))
+			if (msm_dp_aux_is_hpd_enabled(ctrl->aux) &&
+			    !msm_dp_aux_is_link_connected(ctrl->aux))
 				break;
 
-			drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+			if (drm_dp_dpcd_read_link_status(ctrl->aux,
+							 link_status) <= 0)
+				break;
 
 			rc = msm_dp_ctrl_link_rate_down_shift(ctrl);
 			if (rc < 0) { /* already in RBR = 1.6G */
@@ -2460,10 +2463,13 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			}
 		} else if (training_step == DP_TRAINING_2) {
 			/* link train_2 failed */
-			if (!msm_dp_aux_is_link_connected(ctrl->aux))
+			if (msm_dp_aux_is_hpd_enabled(ctrl->aux) &&
+			    !msm_dp_aux_is_link_connected(ctrl->aux))
 				break;
 
-			drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+			if (drm_dp_dpcd_read_link_status(ctrl->aux,
+							 link_status) <= 0)
+				break;
 
 			if (!drm_dp_clock_recovery_ok(link_status,
 					ctrl->link->link_params.num_lanes))
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b83de4c3d234..b4ea61a88d68 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -294,7 +294,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 		if (connector->force != DRM_FORCE_OFF)
 			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+		if (msm_dp_aux_is_hpd_enabled(dp->aux) &&
+		    !msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
 			goto end;
 		}
@@ -1693,6 +1694,10 @@ static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp,
 	if (!dp->plugged || !dp->link->has_sink_count)
 		return false;
 
+	if (msm_dp_aux_is_hpd_enabled(dp->aux) &&
+	    hpd_link_status == ISR_DISCONNECTED)
+		return false;
+
 	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
 		return true;
 
-- 
2.25.1

