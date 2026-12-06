Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6296D606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjX2Rl00
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B720510E43F;
	Sun,  6 Dec 2026 21:56:58 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 159BE10E34E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 21:56:52 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso6025764eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 13:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796594211; x=1797199011; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
 b=BjX2Rl00HRR3sjPcmSWqLKZhS1XjVRfvVuvTb6UW/bPHKfMiEvUd9SCu3cXtXLqKaP
 mZlmh/Dzo41lNDazXFfRkJ44YVvZ/KYWfWSSYLQb6UqPHBEUmBrI5bIGvZD4gGfXLB/R
 W23B5GUJd8MUur8xsIogW1k2GaHYw6Cj/Xp5SwFbJepbVR1cIdPjXsFoPFYQOY4GEuCU
 H4w89obYKq5hvUbnNpX/yGghwXtA6IpOXLDK13HSnL1KHqHWjGN55YZ0G0XGjXL7qLBC
 XM/N8IGJneqmcQxj1H1uN+VquoG1YPHXoliAUiKTQt/Ma845U+2HNhoBf2cK4PViUpTX
 +X6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796594211; x=1797199011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
 b=a+DH4SE4AaT3P1ffepeFTH8oWHgyHE1yzrjXOkDVhHq6dW7azxJEgxYYZx8qiFF7Gl
 dFkX8mofOEUmSBCkpRpAHZrwtfYy42ewckH2wzqyOd0cieHQrOoT4Je4AqC9vIyB7rOM
 WYmwpjZ51kCyYG6bM0o9e4WtBtl8PdnaxtTFicKmd9jyLcEGykosITbGn88/mDkSAgCp
 mdUqpEYCnpEJfH6Qlp1BTdtnPy/ADzkJXQUp40Y8JgzI2y7jnAIzfuVi+6w7bOJ3f/oD
 NnFfPwUnCJZW5OEiYZn+mciCgKYFD4q/d5jNnsC4AYURcJhYyY0+zZZGC6LN8AAvZbmq
 upHw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJtZYkC7rIMoHn/dH9EFgZfwyyralDx4OlG6Fg5yY5dXNUBFDStPLd1JJeuVQR1Zen7Hpq9sJDyg4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXK70DpkETXRxE0WqHlJUf27DMtNb3eYf/fdM9RqrlLQmHBkPI
 w0jQdLMB/jUxVrHaqHyI0QYNJ/ttdSv9snKVogYOKEDKi4AJhaGK00Ub
X-Gm-Gg: AZFdTZdEyIxX0BNGrojXqeBCCgpTxP/4HyMXwVwfB7f4vVA+si3Hy40C934jzQXW0nb
 SvSM6qb+2evFPevjhPsiR4q+XqJvI+f3ijzJfQt/UG3VUxmAyCoQQJ/LBxi7z+Y0u1BjP6gi+7G
 XCPjOzKzqqqFwvXBJILnU10NVHXtM+XmTWA3q2CR0jS+SUmdAN0cuipJnXIrB9vcm+pZsJPPy2Y
 raLAeRtkCrbBXWOqfRwSF532KVOXsXaYtJeLPZORbW1PawuO3ZbtdXEjD0xPSbGZQkXK7UMCotg
 sjAV3fyGP+5/rTwhuhmzHn3z+JW66gN5ZKPJ/+zrH2JB+VkYZ73ZTKzanTIiR4Ycb0jAL+p/OJE
 AwOhXY9cdNjFzysaXKNjblqFFw0UDv1MOQvKYN8zT+kvER31xkybfdHZ1yD7F8wtIF4tqPjFFy+
 t67SaPm2SEaIUovOvtr5WMljyBUVjj5cXBZvCYWMeL+V/wZIJx/rtW9HMh526LsdHa7WVE6IfWz
 W2RSylroEvadnWKgSLeNyof90dEGaOHFYlISQmRo49AteZz3vMPMlb6SmqCpxQOl2LGIy6OB/82
 zFpTk3yh0GZM3N39SXdHzTK1MpW/dpgaOfybcw==
X-Received: by 2002:a05:7301:4307:b0:386:da66:671f with SMTP id
 5a478bee46e88-38752153c05mr8582579eec.28.1796594211195; 
 Sun, 06 Dec 2026 13:56:51 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c102esm35642045eec.13.2026.12.06.13.56.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 13:56:50 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v8 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 18:56:43 -0300
Message-ID: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
References: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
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

Changes in v8:
- Split lightweight nvkm_head_func.timing() callbacks so vblank scanoutpos avoids extra BAR0 reads and 64-bit divisions in hardirq.
- Read pre-GF119 sync polarities from DAC/SOR/PIOR state and expose them via nvif_outp_inherit().
- Peek output inheritance before acquiring the IOR and roll back mode_blob on acquire failure.
- Preserve cloned head encoder/connector masks using |=.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 240 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   4 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  19 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 +++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   3 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   3 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  43 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  13 +-
 21 files changed, 662 insertions(+), 94 deletions(-)

-- 
2.56.1

