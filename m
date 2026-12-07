Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FC4606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Axz3Qnl5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99B9A10E07D;
	Mon,  7 Dec 2026 01:07:38 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 118F410E3D0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:07:32 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38699cf08dfso4239032eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 17:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796605651; x=1797210451; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vvP6JXmrGcXpNNHgiSqYj/zOm598uA/RQJn52QOkGlU=;
 b=Axz3Qnl5jlcQVMUdIWhbJIEfLQivCfPyFbIIQioOcKxeM6FTvSoUQ28ZxL5mmt3WI3
 VWqBRu/S/RXH7Y6wJUDEpWGyFoVet9twbWFuCRGdMbkRbMbhNvn5onvbsUTq4oTsrJ3A
 8HQFnx/9XYL2S0SdwZpzggCTu9fPHeSCAuXqAcNG+eGaHt6CxeQwiwVoe9u/fKQHkHnI
 gqe0oMWzvvyAQMC54GDnlsu8U42gDPxu+1y6r00C5DY5XiQVBIQS3gy41CEAku/IxW8B
 expoFugndvO8R7K6WndGJu1Na8XquCLYBWKyKaMp/WCmkskS5rIuPt/t889fN32WQMpM
 DBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796605651; x=1797210451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vvP6JXmrGcXpNNHgiSqYj/zOm598uA/RQJn52QOkGlU=;
 b=OjD0QTDxXYtTrkW/D1sAW3Fo2IhzmxpWUXWpCAC+WeGbswWRtHkeWM6M+Q9j7zHJi/
 hy6U4qQ+YzFkC9WsKAt03R4OfjNaDldcCySH7XbZXjiHPiL0JrHNYgMVkgV4Y2BZT3xg
 ZJm2XoCTTiW4TET2DK81y9YbNF68/ieYXWFXNgF6YmY1Si6aYb8X2r9lBOlr0JIL8Z/M
 yC1YrPS55S8SMHFWuaDCjwkpC2flIz3nU9XCw78a33n/M5dd4RUq/Qwwr4Xhe9/S0ioY
 kmuw3ZFbOQYaWwrTyIK4kXAw+DU9qnUIs27YBUCfq51T800NksyECXMyYZchFN0KTsE0
 1fpg==
X-Forwarded-Encrypted: i=1;
 AL+hErEAGWr3VSWJW22yWHp6G1JLk8ZypeUndH8p/LwiT1w+xSo0xjZIlMF9MERyDBTEk5EZR4tJQoTcdy8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+NfntqJzHLm4kuhcKrMg9/KoMfQKCZCRi6OW2IHXW0ExbBrEv4
 He7LKbeDVW+lgPEpl9JxNYj0Az59cssVCOdbLHN2smKFDymoopWehzSw
X-Gm-Gg: AZFdTZcwR3XtkQv8ATdKBZ8Vq/ogWthogMpiRj3gsVZPLsCmJRwMjzIsLArm4TPkuso
 Q4cQMD9GxL8dmn9PXJEL4ZNU83uyrWPwDoKbbsPO4znTct+3jc6mdZ+Am9xppqWaRZnMkqCMzcN
 G/JA7znmJHHbtfBNKe6HNtAzdxqNZZa9XVDyQSu/KrY2K1f+qyTXECzgJCNKbyQohgFgI/9IPIq
 DV/bB7ymtNUUk7+iaq784iY/mJqqQwjaPN4+49gD7iPdHc8utaxRiZB4Giw0sLkIv4dMSlmUm6W
 HbQiV21Cdd/B+U/LhG2Taf6XW8ZKyQ6u0n1p7NwgNieqJv58cVdR+Vp89RqJ12LPZVI9plUXsEo
 neuXETMi9CKdCGNLzcMK9OJb6OKWRni7d2h29OLsk73dKPRXkiK8QRT60mNkXNIW3jxJZOPt2YF
 b5hlwjTQN/1OSbUrJ1gFpXENsevLaKwZRPz/nl8uAHv4wL80J4WQvfUgTC0w0tEB9a0a3nNhL74
 RnWApraHFoUFRqtt7VU4apai961KQQ3n81yZBN9l6pzHOtQtKp+9X/SZklyVV8DQbFqlYX/73Jt
 XPfFIGuLOI7Xett/8QgkPEPF6TScdse4QYaANg==
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id
 5a478bee46e88-38752147b1bmr9735121eec.23.1796605651099; 
 Sun, 06 Dec 2026 17:07:31 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38751f0f658sm40990618eec.0.2026.12.06.17.07.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 17:07:30 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v11 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 22:07:23 -0300
Message-ID: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
References: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds NVIF_HEAD_V0_STATE and uses it in dispnv50 to reconstruct
the active CRTC mode, mode_blob, vblank state and private head atom
during probe when inheriting firmware-initialized display outputs.

Changes in v11:
- Guard `nv50_disp_super_2_2_dp()` against zero `ior->dp.nr` /
  `ior->dp.bw` on inherited DP outputs, and only override LVDS depth and
  link count in `nv50_disp_super_2_2()` once `nvkm_uoutp_mthd_lvds()` has
  populated `outp->lvds`.
- Extract `nvkm_disp_pixel_depth()` in `head.h` and share it across
  `nv50.c`, `g94.c`, `gf119.c`, `gv100.c` and `gb202.c`.
- Allow >2.147 GHz pixel clocks on Blackwell (`GB202_DISP`) while keeping
  the `INT_MAX / 1000` kHz cap for 31-bit `HERTZ` generations.
- Skip inheriting a second firmware-cloned output when `armh->state.active`
  is already set, preserving DRM's single-encoder-per-CRTC
  (`possible_clones`) invariant, `HEAD_SET_DISPLAY_ID` slot 0, and
  first-OR state.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 261 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   5 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  20 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  37 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  53 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  64 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   5 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  17 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 640 insertions(+), 105 deletions(-)

-- 
2.56.1

