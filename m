Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD69606D6FA
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iF1En/Iy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51A6210F475;
	Mon,  7 Dec 2026 16:12:00 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B808310F460
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:51 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so1734604f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659910; x=1797264710;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
 b=iF1En/IyZJexa05Et5oww/dXIGBDQ2ykVab20vEdX1UPD7nx+W6f4d2xYMHFLgbTmy
 6kHdAaai3wsd41E5mLcv+08f3SbwhXaoWvbMjJDo3i06U53o1uWMLj9hlLVjcU1YLZat
 ycSlWuKKgQYLTv9MZ9zHQncqka/P+eTs7wLFrYY1fJ+CkkoqULhBHDLILGAB1j0GZtAA
 rb7b9lNt1z5fRkOLyjP3zCH2tMZVcjxhgGR85Fuw/j8SOnuyQDJKuW7pF+eWmsbbEM5V
 sUqzEO+K+vh+KddVRSjrQ3OofhAOia5N4uaq045u/wQP8+2gengR+K0s7GclXhciq4hQ
 TyZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659910; x=1797264710;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
 b=eK6TWhwVcMcOt/CaZMeiP6qDl5GjIQ5rLNf79EhhMKAFSHCfeLLmii4Pjd9eEiguAd
 NZ4AQG4cvmXfn5/DL2KQwwXKoJ/dVrddnvGM0EeRPIZcYtjcfV9K6i4nCTEfwDOVmtsT
 4F9I+nuXg5d5pU/l2aXBg9P15MmdIuCXdxGAxvHEGeqySyvkgiR1VHNQEtY/JShtyJjF
 Q0QhvCpM/fVdF+E7/0CmGk/eDSgwDpJnZ8rBQRykLUoL/r0vJd+lZOtLQLyamXIgCHVP
 BLMUDInV1I/75+dWWst5vV5D3MZUQFWA24OQdXLwDSvul5lGtSZ72LEMpfHgs0aJ2rwp
 CzjA==
X-Gm-Message-State: APuU4Z/Xm/Pm+fHin/bSM9vmI73ELFQeXH3ysc64lnRQxnQwSnap9iMz
 XNrbW0CwMMKdhc1kwXGWMUhPvOLxo3NdH2Lp+6yC2owTQNnzJ7DB8kkJKdI9JYmbk2Y=
X-Gm-Gg: AZFdTZePFtM3d93pYzR/L20urly+n3sIXb6a0dGVX04N+DsW4d4zOXwQ1qj0hqd96Ss
 LkBQYG18D5no7RVKb+p2nbF50fLIFlzUP5BxiUZw7xPz6yYWn9mkUdXa28VW0F8ILd0OVOSQX+H
 5KnixzOUMDxPy0EjSgro7RK0zElbVBZkjjiiDingHj/76lFVYC+fF/Ox0Kp6s9ElhoEQIMmJ+JH
 2okia6Dma8kKU9j28m3V8Y1Odhf1mx5WrWmVQlbF8bEvUOeUkwGKPfy+6kOT4o7voZKRLWjdtw4
 5K9bYJ6EpDYHMbYUyFLUNWzjAcq73Lmt6tWBaCXHy0uvrUT1HU8RIO2xy75OjEbZ05UY7qWArmz
 MFzLtD4MMN5koBkEu2V0AygwM9cgavjxHTFRBu9z+zuEM2MSnZTBgHtUflYB+RFohA9QRTBxElq
 fDx07h4T0SYrv3WOeq3kmldClSLUoarI7znYv5ZlItQdA6r3173Xqb3M+7ep/lxp5YfvdihtPgA
 YhjJ9Pz6Xio4N55ytoW1tIBEbvlB2gCg6A7SlA3C7EkoaR6VHTtNro934c0wE4UCgKRIWFlNrJm
 r0wzpGCLLOW3CcXW8p7+bBQd1NNeayT5vztOYITYvTpJz0H0tg0=
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bbeb8cb001mr228153665e9.16.1796659909535; 
 Mon, 07 Dec 2026 08:11:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:49 +0100
Subject: [PATCH v5 05/11] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-5-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=gND3t8pfaHVfpUuWaJgIkCLNv/60/yjZBR1qvIynMH4=;
 b=vCnZFCUUH5Ka0ax3qKn+c9O6jVnGI82mYg1jQCus91fns0eAivaHpz5g63eJMn8ys1NIe1EQ+
 PGjn1A5a35yDKywJbu4vy94OwKCb9BzhBqi7IMyuRfzgzLCQXtvOzWC
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index f4bb94927409..224b8936135a 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -590,7 +590,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)

-- 
2.34.1

