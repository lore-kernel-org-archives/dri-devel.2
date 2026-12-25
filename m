Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215B5606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLS2mkPP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FD3610E8B3;
	Fri, 25 Dec 2026 23:30:14 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1009B10E89E
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:29:58 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so35446665e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241396; x=1798846196; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=317m+G8cbtG1rrDfrT5U2VDzokxRF1uYXfsvfQzyIuo=;
 b=MLS2mkPPjAIno4bGiOQFGXeo7OU6mczkF5jrMXZdKVz2ZyPpzZvWCnmq68hIhqlpnY
 EAPysm5RW8myFAePzDaWco+oAku+mBa1slkNODlDu4n5r3/DjkgI+wZ5CcFqJ/rbSw46
 fBseWdoZI+0mIuZ4WvUxFF8KwT6nFIRu/xAQZSExCjTQWQm7Z04ouxhmPc7yC72+9sej
 C4WjK4cl4azL+z6fytJAjnOfdjXsIWaIkdWiHXE5KfGzOStFYtmZMU+JArzrQEvVd25k
 LnImc/17+pWrz1tQtlV+hXUaP56BN19vGpTkqHotYOItPurrW9lIp8NL4Lr3nJIwxQi+
 ax3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241396; x=1798846196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=317m+G8cbtG1rrDfrT5U2VDzokxRF1uYXfsvfQzyIuo=;
 b=DGYvmwFOPXVHd3dju7Bb1L1cAyxwrugZwvXn86bOIzHAwIZbt685MkOp1fBADSrs8P
 ldLrmCUXl2lQE4cHQZ2YIJmg6b4vZG7U1eJjcOjMojAg04DwRqd4/UdrEulNaeDjfJ9J
 5GYtWvKTMoXtnKqC8chYNj8t7b5dJwjMLyU2DxvjfitqCQKKpRBaPqtqlOU1/fLblk8K
 ncRs0wATvMyfHFpI/p+8PHRaYsYGA1/t14s6lPIhndxq6er7U4oQwtjO2ehai9b/MU9H
 FOZMNEJrKHIiNGxEY5Fii4agrjxM/CdiYW1ZA5gTAt+zI/Q795y5Z8SWDJlh+sRPa2vn
 dGqw==
X-Forwarded-Encrypted: i=1;
 AL+hErFZbAM/ZS/vb/2QXawsp78TN0oKyt2IOHPoCyrfOsthf3DKUjg5N9Y8U/uGzBlhNw+3Cc4wDJEahgQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYTL4lPwDdgT68KkxWSeatdeur64pISMA3kMRv+S0pKlqU/LFn
 PPyEb4OMynTUnrNuKKbq5zfrg9ivondAMON80T98oCh8UxZ95Nb/2iA=
X-Gm-Gg: AZFdTZe/yH9oOsiIFhoDJqdmaHwzujYjk1RZH3k3VkatuKfb0fbEZ5XEmERgS/HzUoe
 7dLKplwhZfnVtOevzYqWvHpj413BZ3uE1UHWuzX+aU2V/wVdjds3vglAQzsZLDNhNatDkXNVczM
 wOgXq0oFO1pQBRMGon8V8AfVSivY2IErJ04yyV/WdrUWJ/X6Z6CB8+UropDmPJiJono+6Px6qcN
 W/db8GEtbdFziWsV7zBfmU9fn7d72liEMpjZlI4mLZdckaPjnuQxa8C3RGj2b406PMFFwFiabxM
 F3OUPNSlEJze775BriVkcNAeV/hValtgiwxvacZdW2BvqY/H2yspow214PCKICUg+49bkifNg/b
 BgOc2tV/IA1p/PwfQA1eA3oinmce9DaH64CXSvCgJFaJPdgmkiZGVtCTjB/IdRMYEStk77vrW5G
 qd4fkY7UEZiJuqDzDEOY6VpsDfJPF8gwdJNMI0gwqxB3gsLfoFQmsK+7JKAF/9i5o7N5wgUUniC
 dwStNRj1rwBFGxxGlMeQqaKvNqslv/rKbzZ/lqTslE1rdbukk4p2f97gRq4NuuTGVaWqkaxSQ+b
 ReKO9rh/8Rset5TqeyM9KWrxbBJukEJHdTQsTFDgTMZ+CKc5lrjqPxu2gW779yZ0YrYPJ8TJQyf
 24cUH8D4MRdumYH7O5Q==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id
 5b1f17b1804b1-4bdcf8c5864mr199954985e9.33.1798241396435; 
 Fri, 25 Dec 2026 15:29:56 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:56 -0800 (PST)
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
Subject: [PATCH v4 5/6] drm/msm/dp: guard internal HPD state checks when
 external HPD is used
Date: Sat, 26 Dec 2026 00:29:35 +0100
Message-ID: <20261225232936.23323-6-gianfranco.mariotti94@gmail.com>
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

When HPD is driven by a downstream bridge (such as USB Type-C AltMode or
display-connector with hpd-gpios), msm_dp_bridge_hpd_enable() is not
called and REG_DP_DP_HPD_CTRL stays disabled. Reading
msm_dp_aux_is_link_connected() then always returns 0 (disconnected) even
while a sink is connected.

Commit 1356a1657bf6 ("drm/msm/dp: don't gate link-training fallback on
the controller's HPD block") fixed msm_dp_ctrl_on_link(), but the
remaining internal HPD checks still fail on external-HPD boards:
- msm_dp_display_process_hpd_high() treats a failed EDID read as an
  unplug and aborts with -ETIMEDOUT.
- msm_dp_aux_transfer() skips msm_dp_aux_reset() on AUX timeouts.

Track whether the internal HPD block is enabled under aux->mutex and add
msm_dp_aux_get_hpd_status() to read both the enabled flag and live HPD
status atomically. Gate those internal HPD checks (as well as the
internal-HPD fast path in msm_dp_display_is_dongle_plugged()) on it,
while keeping msm_dp_bridge_detect()'s !priv->plugged && !ret check
unconditional so Type-C ports stay disconnected until AltMode notifies
HPD.

Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 25 ++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 +
 drivers/gpu/drm/msm/dp/dp_display.c | 14 ++++++++++----
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 0fde8bbef381..193fa3cb4538 100644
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
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	mutex_lock(&aux->mutex);
 	/* Configure REFTIMER and enable it */
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg |= DP_DP_HPD_REFTIMER_ENABLE;
@@ -613,6 +615,8 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
+	aux->hpd_enabled = true;
+	mutex_unlock(&aux->mutex);
 }
 
 void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
@@ -621,11 +625,14 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	mutex_lock(&aux->mutex);
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
 
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, 0);
+	aux->hpd_enabled = false;
+	mutex_unlock(&aux->mutex);
 }
 
 void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux)
@@ -688,6 +695,22 @@ u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux)
 	return status;
 }
 
+bool msm_dp_aux_get_hpd_status(struct drm_dp_aux *msm_dp_aux, u32 *status)
+{
+	struct msm_dp_aux_private *aux =
+		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
+
+	mutex_lock(&aux->mutex);
+	if (!aux->hpd_enabled) {
+		mutex_unlock(&aux->mutex);
+		return false;
+	}
+	*status = msm_dp_aux_is_link_connected(msm_dp_aux);
+	mutex_unlock(&aux->mutex);
+
+	return true;
+}
+
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..7a8aba8358bf 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -22,6 +22,7 @@ void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux);
 void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux);
+bool msm_dp_aux_get_hpd_status(struct drm_dp_aux *msm_dp_aux, u32 *status);
 
 struct phy;
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3f8fca1bb274..db43777eaad9 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,10 +290,13 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
+		u32 hpd_status;
+
 		if (connector->force != DRM_FORCE_OFF)
 			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+		if (msm_dp_aux_get_hpd_status(dp->aux, &hpd_status) &&
+		    !hpd_status) {
 			rc = -ETIMEDOUT;
 			goto end;
 		}
@@ -1826,9 +1829,12 @@ static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp)
 	if (!dp->plugged || !dp->link->has_sink_count)
 		return false;
 
-	hpd_link_status = msm_dp_aux_is_link_connected(dp->aux);
-	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
-		return true;
+	if (msm_dp_aux_get_hpd_status(dp->aux, &hpd_link_status)) {
+		if (hpd_link_status == ISR_DISCONNECTED)
+			return false;
+		if (!dp->link->sink_count)
+			return true;
+	}
 
 	phy_deinit = msm_dp_display_host_phy_init(dp);
 	sink_count = drm_dp_read_sink_count(dp->aux);
-- 
2.50.1

