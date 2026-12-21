Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9741606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM17f7lp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54C3210EDEC;
	Mon, 21 Dec 2026 08:36:23 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8713510E56E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:09:26 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so1780645e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797840565; x=1798445365; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
 b=wM17f7lp4ei+1yLvKuq0pd6EO9OWWBazcPrCFCGFzGX2zJsh+gvYuwWLHM2oLCoYIU
 AkCO6uRLxRk4+9dmEcQFfK7lpzrg4TEZsD9FIS82yngJnDBc3ox5AEM7hrz/xthaNBE9
 JwFIkzQk5bxmrOdenmaI50E0eil9/oHBBJIQSfvCuKvk6l4pjqj7NStgtsxR2RXCBnUb
 6KW3AaKP5IiiiNQypKCxKYZMm8GejoZJ1QMwC71svhmuxAiv6mTulQ5TwgFLPcbU4UBT
 9PAi4Qwhnxswoq2WFoiMhTOPieJ+tATIcSePFBYhEBC0hxKHof5AxKFEwh8dh9/4J1dt
 Axeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840565; x=1798445365;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
 b=ktsp+N6qXgfWwH/NmyPZx4RTNkYryLBUGiNQ+NKtMbEfqsI3d0CVP883SVXpKw5D93
 X3vzbOUMl4s8Lzae58DPGGrPP9paCpCz0d721sIf20DC4Rpiqf9HA1eCjTi1Ew1ZG/NX
 hHeoRS/uhLeLvORv+/PcKZKMao9GO6AKZ1CCMWJwEcC07tx/SSQWPj7kXytyB6VgL50V
 D9Ky5/YwCHnhhy1pKRGt4kGXhX2MYjTY+/SFkSec/UaWWm/c9Rwj1uwnYVDgh2ovySw+
 k8Z7WaeiveLW7VnYmzy/ryaUuqHfPp37Ancl04X9agQJKBCeITuN93uxFTWYlStWrKCa
 VcuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMkG9QnK/51iSneKTEvU3oz4SjVXznTTnxk3H+btJGYX0T69CA3TZE7L8sM5TIJzhNrEkfuSGakEA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHURWSdjS9UuPkW5wnUxYfTl/hWte8iJfR28tRrJhlZW2vBef2g
 rec2kVW5ecjYMOlmA7UIvaZtoFkSPtBMVMYHBWive/kBe1Velb6zjKIY
X-Gm-Gg: AZFdTZedGaDHdWbMT/d8quscUTzxv4AEm5jApVoIohYxbcjDr1CTM8ozdycp5Y213VT
 N5JWWKdvrCvsD1ghG5bqI3Yuxf+VbtQpSUUqvz2VI+C6dUrd6pAKfK1j7/zLdZv7oDDThEDcG91
 JA8QZBoeDoZrFP/MeoSO8e3pW3tNW/kGAKOsx+G6LXQNkzJ8vApQwTmWa1yLEIRIPi/3kIbtY5W
 ZzOJTZvfIgs2a/WehumphMSj5xqTnPpcDBWIee4FEz03Gk/70dEPlshERifNjkGRK04D+24FOqr
 nrNE8lJzBbXVppbijQFeyE4uyOjyrmfL6KS767bBHmSLYRDKFbXrE83g4H3eR5KrZ8Kmz/6N1FQ
 dy6M/GQTG9UFFuIgB/ESKXyW1dA5hl1147aoi0yXjqX6TOT3ggmgzMhsJB+BT4cqEtnBCWxVxCA
 68Cvb7+/cczl7YGtwBjk5NhkXF9iPEeCPKXAlKa8FJJfqyaYQwuuR9bf/rBhBz1dFkMezzKBg4u
 aMoW1T72OgVPN4xtdbnp2YD13Yv75wjkJE0B50Ot60ZuPaaaW9mUYuNFM88zMkU3H8yNJtln5p1
 8gEy7ahhjs3r4skEBUPZ+sUD95hslKxOP9U2TLCnRmtpxWokKXxo8FK9Q2mAd/gSimg5DWY=
X-Received: by 2002:a05:600c:a41:b0:4bc:307f:e98e with SMTP id
 5b1f17b1804b1-4bdb25402f3mr98512905e9.10.1797840564876; 
 Mon, 21 Dec 2026 00:09:24 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:09:24 -0800 (PST)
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
Subject: [PATCH 2/2] drm/msm/dpu: avoid division by zero in tearcheck
Date: Mon, 21 Dec 2026 13:09:14 +0500
Message-ID: <20261221080914.4731-3-zzz4android@gmail.com>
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

dpu_encoder_phys_cmd_tearcheck_config() computes the tearcheck vsync
count as vsync_hz / (mode->vtotal * drm_mode_vrefresh(mode)).
drm_mode_vrefresh() returns 0 in some cases, so division by zero is
possible.

Bail out of the tearcheck setup with the same early return already used
for an invalid vsync clock, leaving the tearcheck disabled rather than
programming it with a bogus count.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 25fdd5933e4c ("drm/msm: Add SDM845 DPU support")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
index 45079ee59cf6..248b6cb2dfc2 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
@@ -348,6 +348,7 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
 	struct drm_display_mode *mode;
 	bool tc_enable = true;
 	unsigned long vsync_hz;
+	int vrefresh;
 	struct dpu_kms *dpu_kms;
 
 	/*
@@ -384,8 +385,13 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
 		return;
 	}
 
-	tc_cfg.vsync_count = vsync_hz /
-				(mode->vtotal * drm_mode_vrefresh(mode));
+	vrefresh = drm_mode_vrefresh(mode);
+	if (!vrefresh) {
+		DPU_DEBUG_CMDENC(cmd_enc, "invalid - vrefresh is 0\n");
+		return;
+	}
+
+	tc_cfg.vsync_count = vsync_hz / (mode->vtotal * vrefresh);
 
 	/*
 	 * Set the sync_cfg_height to twice vtotal so that if we lose a
-- 
2.43.0

