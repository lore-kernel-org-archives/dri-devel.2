Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19BA606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fmiXz5Cn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42E2410F421;
	Tue,  1 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D34B10E4FA
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:58:55 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-491971ac844so9573412f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796075933; x=1796680733;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lmxoPj+Y+lxXoVV6mOhlZvexRQiIxpJk20NV9f8/mL8=;
 b=fmiXz5CnjPsOfsbWry1NZ0tpBQqWg4EzBWduLubEE01MUxURnJbChByHBVi8M6BVQr
 tAbtp+kezZrHes629iaI9KOITgXuydrzQMsLq30LH4u7cVa4DqnqvmViW67VX2lRFcWJ
 j478uZfZZr4zm8TJyggd92CjVUsw+KJfpE41pnVJAQX/94rt4GPmAIoawsdchPvOGT55
 eRZorE5NWQvUtQn0dZbF73UFAu3q/2KqqzT+tLHm+XsMHA8/PtIc8YsElON/5eoaeNq9
 7GRd8wmRsmQX0aGk8k0cn2VzKZDdFmxkvqbMRTn/+fiaxgmn6rNs35/pLcvWbYxI+lCn
 Yhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075933; x=1796680733;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lmxoPj+Y+lxXoVV6mOhlZvexRQiIxpJk20NV9f8/mL8=;
 b=mKuWqPosmbOy6Qgr2X0Soyu5Zq3ZjDLqPIcIw8N36r2fCa3W5yAaVzBiFAWf/uhI34
 NVHuFQk9wP37BpwcV1LpajlmQn+NaQa4aArFzdIMqL53+qYcenIGTl5lY3DhffGjtY4g
 aUaYDwG98jXqK6xEu40p6o7Zm2yWi3PGtDU6LcJHiG3IEUxli4BW9zpLgVDnxePKTpVg
 CnAikKlqhBMDXHxlJwlSTjhDSxcAz8mOhWGEbO3Y+UG6D9mOVKVnX3BD2Wd5fq0kXNof
 EGt6bzaTB/rFcrNAuLbqRm6lPF0Xjs6EH0VHOQ2ghr9LO61EDj7rgXg8zenhjMseBkab
 YZ4w==
X-Gm-Message-State: APuU4Z88ySExebanLDgJslQTZ4Pr0DrQ/RDUT2MN0c/Ni4KDWz2vxQIn
 Nv9c6a5gQ7+stEeqfWoF/RLmY6bqhjD9moyMg7qVuwt3KMRDmYRiJPGFy5UQlKi80sI=
X-Gm-Gg: AZFdTZfLLjl1kKSiKUCJPaKr/Rks5bDZB/4sCex4iccsxZiI0d+O1nnAToZZMxBsMnb
 sJqVO9MLYbPxAGemXMjHL7g5Bv35D87jbnh/IeaHMm68GuPUNzyuRfZ5hub7QDDDeQRD36vYhj2
 Hqj3KqSfo4NOglOQOXyp4eGC4oHtespR2Pu8EsljC+IfDDkwXPEav7PstwlEs0H1h+RCAKA6ORE
 wkr4Jw+AqecIA4zk3t86jzpCVXBtNa4VnH+IByb9Ym2ZJbf4qgZdAhql1cAuQVUyVXhnuiMYhYC
 9zb7W4rd7s65SYO34hdss4qbASgvcBiGCw1Iy+D30rrvfGOjKgJc9GfBwkbq6QQqZoa0Z1gbQdE
 tyr1L5UG6fxfHbY4dCan+DNPriMA+HO8StIsmCW8egpKYykMrSMCP4k0ES7n76BPHlhpofTAXl5
 uGT471eu/3SgKNYoHD3x12pcTaoXwkA8dol9qYzIsvDE6cwBQyT305XOHDe5eNQ7R/HKtFA7G4z
 Ns+HF9+34lfD9rJnvYII7RMp+MmHQxay/YuBU3uOn2jadXY6GUzVPVraVV3Z9hqlBEo0Dv847xI
 8DV8Q0nrH8Zr/FJRP6Q/xkGXPoJ6k4qBQiMLaAjHqomoPh1qSPw=
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id
 ffacd0b85a97d-4abb4c7ac0dmr77794221f8f.53.1796075933539; 
 Mon, 30 Nov 2026 13:58:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:58:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:54 +0100
Subject: [PATCH 5/8] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1076;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=s1h49EDIKjIWpDmq/sKsch75lBV3sa18YSG0sLJwLbU=;
 b=VjI1pt8QI3B0kk5IKK8v2m08ORGoXU9vHSZWFw9th+toM29ex+ymD8+e5MdrBTSkWZwwqQxSs
 Nlhq+I/kyYzDK8hzieETcSDrbCCT/hHgNNvBd1MZynQLLOqoA9clFcD
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 3c73fd678fb2..1c65aedd3926 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -575,7 +575,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	priv->primary_plane = plane;
 

-- 
2.34.1

