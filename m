Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBA8606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BewdhOpi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 970D810F03D;
	Tue, 22 Dec 2026 20:07:20 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 518AC10E484
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:06:40 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so451988f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797969999; x=1798574799;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
 b=BewdhOpiYEasLB4pYHWeGVFU3yGXNa4T555nfW4xOVT1fCL3PdOqeNtIUgJO3n3FTq
 R9kytnGQ5AkXo3BtR/d0v63drrebf0KA0D6Glx020ceuHl62RjRRBrBYeLPxwxLwh4xe
 ioqfgLyExdWbQXWjPsnmizAGTEQpi4cCLTBR/l37SFJuJ5Nt3YKxv9kJOdfn4W97yF5K
 3TFR7Ts3jrNe3uCwDjldUVlJurO/AVr1su14grQBhG14wnms8+Fi+j5xP3SEipvKSM6R
 Hdg7WnAOo1B6kyv1S3wOf33EfthTjrjIG4uUYeTC0IrM103jcgCmqRNCT7hMFO7Ginkc
 y17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969999; x=1798574799;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
 b=zmPpGIWGrQYJoY8TaB2MV/xKknKNPNPxcqvO6dfXviffpFLc1S0PqejhqiMz39ABrV
 hiCS0SQ/TQO634uSQbSYtsMcmcKx0QsyrX9Q4SFYevgAe6t1lqjk4JjJMClcXcfaDdO4
 eHRWECkoApm5jgkMNXlKRwInUOu3rJeigceYJWYqX10X3bxUQboeusUbkKDuqJC01onO
 /8VArRsHp0N6HRVQToSuJCXuKAEP9gR2lIkxrbWNY6k126DoddA3cKE8Jye07qESnGiN
 ejz3uILA9ibyN87z155nVDosnzPphcuV0Jo1pdPUxbWc4pSJ8nq45CinxmfrIFujRC6P
 FLsg==
X-Gm-Message-State: AB4q+uFoY+gJvjumgjCnPMU6+NgCiiBixFiSyrTSI/kSBs2L8nMkk/Q+
 QHWG8zZ5t0yvQ9ZWIdNFp0jXzGaBdPkErItsLgIqdXRyLDRyNbP7UTs9DKmv8o3waXE=
X-Gm-Gg: AZFdTZfrwb5PBn7sQLgfqgSWRVETuJ4J7S0VNEKfBN/jX22yZYB32VMOdHE0BnkEB6x
 jAMI2T2evXCqm/KWZsbrZ6BMVwX6ua50qmboBoCMk3COW0LJbK4iH2bC4HVunZkOh6MoIEcCF+6
 7qjEMB4NQRy2a14C0t31XpHgBuAJRsFyC8VL/7e7AhWYjzORP0vsTUS+c+qoeKPQAGrv/Fbx3AS
 VyNxBDSekdNohVdEYjMNTW3ssGQAysk0HxixJV130XUDNdqDjKmw/kEkoNhzvOKS2ig/MpBWuvZ
 FZyNyDvba2uOyqhMp0QYHr1jYHDoXUTf7O6k5+CU8Vrr93Rm4X81rr0hO8nnH3ulVxthHp1lxFx
 Q1souW6h455p+0wiMna39A30DXXZFQPoX1XDvCtl+uUhaMbY5qt8BxohBwRs4IhF8MaaJHtyQUS
 Os4mZd7Bhh93XJE2OPwuig+p9PuuaYbqdfTXsEVvAa50WXE44LrrczQ0bzIy63iXepF7lp+P4Q2
 sn3bgL2j6mx4AOpCZFnP7R2ZJh1LFyDocg6k+/Et+CTMfB1lk7098kgSVE3i/aplLr/O2hWuaLO
 KMXkTd3efBps41c9HX/qniIeb1Q7jP6CchLWcStPjFNfvbAqlRQ7lfeSbIbQkIpOj5kq30Cq
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id
 ffacd0b85a97d-4f13c7a5b4bmr1658635f8f.41.1797969998768; 
 Tue, 22 Dec 2026 12:06:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:06:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:45 +0100
Subject: [PATCH 1/8] drm/meson: only unbind components after a successful bind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-1-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1938;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4Sc04oI+GNC989CGilIoVpA/vSz2cex1q1pz/omoXq0=;
 b=l6BY2M+GuMXLco+lb27j+36/UqBUhZn3KxsK3Hj/raeFuontjt9NCVxN21w4heWPZWwt5doPv
 HviBpHBSwDyCTLDoAvFeKndfqW+pAoYSr+6d2X+13O4qdmNj8WFrmoJ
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

A failure before component_bind_all() leads to a WARN_ON() in
component_unbind(). If allocating priv fails, the encoder cleanup
code dereferences NULL before we even get there.

Return early in that case and only unbind components we bound.

Fixes: 6a044642988b ("drm/meson: fix unbind path if HDMI fails to bind")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index d6742e857644..ed6e45d02231 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -278,6 +278,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	const struct meson_drm_match_data *match;
 	struct meson_drm *priv;
 	struct drm_device *drm;
+	bool components_bound = false;
 	struct resource *res;
 	void __iomem *regs;
 	int ret, i;
@@ -298,8 +299,8 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv) {
-		ret = -ENOMEM;
-		goto free_drm;
+		drm_dev_put(drm);
+		return -ENOMEM;
 	}
 	drm->dev_private = priv;
 	priv->drm = drm;
@@ -411,10 +412,9 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		ret = component_bind_all(dev, drm);
 		if (ret) {
 			dev_err(drm->dev, "Couldn't bind all components\n");
-			/* Do not try to unbind */
-			has_components = false;
 			goto exit_afbcd;
 		}
+		components_bound = true;
 	}
 
 	ret = meson_encoder_hdmi_probe(priv);
@@ -487,7 +487,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	meson_encoder_hdmi_remove(priv);
 	meson_encoder_cvbs_remove(priv);
 
-	if (has_components)
+	if (components_bound)
 		component_unbind_all(dev, drm);
 
 	return ret;

-- 
2.34.1

