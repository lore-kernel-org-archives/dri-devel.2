Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25722606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVxPSt0j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E8C310EA27;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6681810E796
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:25:11 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso35136095e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798367110; x=1798971910; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
 b=wVxPSt0jXSVtL2LIhyY1f51P6hwiipdfMp/tpCi/spphALIDT7yjJ9bCik1kkKx7Rf
 xsdskaCmcWJtLhDFK73cYijRxUQ3F7FDDxdWE4Q2oNKR1h2FPHnH7e+x9APWj+HA/GPc
 LTjg3M4/l5YVY0wEMGsQ+ZW17AVQKWPGmrXq8axYo7OyPlk1R7k+7I/VExc2NOW5Kvr2
 d8+1FyAyzAHrbh+0f4Q/jL7fTKFNSlZnTxHzDqR7xCb/7KT4RswLkIRmBYAyqjXnoHaw
 22yO5eSiJf0eX5ewHyzjsD1gsBACi8QYhfgHSmi9tgFno1fqQrvf1XHvjk1u7InpHrOR
 ELow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798367110; x=1798971910;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
 b=KsZjGIIrDeLv7A8QvHTGxYAfmsOaRVhIuw5MFyriPqFwTqpATcGkwrApb5C0GzW0UI
 lCUgEps3wFOE0oy8mnRuKrO0FrSo4ltleV2yyAarhz2M6IZxW+Ez3q/k5/NK404nZfzH
 BU+LGUGZEWwNah7aF7AnrkRqcg7AiHfNzH45BdMzo0/KbZicK4c1ewrGVK9nBB3QblhE
 a4f8no6cSJUEXZO3EjMW5S8rKA/tyeOjBGncncq4LcVK91KnimK8oJyiQeR69E2trmJ2
 KXZvb0Nsbr6Fl3lcRKE+qvSurrOgC4rTPxo4sMnXs0ji9EBq5Q9XPzH0L4CLnOVi9eUr
 TT9g==
X-Forwarded-Encrypted: i=1;
 AL+hErHzip/xLc59XOHCU26hBz7GwWpR8HPaevoFKzC5ziaU9YHNUzXRHT5J0VGnK3UgBEzhWiprqEtYtng=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEWdre2UnHRCUORVYdcA0jTvgNO2VGDWV27lNYhfcCPfNALtw0N
 ojPemB80FwNDhO7d8yiTDenP1tniqeVgn4fjKWsbS1kT7QpVn/KD/Dq3
X-Gm-Gg: AZFdTZdSkYhBb4qWzIKk1bAobIPYtPLY2Ou/c4Q8xo6ZgeHvEK3up1MBE672d5Xz4QV
 Y4+YLQaDhtxfuOXoZ3ySum8c28nAF8Zy/K/U41R4G+q8xv6HJdPjY60y3GVGPt3HPges089PAqm
 Hcf48EI1olfA6GP0M/W1fTM93rqic0pf9opmNAMHCwAmDcsBGvdmtlG2Qmi6Eg1rp0V05t9xKqO
 +FOk4SWOrQM/2VYngoEOVaSmHM7REfDYY+Msu4iqECbkFKbRMt0bk6sGia7iHTLkrM/1IOaHBXk
 NVVZ37QhjpfWkOUWwjQS2jqK9Zg1DmOgTUGvz0m5gK4Ct96QubaRNmoGU5AlY3JduRfr8odi/4O
 3CwYmBJ05dpG2pI/6YpdFBgtB4E4CSMaHz1NuIJmz770NZbXZ3NzX9TICam3sUHKIDr3xbTDLjT
 WoJfvq0AOsktvQVzGOVN6IU9B5/DBKswutpnDf+MPZXuNBuM5wXTzjnlVK8PAfR4TMZl79i2eto
 rt6Z/Qel/nWxExDu6pZ3CrFm/PAHYy/cxsZagCQmi27NwoLq7HUsVV/n6TeJf9q5V03FdcD8Jkc
 XchmKIeWSUV57rCU4TqMpO32XFLclHnIoxaeMQ==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id
 5b1f17b1804b1-4bdcf8d71c0mr268056925e9.21.1798367109758; 
 Sun, 27 Dec 2026 02:25:09 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e93f2sm632685115e9.5.2026.12.27.02.25.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:25:09 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Cc: mail@taterr.org
Subject: [PATCH v2 2/2] drm/exynos: g2d: Replace create_singlethread_workqueue
 with alloc_ordered_workqueue
Date: Sun, 27 Dec 2026 12:24:54 +0200
Message-ID: <20261227102456.7865-3-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227102456.7865-1-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

create_singlethread_workqueue() is deprecated. Replace it with
alloc_ordered_workqueue() in g2d_probe().

create_singlethread_workqueue() passes WQ_MEM_RECLAIM; preserve it so
this remains a pure API conversion.

No functional change intended.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..a470ee58fead 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
 
 	g2d->dev = dev;
 
-	g2d->g2d_workq = create_singlethread_workqueue("g2d");
+	g2d->g2d_workq = alloc_ordered_workqueue("g2d", WQ_MEM_RECLAIM);
 	if (!g2d->g2d_workq) {
 		dev_err(dev, "failed to create workqueue\n");
 		ret = -EINVAL;
-- 
2.98.0

