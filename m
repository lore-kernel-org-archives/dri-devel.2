Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57729606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah66ArqO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F82710E9D9;
	Sun,  6 Dec 2026 19:30:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1352610E9DC;
 Sun,  6 Dec 2026 19:30:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 00C636184F;
 Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796585421;
 b=KnILbWjHjwndBtoUtb9Gj45xJj92/sPHl/M1b3Wjep+JuCYZ097tXkjdHwRvnETMI5oE
 SW4hgtLwiWWkxIk9q8QErA03XimSkag0pav9E47UXCdWHfBcyR2JMaDwDhFvITmxCUjSK
 yQNXgJwhAImEChOcBDDkyqeAMEAnfMfoXuhTJmnqQwD9ToBunSoXqJuuR8A+OymkUasXB
 M3MgQVo0oqkEVoFOfiHK01slN9JJWh07FvjBKC5V+IyDuR8z4d3DFAPlLoNp/rPiVqALJ
 9JHqqKlXhByX0hNCyMjim4MzfaBHpVfkGIj2X35mBVdqhyOWiwFWuwrErjh1mHrVuOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796585421;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=QNFjRZaGmco3xnPZ2VmM4Wshdu1angx5CkNNSSEANmw=;
 b=ZdaIi9g2uKTAJI7qm1/E+Sxi/YwJdCuub2ThLLKAGUMiOTscHwzuyMbJRmuMANw8p1Mc
 B7pT/2CMgA8ZUNNREQH83MZ3nzgT1xLI48+vvXbk9PCIfojE/VU0sYExhUJZO0oSx+pTp
 4/t/AaFD6fMgFk9cseaseaKR6XdLds8mizP8K9FOlKfjKk2tZGJjGYC+eBk06uMT7yUdv
 jJ7H0lmVoNA0pr1R/RfYUqjevkd4Ro/DZFv7w2sMXLXGBdQVDfJ43SPtluilqCL/7YI2v
 oAfH+DRLEKJLhzm8c0Cp7hZzT4sJjbqGs0np9iFN/Vdljx1YW3BFINPj3PSYht2cw4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 045D11F0093B;
 Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585421;
 bh=QNFjRZaGmco3xnPZ2VmM4Wshdu1angx5CkNNSSEANmw=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Ah66ArqOZF1wDp+4FnN4WbUwyiBnYsTWXReHMzwiSEitRepqsuHD1CDsKMNzhNICJ
 iYi+WAABlPWjnCo49LO6mCk60nAQ3pcXUKCKQGn9cLa9XuKBZnuF2EyWWpz0BxNgkO
 oLy7kkhlT9Q8c67/vEvrQWHCgZ32itZYwq48BAs9/XNYthFUDhw+hN+inV39wTJdXq
 zxYYHk0AjloqLMEHOPEyQAnK9G7+Y4ky67sGP92NU7gYutD78bvXWAZYFeqw1kQfGx
 cBQP8u2Gu/4VDsl3SfkBuuw+IQkBADeyyOFmcQlQD1eH0qg09PtesV9TzgPpnxQdgv
 sXPFqEsycGonw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8D2AA50897;
 Sun,  6 Dec 2026 19:30:20 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v4 0/4] drm/msm/dp: fix AUX reset and HPD_REFTIMER handling
 without internal HPD
Date: Sun, 06 Dec 2026 20:30:17 +0100
Message-Id: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNQQqDMBAF0KtI1k0xoya1q96jdJGYUVMalUTFI
 t690W6kIGVWH/68PxOPzqAn12gmDkfjTduEkJ4iUtSyqZAaHTKBGDhjkFHtLLXeUt1ROUzUoR8
 s0vySlwpULjTPSPjtHJZm2tz745v9oJ5Y9Cu2Nmrj+9a9t+GRrb1/GyOj4USZyTRWueTsVllpX
 ueitWTdGGGv8CMFgpIkkKYQKy5E/Kske0UcKUlQQCuWMY2FlGqvLMvyAUAtDcNYAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585419; l=3403;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=XcdiXYwXlKfErpq8MTRNmlqePA17wrPPc74WckFmU2k=;
 b=82almdTYHNcQgZEtJQ2Ja7BkNDKFCzQAMoouONu24F54T2KuH1pz0Hj7wozjmmzTtHcKpKYBN
 uaUw5ZsqA/QCZtmauiO205Vv2ns3LxbckXRyb8NjeSfzpfjmrjnR3cG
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
   msm_dp_aux_transfer(), skipping retry counting, PHY recalibration, and
   AUX controller reset.

Split the fixes into four single-issue patches with exact Fixes tags.

Tested on Microsoft Surface Pro X SQ2 (SC8180X) across s2idle suspend and
resume.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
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
      drm/msm/dp: reset and recalibrate AUX on hardware DP_AUX_ERR_TOUT

 drivers/gpu/drm/msm/dp/dp_aux.c | 41 +++++++++++++++++++++++++++--------------
 1 file changed, 27 insertions(+), 14 deletions(-)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261125-drm-msm-dp-aux-resume-989fb2b97d65

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


