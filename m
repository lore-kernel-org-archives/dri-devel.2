Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B17E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KZtsTYLF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D863111325B;
	Fri, 11 Dec 2026 15:17:35 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D71B10E9CE;
 Fri, 11 Dec 2026 15:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797002243; bh=MOWPbSoE9m7ncP64s5flRdgzqJgC3IQlEOi6Hm+xhPE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KZtsTYLFYO1hnDVmPaaLJaLvGOd3MPEDnOUoezFPZ+36R1N7/hS39TlWNcyw4qM/C
 WYYm3AyEHc3FkW0ZDKez4/dTTAf5ZZx2E7yh2iYt1RL4/W1mGJUdSo2D2Eg9TrVhXZ
 bSKxsYNgrZ3wAQhBD8hU7BuyOWGmAhhsEkU1qKPI=
Received: from ThinkPad-T14 ([240e:428:9025:7fb5:e2ec:2bb4:b99:b9cc])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 4523A40E; Fri, 11 Dec 2026 23:17:18 +0800
X-QQ-mid: xmsmtpt1797002242tdvbu6wxf
Message-ID: <tencent_BE9E2FEF2ABDA32C5D93E2D2494D0A221609@qq.com>
X-QQ-XMAILINFO: MEx+xBdGVwfVIPBlGd47aC/FI8q+cUtHKZS7RPHwzBNbm0T+Ukl6HJxa8eDSrX
 l7yS8WIjECRxWsWItw9oVroIIr2Yn7XV9AbvCEWVzhZJEqYRdahNv31pKp38OrdiWkpK3kNfyGUJ
 8gZHqcmKutwM0wk+7QPrfP/AXW9UzPm40Nd1UqTZNPM2Z8t9OGoQLuyVssqsDZ+WvwbckJaWsQhY
 d+sLzL9/fvpR5aGODgNpj+sZ2dsBRpOZ2x3l2go6z6JpyqDxPE0hGQTw9xrS4K7VtnVCi7MYrG/c
 XaY7v6pqfdlThCvfzpm7P8a04KNHiAVYG5g6NPoJc1nYJHTNhqW3LoTdTO8YyOOmnWFFm7J9EfDq
 CjxS8Fq7hvQ6BIJiXDL6wrkY15IDwwQGzHsre+db8I8XvxkYP4aDbgEtn/ZOhlqrsax1FN6Bjvg/
 ZhQvelR7ndMSZZGY1k61N2aGsi/P1RejPWUWaX+rnaqTW5p9TM+dlFjpMp7DJ+l3Ga59DoKU481J
 14YTXK/wnz/MMMmFz0+SrQ0D+mEl0H+iVOZdhGyXf57f7fnC5c9LQ6IQV+OWkzxGaZT4FdSHbRk3
 Z/5BHMENVseDRAABy/Vo3vFmWKIWCZlERln1VbLYg/hh3oCTXXnls8k4Pkw5EroUygtgXb/AWcYc
 m5PAoEFE62mo1KDYIKvwSQSYPPdkQBuFwidDUsnJxa5/HaloLGU/3DfQHw3Qg3tzQQpd17ueD5pq
 KlccyV0tLb3ZQIOtL/0WtRZI4CfByg+O1d6LylLpZw/dbd2fHxLq5zdAqw2mFHKF59G31lJZPw5R
 WH2TdbV/T3WaaF37tFCMdmft3eITgUgsbKCtlE4tKAgfTRPdmABcG0FiRnTS1g5wHwYvNUPwDVU9
 zc6snpMkwgJVtfLIL6vq6d/Nem2CXdiyCBNPfNOLge07CP11bOoS6tI9DbS8ZJM/6Jtuw50G6teH
 Wyup8T2nmr0aNZ2e2BKc7JQqpX0IB8VTtJgwh7ZvyVyblym1wUvbdXWxJ+o39yNjtPr8MYkFz7X0
 bCxsSPDGqujvyHr1Ssy0QME/RKUx647Wv7Fy+dTpkJMyR43SCr
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v5 5/5] drm/i915/display: Force a full modeset on HDR metadata
 change
Date: Fri, 11 Dec 2026 23:17:17 +0800
X-OQ-MSGID: <20261211151717.178036-6-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151717.178036-1-fighters390@qq.com>
References: <20261211151717.178036-1-fighters390@qq.com>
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
index a16e1cb..70464b4 100644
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

