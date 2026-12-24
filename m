Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1FE606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=cy3GRWPy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A023410EB34;
	Thu, 24 Dec 2026 18:28:29 +0000 (UTC)
X-Greylist: delayed 5588 seconds by postgrey-1.36 at gabe;
 Thu, 24 Dec 2026 18:28:23 UTC
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch
 [79.135.106.111])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EF7210EB9B
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1798136900; x=1798396100;
 bh=InDHYgmDkdnRYwZHx3zswYCrIrEQhnVbGoCtSRX9tcM=;
 h=From:Subject:Date:Message-Id:To:Cc:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=cy3GRWPyLxHzZ72AAJKGX3gywLAhJ/ih3rLQcVPytZyCME+BYxHS+u0LdO8xmX6CO
 Ru+ddpy3aUH2teozP5IpILrncEyPjPrGZq3SbsTtWWtumrwGFOdbg/a5RjeQTX1QIv
 gUJOZV9JqWhU5ShafMg3lCn7f+VVnHOIhz4rVjwV4qkzTNS4dl2tfrxqcnXaSZN3/g
 JQIjnxoMGqrSc+0XzYT6kuzd+eXaXqwWNxqfg0J3BEPg4UB1VGKhDcS/tX4wKrPoTK
 99JktFZZrTV5mxiEwFy5kqNBG2qLSzNDWQH54TvPYJkhuTmgvk4CXzV5xum6gNT0c2
 qyZO4rq0FYdIA==
X-Pm-Submission-Id: 4jwHRg085Vz1DFGF
From: "Beat M. Liechti" <beat@softbase.tech>
Subject: [PATCH v5 0/4] drm/msm: fix CTL/LM swap on color management
 changes
Date: Thu, 24 Dec 2026 19:28:13 +0100
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ6CMBBEf8X07BpaWgRP/ofxUJZV6oGSbqkaw
 r8LmBhj4vElM29mFEzBEYvDZhSBkmPnuxnMdiOwtd2VwDUzC5WpQiopoekH6DwEYj8EJOC77SH
 lsNfGYFUiVlSKud0HurjHaj6d38xDfSOMi25JtI6jD891OuVL7rOSFabQ+U5qozKQUJONR/aXW
 FumXSRsxaJM+rtU/b2WNGRQo0JbFmjzcv/rmqbpBXgIUewJAQAA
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
 Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>, 
 stable@vger.kernel.org, 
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

Patch 1 always reserves the DSPPs wired to the mixers of a CRTC, so that
a modeset turns off unused color correction instead of leaving it active
in a released DSPP. Patch 2 restores the clearing of the CRTC mixer
state on resource assignment, so that no stale mixer or DSPP pointers
are left. Patch 3 fixes the CTL/LM swap in DPU and only requires a
modeset when CTM or GAMMA_LUT is set on a CRTC that has a mixer without
a DSPP. Patch 4 removes the CTM-only allow_modeset hack in
msm_atomic_check(), which patch 3 makes redundant.

Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
LG 4K60 monitor on the HDMI port (DP to HDMI bridge). Without the
series every lid close reproduces the corruption and hang. With v5 (on
the 7.0.0-56 Ubuntu kernel), lid close/open, Night Light toggled with
the lid open and closed, and switching the color profiles of both
outputs produced no SMMU faults, vblank timeouts or frame done timeouts,
and with drm.debug=0x16 no commit was rejected for requiring a modeset.

Two small libdrm tests pass on both outputs: one clears GAMMA_LUT and
CTM and sets them again without allowing a modeset, the other sets a
GAMMA_LUT and drops it when disabling and re-enabling the CRTC, and, on
the HDMI output only, together with a mode change. With v4 the second
test left the old colors on the screen in all cases. On msm-next the
changed files have been compile tested (W=1, no new warnings).

Setting a LUT or CTM only needs a modeset if a mixer of the CRTC has no
DSPP. Zhongyuan saw KWin's TEST_ONLY commits for Night Light rejected on
v2 and v3 because no DSPPs were reserved; that should no longer happen
on mixers that have a DSPP.

The root cause analysis, the fixes and the changelogs were developed
with an AI coding assistant (Claude by Anthropic). I reviewed the
changes and tested them on the hardware above.

Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
Changes in v5:
- New patch 1: always reserve the DSPPs wired to the mixers of a CRTC. v4
  could leave the old color correction active after a modeset that
  clears CTM and GAMMA_LUT (Sashiko review, fix by Tyler)
- Patch 2: commit message adjusted to patch 1
- Patch 3: only require a modeset if a mixer of the CRTC has no DSPP, and
  check all mixers instead of the first one (Tyler); mention the effect
  on legacy gamma and fbdev in the commit message
- Patches 2 and 4: no code changes (patches 1 and 3 in v4)
- Link to v4: https://patch.msgid.link/20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech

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
Beat M. Liechti (4):
      drm/msm/dpu: always reserve the DSPPs wired to the mixers of a CRTC
      drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
      drm/msm/dpu: don't reassign resources on color management changes
      drm/msm: drop the CTM modeset hack from msm_atomic_check()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 22 ++++++++++++++++++++--
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c   | 16 +++++++---------
 drivers/gpu/drm/msm/msm_atomic.c         | 17 +----------------
 3 files changed, 28 insertions(+), 27 deletions(-)
---
base-commit: ba970587a0e1203b6a0934b5b9174886b4c4d24c
change-id: 20261211-dpu-no-resource-swap-v3-7455c98cc9e8

Kind regards,
-- 
Beat M. Liechti <beat@softbase.tech>

