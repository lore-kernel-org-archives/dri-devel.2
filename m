Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00915606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDOdThtj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52C6810FDAC;
	Tue, 15 Dec 2026 11:10:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02EF110FDAC;
 Tue, 15 Dec 2026 11:09:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10BD961608;
 Tue, 15 Dec 2026 11:09:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797332994;
 b=J6TUg6TRbMMki38YR/or2xxuOkOSbLW64sgPxyV2AQeiGooJy0e4Bzoq3oZNwf4ZLyO9
 S+GVojuVGX9gG1UZqQWfSziKmTs49eEjJ7VBr79gFtB4OfYHVxShNc1gJTZCKcjEbOjZ2
 osB92IykLx69N4DaftUNHuLRk2tOmIsNgMEUJDb+UAelFNgetMwrah4ZlDfnVJX7c1JC/
 fyC6G7EXOn8bouaM2oFPkYKr94jnIEWnIdkz4bT47DQ8GnWbSOLyLx5OSzqmCnvZkEKZX
 +GTS+GGncjJ6kTDn4Gte9ILvYngi7GF130PgxmicvnkPVzcyhqzMARhS9Oj92f8c/sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797332994;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+lTXSPTxktZJbuRRd0lq+7rdosZb3QRj/+Z2eRBssq8=;
 b=JGiEqI1KEd452gIaMC6drtx0S/6KX/pzjsT1A4vFV+7qF3YTB3Sc+Ik0wAiBB3KYd7+3
 NTtQAv6uHYuDQSJWk6mUm263XsJ03E7bYCimbaMXLJGDc+mkG7Q+z1BEkCZgCqrcW5S+3
 6+zThOLqNkxhmbI8/jP2WaJKJGviVuPunvudq7dFeGPHWwOmZPWUm+PoVjDDGUKmgKzcS
 hn3NneYT3Ybf+O1bwYPqP9yPSaWnjiHnOo0+Amfcn5D5UQSFq/tpxyhZruiiGCFCfaoyN
 bTjV1TzwjdDEYzkWpfKBDbQ3CQsnB8twpTN6Q4iQC/XOyE+wnEPwdQgkON8awqJT+XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1C2F71F00936;
 Tue, 15 Dec 2026 11:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332994;
 bh=+lTXSPTxktZJbuRRd0lq+7rdosZb3QRj/+Z2eRBssq8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=SDOdThtjV7gx+aDeRQwofnWDpMqaBNirXB5uHT61bdbSJNzr59sdiyRYzIoUKLiAx
 F+lwmeS/9FmlozzTszOwLQORZazDhSvenjbwMJqIIOxkCcmNcZeevimyvE15G8Om00
 tg7au6GAk79GdNpgqNga8hmvReVOSVyFIs8XZPMBjPVpd6bpmKoh5aMkQClRoEPMP/
 2WsjBQULvKIQJ4U8+0E9FxGoeX/lPkGXcjhpDn+LnyBpA2EsDFmHeC+TVis/C+4fCP
 yZWq4kwdr8IjJyx5oyvhDgLCj+SLUGhJCVcXdkpto6/p/VL12mmI1BEIElcJO1pbX1
 B+5+UkMazgIcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 68AA9540B3;
 Tue, 15 Dec 2026 11:09:53 +0000 (UTC)
From: =?utf-8?q?Andr=C3=A9_Jerleke_via_B4_Relay?=
 <devnull+andre.nadox.se@kernel.org>
Date: Tue, 15 Dec 2026 12:09:50 +0100
Subject: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc" changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3ZSiXN3cxArdpIJkXTPjJAuzFAMD0+TkJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBZWLxTbwAAAA==
X-Change-ID: 20261214-drm-max-bpc-63b86d005ccb
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797332992; l=4070;
 i=andre@nadox.se; s=20261214; h=from:subject:message-id;
 bh=nK5dlp6wBaUAI4/uJW6ZmxzXiNWG+m70xeYjMShfcLM=;
 b=tCQoSZxlCTRoxyRw/5tybPq6+W+XZIrI6WtRIjnRHb/OBLrkHapg3mohWvMRJYuqD4D1ifhyJ
 44/0gVJna1SAZmb+74ovEVeStry+vfq+Dv0zUY30kyjYfOly86dwaQG
X-Developer-Key: i=andre@nadox.se; a=ed25519;
 pk=zdBmHvbvz6IHNfuYxvu6VS/9FTpJ+Am188Habh4YLsQ=
X-Endpoint-Received: by B4 Relay for andre@nadox.se/20261214 with auth_id=1879
X-Original-From: =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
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
Reply-To: andre@nadox.se
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: André Jerleke <andre@nadox.se>

If "max bpc" changes, connectors_changed gets set, and that always
causes a full modeset. i915 and amdgpu compare the old and the new state
and skip modesets that aren't needed, but they only clear mode_changed,
so it doesn't help in this case.

KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
the output stays the same. Still, the panel turns off for about a
second, right before the login screen shows up.

Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
already does if the output bpc changes. Drivers that don't check if the
modeset is needed still do one, and i915 still does one if the bpc
really changes.

Tested on that laptop with 7.3.8, together with my i915 patch for
another modeset that happens when the driver loads. The panel doesn't
turn off anymore when KWin starts, and the time from the start of KWin
until the login screen is ready went down from 2.1-2.3 seconds to about
1 second. Changing "max bpc" from 10 to 8 doesn't turn off the panel
anymore, but changing it to 6 and back still does. The drm KUnit tests
pass, and the new check in them fails without this change.

I don't have any amdgpu hardware. I only checked in the code that it
compares the color depth before it skips a modeset.

I worked this out together with an AI assistant, Claude Code. It was
used for debugging, for reading the logs, and for writing the patch and
this text. I made the decisions, reviewed the code myself, and tested it
on my laptop.

Signed-off-by: André Jerleke <andre@nadox.se>
---
 drivers/gpu/drm/drm_atomic_helper.c                | 9 +++++++--
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 1 +
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d..c88cc5788 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -627,7 +627,8 @@ static int drm_atomic_check_valid_clones(struct drm_atomic_commit *state,
  *    instead.
  * 7. &drm_crtc_helper_funcs.mode_fixup is called last, to fix up the mode with CRTC constraints.
  *
- * &drm_crtc_state.mode_changed is set when the input mode is changed.
+ * &drm_crtc_state.mode_changed is set when the input mode or the "max bpc"
+ * property of a connector is changed.
  * &drm_crtc_state.connectors_changed is set when a connector is added or
  * removed from the CRTC.  &drm_crtc_state.active_changed is set when
  * &drm_crtc_state.active changes, which is used for DPMS.
@@ -735,9 +736,13 @@ drm_atomic_helper_check_modeset(struct drm_device *dev,
 			    new_connector_state->link_status)
 				new_crtc_state->connectors_changed = true;
 
+			/*
+			 * Not connectors_changed, so that drivers can avoid the
+			 * modeset if the output bpc stays the same.
+			 */
 			if (old_connector_state->max_requested_bpc !=
 			    new_connector_state->max_requested_bpc)
-				new_crtc_state->connectors_changed = true;
+				new_crtc_state->mode_changed = true;
 
 			if (old_connector_state->color_format !=
 			    new_connector_state->color_format)
diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index acfa0932a..c35c469d2 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -1064,6 +1064,7 @@ static void drm_test_check_output_bpc_crtc_mode_changed(struct kunit *test)
 	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);
 	KUNIT_EXPECT_TRUE(test, crtc_state->mode_changed);
+	KUNIT_EXPECT_FALSE(test, crtc_state->connectors_changed);
 
 	drm_modeset_drop_locks(&ctx);
 	drm_modeset_acquire_fini(&ctx);

---
base-commit: 76b6d7efd758d08a06cd942306c89077dbd46928
change-id: 20261214-drm-max-bpc-63b86d005ccb

Best regards,
--  
André Jerleke <andre@nadox.se>


