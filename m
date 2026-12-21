Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B646606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brsRLzF2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0AB210F68F;
	Mon, 21 Dec 2026 14:05:05 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C60710F680
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:53 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so954552f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797861891; x=1798466691; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p0ztX9f1/BlPOoLqqYQ9yhRIygYGkzu6QZe/ChJ8aQk=;
 b=brsRLzF2aStIMutR/nnCuqZCa4NGbgjqmDcvJw4y1xKrFy6MXoa8gIHSzwi99k6IzA
 EwxQGPeK9Gorfn+0wz3nnOTNN4nmjw5VCJ4LYfSRLmQQobiL+BOIdh8wZpo6Et+3FuHW
 wPiStjsMMlddOKImUlQukor8EaGQLNEqg9BenXdTALvzfc1bxwoHxxSjla1317DzNMvt
 5enzQgoN79LeUL49VewECpWZbnQyua+iRIF+fU8Ps5q7DrAv3q2hW+2MysInvBzOJNR2
 GglN5S0DbRmcLpD4ulaB0fm3T/QCbIivyHQGCgurli92nq0/y7LNx8Jo9wI69Nz3cWbe
 VhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861891; x=1798466691;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p0ztX9f1/BlPOoLqqYQ9yhRIygYGkzu6QZe/ChJ8aQk=;
 b=b2R9wrhVipGlfpWiarTwKxNocfZc3JQqIPe7/qk5GeJiaS/bGmIiJSZwP7/qXi85dY
 kHNFjMGqvduWZ9Xuy5O2ql18JiiBUMNCwabsRshhpzlPd5UMEbQkj2JaSseqDh91dN6U
 ySWUKRc8PbliOyUN2SBglZBRsoPMOIqqLkhcH6D0E65d5y/TDZ8/KkChYGiD6uyrZPwp
 ARc7lqyf97ZGVModzr4FuHCeHaaXAxZNAB8y6ImB+QzpUpB8IOOe2oQcUSTkk9OW/Z+N
 pAtKUm2tmriJaUnY9+lYyMj+IbrQrpba6I5wZOfgBo/2/8uN/2ykqRHFXXv49ItVBRzz
 BFlg==
X-Forwarded-Encrypted: i=1;
 AL+hErER1xQ0gl0lHdlY13kGJGHxhgnEnH/7SHdV/k1/9x8qA7JIrhBmtnXdmu6JmZYvcdaPax7u6nJLhwk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGFNcZJh6sIFkPkBtFXx89n24ExRBrkkF5pBafBZOQhLx4ux6qz
 WGLrvo2d/B5Bh2u9AL/enO6GUT1laHuXHBYOQ7y0dCnCbb8mTI+Frs1Q
X-Gm-Gg: AZFdTZeVJz67p2uKTs+YK4uUcAr4wcbGIsfyiVUP2/vT9VUz/wjzMW2xbFqbZSbowbD
 /Cf31XtnPrBfuqg2kUYga9Ly2bYHjZquai+EQytYdo4Zv0wJGI1qP4jG6/2o19biL5/1v0r9hpk
 jQfFGpN0MTSEhOGXY6tIlZMw30gVdll76BtWgGq/cOWsk5Ngqcn/7Rj14fF9oJIa6Y/y5AvZmP2
 JGHEUSrk/9mcLwJdj5y6b+Rqhmo4eHr7+qPW9nUqGLiQKIejuBZQTmHEJD3MCps3/u4vNPU7YM1
 rkznWf57FAD3FPoAqmAXskRJf6suOkz8XueDWLd3Gn9Ce9DNUzk/DUIPZLgZnfCo6MLgVaAwnus
 VTgr4+QxsSQiPECFSxo8esT0fl7uDNFe5iMB5frxnyhNTtLh5ds2TN5KsgPJUchIdeeaAeSwUi5
 Ffp+WnYUtqf5ABqao9GvQuatSbzvgoxdCWjEyLAdYcVUh8wyvc/1hqhAIezTbbBZKW1l17WslTt
 zYpeDBxEpBoycd/ivwjfPEK5uIRxtvDy6N/i6FteRcrPsGYwybh/jpZNBE411uYKZ+NnkHNu9/b
 DS/1pff9h1L8/MFK8Liizwr2g37Al0yn+m6nRCIDHGpB0qSdsYZVD5MEW34bb72yrNaQK8BKmk3
 i4ZkGvaAJY0U=
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id
 5b1f17b1804b1-4bdb253d6c3mr113510855e9.5.1797861891209; 
 Mon, 21 Dec 2026 06:04:51 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f96d9sm280968145e9.8.2026.12.21.06.04.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:04:49 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
 Douglas Anderson <dianders@chromium.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] drm/panel: feixin-k101-im2ba02: Return init error
Date: Mon, 21 Dec 2026 16:04:36 +0200
Message-ID: <20261221140439.916486-2-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221140439.916486-1-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

If sending the init sequence fails, prepare powers the panel off but
returns the result of regulator_bulk_disable(), which is normally 0, so
the failure is reported as success. Return the DSI error instead.

Fixes: fac47b1ebeda ("drm/panel: Add Feixin K101 IM2BA02 panel")
Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
index c58d8fe0c384..ff92cecf65ed 100644
--- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
+++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
@@ -336,8 +336,9 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 powerdown:
 	gpiod_set_value(ctx->reset, 0);
 	msleep(50);
+	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
 
-	return regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
+	return ret;
 }
 
 static int k101_im2ba02_enable(struct drm_panel *panel)
-- 
2.43.0

