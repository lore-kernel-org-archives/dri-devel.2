Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDAA606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDYjgH5V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3BF610F1AF;
	Mon, 30 Nov 2026 15:16:39 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B26710E1D6
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:05:08 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso8277536f8f.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 16:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795910706; x=1796515506; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
 b=ZDYjgH5VacVQMVGcsMAyyqmHojrtgiAAkcE7YKo6e3RgxC0HEZu0ppmwaImCAEcxc9
 9Zr4hnAPcZMvb0vwyietXyryslD2iO5HNl47N7BxqwaBh1WEe28+176YiHMDqxWAa9G3
 vX2Rf7ovm2LHd2jIWGo+LHEPb2vj/rgH4eZIkHXHFn7EC8aybuuMzTKS0muGzWRfReU7
 Rb17bNCg3VklbEryCHnmNMVPHxEXBFYS02vwMGH51f3i6l1o55pI99+05igdhnVKJf+W
 zP8hCpc0wBngWNR6lCrQ3y3edruD4eb3qYR2tIVqm+vrKBGkGFJ2U6g1iTd5vsSSuChE
 422Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795910706; x=1796515506;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
 b=TnmkT4RIZW/z2vc3zVvmSGxxaeDUc5I/SqFqE7kJXSZPVxVPBTJwIRNcQf0iTZDrY0
 sdac7ms4KtUVGoSif9s5gIZkfbDooiUmziEt5BPnAVNJYHDO6JplGDUow/3lqjdB9UdN
 V2gbA6Ic++aw7GJKd9r54QQn2LFHfdPfKCF/x8iDTB54zCYx0nItrBtC9P8y7tG10QGT
 qfweK4IuVbHBxbl3wimWun9FLiIeqJUCh/M/pU3a5Mfivr6LmJY2+R7vwdNFGsJoClx7
 wdkz4rHvRYLkrM4GS2KX8+eY8+Mk6Eib/QvthoLYR1F5DlCqwGMrwYUq0PBrNMjooN3R
 uMzw==
X-Forwarded-Encrypted: i=1;
 AL+hErGv4AraU4w63E0NQl4+vzahsQta9mMItP6jMtPeebMJdTdq1jePEPqlwqpFVWFjxwAn+alSSjyagNs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/X0iVs+AL1UBg54suD5jp5XS2352hVigBOcGXc0aszqrujIwWN
 a9GnYBG9j6PHTydJpHFfo+z+rn5R4QcCAu6JjNBUjeSlSDaQPnMP3iya
X-Gm-Gg: AZFdTZdSzA3KPBkdX2yyM7ZGbe/bTAd4tXzFBrdEqDPJP//gC8NgSiaTxfTYFsG37Ob
 ngB8Ozpk09Vx+vInAHTZ41gXxgn6rGnDCEagbrqMtQYQbhJo5C+H42e3l0mLKSzXRBkSPWNOCZX
 FwanAcTpFEwuKUys81Hj/bs5hAvoZRiijlkv/Aijkzxxa96r5xrITQovAiA1BrJj0j5FfOryUlb
 AW8d/IKvyAm84RcsYQ2dfEv54md38XEieCkznoz/MFNGCeCdP5IbIw80XlIM2c7nvzyhZem6jWK
 NOBcGmQcAYDxl26jrRmRKCC/cfN4TsvrFAapG40fZMUG0SNc/vKB4JS3biJmD+uXiZTHSXPg3Q+
 TflOe8u8DEDjxb2HGiF39nz8nzOuTYdjbK489NsLtboxY7EB8/UrQ7kxwOpKka0PJJIkn8772up
 p6iPL1o2TAZHora8q8tcnxD8Bajn4MAugP9NB5UYycKqn6BaETDASgEKUgl4LG1f/fPg+4wZ5Ox
 /rGbvhnzyCI3Kr9sqw6seLllawap0Y+twigsXW83cvB2BemZ8itS1++agf8o7R10ugbhvNASVpv
 q02okXR34IKpIsHvW6UjGAfXaPDTh1WiXykSYOYsxioTcVgT7JlKuocbrKi7vTw2JKgDokhQI1Y
 =
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id
 5b1f17b1804b1-4bb8881e969mr557106955e9.28.1795910706591; 
 Sat, 28 Nov 2026 16:05:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb39dd4e7sm160689085e9.0.2026.11.28.16.05.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 16:05:05 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] drm/msm/dsi: skip dsi_wait4video_eng_busy() when
 BLOCK_DMA_WITHIN_FRAME is set
Date: Sun, 29 Nov 2026 03:05:02 +0300
Message-ID: <20261129000502.983904-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since DSI 6G v1.2, dsi_ctrl_config() sets
DSI_TRIG_CTRL_BLOCK_DMA_WITHIN_FRAME so the hardware itself defers
SW-triggered command DMA until the blanking period.

Software still runs dsi_wait4video_eng_busy() before every command in
video mode, which waits for VIDEO_DONE and then sleeps 2-4 ms to skip
BLLP. On panels with short vertical blanking (e.g. 24 lines / ~0.41 ms
at 60 Hz on Samsung AMS452EF01), that sleep always misses the blanking
window and pushes the command to the next frame, costing ~2 frames per
DCS transfer (~275 ms for a 7-command backlight update).

Return early from dsi_wait4video_eng_busy() on DSI 6G >= v1.2 where
BLOCK_DMA_WITHIN_FRAME is enabled, matching the existing comment in
msm_dsi_host_xfer_prepare(). Tested on MSM8916 (Samsung Galaxy A3,
SM-A300F), reducing a 7-command backlight update from ~275 ms to ~36 ms.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index d92659d80..1f13e64a9 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1222,6 +1222,16 @@ static void dsi_wait4video_eng_busy(struct msm_dsi_host *msm_host)
 	if (!(msm_host->mode_flags & MIPI_DSI_MODE_VIDEO))
 		return;
 
+	/*
+	 * With BLOCK_DMA_WITHIN_FRAME enabled in dsi_ctrl_config(), the
+	 * hardware holds the DMA until the blanking period itself. Sleeping
+	 * past VIDEO_DONE misses short blankings and costs a whole frame per
+	 * command.
+	 */
+	if (msm_dsi_host_version_geq(msm_host, MSM_DSI_VER_MAJOR_6G,
+				     MSM_DSI_6G_VER_MINOR_V1_2))
+		return;
+
 	data = dsi_read(msm_host, REG_DSI_STATUS0);
 
 	/* if video mode engine is not busy, its because

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

