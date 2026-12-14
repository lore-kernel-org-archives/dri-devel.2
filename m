Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3353A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLk7IbYo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8213910ECAF;
	Mon, 14 Dec 2026 22:07:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E55810EC58;
 Mon, 14 Dec 2026 22:07:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1432B605F1;
 Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797286060;
 b=JO9fixuwWuGkhcNH1o+7SEIzaOgb/To8TxbA2Sb/LYew5pPfU+nfHTqfFR8EymrWEJ21
 yvrs2WCLDzYWLg3ijo5M9vtQ5BqqdjGn6mzpLsHAVmd1uKgbWQqHIReOdIqWeDFdpwlQ9
 EHj8wsdhC4sa1y3M+Ohcc/AE418wfu6UTSqE/38N0UnH8CtKTC8hVJbi0SducQfRcTHtB
 LqlsdaP7Av0cbplFMkIeB0Wq3ZO8dtxikbj82bnfvq+uFHGrAcjBw0vlPQOcCE2GqG9sW
 yFvCZysYW5cWDmYjc5IaMilNbkWSLqmxUIYIZyPynCG3WpkPkgnG5ZUC0/9geLlUZpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797286060;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=AlAbBC98zqQz4O0vldnRNFedcWEbnGDzk5shphuJCOY=;
 b=GTTnS5TymemQ42b8RiIn3pfie6cQnciBrIVQ5T55PM/dLok/G0X60HC5IjrQtKcZ/vqa
 bDNyVRuFb0k4bkOWZZDUX2MlcU0GPL2jbhalCnshCuWLLSYWJrbY5Bb7bB2sEjxxa8v9r
 I2jL54gOeAYwRK9bRtw+xzhWbW5ltZpsSRB12sEy4Xq4FmpamWAwGBk0v/FpnsUkCjDgf
 qTLumatxpDdevB2aCzMKFmKan/4z7nbl/j/tcDsfhXXKR0iWybcQIIDG75leR4f6a2H8w
 lxUnKosNpialQiW5Zmom0HWBywYada0kNZJPGST1OeL5zzpH/gA7qyvgB/qbs2Yp5IA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 135791F01564;
 Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797286060;
 bh=AlAbBC98zqQz4O0vldnRNFedcWEbnGDzk5shphuJCOY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=hLk7IbYo6nnnYEKJub7OGmcLhJ0upvG9LCUVwq/eE/TsqrIgn0Nfyo6VcTnN0fx9F
 DPtcWX3bhB0jT/zoLFHAQef41Odczi5zzCgCN9fRtP1WFBMYSFPbVIOUj6ouFdnr3K
 PTG7lUQcxJvJVhgZdnYIGI5TCqURK8XqITDQpYXe/y8859B438aLwKWJrs0BkBE/rH
 S2hY/05QTdhv54AmQeTSeoYZ7SxPWYJis5i6XTWDr7BhoECpPLTZM8mschg4WcFVu6
 NMp38U3DG5O00RwfTvwAXyiu9vPlOszDfk9jk9fOqV9FulURZKNbx/lCxYBAhGfXmT
 37oCfV1P8iY4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6176B53D6D;
 Mon, 14 Dec 2026 22:07:39 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v5 0/4] drm/msm/dp: fix AUX reset and HPD_REFTIMER handling
 without internal HPD
Date: Mon, 14 Dec 2026 23:05:18 +0100
Message-Id: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOzarCMBAF4FeRrB1Jpvmxru57XFwkzVQjxkpii
 yJ9d1Pv4hahyKwOzHxnnixTCpTZbvVkiYaQQ3cpQa1XrDnay4Eg+JIZctRCoAKfIsQcwV/B9nd
 IlPtIUG/r1qGrjdeKldtrojbc3+7v/i/n3p2ouU3YtHEM+dalx7t4ENPet45BQBnTKiu5q60WP
 4dow3nTdJFNHQPOFb2kYFGqCqVE7rQx/FOp5opZUqqioHdCCU+Nte5Tkf8K8sVfJHDwypORkrY
 k1VwZx/EFjfkY4p4BAAA=
X-Change-ID: 20261125-drm-msm-dp-aux-resume-989fb2b97d65
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286058; l=4167;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=jdKIBwuy8oUuEgEBiqPjkQqgCWlNgQB+x0WB4cL+jX0=;
 b=PgVsM6xFGaRN49MFZ2Kv+NyBFk7m1k3+9PYl+5zLeU0Yw0S/8vBlJoBAU2q1iBNG04sc2YnQc
 LgOrvciUnfeAhWcm3sWnnsEuUA4gb+B797Ad9THa5yLbKDSaZMljocW
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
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
Reply-To: robertijtsma@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On boards using an external HPD bridge (such as Microsoft Surface Pro X /
SC8180X) or eDP without internal HPD wired, internal HPD_CTRL is never
enabled via msm_dp_aux_hpd_enable(). Across runtime PM or s2idle
suspend/resume power collapse, four distinct AUX controller issues prevent
clean timeout recovery and link re-training:

1. msm_dp_aux_reset() pulses DP_AUX_CTRL_RESET without clearing
   REG_DP_AUX_TRANS_CTRL first, leaving stale transaction control state
   latched across controller reset.
2. DP_DP_HPD_REFTIMER_ENABLE (the 1us reference timer used by AUX
   transaction timeouts as well as HPD) is tied to
   msm_dp_aux_hpd_enable()/disable() instead of
   msm_dp_aux_enable()/disable(), leaving the timer disabled when internal
   HPD is unused and turning it off prematurely during HPD teardown while
   AUX is still active.
3. msm_dp_aux_transfer() gates msm_dp_aux_reset() on
   msm_dp_aux_is_link_connected(), which reads internal HPD status and
   always returns false when internal HPD_CTRL is not enabled.
4. Hardware-reported DP_AUX_ERR_TOUT completions return 0 from
   msm_dp_aux_cmd_fifo_tx() and bypass the error path in
   msm_dp_aux_transfer(), so the AUX controller is never reset after a
   hardware timeout.

Split the fixes into four single-issue patches with exact Fixes tags.

Fixes 1-3 have been in daily use on a Microsoft Surface Pro X SQ2
(SC8180X) across s2idle suspend and resume; fix 4 comes from code
inspection.

---
Changes in v5:
- Patch 2/4: drop the Fixes tag for cd198caddea7; dp_display_config_hpd()
  and dp_pm_resume() still enabled the reference timer unconditionally
  there, a8e981ac2d0e introduced the regression (Sashiko).
- Patch 3/4: use READ_ONCE()/WRITE_ONCE() for aux->enable_xfers, which is
  written under dp->plugged_lock and read under aux->mutex (Sashiko).
- Patch 4/4: reset the AUX controller from the DP_AUX_ERR_TOUT case
  instead of routing hardware timeouts through the phy_calibrate() path,
  which could calibrate an already exited PHY; this also removes the
  unreachable switch case. Retitled and Fixes trimmed to 0b324564ff74
  (Sashiko).
- Link to v4: https://patch.msgid.link/20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com

Changes in v4:
- Split the single patch into four single-issue patches with exact
  individual Fixes tags (Dmitry Baryshkov).
- Move DP_DP_HPD_REFTIMER_ENABLE setup from msm_dp_aux_hpd_enable() into
  msm_dp_aux_enable() as well so REFTIMER is managed solely across
  msm_dp_aux_enable()/disable().
- Link to v3: https://lore.kernel.org/r/20261127-drm-msm-dp-aux-resume-v3-1-2db151decaab@gmail.com

Changes in v3:
- Check aux->is_edp before DP_DP_HPD_CTRL_HPD_EN in msm_dp_aux_should_reset()
  so eDP boards without internal HPD wired still reset AUX on errors.
- Route hardware DP_AUX_ERR_TOUT timeouts through the ret < 0 retry and
  phy_calibrate() path alongside msm_dp_aux_reset().
- Link to v2: https://lore.kernel.org/r/20261126-drm-msm-dp-aux-resume-v2-1-3324420b6770@gmail.com

Changes in v2:
- Move DP_DP_HPD_REFTIMER_ENABLE teardown from msm_dp_aux_hpd_disable() to
  msm_dp_aux_disable() so HPD teardown during suspend does not disable the
  1us timer while AUX transfers are still active.
- Reset the AUX controller on both transfer failures and DP_AUX_ERR_TOUT
  timeouts, falling back to aux->is_edp || aux->enable_xfers when internal
  HPD_CTRL is disabled.
- Link to v1: https://lore.kernel.org/r/20261125-drm-msm-dp-aux-resume-v1-1-17f5a40b9a61@gmail.com

---
Robert Ijtsma (4):
      drm/msm/dp: clear REG_DP_AUX_TRANS_CTRL in msm_dp_aux_reset()
      drm/msm/dp: manage HPD_REFTIMER across AUX enable and disable
      drm/msm/dp: allow AUX reset when internal HPD is not used
      drm/msm/dp: reset AUX controller on hardware DP_AUX_ERR_TOUT

 drivers/gpu/drm/msm/dp/dp_aux.c | 45 ++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 16 deletions(-)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261125-drm-msm-dp-aux-resume-989fb2b97d65

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


