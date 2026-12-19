Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A090B606A336
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=tdgu7AqO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC81E10E673;
	Sat, 19 Dec 2026 15:14:36 +0000 (UTC)
Received: from mail-244103.protonmail.ch (mail-244103.protonmail.ch
 [109.224.244.103])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F0FC10E6D1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1797693265; x=1797952465;
 bh=BpJSDRDCQFTr2SAoOwrQOkCPAfzg6qOP+hv/SmKiI4k=;
 h=From:Subject:Date:Message-Id:To:Cc:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=tdgu7AqOx8l/+gdeat1cAX3WN3NwNRQQXB2WUcvKfoBiKykHFsYkKgETH4YvN6V4j
 mJqfTL+PI5iYnC6bTKrhdxTy0B2pqyrSofgRovbTsW6yaowJ3VrTqFvcik0DTF+Mnd
 lsXYmCZep0br+p7wfYBTRGReATj2YhQZIJJIWH4B5YYOmIPoiCcu2XAU/9wxom6bqy
 zQFdLr2N0yjL/B2FTME6li5Q4N0lPk0Vz7hkxQif/BpSsJSk0RCb6EO3ekj4jKls53
 ArXWB+LoNWe1b800o06yuAAUszpBNlAyvM4RPBxUzKuK42sHvC3B8uZPjk0oPy13TB
 ew5/wPLi8VzJw==
X-Pm-Submission-Id: 4js7ND1tRjz2ScNX
From: "Beat M. Liechti" <beat@softbase.tech>
Subject: [PATCH v4 0/3] drm/msm: fix CTL/LM swap on color management
 changes
Date: Sat, 19 Dec 2026 16:14:18 +0100
Message-Id: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NQQ6CMBBFr0K6dggtLQIr72FYlGGQuqCkU1BDu
 LuAicuXvP/+KpiCIxZ1sopAi2Pnxx30JRE42PFB4LqdhcpUIZWU0E0zjB4CsZ8DEvDLTrDkcNX
 GYFUiVlSKfT0F6t37LN+bH/PcPgnjkTuMwXH04XNeL/nh/V+ywhQ6T6U2KgMJLdl4Y9/H1jKlk
 XAQzbZtXyzsYWu9AAAA
X-Change-ID: 20261211-dpu-no-resource-swap-v3-7455c98cc9e8
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 "Beat M. Liechti" <beat@softbase.tech>, stable@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Closing the lid of an X1E laptop under GNOME with an external display
attached moves the still active external CRTC to other CTL/LM blocks
without a modeset, which ends in SMMU faults and a hung display
pipeline. Zhongyuan Zhang hit the same bug on SM8550 with KWin, and
Vladislav Poplavskiy hit it on SM8250 with GNOME.

Patch 1 restores the clearing of the CRTC mixer state on resource
assignment, so that mixers[].hw_dspp no longer points to released
DSPPs. Patch 2 fixes the CTL/LM swap in DPU and only requires a modeset
when a CRTC without DSPPs needs them. Patch 3 removes the CTM-only
allow_modeset hack in msm_atomic_check(), which patch 2 makes
redundant.

Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
LG 4K60 monitor on the HDMI port (DP to HDMI bridge). Without the
series every lid close reproduces the corruption and hang. With v4 (on
the 7.0.0-48 Ubuntu kernel), lid close/open, Night Light toggled with
the lid open and closed, and switching the color profiles of both
outputs produced no SMMU faults, vblank timeouts or frame done timeouts,
and with drm.debug=0x16 no commit was rejected for requiring a modeset.
Two cold boots with the monitor attached, one of them closing the lid
right after login, were clean as well. A small libdrm test that clears
GAMMA_LUT and CTM and sets them again without allowing a modeset passed
on both outputs. On msm-next the series has been compile tested (W=1, no
new warnings).

Setting a LUT or CTM on a CRTC without reserved DSPPs still needs a
modeset. Zhongyuan saw KWin's TEST_ONLY commits for Night Light rejected
for this reason on v2 and v3; KWin then applies the color itself.

The root cause analysis, the fixes and the changelogs were developed
with an AI coding assistant (Claude by Anthropic). I reviewed the
changes and tested them on the hardware above.

Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
Changes in v4:
- New patch 1: clear stale mixer state in dpu_crtc_assign_resources(),
  which was lost when the code moved to dpu_crtc.c (Sashiko review)
- Patch 2: require a modeset when CTM or GAMMA_LUT is set on a CRTC
  without reserved DSPPs, instead of checking the old CTM/GAMMA_LUT
  values, so re-enabling them after clearing needs no modeset (Sashiko
  review)
- Patch 3: commit message adjusted to patch 2; picked up Tested-by
  (Vladislav)
- Patches 1 and 2: Tested-by tags given for v3 (Zhongyuan, Vladislav) not
  carried over, as patch 1 is new and the check in patch 2 changed
- Link to v3: https://patch.msgid.link/20261211065643.14520-1-beat@softbase.tech

Changes in v3:
- Patch 1: require a modeset only when CTM/GAMMA_LUT gets enabled, not
  when it gets disabled; drop the verbose comments (Dmitry)
- Patch 1: Zhongyuan's Tested-by not carried over, as the check changed
- Patch 2: commit message adjusted to the relaxed check in patch 1;
  picked up Reviewed-by (Dmitry) and Tested-by (Zhongyuan)
- Link to v2: https://lore.kernel.org/r/20261101122943.8155-2-beat@softbase.tech

Changes in v2:
- Patch 1: don't set allow_modeset on behalf of userspace (Dmitry)
- Patch 2: new, drops the legacy CTM check (Sashiko review)
- Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech

---
Beat M. Liechti (3):
      drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
      drm/msm/dpu: don't reassign resources on color management changes
      drm/msm: drop the CTM modeset hack from msm_atomic_check()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 10 ++++++++--
 drivers/gpu/drm/msm/msm_atomic.c         | 17 +----------------
 2 files changed, 9 insertions(+), 18 deletions(-)
---
base-commit: ba970587a0e1203b6a0934b5b9174886b4c4d24c
change-id: 20261211-dpu-no-resource-swap-v3-7455c98cc9e8

Kind regards,
-- 
Beat M. Liechti <beat@softbase.tech>

