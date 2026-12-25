Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5D1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBPw6JlD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B70A810E8BE;
	Fri, 25 Dec 2026 23:31:50 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5CB610E8A8
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:31:39 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso32556205e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241498; x=1798846298; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
 b=rBPw6JlDj9dZJCvDFg3AszHMkTFGp6qT8B5DAGUXNMfCdJHEc1XZ4pOGdkyRwBNVxV
 ngWsSgCwDbklhm/AWjpGGZTl203KwQ/6rOpaXsYdAsrA1bUyemtCvELIUZ81J/BSOEYq
 WVfVx+Y6ruDVrH7DCD2/MVjr4UOorigftm96jJFykP66trdKdaCN9u4dj7wBIVjiQhe1
 0UWl98Q5ylz70e31W6/QP6AkX4HP5Lf9UEHpBx+xjWKNSVkpD2n4bNWKXCSiCkbktALa
 a2myKbyuyNMpSE92FKwkli/efZtDiktoS4DeGMnpBZplq20WExpjeRJYDm0s2vlsv2CL
 6olw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241498; x=1798846298;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
 b=vEYbPkd0KFO16GUsMIaIBbXJotmsSvrio02tnmUVKW34MFE0RgqXtO1iO7D/hkIj4p
 S+KJ6C4EZU4f94SELFuygH8BGZq39Q1nG9mp+nBt4V9kf1kXsyAS6z0lT+6f55jLiWNh
 Tj/0TKfnN3iQqo1L7qpG8jqlA8EUE1bEsTKZJo3TRFoxNyD0pKDUjkfWcs3eruvPw1Qz
 jZQVKYxTgGYz25+ugq5Wfd07T887z212SMEFdPh0bc+i6kUr83Q4uKKcLpxV2PWJguw7
 iMQ1iFKvlTkiHpdYRq0N/UtsGd4V8pLExo+GP2Ali2bv/NEVrC46NqF/fQp3V99xsQXY
 0VJw==
X-Forwarded-Encrypted: i=1;
 AL+hErENH+SmtVvCgkm4kIJwr27JOWSLYgIHyrg+LSevItJialm4jJ77gz5YxKZRlPIvq1uFPXkCHKe8Ztk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFouKH/J7T1vXiF4fFyZxOMtZss/Z0xXSZY16cnL3ezAiw2ZN+k
 YMPlK0UPc/Q5YHktx53I4PW4i7Hw06FpBQXmnEGezViDLoxdL1G5aEw=
X-Gm-Gg: AZFdTZeOFPMEYpXAvw9lFB1QucUSckyOtF2DNe9ETuY7EGZO/QBukvYMZtslySlLgnd
 yZcbOyU1Dl3yNSVWoOZgkQgqAMBluo3ZAdYdoZ2/9631u58ZEeaUPbMbFGn3IcMqvh8C4ZYD1ot
 fsdpl7N95aUOLC06tuLJAT6HZXpHOROwZFjQb1IU1wuYTvl3DDO8+noivNs5Gh3WCG1oc/Pm6q/
 uqZBsR4IVwyTcxRTWuJChTVTiSD5cFNsjAVRzSQGTVAmaxdEDt+Qn89ZMfpckcDXf2DOOauh1Bj
 QLZo0YYz7/LkdI1LGrAwXj3tNuNKG+OwiEpcbbYw+mvisF3BNx/sXjAkf0lEwtW3PFoq4x1k419
 2d4zbkrJU58tbdKPyKRVGvptfBZtbAKfAD3F9GnHwjfz66vuWhAaHYn4ztzggVMnQRBjj17PYSb
 KzeiYzPWztu0+WxaHWrxvsvnvaHm8bdASzCgl0pQ3SAqv5tfMwvYRqoNAU51HYBfEYKwb89djq0
 GgMKgXLE3paYz4SqhtMGfn0vtT4+0TNI3fDYlz7aVRAnWrord0kNJ4yvUYL0sW1sjLWpBHULYtb
 r3imq4nAQjXxiCCAItBC4aHu99lH6DG3xUSOxJ0OoZGgnIOz3aEA07oYCJ3/4nME+iPWkvvb/Dc
 y0Zi0Qgv7dnWNqTkH8xPsNoS43AliKcpGbXGmo8M=
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bdcf895cacmr213496855e9.9.1798241497993; 
 Fri, 25 Dec 2026 15:31:37 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:31:37 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Douglas Anderson <dianders@chromium.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] drm/msm/dp: skip DDC EDID read in HPD path for eDP
Date: Sat, 26 Dec 2026 00:31:26 +0100
Message-ID: <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

For eDP outputs (is_edp == true), msm_dp_bridge does not set
DRM_BRIDGE_OP_EDID or DRM_BRIDGE_OP_MODES; panel modes and
connector->display_info (bpc, bus formats, and panel quirks) come from
the downstream panel or bridge driver.

Since commit 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid"),
msm_dp_display_process_hpd_high() unconditionally calls
drm_edid_read_ddc() and drm_edid_connector_update(). On eDP-to-LVDS
bridges without an EDID ROM (or with a generic fallback ROM) this
clobbers connector->display_info right before msm_dp_display_set_mode()
reads display_info.bpc, and on aux-bus eDP panels it performs a
redundant AUX EDID read on every modeset.

Skip the HPD DDC EDID read, connector update, and EDID-based sink
request handling when is_edp is set.

Fixes: 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 503808940aba..0fa1bdfc6c59 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -286,14 +286,16 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (rc)
 		goto end;
 
-	drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
-	drm_edid_connector_update(connector, drm_edid);
-
-	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
-		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+	if (!dp->msm_dp_display.is_edp) {
+		drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+
+		if (!drm_edid) {
+			DRM_ERROR("panel edid read failed\n");
+			/* check edid read fail is due to unplug */
+			if (!msm_dp_aux_is_link_connected(dp->aux))
+				return -ETIMEDOUT;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -307,7 +309,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	dp->msm_dp_display.psr_supported = dp->panel->psr_cap.version && psr_enabled;
 
 	dp->audio_supported = info->has_audio;
-	msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
+	if (!dp->msm_dp_display.is_edp)
+		msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
 
 	/*
 	 * set sink to normal operation mode -- D0
-- 
2.50.1

