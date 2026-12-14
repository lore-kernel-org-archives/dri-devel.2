Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF19606A33F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mhn.org header.i=@mhn.org header.a=rsa-sha256 header.s=default header.b=eQ11FUHM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5B2110F8C7;
	Mon, 14 Dec 2026 17:24:57 +0000 (UTC)
Received: from out03.mxguardian.net (out03.mxguardian.net [54.88.130.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE59B10E554;
 Mon, 14 Dec 2026 04:10:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by out03.mxguardian.net (Postfix) with ESMTP id 4C112AF6;
 Mon, 14 Dec 2026 04:10:11 +0000 (UTC)
X-MXG-Results: DI:6449; PI:0; C:C; S:0
Received: from smtp01.mxguardian.net ([172.16.1.26])
 by localhost (out03.mxguardian.net [172.16.3.238]) (MXG, port 10024)
 with ESMTP id geVbtgIrPgty; Mon, 14 Dec 2026 04:10:10 +0000 (UTC)
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
Received: from mhn.org (mhn.org [52.14.61.233])
 by smtp01.mxguardian.net (Postfix) with ESMTPS id DF7BB60AC3;
 Mon, 14 Dec 2026 04:10:09 +0000 (UTC)
Received: from graham-precision.int.mhn.org (136-56-27-198.googlefiber.net
 [136.56.27.198] (may be forged)) (authenticated bits=0)
 by mhn.org (8.16.1/8.16.1) with ESMTPSA id 6BE49uif013350
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Sun, 13 Dec 2026 23:10:08 -0500
DKIM-Filter: OpenDKIM Filter v2.11.0 mhn.org 6BE49uif013350
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mhn.org; s=default;
 t=1797221409; bh=QkInFtJdUOgFmy+p/vLZFO0vwYGIl/RSvYxsbsgnugA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=eQ11FUHMPxmsJmGFdNJzQLz/4AVu6lfVrLJxuBDzwAQb9qgGRef3isPtUKsQpQAoo
 gjd1OuqJXaFP7GNM6kqRjgkYzQ8XM3L96OSErrl3Efz6QK/O4bXwbzN39FPe+qaE7C
 pVyYW11J1EqS3hvbMOxIukVE5P/ra1HNO7kfCSMs=
From: Graham Mainwaring <graham@mhn.org>
To: intel-gfx@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Graham Mainwaring <graham@mhn.org>
Subject: [PATCH v3 2/2] drm/i915/pps: Use the eDP power-up limit for cold AUX
 probing
Date: Sun, 13 Dec 2026 23:09:53 -0500
Message-ID: <20261214040953.12934-3-graham@mhn.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214040953.12934-1-graham@mhn.org>
References: <20261214040953.12934-1-graham@mhn.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:24:51 +0000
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After correcting PPS selection on a Dell Precision 5680, the
backlight can come on while the panel remains black. Waiting longer
before the initial AUX access lets the driver read the panel
capabilities and train the link at 2.7 Gb/s per lane over two lanes.

During initialization, if the panel is off and the VBT supplies no
power-up delay, wait at least the existing eDP T1+T3 upper limit
of 210 ms. Keep longer delays and leave the normal runtime path
unchanged.

OpenAI Codex assisted with the code and commit message.

Signed-off-by: Graham Mainwaring <graham@mhn.org>
---
 drivers/gpu/drm/i915/display/intel_pps.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i=
915/display/intel_pps.c
index 049dd2912e60..a4c8749fc810 100644
--- a/drivers/gpu/drm/i915/display/intel_pps.c
+++ b/drivers/gpu/drm/i915/display/intel_pps.c
@@ -31,6 +31,8 @@ static void vlv_steal_power_sequencer(struct intel_disp=
lay *display,
 static void pps_init_delays(struct intel_dp *intel_dp);
 static void pps_init_registers(struct intel_dp *intel_dp, bool force_dis=
able_vdd);
=20
+#define EDP_PANEL_POWER_UP_MAX_MS (10 + 200) /* T1+T3 */
+
 static const char *pps_name(struct intel_dp *intel_dp)
 {
 	struct intel_display *display =3D to_intel_display(intel_dp);
@@ -823,11 +825,18 @@ bool intel_pps_vdd_on_unlocked(struct intel_dp *int=
el_dp)
 	 * If the panel wasn't on, delay before accessing aux channel
 	 */
 	if (!edp_have_panel_power(intel_dp)) {
+		int delay =3D intel_dp->pps.panel_power_up_delay;
+
+		/* Panel-specific timings may be unavailable until EDID is read. */
+		if (intel_dp->pps.initializing &&
+		    !intel_dp->attached_connector->panel.vbt.edp.pps.power_up)
+			delay =3D max(delay, EDP_PANEL_POWER_UP_MAX_MS);
+
 		drm_dbg_kms(display->drm,
-			    "[ENCODER:%d:%s] %s panel power wasn't enabled\n",
+			    "[ENCODER:%d:%s] %s panel power wasn't enabled, waiting %d ms for=
 AUX\n",
 			    dig_port->base.base.base.id, dig_port->base.base.name,
-			    pps_name(intel_dp));
-		msleep(intel_dp->pps.panel_power_up_delay);
+			    pps_name(intel_dp), delay);
+		msleep(delay);
 	}
=20
 	return need_to_disable;
@@ -1548,7 +1557,7 @@ static void pps_init_delays_spec(struct intel_dp *i=
ntel_dp,
 	lockdep_assert_held(&display->pps.mutex);
=20
 	/* Upper limits from eDP 1.3 spec */
-	spec->power_up =3D msecs_to_pps_units(10 + 200); /* T1+T3 */
+	spec->power_up =3D msecs_to_pps_units(EDP_PANEL_POWER_UP_MAX_MS);
 	spec->backlight_on =3D msecs_to_pps_units(50); /* no limit for T8, use =
T7 instead */
 	spec->backlight_off =3D msecs_to_pps_units(50); /* no limit for T9, mak=
e it symmetric with T8 */
 	spec->power_down =3D msecs_to_pps_units(500); /* T10 */
--=20
2.56.1

