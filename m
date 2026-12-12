Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2149606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=t1J0fjiL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D751C10E482;
	Sat, 12 Dec 2026 05:21:01 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29D0B10E3BC;
 Sat, 12 Dec 2026 05:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797052845; bh=z0Kj4JhqCeXbyn5gExp7JXPRaxKNYFVd3nPTkIAOY2I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=t1J0fjiL8HJTTf0oc8YjsQl8JDGj5IZrtbok72vJ2pcz+LTgMigZ1pnQUeIgT433X
 oQd6JhY00x3knHuNxBWatvr/DiJi9JuhFIO2bi9fMEVEwauttR3EaKOKFJfS2gp/YG
 asv5V3Etx5CCetKu6sIUbToOWLkeZeyaUWuaG480=
Received: from ThinkPad-T14.mshome.net ([36.106.249.122])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 5279E085; Sat, 12 Dec 2026 13:20:39 +0800
X-QQ-mid: xmsmtpt1797052844tpr4ydr8o
Message-ID: <tencent_22046F294BE6A4FA7431138988D067CCBB07@qq.com>
X-QQ-XMAILINFO: Nj+lDvaLCxoM1ImDyrzXK7p1FiCYKveZPiYzvPnjjXcTjQJHfou4HzaEEvwRkH
 h1hxXuC7oPV3lUu/XK5Mr9nsehaGdENBBR7/p1cN4VrSKh3kDNhZx5RwIg1xaAbJPhR4oCeExNmM
 vdHczmBZIQlBKY36KRde/suQEty2F+ilxmcPBzXumg+F6uKUx0cp97FEgC6BoHk59F2bmBIcEl0j
 uErAgQZQtat6cyfy0oflLts8JlB8GsDPS/HEn7nS1yTaRO56uNMlTaTgQBxo1faRRFaB65iIVqce
 wh3HlU+6EPnL6WM81iUfyHrGni9rd6WHJMRJONZRBfHgQhegEifwEwp6rOz4ZVSEPXe9tyEz6fAz
 aHPy8Pm0O2fbLehLTVlM1pITeZ/WBo5PtP0yBN3xOm9NsUoFMKuu7Z9eHX8CEaxtwce7icIBgqnv
 X2/LcDA3DdpLWUMvi77/YP2/fOcBtieqIWDi8oYv3tjBG7xAkWEirRGU3KqFV3utDsgBE9Pr91Lq
 p8yjRXfLvbtgtCUVLvUKmKUZr9wFocqShxa27c3axS+bA8QyFRa90V3WzYysPn/HjCydDog5q/KN
 WREOPiJPrzFrrmCtHeHR0rje+fIyCUHou4GqiJdnjF16PLbBqz98TrHye39E7sSzrl9SP8IZxJWG
 nNeoiqhbyy5dpm7If7Mh+VFtbnvz2Wr1TMql8zLcUNWlLtQo9EpuNfxXwI7nfNFhYYDqd8DNPtro
 dblldroAI8KHATgZHoO4PEY2qQUxrGNYzTCJzxyrNoU98Y5Y8WXkTpyxfl/rcajklPTlbBsTqbci
 wHLfmM0CTp/ovpjZygQ2B2TlrDYqiPwmnf+q0l/f7NPAjXHnb0nGIAdYWQ4D7pm1c4T+3v+vSbHo
 MW0cawkhxzECkrMr9C1WqGEarmSAfsFb+rJCslt7zhqqqaXvl9ctwBtDyyNu8+nxHng94iNhXIx5
 7b+Yq3J+Sj6VnCHb/2Xl/zNd8+bOlORoBatWTX7B3digu1gm3OlsNO4LTUQZSbvfDQy84KJYvJSY
 AU1Z7QoN1dTOcNfC85s2Q2LwuhgpfxGQmjMjfiww==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v6 5/5] drm/i915/display: Force a full modeset on HDR metadata
 change
Date: Sat, 12 Dec 2026 13:20:39 +0800
X-OQ-MSGID: <20261212052039.217059-6-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212052039.217059-1-fighters390@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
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

