Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6052C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b35y9sg/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6DB810E5E4;
	Fri,  4 Dec 2026 10:11:58 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCA0A10E5E4
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:11:52 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso5644375ad.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 02:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796379112; x=1796983912;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kcj6I/HtDv0sP/zpllDLs885zBiNMHTY6Qg9scjWWQ8=;
 b=b35y9sg/uPK2TJHIsVZ6GRrrosvZohKvDU2Q/pAT/A1+MTali1/I57nacBKyLowiRp
 1ZV8Dw7FCVDN2yei5GmoRZ0Awl7Kc3Zagpe/W1jM7nGXqHSXlt81VcOBYoTp6CKtGtzu
 JRqhAD5gS0e4xpZbYVCtFHLwBQ4phX4Jtws1w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379112; x=1796983912;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kcj6I/HtDv0sP/zpllDLs885zBiNMHTY6Qg9scjWWQ8=;
 b=26OmJVPOkxo+wFKWscXqQnXRO0wWDARkAKi67kJ/pfsCxSEetha33C8zpmh4MfF98C
 p0MsjXafHlzqGVmobYnim/9e5gyRzTNGhQbV54G1T4an7unfGWl7xwtFFpOUngL9j882
 DsW4nfrl7vV1xHzJc2BnnW53FlThSltTrY8gXdnManeIexPPI13KCSYfzSKiCFfrXMAK
 At5PH7N4SJfXr7YHf8GEkhHr5O5AfegSox2wq8EQlU1WLq/LIe26Kk6ulOgU/Gwr92Yp
 qVqbPo2fQhLe1HGvK//klyCLO9yf1SAmMc5bdYCJA7O2fDMwTH0IvcClr5GDS0Tfj/IT
 zhAg==
X-Forwarded-Encrypted: i=1;
 AL+hErENOI2F4vfcMD2jscxUvjn+/4PcvJ5TadZOY/FY2ttJquazB4HB/0+D9k+wRm7uGuTQ4cbN6yXEB4g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8bEeZPKJjK+DQczsq1GG1D61zJRDGyL2K+UTwHGWIszMjSLidn
 cwJabuyIQUD1r5gQiwP/9yTmblPJAEJDBf0SOV/GnIyWFn0qCeb30buouAeinItMnQ==
X-Gm-Gg: AZFdTZe6IEOc3b1rVDzlgsqwrp2rW+W00UhIeRQXxjOyD8ZQiET/hcycqr0gAZGRAgJ
 1V/lRp1hfdaEORFs5+zhKM2qj1a1cn4CqHdbDssYyiqNBNo/8MgSxsHkdKxvBMY+SL41Y5EjmHu
 EOhW5ZC9L2WwdFSTXuY2sCONuuIs2siNEge/1fYSnYQ5uBCmXMePKjZvbnfwRKoYWkP9tST2iZe
 NgTjE8Zncttg3qISw8UTKqjQ+GdSg1PrLv4z353czvzsrMuBNd7wddw9/eOMjeDEuuI5lRoXRxD
 i9THaU12SbkPcBTd3rs93SMISe8tcsHG6L3Uuw819wu93AJPOlAP0Hzj1bUtItGOfOw6YIlwVZR
 SDTMCzjiqr2qAmEyMBJKqBTnrxHjlnuEZ7/KCSXszJ3ululnQ3XBdDCTxb350+0k0KtsGol7imz
 8YiujzTTnUuOqXrljHmgqAeg1p8Pn2YaBbXPU84NGDyzM5tW8QlvNusSVl0l/vt/zP/3nEmFLLc
 1Mga0MFXkUr+L8GhCRbIh/QBG2cfNSGVL+AzLmijK+0aRG3foKlXtmEhJ9MCGzDg16F7HSn3z9H
 pZoL04tZjysA+bxWtukdkCp/wGU8HcM/HYbD0rGijl4AsbHPqdr6a8p6C+Crr0dnKFLojFX/e7s
 grzrYdVmfYVwN/PhiVaU/dA==
X-Received: by 2002:a17:902:dac4:b0:2f1:9359:c2b7 with SMTP id
 d9443c01a7336-2f1ba2492aamr13789995ad.59.1796379112263; 
 Fri, 04 Dec 2026 02:11:52 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com
 (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c0e3sm8847665ad.33.2026.12.04.02.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:11:51 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Fri, 04 Dec 2026 18:11:20 +0800
Subject: [PATCH 2/2] drm/display: bridge_connector: Drop redundant
 drm_edid_valid() check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-drm-bridge-edid-valid-v1-2-dbce73cc6f00@chromium.org>
References: <20261204-drm-bridge-edid-valid-v1-0-dbce73cc6f00@chromium.org>
In-Reply-To: <20261204-drm-bridge-edid-valid-v1-0-dbce73cc6f00@chromium.org>
To: Jani Nikula <jani.nikula@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_bridge_connector_get_modes_edid() calls drm_edid_valid() on the
struct drm_edid returned by drm_bridge_edid_read().

The drm_edid_read() family already validates EDID blocks and drops
invalid extension blocks via edid_filter_invalid_blocks(). That shrinks
drm_edid->size and updates Block 0's extension count, while leaving an
HF-EEODB block count in Block 1 untouched. Rerunning drm_edid_valid() on
the filtered EDID then sees a size mismatch and rejects an otherwise
valid EDID, leaving the connector with no modes.

Drop the redundant drm_edid_valid() check to match other callers such as
drm_connector_helper_get_modes(), and document the validation
requirement for @edid_read implementations in drm_bridge.h.

Fixes: f7930e64c1eb ("drm/bridge: switch to drm_bridge_edid_read()")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 4 +---
 include/drm/drm_bridge.h                       | 9 +++++----
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 2202e6044444..c8406050226f 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -342,10 +342,8 @@ static int drm_bridge_connector_get_modes_edid(struct drm_connector *connector,
 		goto no_edid;
 
 	drm_edid = drm_bridge_edid_read(bridge, connector);
-	if (!drm_edid_valid(drm_edid)) {
-		drm_edid_free(drm_edid);
+	if (!drm_edid)
 		goto no_edid;
-	}
 
 	drm_edid_connector_update(connector, drm_edid);
 	n = drm_edid_connector_add_modes(connector);
diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index 12ca7f6fb524..80a032cb9b44 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -489,10 +489,11 @@ struct drm_bridge_funcs {
 	 *
 	 * RETURNS:
 	 *
-	 * An edid structure newly allocated with drm_edid_alloc() or returned
-	 * from drm_edid_read() family of functions on success, or NULL
-	 * otherwise. The caller is responsible for freeing the returned edid
-	 * structure with drm_edid_free().
+	 * A validated edid structure newly allocated with drm_edid_alloc() or
+	 * returned from drm_edid_read() family of functions on success, or NULL
+	 * otherwise. Bridges using drm_edid_alloc() shall validate it with
+	 * drm_edid_valid(). The caller is responsible for freeing the returned
+	 * edid structure with drm_edid_free().
 	 */
 	const struct drm_edid *(*edid_read)(struct drm_bridge *bridge,
 					    struct drm_connector *connector);

-- 
2.56.1.915.g69d5ec7298-goog

