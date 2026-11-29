Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB64606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1c/8KXp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 564D410F182;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B0CE10E87A
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:00:32 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso91113245e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795957231; x=1796562031; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
 b=R1c/8KXpdFTYMSRA+upFkRpoYu9JsWCuoV8Qokh0YF3HP1RO2dDESlicf48HNyGIm8
 U1+en3FL6p9moyw9x/kEZD86o2n/kt7HoxCf2Gd4aDAA02m0QWqVRWZ35IDq8LC5v2CG
 xPX3pnaGMfhRrqk9zEnZAQCUZLPRm1qpfijFyRBFiZavHzBNBexjxQ7MNHZqONulZUIs
 jFmWt24/z80ewgfM/C1o7fbeakdQsaNn554qklCzfRJm8mK7P9uyvwGO9Nt/+7fMe50Q
 VRr4zO3wXt67Clfo4jNCvHo4cbp52T9EE5ZwjlsSkI7iVHnGQbgfgD6ZqHjObGuxTSmW
 EqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795957231; x=1796562031;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
 b=LpYZb7pvRF1mWlKhhAuhuU2WhclPY323F3o2K4o2fQhsukZ4b/Tk0sOoQSGkvSvVzE
 0CGm54CTs47Tn10HjykOpfLFcvenTdOEZLwnyg5JKJAx2TACntihxYCtzFHqBBs/Qaz5
 67DdG180fZfw1QzqSEvvZy0ovjE4R8Ulef3IuMDFCkufaxtOj5wS8vNvYXWfLd5Oc2jv
 W0yxcGtVY2vdIGY/hSATuMpGlY7K6hGej97//PH9zsQdIsD//acdVZa7dTfpdQrj309p
 VhfEYQpL1toGEIcW4FWp4Se/M+HxhZ1n5DmqCmvkBn5uniCZola8zUrUY7ByMP/w2r1W
 3iCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF4O2vKVNRgBUd/eE7VJ4wVEMhtQ+qCAVC0x3SB/IkgIgiMOANGuUsMFpJdJP7MHX8sCB2PsEUJP+M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ukZ43ByFJxUdp6AJhWRcSZBWoIYaL2ekw/s7xbxQCGtCL3KhD
 tHW7/WUjFfI1+3coGzWPeJM3NFDXBPlOu2I7k0xlroD4saGK/JO1v83g
X-Gm-Gg: AZFdTZf7/2aZ1J7QYWa5HbHTWvFq3oLu+PRWGYeqnFkRMS3/0cKwuV0N9YWai2scTI8
 Ig6zkw9YVWar9KgKgn+15m/lmaM+JWSA10AVptyybbcsLoptygkKzzCOWBLFf7ghkDLCtmm/pXD
 cHSGlU7tbKjd90jmtC2AvVVL2OHLBMezfoloTRRGZBQiewtK2bwNK2gqMTL57x6XhkUne9srD+p
 F6kw5pK8dBddh30BeIlHV576l9z2pIcy0Ckc1JcnXtpGFIE1nTQknMfQea3CE5vxME0Zj/t+l5L
 PdOoK9T2SyTQf8nJ3B5m/WFkGcpjBeygpUUQRoeGDFtH2rOGeeoakH5M3xOsqChU2Ma9kt/ouAv
 WiG8aVoM+ReTd+2vaL642+8+c2KMTd7Buqre7obcvvgCyWXO427u86FLKsMyOVMB0LaQ1b9PaSR
 QZqpMW896zSWlUQ6BZzmgrN+VdNRDSXUUq4eePx0ixplhRzNcp69RSvoHw7WZH6LjnI8LjWF2wh
 J4p3DTnN4z4x7TDg8pzxWzZqU7EQK9MGPpilXVRgdSqt23rwllVE9Gego6XFDHNW50T0XT1wmAf
 mht95dp6g9qj7Sx9KfnA031cwykKeSvgLpDtlCBWxRhFNMO3KHmhGv5weK72a1qVDGm0G2lIEHH
 D
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id
 5b1f17b1804b1-4bb888160c2mr647839025e9.15.1795957230745; 
 Sun, 29 Nov 2026 05:00:30 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 05:00:29 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/5] drm: mipi-dsi/msm/panel: add DSI batch transfer and
 s6e88a0-ams452ef01 backlight
Date: Sun, 29 Nov 2026 16:00:21 +0300
Message-ID: <20261129130026.581466-1-vlwwwwww@gmail.com>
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds multi-message batch transfer support to MIPI DSI and
drm/msm/dsi, together with its first user: Samsung AMS452EF01 (S6E88A0)
AMOLED backlight support.

On video-mode DSI hosts that must synchronize command transfers with
blanking (such as Qualcomm DSI 6G < v2.1 without hardware DMA line
scheduling), each separate mipi_dsi_host_ops.transfer() call waits for a
full frame cycle (~33 ms at 60 Hz).  Panels whose runtime brightness
updates require multiple DCS commands (e.g., Samsung S6E88A0 sending
test-key, AOR, ELVSS, gamma, latch, and test-key-off = 6 packets, 80
bytes total) consequently take ~200-230 ms per brightness step (~4.5
updates/sec), making slider drags and wake fade-in animations visibly
choppy and spreading AOR/ELVSS/gamma writes across multiple frames.

Qualcomm's DSI CMD DMA engine natively supports chaining multiple
packets in one DMA buffer by setting BIT(7) ("Last packet") only on the
last packet.  This series exposes that capability cleanly via an
optional .transfer_batch() host op and mipi_dsi_dcs_write_batch()
(falling back to sequential .transfer() calls on all other hosts),
implements multi-packet CMD DMA in drm/msm/dsi, and uses it in
panel-samsung-s6e88a0-ams452ef01.

Patches 3-5 supersede the earlier standalone panel series [1] so the new
mipi_dsi_dcs_write_batch() helper is submitted together with its first
in-tree caller:
- Patches 3-4 are unchanged from [1].
- Patch 5 replaces the 6 separate mipi_dsi_dcs_write_*_multi() calls in
  s6e88a0_ams452ef01_bl_update_status() with a single
  mipi_dsi_dcs_write_batch() call.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, DSI 6G v1.3, rev C
AMS452EF01 panel): 20 consecutive brightness updates complete in 705 ms
(35 ms/update, ~6x faster than ~200 ms) with zero DSI/MDP errors and
smooth slider and wake fade transitions.

[1] https://lore.kernel.org/linux-arm-msm/20261129002512.993570-1-vlwwwwww@gmail.com/

Stephan Gerhold (1):
  drm/panel: s6e88a0-ams452ef01: set prepare_prev_first

Vladimir Bely (4):
  drm/mipi-dsi: add multi-message batch transfer support
  drm/msm/dsi: implement transfer_batch using multi-packet CMD DMA
  drm/panel: s6e88a0-ams452ef01: move display off to disable callback
  drm/panel: s6e88a0-ams452ef01: add backlight support

 drivers/gpu/drm/drm_mipi_dsi.c                |  98 +++
 drivers/gpu/drm/msm/dsi/dsi.h                 |   4 +
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 187 +++-
 drivers/gpu/drm/msm/dsi/dsi_manager.c         |  40 +
 drivers/gpu/drm/panel/Kconfig                 |   1 +
 .../panel/panel-samsung-s6e88a0-ams452ef01.c  | 833 +++++++++++++++++-
 include/drm/drm_mipi_dsi.h                    |  21 +
 7 files changed, 1165 insertions(+), 19 deletions(-)


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.43.0

