Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14697606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=P5hFL56l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 873F310FF84;
	Tue, 15 Dec 2026 14:28:55 +0000 (UTC)
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com
 [203.205.221.202])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D100410FFA6;
 Tue, 15 Dec 2026 14:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797344922; bh=VF2JMJxWIEayVSDrTbrki5WjOYTKIBBMith/pjDaZ6c=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=P5hFL56l+1EzPXN+PAbuKUDprQICtOwl1NEBsxAEmgyr6fYnMAQuCkeEM4EUeuxDk
 o2JPWJ3CoSqVRR1hJ8lKnXp/BVwj9Pg907j4pllt23t/AknbPCKZ5XdhBogzJkmBGB
 bc65tgUKyR5j2DdttmSj1wiOv2RtD3QqgVewXVBo=
Received: from ThinkPad-T14 ([180.212.159.248])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 725B1C43; Tue, 15 Dec 2026 22:28:37 +0800
X-QQ-mid: xmsmtpt1797344921t9x1gnx44
Message-ID: <tencent_39C2042F22FBD9EDCEC61BC6723209243D05@qq.com>
X-QQ-XMAILINFO: OFpInORavztRj93yK7sVYyFQi3WFdbhHH1ibxk5ioxiVrR5o5buChKhwix9vb5
 yY8K8JgGUv7+xUIF2PIUfiaO6pEETkg/FqA82TDymNJG8XKd5xRlII10oPuT81Hd2jGgr2TNbo9s
 5OBieyIBaEJj8IDwIiOlgO/jVFo6O82Hb/sObMM+XBKEf1w4PD0ub/vKHTfTPxkFmP8cYaGA/yit
 ZGC3AIOQKRvTuVzpxmnAEkkeiZKFpE2J/dNCu/wNRRmUc5GJjWarIp0KOR1ymN4Lzar6HZGNHZXe
 8Kufp+oPvYV9N/BoaF7s4c2nEDDmcZGGaxQF4fBPvM6DGlfk2wvTv3PPDcI7zFloCnePjTc5OV2R
 hMp+ShKkDnYVnfNi9XM1FQxgVqqtq1lSdFjbf/czgJR5wrzzQqL/PwJsrlxQ0llC4YKI1NAb41fo
 1M2snaBKJRLD9NkG14+Kg3sVvQOahRsXaCQQMJe4PJSwqjJasaNqM4Ro2dK72bqPvw5Kgk4fQXaR
 ohgA3n9pmRXBHs53MQvWwn0ywjY3iTTnhT7jyBUNa9+7WbEcYOrS9udRCmZkkETB97wYuGYB9CMC
 BV93FM8wB7f4FHJq+aWmRielpQYsx7zRBZkg5hWK1Nn6NKFI3unqgBl9BVysv1Ywy0h7xXVv4IK1
 8s/R7i/ETCKvX9jpmP2j1CrpNwrwy+75X5tKylLrl5ZJz7DI/NLc8thyNbt3F827V+dhVvjjKeB+
 mANXBZDcUI4bmjQIxgTBt9eH2tB6YcBJ47G1fRZcij+saI7722RxGgnalNCFFZ0Gceel8THS+Mbw
 B7xC6vEA0VJbpYrr4LOYXaKND8XJ/jnulNyW4yQsqPX9hEZnAGUXOVHKfzeWgkYf3XCWp0Ejaryl
 9XN2axGFW8jVrseKnRQZT+UJfjblfNwdojiUOWPSR9wSOTWSx9QN/xRA2EzTo17Bx56eHVSec9jW
 dQzdCCghLM4LmflnGOisHLjhvQRhFOh8Jy9B67ITd2kOelzZ4lJTf57FwpYCMLr4JcYD0UjFaNLD
 ia4cG8Ly0O+5+jwK7tOR3xHCXeoTIsjKySguNSdc2+w3mVme2u
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v7 5/5] drm/i915/display: Force a full modeset on HDR metadata
 change
Date: Tue, 15 Dec 2026 22:28:37 +0800
X-OQ-MSGID: <20261215142837.193378-5-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
References: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

intel_digital_connector_atomic_check() flags mode_changed when the HDR
metadata changes. intel_crtc_check_fastset() then clears that flag again
when the pipe configuration compares equal to the old one, and the fastset
comparison ignores the infoframes entirely. A metadata-only change is
therefore downgraded to a fastset, and intel_dp_aux_hdr_enable_backlight()
never runs. That function also sets up the PQ decode and the segmented
backlight, so switching between PQ and SDR without touching the rest of
the mode leaves the TCON in its previous state.

Flag connectors_changed instead of mode_changed for connectors that use
the Intel AUX HDR interface. connectors_changed is not cleared by the
fastset check, so such a commit always results in a full modeset and the
TCON is reprogrammed with the new metadata.

Proper fastset support for the AUX HDR interface can be added later.

Fixes: 82ab75c4520c ("drm/i915/display: Allow fastset for change in HDR infoframe")
Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4..a9e984c 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -39,6 +39,7 @@
 #include "intel_cdclk.h"
 #include "intel_display_core.h"
 #include "intel_display_types.h"
+#include "intel_dp_aux_backlight.h"
 #include "intel_dp_tunnel.h"
 #include "intel_fb.h"
 #include "intel_global_state.h"
@@ -141,10 +142,23 @@ int intel_digital_connector_atomic_check(struct drm_connector *conn,
 	    new_conn_state->base.picture_aspect_ratio != old_conn_state->base.picture_aspect_ratio ||
 	    new_conn_state->base.content_type != old_conn_state->base.content_type ||
 	    new_conn_state->base.scaling_mode != old_conn_state->base.scaling_mode ||
-	    new_conn_state->base.privacy_screen_sw_state != old_conn_state->base.privacy_screen_sw_state ||
-	    !drm_connector_atomic_hdr_metadata_equal(old_state, new_state))
+	    new_conn_state->base.privacy_screen_sw_state != old_conn_state->base.privacy_screen_sw_state)
 		crtc_state->mode_changed = true;
 
+	if (!drm_connector_atomic_hdr_metadata_equal(old_state, new_state)) {
+		/*
+		 * The Intel AUX HDR interface sets up the PQ decode and the
+		 * segmented backlight as well, so the TCON has to be
+		 * reprogrammed even when nothing else changes. Force a full
+		 * modeset via connectors_changed so that
+		 * intel_dp_aux_hdr_enable_backlight() always runs.
+		 */
+		if (intel_dp_aux_is_hdr_backlight(to_intel_connector(conn)))
+			crtc_state->connectors_changed = true;
+		else
+			crtc_state->mode_changed = true;
+	}
+
 	return 0;
 }
 
-- 
2.53.0

