Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B8B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub5woFvA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5954510E054;
	Thu, 24 Dec 2026 03:21:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68A0510E3EA;
 Thu, 24 Dec 2026 03:21:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E34A60240;
 Thu, 24 Dec 2026 03:21:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798082502;
 b=f0fSz/yOuJk/pnAqd6/F8ZUaBDzvJEoOMm9GmRDHvrh9Q8aEq17OQ4NN62cW4IT8ZdzM
 5whePN7Vb2+zKOIaAWW2hr8qwqIMwbfQ8oyrZxjlLplhI0xvKH0jNJ9vXbGRIZESOIhTR
 +z26VDXF46pXkq3bHNXALMYSv3kVHVtX7UxIJxQpZ/xL4PtnIVtc+R5JcngU4xmI9nbrI
 O4YV3Ekw9C+8ZJn93N4/Uc4rPzu/WBa8vMzwEzMspid3Em4H4ZLB2dHQT+jmoV25B8+F4
 miEHjuuhMSvr0yIbvrSYBETXkkF7eQsdxH2mS21+ipwtr2ZG1pjTL6DPLKZebTf6wiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798082502;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yvgkPvweoyHeUBT0e+T6D91N1Y0YdTjLPzIwCqLTZdU=;
 b=T4sLW3ihAG7V8qbbfDyRV0oLWFOd7JB+4UO4SubJVMO3bEzkqsUQM8UGSaScf+JcQJ3Y
 X46V+ky7SWkjpx6pkwc7bule2LV53t+CQMHGXKe5K5WBlS6HcwAy6V/Ovh3CSMGatMTJX
 FLj+ntFjQqVd6t3gsvpfZOSeATI9RzjwxttWinn7vhN6zQzxe+wy59Crs7zGmoC76czre
 yR2FQfIS38KWDFE0VfTzw4MIIF0DtSa7CDzGzqeFpj0ofJoUUAzXBVWG9DjFicnOMTatq
 SkCszIARSGcH1KvMMyd7skR3m42ah+ftaRPUdhvjdtNt7PKgkcCLZrnCzxIpBllJI6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 71F2D1F000D9;
 Thu, 24 Dec 2026 03:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798082502;
 bh=yvgkPvweoyHeUBT0e+T6D91N1Y0YdTjLPzIwCqLTZdU=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Ub5woFvADe1wfp6Ls8MZUoETcUP5M4mwJxwCeTeoMFI0LTfJ8u+HsPJsnUQLw756o
 J76m8bB99lWHILcoo/OXSgWd/ne9BCqryowdz0FgJJntnm3OTF4Oqmp0b569UdlXQg
 fNU38OE6d+Ii4fvpK40ViagSHaEPrjTcjZ6c9hI6KXYtyVeirJW/PUlQkkoZdSPUwd
 Q43TEhOjeRPGzUAy15gwS4heeSB5nT35geo8JdAl+jfnpl289Mkn7o58f/4HUqhnCH
 mhFG6SZ6WENN3/06ggYVxbBxEo62Ij+aftS+kESTMr+iIrrPh0t3SySNBRLPWEdUbz
 qVCO3ogAwLnKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C841E572DB;
 Thu, 24 Dec 2026 03:21:40 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:21:37 +0000
Subject: [PATCH v2] drm/msm/mdp5: Assign new pipes to planes restored on resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-b4-drm-msm-mdp5-resume-pipes-v2-1-90b1f682e7ca@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32PQQ6CMBBFr2K6drQtFoIr72FY0HaQmlBIBwiGc
 HdbDFsXs3iTnzd/VkYYHBK7n1YWcHbkeh9Bnk/MtLV/ITgbmUkucyGlAH0DGzroKI4dFASkqUM
 Y3IAEJdZK5UrajHMWFUPAxi27/ln9mCb9RjMmZ0romhB0qL1p0yrh1eMywnEwhVpHYx8+e8lZJ
 NnRR/7vMwsQYJqyKHiGQhT6gT4+fHE9q7Zt+wLhYTbY/gAAAA==
X-Change-ID: 20261221-b4-drm-msm-mdp5-resume-pipes-9ea55652d300
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Daniel Mack <daniel@zonque.org>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082500; l=3303;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=CKBeRdhDAAAudv29VNdQoN8uzaNhtI0hIghtxVSzc/o=;
 b=Y7Nfbo7bJArFiSosg9ZooRQVuU23uPZQjEYm06l3UOZBRXz4iVVWNQbxrQxlEeVDxwFe4rIoJ
 HffrSnEXOZ9Ccd1AgGhGObGMomvHIxc8redWERIyGgyEFskHtVVhgyO
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Content-Transfer-Encoding: 7bit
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
Reply-To: emcp@enser.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Erik Peterson <emcp@enser.io>

drm_atomic_helper_suspend() commits a state with all planes disabled,
which releases their hardware pipes in the MDP5 global state.
drm_atomic_helper_resume() then commits the plane states saved before
that, and these still point at the released pipes. The plane check
keeps a pipe the plane state already has, so after resume the planes
scan out from pipes that the global state records as free. Another
plane can then be given the same pipe, and the next suspend releases
a pipe that no plane owns:

  WARNING: drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c:138 at mdp5_pipe_release+0xf8/0x104
  msm_mdp fd900100.display-controller: PM: device_prepare(): msm_kms_pm_prepare returns -22

On an LG Nexus 5 (MDP5 v1.2) every system suspend after the first one
fails this way.

When checking a duplicated state, take the pipes from the current plane
state instead of the saved one. After a suspend it has none, so the
check assigns new pipes.

Fixes: ec446d09366c ("drm/msm: call drm_atomic_helper_suspend() and drm_atomic_helper_resume()")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an LG Nexus 5 (MDP5 v1.2, video-mode DSI panel) with
next-20261221 plus the pending MSM8974 IOMMU series v3 [1], which the
display needs, and other Nexus 5 fixes. 10 of 10 s2idle cycles with the
screen on and 3 of 3 with it off succeeded without the warning, and the
plane had a pipe again each time the screen was on. Without a fix, tested
with v2 of that series, the first of three cycles succeeded and the other
two failed as above.

[1] https://lore.kernel.org/r/20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com
---
Changes in v2:
- When checking a duplicated state, take the pipes from the current plane
  state instead of looking them up in the global state. That lookup did
  not hold the global state's lock and could use it after free (Sashiko)
- Both pipes now always come from the same state, so neither can be
  leaked (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261222-b4-drm-msm-mdp5-resume-pipes-v1-1-cf97703e117b@enser.io
---
 drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
index 7e878c698247..3ee19561e0cc 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
@@ -336,6 +336,20 @@ static int mdp5_plane_atomic_check(struct drm_plane *plane,
 	if (WARN_ON(!crtc_state))
 		return -EINVAL;
 
+	/*
+	 * A duplicated state holds the pipes the plane had when it was saved.
+	 * Suspend has released those since, so go by the current plane state.
+	 */
+	if (state->duplicated) {
+		struct mdp5_plane_state *old_state =
+					to_mdp5_plane_state(old_plane_state);
+		struct mdp5_plane_state *new_state =
+					to_mdp5_plane_state(new_plane_state);
+
+		new_state->hwpipe = old_state->hwpipe;
+		new_state->r_hwpipe = old_state->r_hwpipe;
+	}
+
 	return mdp5_plane_atomic_check_with_state(crtc_state, new_plane_state);
 }
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261221-b4-drm-msm-mdp5-resume-pipes-9ea55652d300

Best regards,
--  
Erik Peterson <emcp@enser.io>


