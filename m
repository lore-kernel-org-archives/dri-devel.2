Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131DC606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=mhn.org header.i=@mhn.org header.a=rsa-sha256 header.s=default header.b=QcG8h9xk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0F4A10E00C;
	Sat, 12 Dec 2026 09:31:56 +0000 (UTC)
X-Greylist: delayed 419 seconds by postgrey-1.36 at gabe;
 Sat, 12 Dec 2026 09:28:20 UTC
Received: from out01.mxguardian.net (out01.mxguardian.net [54.88.152.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDAA310E32E;
 Sat, 12 Dec 2026 09:28:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by out01.mxguardian.net (Postfix) with ESMTP id E590064DCC;
 Sat, 12 Dec 2026 09:21:20 +0000 (UTC)
X-MXG-Results: DI:6449; PI:0; C:C; S:0
Received: from smtp02.mxguardian.net ([172.16.2.117])
 by localhost (out01.mxguardian.net [172.16.1.181]) (MXG, port 10024)
 with ESMTP id UC_5cAIqUtxH; Sat, 12 Dec 2026 09:21:20 +0000 (UTC)
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
Received: from mhn.org (mhn.org [52.14.61.233])
 by smtp02.mxguardian.net (Postfix) with ESMTPS id 87124404E4;
 Sat, 12 Dec 2026 09:21:19 +0000 (UTC)
Received: from graham-precision.int.mhn.org (136-56-27-198.googlefiber.net
 [136.56.27.198] (may be forged)) (authenticated bits=0)
 by mhn.org (8.16.1/8.16.1) with ESMTPSA id 6BC9L27W3797649
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Sat, 12 Dec 2026 04:21:18 -0500
DKIM-Filter: OpenDKIM Filter v2.11.0 mhn.org 6BC9L27W3797649
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mhn.org; s=default;
 t=1797067278; bh=KEi0P1yg9SqmNcKIrbrFfaBgwukPF97Et27gdpWrhAI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=QcG8h9xkxB0dt6m7ypFIn20tnjYRKW2Mx6McmQTvGYNUy+xfeJtejdmK0est0w96x
 jAcv3JQK6d705f05CC/r7fUn98xpn65gm6Q9Z6KAvqb895jHizC1XtJT9Z1V5p68ff
 JAfA8NbonSxoEoD/nKv3yYaCEjxWscnW7laSxCnA=
From: Graham Mainwaring <graham@mhn.org>
To: intel-gfx@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tvrtko.ursulin@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Graham Mainwaring <graham@mhn.org>
Subject: [PATCH 1/2] drm/i915/pps: Skip unusable sequencers during initial
 selection
Date: Sat, 12 Dec 2026 04:20:45 -0500
Message-ID: <20261212092046.11598-2-graham@mhn.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212092046.11598-1-graham@mhn.org>
References: <20261212092046.11598-1-graham@mhn.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Dell Precision 5680 booted with the lid closed and a dock
connected, i915 selects PPS 1 for DDI A, then rejects it as unusable
and disables eDP. The panel stays black when the lid is opened.

Validate the VBT selection before taking it and exclude unusable
sequencers from the fallback scan. This lets the driver try PPS 0
when PPS 1 is unavailable. Keep the existing checks for sequencers
already assigned to another encoder.

OpenAI Codex assisted with the code and commit message.

Signed-off-by: Graham Mainwaring <graham@mhn.org>
---
 drivers/gpu/drm/i915/display/intel_pps.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i=
915/display/intel_pps.c
index cb240b7d4..eb6b7ca96 100644
--- a/drivers/gpu/drm/i915/display/intel_pps.c
+++ b/drivers/gpu/drm/i915/display/intel_pps.c
@@ -372,11 +372,9 @@ static int intel_num_pps(struct intel_display *displ=
ay)
 	return 1;
 }
=20
-static bool intel_pps_is_valid(struct intel_dp *intel_dp)
+static bool intel_pps_is_valid(struct intel_display *display, int pps_id=
x)
 {
-	struct intel_display *display =3D to_intel_display(intel_dp);
-
-	if (intel_dp->pps.pps_idx =3D=3D 1 &&
+	if (pps_idx =3D=3D 1 &&
 	    INTEL_PCH_TYPE(display) >=3D PCH_ICP &&
 	    INTEL_PCH_TYPE(display) <=3D PCH_ADP)
 		return intel_de_read(display, SOUTH_CHICKEN1) & ICP_SECOND_PPS_IO_SELE=
CT;
@@ -409,7 +407,8 @@ bxt_initial_pps_idx(struct intel_dp *intel_dp, pps_ch=
eck check)
 	int pps_idx, pps_num =3D intel_num_pps(display);
=20
 	for (pps_idx =3D 0; pps_idx < pps_num; pps_idx++) {
-		if (pps_in_use(intel_dp, pps_idx))
+		if (!intel_pps_is_valid(display, pps_idx) ||
+		    pps_in_use(intel_dp, pps_idx))
 			continue;
=20
 		if (check(display, pps_idx))
@@ -442,6 +441,10 @@ pps_initial_setup(struct intel_dp *intel_dp)
 	if (drm_WARN_ON(display->drm, intel_dp->pps.pps_idx >=3D intel_num_pps(=
display)))
 		intel_dp->pps.pps_idx =3D -1;
=20
+	if (intel_dp->pps.pps_idx >=3D 0 &&
+	    !intel_pps_is_valid(display, intel_dp->pps.pps_idx))
+		intel_dp->pps.pps_idx =3D -1;
+
 	/* VBT wasn't parsed yet? pick one where the panel is on */
 	if (intel_dp->pps.pps_idx < 0)
 		intel_dp->pps.pps_idx =3D bxt_initial_pps_idx(intel_dp, pps_has_pp_on)=
;
@@ -468,9 +471,6 @@ pps_initial_setup(struct intel_dp *intel_dp)
 	if (pps_in_use(intel_dp, intel_dp->pps.pps_idx))
 		return -EBUSY;
=20
-	if (!intel_pps_is_valid(intel_dp))
-		return -ENODEV;
-
 	return 0;
 }
=20
--=20
2.56.1

