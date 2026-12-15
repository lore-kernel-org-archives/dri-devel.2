Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77AA606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=blESEepP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B25B112558;
	Wed, 16 Dec 2026 08:34:39 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41CCB1121DC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:03:47 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso549122a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797361427; x=1797966227;
 darn=lists.freedesktop.org; 
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eMYDT09NyyCdZikJbcl6/gCrTsmrAAM/sDSW2q6p9MY=;
 b=blESEepPjzy9YxWJDqqHb1snqaSJ183gMZs/I+E22glMegbe8RP/LM06A2PJkRBvef
 mZ9hd679/zGIJYCYhVqwETWVVxFoMqKJYCQgkx7lQxOac9G0fPoB1kydw+CSHpsUkRXJ
 FJZbhxBXFgMFwL9jnzd2trrsqYg/XtNYfizXxE6jCbtBx2qytxj2VYsx6LUyN2o32o6/
 7rc1gIsDvgizafc/GrWewPVTrAfLseoxS2/U5t4LcCVUJXoRuh+aS3spFhleleUvfTpC
 m8mRF4d6auiv/+UDJsn6c4U6F29lP8N7sOPJUNXqZND4MPsRA3ocKxyTohV9/eMx4koB
 ucDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361427; x=1797966227;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eMYDT09NyyCdZikJbcl6/gCrTsmrAAM/sDSW2q6p9MY=;
 b=EIbjYE1/eI3JxNc5P4MBitNgYAlhkshL3YCGcR0wDaTUnzBwB8PeCNM7FjPaZoSj/p
 V0Eo1TBYPCpry/tKbrSsdVuIq05Zx6d5exH5FjCaE7+IZ+OVIqsPAOAnF14G6fDJGFJZ
 lbQDQGO2QsR6astBnbrSIXKLELKs5uVgg6uTZqKoTZl2gMg5vRYWcFKsCqoztUwnKBP5
 OLu9DTIWcorWHS6ozgjL+gA6vU6ISRZ7zii8ln5vJuUXPVNX3kj9sWKGjIwDDTN8aG/s
 vX7dM10Yu+lti25kee0xXsmAQYAEXkHlMx1OOo+FavOybEiTgtB0+6pJs+RbbZvmsP/O
 NRTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEPytvlJ2QNk0h3tR6Ofe1Q6VHc9MvFvxCKUPGyCla4ae5cMs8E8SdNZdylE2wVB8zjI+EoB4rohdM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFVxVXLf8PaaMZACqRaWCoNh4/hxgmERexC27J9HHKGOvwVMSGM
 CN1iVNnNLHe2iZCWfjP2cOqargBU9HTpAxLufy4ySag7UYxhXrnhSgHdxt+9gHvDOfc=
X-Gm-Gg: AZFdTZfR/Kz+6S+EZoi8JJf0AQ25JvVNAvfmwmJUMdrxvewMguSvFUiOtoKufREoR1W
 DLLeUc6XPcmENiAWHReWf0sgXADdwDKDctmxf1BD6paTlCnC+u3qpQp8K4L4G/Rtw2CaBZohrSv
 3KQqy4EjQRNggcDNrNbU+3nqrcYOpQoxqLMnWbXaoWPQ9MKayEuz6BX3naVS57Jpu4CRc4liVKU
 ljJpvrSdeVIuH3pn2kFLH/C5TLl0h3S1LzL81a+o4idgCaIDem4MO0hkNvQhkeNcjugv2lpXt7R
 LD6bRsOT/GXGihfBgmGWWxUfvtfQHuQfkc45drDwvd1kKPdiIutkrLUa8MvMAQoO8mJDBIY49Hs
 xzd8oSR+IH9ppoy8eEDqwMA5yt0ggUhZ5mSIWuu7RIdNzTcJGw4F+Sftj+mz8fsDcd8d9M/JWgC
 QKo75vxFmSzaLEwNyxX7NBJ5e83BWw2wIVQ6WUpkBGCKuqhP23lwe3a23JBPH9+5ZT+zs4ixuio
 ZkHFzZMLbnZBV0kwEyrkGdijpxVdOsjD8lSHRaFzDSaoV1fhIjmo1QM3nXfgIcjF4SAf9JZWCDB
 cJPjDeg7mIEeacwZroRHCBixhAEWiIStej2a8XmhAXwX6C0N7/6fBTrZYapEVLsFJl2i
X-Received: by 2002:a17:90b:4c45:b0:3ad:eb38:9778 with SMTP id
 98e67ed59e1d1-3b94607a0dfmr373837a91.48.1797361426694; 
 Tue, 15 Dec 2026 11:03:46 -0800 (PST)
Received: from localhost ([71.212.200.170])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b9352ef9edsm5506640a91.12.2026.12.15.11.03.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:03:46 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 dri-devel@lists.freedesktop.org
Cc: Andreas Kemnade <andreas@kemnade.info>, linux-omap@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, bparrot@ti.com
Subject: [PATCH] drm/omap: reassign hw overlays left stale by suspend/resume
In-Reply-To: <20261111224015.2003c9ba@kemnade.info>
References: <20261111224015.2003c9ba@kemnade.info>
X-Klab-Draft: True
Date: Tue, 15 Dec 2026 11:03:45 -0800
Message-ID: <7hld5ql626.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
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

Drop a plane's overlays in atomic_check when the global map doesn't
assign them to the plane, so that a visible plane gets overlays assigned
again.

Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
Reported-by: Andreas Kemnade <andreas@kemnade.info>
Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
Tested on omap3-beagle-xm (OMAP3630) and omap3-beagle (OMAP3530),
omap2plus_defconfig, mainline v7.4-rc7-14-g741be8d29b7e, rtcwake -m mem
cycles: without this patch every suspend after the first warns as above
(xM 19/20, beagle 4/5); with it, none.  The xM also needs two OMAP3 PM
fixes queued for v7.5 to boot and resume reliably (604ef0e4d9d1,
20ae98b36071 in omap-next).

Found and fixed with the help of an AI assistant (Claude); I reviewed and
tested it.

 drivers/gpu/drm/omapdrm/omap_plane.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
index e3f60046afcc..ba0008660e58 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -208,6 +208,7 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
 	struct omap_drm_private *priv = plane->dev->dev_private;
 	struct omap_plane_state *omap_state = to_omap_plane_state(new_plane_state);
 	struct omap_global_state *omap_overlay_global_state;
+	struct drm_plane **overlay_map;
 	struct drm_crtc_state *crtc_state;
 	bool new_r_hw_overlay = false;
 	bool new_hw_overlay = false;
@@ -250,6 +251,19 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
 	DBG("%s: visible %d -> %d", plane->name,
 	    old_plane_state->visible, new_plane_state->visible);
 
+	/*
+	 * drm_atomic_helper_suspend() saves the plane states but not the
+	 * global state, so after resume the plane state can still hold hw
+	 * overlays that the global overlay map no longer assigns to this
+	 * plane.  Drop them: a visible plane then gets overlays assigned
+	 * again, and they are not released a second time.
+	 */
+	overlay_map = omap_overlay_global_state->hwoverlay_to_plane;
+	if (omap_state->overlay && overlay_map[omap_state->overlay->idx] != plane)
+		omap_state->overlay = NULL;
+	if (omap_state->r_overlay && overlay_map[omap_state->r_overlay->idx] != plane)
+		omap_state->r_overlay = NULL;
+
 	if (!new_plane_state->visible) {
 		omap_overlay_release(state, omap_state->overlay);
 		omap_overlay_release(state, omap_state->r_overlay);
