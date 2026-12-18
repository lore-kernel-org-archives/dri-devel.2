Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7447606A334
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b51t8XCm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB6DC10E448;
	Sun, 20 Dec 2026 11:04:07 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD7F71138BE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:45:45 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b970c6b56eso1046117a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797612345; x=1798217145;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Hrd+LqlpJuYpXdjvFFkZbVK2CzJ7TsVbHdDsze4Fqzk=;
 b=b51t8XCmAvp0iABXvZACn+UtPkSvEioKPCbLhdrmv/LG/bvYirR+zzss/yV+ZeHy6U
 daCe4LgzHgTqdaiGlndQD8OBh94YiPqAc/CnPmqG/h64GnZlp6QgxYDNSpIWxRYsPFE/
 a6iuk0cE3876gUsvrMg6sTAvadRYmOMaCrHamofq6W+R6pebA7AUQUptg4+YDpDjlOeO
 9gfQCTn45pJ97/6GrmjlH73SN2VlIrsh770JioXQE9zObJ/MXTFFm9FAThMxUYKlw0C/
 oms0ggbGDQaxoYNJ6m3goFs1MmZ8s1gtCXEwTuT6HTMos9QZMRW0W9uABHeJK/cFvOoC
 FvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612345; x=1798217145;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Hrd+LqlpJuYpXdjvFFkZbVK2CzJ7TsVbHdDsze4Fqzk=;
 b=24iFhRuWE1rtAtCCik5lbCCL+wsDtEYYlt0EZ3Ey0fG9qhfSvR6MC7ncnerxfGRmCo
 q3dhce9CaQ/eRBnzbsCfPleLIXvw2csWjla2FY+rPo2X1SWFt51K5y1RfuUnKvV1BlMk
 5QBh2Uk82o8UDuJQTNzjiLwf6Fpl/ILLTe3nqyMCbV1+AGSpZr7+D0R3uiubwOW+fMHW
 jipPxGWmtL0FTrRKGFMsT4OXB4Sk++Wd6Ma4Kcze7xZoaCOBTR/WYPmOSJvcULuZmsPx
 ZvmQd5y7nDacgWOzhWF8bFTQMtS9jqfjTtR2lCjkz7hsGWsUJFCV8f2oWDE/+N8CJ7Vf
 2SUw==
X-Forwarded-Encrypted: i=1;
 AL+hErEjiLt/bcxyOWri4XbnGMu+LkVkKA5rmkwD9a8FqVVAPzNgrxFGUCmOzzlF/xmh/i9SJLhOpuZrGBI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHEJSXjoCdR78OpTsPnHe1DjuAKcPVnljF0uq+ZMejKWOkn6smr
 qwu0hCC5ji497tL2zND/VNHc9ZXa5Y2XzKTdxOxcyTNjHiAaGyPCC0RVco4vwy+jja1GQE81xgb
 eG7uw
X-Gm-Gg: AZFdTZdnVYlQAQNo2Drl4nn7JJj0KietlHpxxGcXjEuw3a5nxSw59b5DLMDWtBnLqlS
 8YR5pXo3DIpDRun3JQafjJrnMrmjOLO7iP8WMzOpoCvWXBhmKJR/IpxJ7dgn6Lc1vjXKg2zMruf
 AS1yOr70K3GcqUAg3uX/mZz9URNSRX9Eig11Heff0q74MRkVLbmMWcTxCJ2dI+APVS0IBdloY5r
 2pcyJBnWCs+zVObm+5stYRALcbvTk7aW+D4z2Cscl+IrbKcK5tTi4VXCvGnGBeKzTwdQ4oKWyac
 lisKBWbg0/a8LLGLXm3z6oB40xKpm5246QsIJs6G1W8vsRkjyzL1kifrCVvj0ZNDHqKAHpzM1XH
 AW3W27hrqvkTAKNHX197iR2P2OQq+/cwpn8eXGFpEmTLG/z5EWj9qZBen3TKukpCrM3GlJ6Okhq
 6NOA3ALRgg/JxbH35eo1arGvMge5QuCPBFA8rb2ed/V/70nx0ea9nAa3YdzG8IdDjTBQ2Ns+enM
 ApdGMvL2cOnu/rM4XIuv0TsoOywkPK05usK2rMPCBoYlrb5UeER6/2ywwXi3ILRZ/UwdTRg++WB
 3jbPtbGCDD2be13wgRmh+41WTa3fApd09eodCdAx/RWLCE8/
X-Received: by 2002:a17:90b:4c89:b0:3b4:1336:4f6c with SMTP id
 98e67ed59e1d1-3b96fe842dcmr4443113a91.2.1797612344979; 
 Fri, 18 Dec 2026 08:45:44 -0800 (PST)
Received: from localhost ([71.212.200.170])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b98939d534sm2926395a91.0.2026.12.18.08.45.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:45:44 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 08:45:41 -0800
Subject: [PATCH v2] drm/omap: reassign hw overlays left stale by suspend/resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
X-B4-Tracking: v=1; b=H4sIADRjJWsC/y2NQQ6CMBBFr0Jm7RiYiDRcxbBoy6A1luK0EA3h7
 lZx+ZL3318hsjiO0BYrCC8uujBmoEMB9qbHK6PrMwOVdK6oUhi8nnrxGBaWh36jcJw9I9WmVoq
 GQZUa8ngSHtzrF750O8fZ3Nmmb+1vCD/n/Jh2DYyOjDZ471JbLM3xhGIb6LbtAyOtUUWmAAAA
X-Change-ID: 20261218-omapdrm-overlay-resume-25b5882ff80a
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Benoit Parrot <bparrot@ti.com>
Cc: Andreas Kemnade <andreas@kemnade.info>, dri-devel@lists.freedesktop.org, 
 linux-omap@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4558; i=khilman@baylibre.com; 
 h=from:subject:message-id;
 bh=6qdP7PCdn4AdD2YehiIwuZIqBPKF448ib7muvwWqEv4=; 
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJWM3T2Sy6mpOR0TUMVyzJ0gAmXMNq+fnnh+/e
 7IN1DkTdHSJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVjNwAKCRBZNxia0/vG
 ZSHLD/9Sbdx8QqBhDiyVkKM/7O6BtlCMguGiuaO+Lr2AcSp/v705Et6v5bP1bnj0IOsjCcIyvJF
 vPzJkpFS0pS8DSswNYES+jA/W8YIp/BRZ4xeZWFL5TZ/iRxUt2G7hE0EacV+yBlZdLJ+foNXrL6
 DuccQ4N29OOYHQp927uv+G9yQUh8J2A/hiOb/vQBZte5Q1wp4m0yNWX5Npt8HnszNfHMkmU9Vx1
 HGR9ncCWMrtap/UqLj6VS5NRmQ/uVVrUpsxK6fHcYH1ZXXf08zm/EjWp1GhYLdtgnT9ZoCMIQMx
 STk68ZTEPSP8reuFAUX1Oqz3sCZS4yCUhkkypuCUpGghCaYRUjEvSQmHFyDGjcoqZ/DxOZYFAuM
 6aHaz5zlS+H/z5N8Tbr8SWGHkgpDwadsPgXETGX4RSzmLiCD1J+CurChCDxdhhQI+iqcBb3f2Kg
 b5RM+2pqpDXAIHPxe/6G/+oDT/LM7fxXRchhi7pjTqZ0IOZbEcKSMc08olaqNNY1z5Uem6PDTJY
 jXQMQMj1Y8PhkZeyt8KEGkGSB5yz9yKvxgtqy+gFzwW9M6qiokp21/22pxC7v+rUQyBDA6ZiBNf
 OXRKmLQuxaf4Vrot9KxHVwvFg8ktpkXrj/1bQaVhHLMiBLFA4JPMOHHsPsKFyEnW89ydFtOWloJ
 cmI1Yd4IJFePPRQ==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
but not omapdrm's global state.  Suspend's disable commit releases the
planes' hw overlays from the global overlay map; resume restores the
saved plane states, which still point at those overlays, and
omap_plane_atomic_check() keeps them since nothing seems to have
changed.  The map now says the overlays are free while planes use them,
and the next suspend warns when it releases them again:

  WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]

Drop the hw overlays from the saved plane states before resuming, so
that the resume commit assigns overlays to the visible planes again.

Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
Reported-by: Andreas Kemnade <andreas@kemnade.info>
Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
---
Changes in v2:
- Drop the stale overlays from the saved suspend state in
  omap_drm_resume() instead of in omap_plane_atomic_check(), as Tomi
  suggested; normal commits are unchanged.
- Link to v1: https://lore.kernel.org/r/7hld5ql626.fsf@baylibre.com

Tomi: resume now reassigns every visible plane's overlays from an empty
map, so with several planes a plane can get a different overlay than it
had before suspend.  Is that acceptable, or should omapdrm also restore
its global state?

Tested on omap3-beagle-xm (OMAP3630) and omap3-beagle (OMAP3530),
omap2plus_defconfig, 20 rtcwake -m mem cycles each: no omapdrm warning,
all resumed.  The xM also needs two OMAP3 PM fixes queued for v7.5 to
boot and resume reliably (604ef0e4d9d1, 20ae98b36071 in omap/for-next).

Found and fixed with the help of an AI assistant (Claude); I reviewed and
tested it.
---
 drivers/gpu/drm/omapdrm/omap_drv.c   |  3 +++
 drivers/gpu/drm/omapdrm/omap_plane.c | 19 +++++++++++++++++++
 drivers/gpu/drm/omapdrm/omap_plane.h |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/omap_drv.c b/drivers/gpu/drm/omapdrm/omap_drv.c
index 89a6d3b4aa6f..b2cd3b5f0765 100644
--- a/drivers/gpu/drm/omapdrm/omap_drv.c
+++ b/drivers/gpu/drm/omapdrm/omap_drv.c
@@ -847,6 +847,9 @@ static int omap_drm_resume(struct device *dev)
 	struct omap_drm_private *priv = dev_get_drvdata(dev);
 	struct drm_device *drm_dev = priv->ddev;
 
+	if (drm_dev->mode_config.suspend_state)
+		omap_plane_drop_suspended_overlays(drm_dev->mode_config.suspend_state);
+
 	drm_mode_config_helper_resume(drm_dev);
 
 	return omap_gem_resume(drm_dev);
diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
index e3f60046afcc..a75fb5bbc71d 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -43,6 +43,25 @@ bool is_omap_plane_dual_overlay(struct drm_plane_state *state)
 	return !!omap_state->r_overlay;
 }
 
+/*
+ * drm_atomic_helper_suspend() saves the plane states but not the global
+ * state, whose hw overlay map the suspend commit has cleared.  Drop the
+ * saved planes' hw overlays so that the resume commit assigns them again.
+ */
+void omap_plane_drop_suspended_overlays(struct drm_atomic_commit *state)
+{
+	struct drm_plane_state *plane_state;
+	struct drm_plane *plane;
+	int i;
+
+	for_each_new_plane_in_state(state, plane, plane_state, i) {
+		struct omap_plane_state *omap_state = to_omap_plane_state(plane_state);
+
+		omap_state->overlay = NULL;
+		omap_state->r_overlay = NULL;
+	}
+}
+
 static int omap_plane_prepare_fb(struct drm_plane *plane,
 				 struct drm_plane_state *new_state)
 {
diff --git a/drivers/gpu/drm/omapdrm/omap_plane.h b/drivers/gpu/drm/omapdrm/omap_plane.h
index a9a33e12722a..f0b84158cbda 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.h
+++ b/drivers/gpu/drm/omapdrm/omap_plane.h
@@ -13,6 +13,7 @@
 
 enum drm_plane_type;
 
+struct drm_atomic_commit;
 struct drm_device;
 struct drm_mode_object;
 struct drm_plane;
@@ -23,5 +24,6 @@ struct drm_plane *omap_plane_init(struct drm_device *dev,
 void omap_plane_install_properties(struct drm_plane *plane,
 		struct drm_mode_object *obj);
 bool is_omap_plane_dual_overlay(struct drm_plane_state *state);
+void omap_plane_drop_suspended_overlays(struct drm_atomic_commit *state);
 
 #endif /* __OMAPDRM_PLANE_H__ */

---
base-commit: 4349abc36a28204def69e83b241e1f9ba566a283
change-id: 20261218-omapdrm-overlay-resume-25b5882ff80a

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

