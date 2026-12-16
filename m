Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F9B606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=s4Tv7+nk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61CA3112763;
	Wed, 16 Dec 2026 10:48:49 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C315112756;
 Wed, 16 Dec 2026 10:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797418114; bh=HsZX3ee6KC86SJqmQhYKcUQcnEQOqgHMCtkq919ED5g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=s4Tv7+nkq+bBu889T3U5s6Pg0mTOYdSA9Sq6jCQPqRwGW7fPIcIyxVmoH1vR7sPUa
 ADmriyAOE8XluzzqnfjHOjtiqRkEzLihE2ToxYIH7CU4UagTfqeolm0jemLfwiGmRz
 tnmY3ri8NcSsFbnEHKFkS3sF07BQQAhv1imI7aXo=
Received: from ThinkPad-T14 ([240e:428:9026:4875:3088:a20b:70cb:c5c6])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C1E06802; Wed, 16 Dec 2026 18:48:30 +0800
X-QQ-mid: xmsmtpt1797418113tuj23c3bx
Message-ID: <tencent_E7D25D7A81497E84C9B3FBDD88F7A8255506@qq.com>
X-QQ-XMAILINFO: NVJ0hJNx7N5Sv/VN5tmMf/b1SJOq13CwDQD5pAN9edNe+RcSgluT6mdEwkDEiY
 UzUGCLOh1L9aGT+0aWvwLi6RYHnd2BALc+LanZm/fjOeeoex4Qk0GYt2CAYYxqDzCTYlitCA9TQg
 w3ToJzHLb4clmEPtWcmL/uSfCCbMX5/7M9Xr5s8OR9YT6ehpvUu8+X2KpHo66HOwE0G9PfoBdmgZ
 5ilOOEX6xJtsGKIxyFqlUqG8pFvKGHLjG7nYyy474A4T1Plg9zB+Vt7ONpTkKDGO76FjZzAjqq0F
 LQVo+vVyRmt0CzvNum8YkruD0DZl92ciSdzqVct9eG7Cr5EZ150Ib17juu4TzrMpS9cSduYqh3ge
 h6MOPebqeqFIunjGJpQpNJIbmgUBBt0wT2DuO/y7bsx8YPW0A63t0FVhhLOI3JfIrfudINjZnBrR
 TGtDXB0+alOht/Eo5pvdQ/OcTqarnuxVnc1/81cPtNmVCJ2ET7YtOV31RW8A/WR/vCSaAvLAWZ1V
 89gHawQH1uwemTObD5F3ZX4L8VTj0OWuRvHgaJt8ScBqhN1mSCL2alldpJFVSOkkt/EtXKO7MsSf
 7kmVeEYgmUvwnk9XbgblX7g7kwSHoySIdPMcf4BJ+3w5wsNn++emZn3L8iRa1jyy8C5FrxTo6wxM
 LPR0KNKNdLCbBovvOCblUYfA1m9a69r6hMkXEjwh0ntNKvBCnC0tBoX3/drhKuQbSV3Qfynctr6R
 3ilGudp7DDpgq2qFsiTp1QRk7dsh6lpfxU6or2jf/jEBpftBeAz6/L/mbNomiplZ2/j0UgSRFdyZ
 qmPnLTbGiiiIxnooEyF1bm7sBfFJLimbKrQFQcG1VmqDIkhmiskJpI8xBKdaaVq3zk47GlQQTrGh
 xx7NGv3BhadLUsqIP0o+ujii23I5ZPUE83Sav+YtC/s3SKkfxYZUCfleVRRCLi5506cXetVuk2mS
 21YRPIKUPEgX+tcCO0TR7Wa8i7DdXna2tXmLZXZ60QpRcwpPUm1BXv3i458qlU4TpCgygVBtHKXK
 ixeJsDXhrrdcqQAo89Sw0672xo6kY=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v8 5/5] drm/i915/display: Force a full modeset on HDR metadata
 change
Date: Wed, 16 Dec 2026 18:48:29 +0800
X-OQ-MSGID: <20261216104830.68620-5-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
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
 drivers/gpu/drm/i915/display/intel_atomic.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4..a2efc1d 100644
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
@@ -141,10 +142,24 @@ int intel_digital_connector_atomic_check(struct drm_connector *conn,
 	    new_conn_state->base.picture_aspect_ratio != old_conn_state->base.picture_aspect_ratio ||
 	    new_conn_state->base.content_type != old_conn_state->base.content_type ||
 	    new_conn_state->base.scaling_mode != old_conn_state->base.scaling_mode ||
-	    new_conn_state->base.privacy_screen_sw_state != old_conn_state->base.privacy_screen_sw_state ||
-	    !drm_connector_atomic_hdr_metadata_equal(old_state, new_state))
+	    new_conn_state->base.privacy_screen_sw_state !=
+	    old_conn_state->base.privacy_screen_sw_state)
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

