Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E151606A334
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5qKGeIj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E51AF10E86E;
	Fri, 25 Dec 2026 23:25:17 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE34610E7AE
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:25:10 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1742252f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241109; x=1798845909; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xfvNsIBAlAZ9AYmr9BR1A0RVLszgz1tpY1a6L0QlOX4=;
 b=R5qKGeIj9HWpzFQMKmoeXr2fY0B0am1lj3mW3D8p+TzxDI2rehsXB2L/lKrlj+51H5
 z+OUqJ1b+h+WrGbsndr6lyj7oZ67S/WI0faze9qEoU+DYMaMVLVeFVLOqOXxgrBrD0Hf
 r3GyR8fg42kk0jIQhtggCxQe0sv/K8fLLTpGRdGRZSG3LZpGuBkN3IUuAXmgKHMn1bzj
 R8ogSLXAibzWbU5n9mPwBMOI7tSlfo6i8neLNE2uahZR90aI2waldugDJYnZgi4g6JQ8
 Z6lprAPdBGZrPybNXkPWWQY0CJ9kWh8B79PIOmMaUwukELzLKtvZZw8RI7KpDs5Xxoi2
 L88w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241109; x=1798845909;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xfvNsIBAlAZ9AYmr9BR1A0RVLszgz1tpY1a6L0QlOX4=;
 b=vnh/8is/NKpixK+cNZ7LfHgwmI3VsQas7XbwDYUdA+AN08rorUMcXum2kScCiOjjpn
 gt0w2iiYrAZdGcoMfMZ4n0N+nfwOl7WFHpR0LNFY9uqLXXh4ZBLJGVwxiAniJdNciyG1
 oqq0E85h+lxhvADGZloARdnGGDvyNpXwAIw+vDbnA0GbMwVlVUgKrCnbJrQz0XDH0nty
 lpZoypr+LTqvPvLFRY/cY3ZhOi112EV4HjiF/PV7+kIRIb1VjrN62Jmh23XpsEMJhWpP
 60bcg7TXn3/tPEV6C1pozRRZoKTBpH4ExCQa+wMeSL+Kprplln2vVYzO70nmoVEK2nLs
 w7wQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEgTiJkxbMAyZRdrfTXserUvIsN4+CVW6LkHCfqlpgsVMLBI5gAf9de1cZLpYdT0j/3fiIHCaDDpyM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECJ3YcF+G9beOgS37PQYDrThaiYC0cneQpZUO3xZ3RW6GL8xqZ
 yZ+/PQM2or1DulBXURoJViXXQhPIVRkCF1ojk30wexz3qhGudK1Ut6o=
X-Gm-Gg: AZFdTZfzWL/m5BlLsvOdpSfGP/2BdKJjduhg99zNVH9GFZBjozJW7Y41FDooNYay1GJ
 twgDRPR8BP7KylH1d5maG5RjJlK5cgNw2jL+3+e9oHcGdZWr5pxaWd3oO4nYLRx/YqbhryTrX00
 VJAUZ9nLiRAGOOclyX/rxC7YZUw91ksNzVHEO8kADGn/cQGXVSCHxK2sa1KJXe8YXkdvLSJ3uBH
 5n+GUjutC/3N3WoNqzVLYuW5gK4C5mjXDOP2c3wCk97MuZFNfAC2h+An2mOko2icBm5mcfW0RAN
 IbxmHlxsoxJemGKjKk5/w/MQLGTNpAFGndoZL84K9Esel9Sx4eY0LRDcZ9FCYBh+O5QhJ087ktC
 qwcf/uqkapJefPAIw+P5CbSd/olsjgQy7jbuq2WuqJcKMHQuCr8WA531Hyo18ru3mgqEUQSFwNS
 EUEt0zBa0Ugee/c5CiN7wVcMA2plUZPdAHvQGPjXpm0l26402RX1L/OEnipBsfNOu4nvfIqXGlO
 slzm8IQtxOxOkxuA1zugdLQOHibr+g/f7PNfkZadZx+QH7NJ58LAyo77HvKOlmSZGwOteE5O1nL
 Vr0CNfRgPG+iPhDhgYB3L0ts2nMQVAy+hwwot9rKOQw+QepMHVUkkjDmJlUhrrPsViaJfYl9qi6
 nd9CLFQ9LDJXUKsHq7yA=
X-Received: by 2002:a05:6000:2085:b0:4f1:5b83:6e34 with SMTP id
 ffacd0b85a97d-4f15b83710emr3540568f8f.4.1798241109014; 
 Fri, 25 Dec 2026 15:25:09 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:25:07 -0800 (PST)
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
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 0/5] drm/msm/dp: fix link training, stream state,
 and HPD IRQ deadlock
Date: Sat, 26 Dec 2026 00:24:40 +0100
Message-ID: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series fixes five DisplayPort link-training, stream-state, and
runtime-PM bugs hit during hotplug, monitor swap, and link maintenance
testing.

To make review easier, the 11-patch v3 series has been split in two as
suggested by Jens Glathe: this first part covers the core link, stream,
and HPD IRQ teardown fixes, while the remaining HPD state, PHY
lifecycle, and external/IRQ HPD patches follow in a separate series.

Changes in v4:
- Rebase onto msm-next (b1aa8624ea18) as requested by Konrad Dybcio.
- Collect Konrad's Reviewed-by on patches 1 and 2.
- Split patches 6-11 into a companion series.
- Patch 3: check drm_dp_dpcd_read_link_status() errors in
  msm_dp_ctrl_channel_eq_ok(), drop the unused force_link_train
  argument, unwind the link if msm_dp_ctrl_prepare_stream_on() fails,
  and track active DPRX training-pattern state across MST streams and
  early link teardown.
- Patch 4: track SST stream state via ctrl->stream_state (OFF, IDLE, ON)
  so link maintenance and test-training requests are ignored when MST is
  active, the stream is off, or link_params are cleared on unplug, while
  still allowing retry IRQ_HPD recovery from IDLE. Also reinit
  video_comp on PSR exit and guard stream enable, post-enable, disable,
  and PSR transitions under dp->plugged_lock.
- Patch 5: replace the async pm_runtime_put() workaround with masking
  HPD interrupts and calling synchronize_irq(dp->irq) in
  msm_dp_bridge_hpd_disable() before pm_runtime_put_sync(), as
  suggested by Konrad Dybcio.
- Link to v3: https://lore.kernel.org/r/20261202234640.9379-1-gianfranco.mariotti94@gmail.com

Changes in v3:
- Patch 4: serialize stream enable/disable under dp->plugged_lock and
  disable the stream pixel clock if wait4video_ready() fails.
- Link to v2: https://lore.kernel.org/r/20261127101417.24303-1-gianfranco.mariotti94@gmail.com

Changes in v2:
- Add Jens Glathe's Tested-by on patches 1, 3, and 5 (kept on patch 1).
- Patch 1: clarify commit message and update Fixes tag.
- Patch 2: zero out the full link_info struct before parsing DPCD.
- Patch 4: drop redundant source params configuration and guard idle /
  training-pattern clear when stream clocks are off.
- Link to v1: https://lore.kernel.org/r/20261121214105.32596-1-gianfranco.mariotti94@gmail.com

Tested on:
- QCS8275 (SECO F86 SMARC): 4-lane native DP with internal HPD.
- QCS6490 (SECO E81 SMARC): 2-lane and 4-lane DP over QMP combo PHY
  (internal HPD and GPIO HPD), and USB Type-C DP AltMode via
  pmic_glink_altmode.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (5):
  drm/msm/dp: configure voltage swing and pre-emphasis for all active
    lanes
  drm/msm/dp: reset cached link_info before reading DPCD capabilities
  drm/msm/dp: keep training pattern active until stream video is ready
  drm/msm/dp: reinit video_comp and guard stream state on link
    maintenance
  drm/msm/dp: synchronize HPD IRQ before runtime PM put in hpd_disable

 drivers/gpu/drm/msm/dp/dp_aux.c     |   2 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 117 +++++++++++++++++++++++-----
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   3 +-
 drivers/gpu/drm/msm/dp/dp_display.c |  33 ++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    |  24 ++++--
 drivers/gpu/drm/msm/dp/dp_link.h    |   1 +
 drivers/gpu/drm/msm/dp/dp_panel.c   |   1 +
 7 files changed, 149 insertions(+), 32 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.50.1
