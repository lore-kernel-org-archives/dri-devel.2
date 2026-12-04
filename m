Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F7F606A687
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nSlyzPXk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30AAB112DEE;
	Fri,  4 Dec 2026 08:48:39 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A3DF112D76
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:11:07 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6b894d9a075so610130a12.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796371866; x=1796976666;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
 b=nSlyzPXkmvDLuk+JUDsKxrOGPn9sZzYBPiS0rLtOHHfugfQEtKyoIXdtF7ner0qztE
 bd4yRmA3Nvc7uxEJJUBz8vt/WLthKIlodtiV5yrVLEvGhF2G+eUnSwkgUlt6G4mTAfvD
 p3JNJSf/p3i+zAAhbNXi7JZaR6EyfXTZvktxc6eKj0coKd9VrEVKv9iSCQbd9cs0Oi0a
 DmDu3+SN+LvmavpTfp6OPpiahGBIla6oFhvz2kYzwhE75k5CaQrHg/j9aKbP+GTZ4O3x
 eHXoDGnShqppj0yeCeCvyi8McfFeRZ1rn7WrI97OBT8EtQJ2mLkBnbRxRpdVeNxt1WSE
 ViDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371866; x=1796976666;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
 b=SWQP5MBF4fiFA4YayESfTPlohacLOgVNSwAcukUAJymhd/FJdpUdkk/6SWYOMDFWPY
 fabzIYeqzE6/N/22bRhJCuBvwGVObq+Mc4jprpmFljT4ea7yUJUKo7Ro6OnjHVt+xMqX
 c/VvYG1jwe6kKDHudVDo8UzhGJKDk3HLxffdTv2wA0o3x4LwxLhRoGjNBKIVnO1NkhF8
 DBsn+tw6gJoozLqQS1O/ZDwW6782rWb3TaCZ7jIrN8Cqrd4qQbWECUGkn0ifAWPevT4E
 k/S6X03BIUbgi2QqRiL0hFZ2xRhyWvgHxTEETMhuMJNxB/uDTwtvLiElTvL8uak6sa+o
 IZzg==
X-Gm-Message-State: APuU4Z/XLGjrAg7FXMUzLQ0Xj0jDYgflq9Jja5ZtLgyXp6rOaFh7lY4L
 SxQmWLefrndi8MqlLtQQTj5msW6oo0pHvAkwgnaq3UZ29erxFz7JNgKgJ/EmEcFPLoQ=
X-Gm-Gg: AZFdTZdEMZNN+gkQtDWORyoZFSo8PCf3F2x8cvyDZpKqQvA+EmRgptmcSL2hBzYs+4t
 1WPdMO7gkeRznqhTamIEF5htTfrev/O4RBxdGdPcDqu2YpNSDAOhOixtS0ssyI+t2/pyTEd+mn6
 AK3MClg50PPLutqxnPr1m8LIQnUicTm6WECQwgHJNzfJSjC01RAjbvckcNbjI4MAZGvV5x+OUrt
 P+WABIj4mt+OimtgTV1FCXmvwQ2RaR8LsP7HWElEW6nxy1k/8D1aerMdNUtseEM1RB0iWps4SeP
 7iIRujdYGitWdbBlJosRDLvUhaA/wqbihI5U+lUqO0W7igChjXY4exhWs8nXZZJ1jBkMu/t6oYT
 /1/KS8LvyzpgXxVprtYB8WmL4pS1l96Mmcq1Ez2L+6MTkYL8iPW7VCBJ+9G9ky27M/h96nGaP1v
 vW2jX+132dEykFZD3hcdnwFJtEOgmoEmfL7yxbGMNH7fdiZwqgV5CT8rzSeyjXfrhE5Af8m83O/
 cjudniYWAOJBBuptREEmZHZtttIUHbbkQ8MHaucQgo7O+K+PKIS1AR/hE8B/t6xKEm1NaYfPtg7
 PgaSxP29W/wlblBXWcul6C85Bm/BK65267dhLuD8kg/BbiTlwxE=
X-Received: by 2002:a05:6402:eaa:b0:6ba:9b13:1726 with SMTP id
 4fb4d7f45d1cf-6bcc164155fmr732145a12.16.1796371865661; 
 Fri, 04 Dec 2026 00:11:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:11:05 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:06 +0100
Subject: [PATCH v4 5/9] drm/meson: handle primary plane zpos allocation failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-5-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=21NZInHuXqWsn/Rvw0qxha9Q2FarZ7bKoTIV30vMhHg=;
 b=1Dj2uQeg0DyXJJelppJpzAHyWd7ZTY8tK5aeVGJ8a4GSGpc7K7Whpk5lgcilZ947DvH2gjpdD
 vzI7tkjL5pYDBFvq4vJEhlDXpzom/h4dsm20sxUCTg/JRI/UnRklfzZ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:48:38 +0000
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
index 06b326bfd007..466be9b2d169 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -588,7 +588,11 @@ int meson_plane_create(struct meson_drm *priv)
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

