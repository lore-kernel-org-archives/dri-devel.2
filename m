Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1B5606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Drf2FUJ0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C420110E2D8;
	Sun,  6 Dec 2026 20:15:10 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183A710E2D8
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 20:15:05 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-33fb4680717so2158836eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 12:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796588104; x=1797192904; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
 b=Drf2FUJ0gu0/XdiAd5zq3FSyxlnDJpLIvsQF4IY78kkpc9q7F2+C8vaUAHS6ISrw8K
 VLRkUWytBFokXp3TZWfpjip5aqL+YY1Ydj0Jv/NnOkZBbxUA/3tmXmsRn4VB1Pn+p5c9
 NU5WYQE37A9T9gFaqR4sD9Tl9fufAYcuFgmfoQ3tZ22sdOBeLnQvzdCgWOBau3lgV3R3
 K2FnDd8jY4wouuHC9azEsOrznH88pKjsndmEE8VdemGd/bCg/mIkqb/VDEj/TCY9/Tv4
 hRQiqz5Q+bPIAVcHckc8smv0GKlTxL6NZJVJmZzi6U10nAA3h9UCQfGrY1ikK7tDMYUr
 8VwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796588104; x=1797192904;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
 b=EKZFLTVPNj4vVLifLfmkJeXzxap2hy+15+WzEKP3kV65cEsMZ8vW+H79PvmyiAuDpl
 eZ7kCvzDddnO51QqDqAS2kxBsTcUMjy4mR9LyzsR+qbyGbpTY6ObVUdGLfrJwGHPyAfR
 f9GC9SLjmSlCRpLGXdtRO/zXAQIeI4cQYhxJkMNo5tn4mdwRvnq4QsWt3K1+P1vnDXbv
 TeKNlEsNwOhzLzpUrL16aE57B1R8t0eepQVhMr9J2QVn5tizaFuHT2qPz8jlnCYeR2mG
 q/9ce/e+ZLpBt/ZR3jmoX7uFK6Prlq61klidQeH6pafzy3ev4iCBiwaWiEQYTMgeEa07
 bSxA==
X-Forwarded-Encrypted: i=1;
 AL+hErHYal7a0rr0G7jX9W5ws+b2Txp6I4ma0Q2+OeYrfC2Dz2ACGfxhtLcFD9CWHKj7/H9aCvb7+6wQlzM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDZtwu851m8vmdihI3u6ID2u8XqHPwDKIKTcXx+HrhxNOROzt1
 K4aaubZZ6MvF8rhSXZeTh3UUnl8KjZpyj/zujVdx+Mktx7NXkmukhvWL
X-Gm-Gg: AZFdTZc31xhpIBmTUn7pw4ba1cAo7jWZClIelXpUQct8du84r67X7MB7zvLWbhhqJAG
 vu5YCLiMEu/I3vrN1pstDxdfPuG6B3N+vuLhtpqDEw/K3P93fNIATkSENAXeXLIzo0+vMHP5ite
 xSuRmnpvIqFzEBSPgsV19OWJNSyPHrQuyZEo/0WacnDMTXyf/fmWLYuAdgLN0XQLjJMMETnBIbA
 dbVJvAHmTKKioSa8EGLgZjwQT9f4PmoG3K8t+S4dEAl/uBRLbBIO4Bflhj8UiqgbY9Qg/gz/+L0
 NwRClJ+z1w9+2FcKX3ZUVbH1Df8b1gkY5FUUrpPSq1Wmida2Fn2eUHaBWnHQnokZuO2T5+hOD2p
 +sjWAN9DTw1MXQaxroPhgpEySAN8rm7eU7RdK0WiHD7d/winZhWJxoTeJ7n8iCxDFtET1r76h0U
 qvz1+i0UNsmAG/7a6c2i/laG2cn4LJUmb6l2edpTq6cXWt39OUFgB4+SvqLlbVVtxrnRmbNwm8j
 bvnLrdvaRaTx7IS9ggQDkyJcT72mTrk5An5IZXBYMtDAvaA0QKDjT18+KeoaCcx1wvrYsXn+qtP
 5dgWZ7Qx3WNvGl9fnT9oxQ8QoZcBaRVDDHlBVvEQGPT4lRkWRjwuZsuBqBc=
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr12962933eec.35.1796588104163; 
 Sun, 06 Dec 2026 12:15:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5e7dsm37576780eec.19.2026.12.06.12.15.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 12:15:03 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v6 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 17:14:55 -0300
Message-ID: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v6:
- Apply ADJ1000DIV1001 only to custom pixel clocks before nvkm_head_clk_hz().
- Decode all valid PIXEL_DEPTH encodings and track depth_valid/sync_valid in nvif_head_state so PIXEL_DEPTH_DEFAULT and pre-GF119 sync polarity are not misclassified.
- Iterate core->disp->disp->head_mask in corec37d_init()/corec57d_init() instead of hardcoding 4 heads.
- Drop nvif_outp_release() on readback error to avoid disrupting other live ORs or GSP-RM DP state.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 ++-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 142 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  40 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  48 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  35 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  33 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  17 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  30 ++++
 14 files changed, 416 insertions(+), 35 deletions(-)

-- 
2.56.1

