Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508C3606A683
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T3Mw/bIS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35113112D10;
	Fri,  4 Dec 2026 07:59:48 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0E4010EB1A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:09 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so124814f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796325728; x=1796930528;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
 b=T3Mw/bISAVdkUpte2VsW3CWoIvXXiOj60Yfe0iOMKhOpZXtclFGq5VXxMAJH+S4Dt6
 65fLU9Gy1U1C5sOGLiW158Ha00mqdfMPccICG/CBx1M2Mg1uU7svD1RFlOfkRZT7Vt+s
 nZcMGK3Qboj3uVY6QMzU2fKIIGG6vBynu1p7igikRlgChvrkqdQPFN/o9oncKColOHMs
 wn8mmMOjyZQCQaAZ2mZC3Qspk/20JaP56eWpgnDkpqeJ1LkpMrsQ3CPPMjLn6950xa6M
 Fy+Mb17uZGU2xoeKhmFPrkY/r1UbxAU2PNhGGi/V+fsvuzgCCWn7KEQMLmqLuCQ69nsk
 IKBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325728; x=1796930528;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
 b=1WyTzYXLJgqUbcln9zijXSiHe/pPnICIMG4CvitN5g64wZofmg+s9dN4aKrm6G51jA
 k2PCyfLtNQtvBlDJhjiR+gGvALZUXbvA/cxdIh5qhqXP2RELqIbhZ7cDwzNVKnw/peL9
 3nkPuNE5NoyUL+WrIcxZRfBM8zWoYmsp5oShvoEkUAJDdJuQbRhff/jHP10f8w+F/a0d
 qukQSok0EsGOsF9eqgH9xeuQrZuqM2Djd8N5w+4FqQJbYqqe/AVw1H+sKdq53J3upryU
 R9IQlv5FNsi6uoiobDJcr/efJ0pTigZgZ+IW6buBss5VArtCfHll+8PMlNmwmT1PRoLh
 GztQ==
X-Gm-Message-State: APuU4Z+87dmDHkpdl6BbQKKYILSdZoXZ8HK3ZTEhhgeoflClBtRmQ3/P
 rhKSjclaxow6Lr3nLZNFpu0dVhGON1kqY0QEIae1GCVOAMq0oiTRAcY5BULh1eEm9J0=
X-Gm-Gg: AZFdTZfnM243FJmLK6xpkcRG+JLn6sGG4Ib1Iqso3I5nYMpdxekOpA9rEcXbB9C5l6f
 N2LuPklMwXBqNvyWLvlH6RcA4GblppFlkHVJMOYQXErv5n31xed1QSUxnLfNtY0icSoynrGPJP5
 GITcrPpas3BNizJvJijYcvyjapFHrPI5mvEP1qn30AvHyrc5ZxkQFoyAn2RRFm3OGnRTy37kSZl
 Q9Q94gcuYwQlv+HaUS9psX1pnfOv4yi5tDe0h2CyAp3GIon9wbYK5FKoH64x/LyaMOcVjJFv3wZ
 Sudn2I/HPkn7gwUi0nfNZT5lMDNTaEau5E2eDfgvfG2ApFQqMBogxTK8sf57hPAwhdj8azOZMuI
 sCfU0ruMDDH/U/51iJPrVLdipWq+kGPbTpM3DN0rVv0iixzDTZ0/TBLCm/fw95Kujsba2BjoKLN
 17/RyEtMcB4+Bevacz/gO14eWptd9WLfQm8boYFhUN5FlNVjCXZFxfdOyJ/hxSH/b77MyDYnomo
 pkwp3tqOMkBpr+/bkURU0c9TjoyUvanF4YivD0319UmyzqIr7sZInXAngZTB9ENSbJ+5T9O2Ba3
 gTuMKurX9jhtnbWmwmkkJKdUs3vF4qyDLRKfdkqeabc8be8i7zo=
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id
 ffacd0b85a97d-4abb47b24e7mr86754161f8f.24.1796325728123; 
 Thu, 03 Dec 2026 11:22:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:22:07 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:54 +0100
Subject: [PATCH v2 8/9] drm/meson: clear pending primary updates while disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1080;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=DkX+3wMHaN+dsicCYvWtRZVapel6tq9E31O19zpJzKM=;
 b=gooIzGcQepmTMWfn9pT5b4fIDqBmbRdLTd1GjTH4VuhWkp2vjjntd71FWb6/DP/LukxxlNZIw
 pEd9fUGgmSkDUskFBjwD6PMCYaXFrICzs1AxiQoCdoFbHFMXTdKTOCb
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flush with the primary plane disabled leaves its commit flag set.
When the plane is enabled again, an IRQ can consume its new register
cache before atomic_flush publishes the update.

Clear the pending flag at each vsync after handling OSD1, including
when the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..19412d0d7432 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
+	priv->viu.osd[0].commit = false;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 

-- 
2.34.1

