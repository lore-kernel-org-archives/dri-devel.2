Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098F8606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9stA4rV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BF0910E586;
	Mon, 21 Dec 2026 08:36:10 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7443110ECBD
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:09:23 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so30437395e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797840562; x=1798445362; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
 b=j9stA4rVbXwTLUcZeWUvFfbUieR/4Zn/AvTUwyRYkuyXFQnkixiXd843mfyvGgD4kW
 LSdbHHyBNEXXScx5StqkCO2kxoMeIxkBeE5WVLz5NY9ND3szwxuaAJozf8XvdSSKYXRs
 axZk4ZyNrXw1BTb6J3VOiZynbex5yBOea0Uc4lGm4VUW4IFUMRp1RpimgFTC2QpBGmyQ
 RjxkcE104NzAQNC/eCOhv+N6VEPnQe1Mnu+5JhDjWVXQYMpEMdhkpm8gh8l4YZ7Q8/Wg
 hwbw1Vj3MtZH0BMlzYCL+yKUqZt2xpTuCF3fVTPD+wSK2CPajaUp/PcezrIrGHxPUXoD
 Cq+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840562; x=1798445362;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
 b=V2Fu9Gm7USVkbK2FZ///OfYF071+VZOIo00vdkIklEKWPRQkfTa69vqrUvqqgc3oh3
 wZoUAHv0OnlGtQl6BW0u++TD6kz2gtRCfbmIhpZp7d6XPfKrE4pwRfD1BcFMHjJEr5Ag
 9igKwkYERtzTorJWGhtMhfF1sb4L4Qyr8IUQQOBSevmlkBMEtDbI4rozuMwbOAGchYMr
 Y3HM83+5LBd6V24uy2qT4dOW7EUXbthntGXR9LTLwYqpEZR9/Oh48Ny3yatcvyQeKu+9
 X2F8iGiIJ9wWicfAiM/paD+wtJno4/n6Gik3S0pYaupgGvWjo/cg6kVwcRPdSbMFw9+5
 x4xw==
X-Forwarded-Encrypted: i=1;
 AL+hErHdcgsG1xX4beBU1+sqjUeMmNfU9VwlX1vrAYmg0HVP9budBPE4TUf0G2djBghZB42KHMd2KuhwntM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEvgOkZu+688qXYU7So0ckhHw7QXyJn69zbshCCe8JSk4n0P79M
 9cl1yD6VInzSfT+xJfJbRLY2iuS33FsvQpS15FzweT4nuvgJ4dIP6JCM
X-Gm-Gg: AZFdTZe/ytCnE0A3gViAHetVBAw/UU4/tMQZ0gk1vjaTbGUScEnAvCJNJv9dkbowRDv
 eZJgtULPOriPt1mLZKNnX7scLrTdDc83zTwSrqL4fjqpk9pRBLfG1T2VB1Gf8/fCn/FPTcn2Vw5
 9sx13QiVNV31OXRsrzgxfsKSW+eLg+dy4CWQj25DV+DFu2aVEAAZd0QyO5Pj9eB/I5XH4QarVC2
 LJPXsJfPcHuiurvtXxCOpzBuHs0gSZCtuKRQiquPoMs1sdygriDaNmr9GOCel5FYA7fxdwsJnEU
 Y9K9CRkOKgqkm8WBmawQ+qB8U83fqrzg81cQQhT5MCT8Qrt0YB7pzt2zFI9v/8fvChu442yPPdi
 Vy1AdHwyjun081DhfNyQxj0WK3XaYJ0OcoSISno0HlU/M2IIvhjgitxp82q+Yoom82sri4emigQ
 wg2BprqspImcPLWovDpGZ6FlpajMC+hrjWxim3d4N0rBNDuWyAQtQpS9pMGU/pW6XIqVr8IU0jB
 97/9/nTBoXC4T+5GPqloVyAzfwGprkOjQe/Lq/eGgWJgig+zF6d4qdw9NGmXXnPOwfhy2v9nKdV
 4/rSxN4z7SVr/Ec5Co273WEJ0cyyCXcVYgmeb+2+bolJzDfWJEeYFom+eIGWsZ/3jSLCP9WW
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id
 5b1f17b1804b1-4bdb28a93dfmr96703795e9.7.1797840561666; 
 Mon, 21 Dec 2026 00:09:21 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:09:21 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maxime Ripard <mripard@kernel.org>, Joonhoe Kim <26rote@gmail.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, Teguh Sobirin <teguh@sobir.in>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
 Rajesh Yadav <ryadav@codeaurora.org>, Sean Paul <seanpaul@chromium.org>,
 Jeykumar Sankaran <jsanka@codeaurora.org>,
 Chandan Uddaraju <chandanu@codeaurora.org>,
 Sravanthi Kollukuduru <skolluku@codeaurora.org>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Archit Taneja <architt@codeaurora.org>,
 Jani Nikula <jani.nikula@intel.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Peter Zmanovsky <zzz4android@gmail.com>, stable@vger.kernel.org,
 lvc-project@linuxtesting.org
Subject: [PATCH 1/2] drm/msm/dpu: avoid division by zero for a zero-vrefresh
 mode
Date: Mon, 21 Dec 2026 13:09:13 +0500
Message-ID: <20261221080914.4731-2-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221080914.4731-1-zzz4android@gmail.com>
References: <20261221080914.4731-1-zzz4android@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

From: Peter Zmanovsky <zzz4android@gmail.com>

dpu_encoder_start_frame_done_timer() derives the frame-done timeout from
drm_mode_vrefresh(). That function returns 0 not only for a mode with a
zero htotal or vtotal, but also when the calculation overflows and when
the result rounds down to zero, i.e. when the pixel clock is too low for
the given totals.

The frame-done timer is only a watchdog, so fall back to 60 Hz instead of
dividing by zero.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 6117f8620272 ("drm/msm: Use drm_mode_vrefresh instead of mode->vrefresh")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..49850f8d1bb9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -2133,10 +2133,24 @@ void dpu_encoder_start_frame_done_timer(struct drm_encoder *drm_enc)
 {
 	struct dpu_encoder_virt *dpu_enc;
 	unsigned long timeout_ms;
+	unsigned int vrefresh;
 
 	dpu_enc = to_dpu_encoder_virt(drm_enc);
-	timeout_ms = DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 /
-			drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
+	/*
+	 * The mode is not required to be one of the modes advertised by the
+	 * connector, and drm_mode_vrefresh() returns 0 for a degenerate mode
+	 * (e.g. a clock too low for the given totals). The timeout is only a
+	 * watchdog, so fall back to a sane value instead of dividing by zero.
+	 */
+	vrefresh = drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
+	if (!vrefresh) {
+		DPU_ERROR("enc%d invalid vrefresh for mode %s\n",
+			  drm_enc->base.id,
+			  drm_enc->crtc->state->adjusted_mode.name);
+		vrefresh = 60;
+	}
+
+	timeout_ms = DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 / vrefresh;
 
 	atomic_set(&dpu_enc->frame_done_timeout_ms, timeout_ms);
 	mod_timer(&dpu_enc->frame_done_timer,
-- 
2.43.0

