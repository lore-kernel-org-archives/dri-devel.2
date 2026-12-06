Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB01606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 22:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2o5C83W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE0F210EA75;
	Sun,  6 Dec 2026 22:38:41 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DA4910EA78
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 22:38:35 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so3003849c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 14:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796596714; x=1797201514; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hF6oHPUAkLsJOPVzBfaAghIYxmRiAYQNDTy455hqb2c=;
 b=h2o5C83WfGA4l/UUTLcd286L5v7VzhquTx01yf1+NPDI7lEaT3/p88SS2Havex6G23
 w3AmPRirwRGj4aYG3XUJGpciT7Tuc2RiW7awW/94E9rxrPLIqvSS7hoexaJwzMcL+ids
 tinpRNFoWZv1jNgR6sKePM/htG1jSmIendlZJqOXnc88Hpg9gvNhEKzcgSNT662LX0Fc
 NVSbKZevVhl3bSazQhCObFlcqPR3pMLtSaXfPLs9PEKE2Q1PVkfZ3T78w73pOMH68JEl
 ujV6oMUPU1ssPHJzGPE9CfxVwegBYGAg6hKj6Bri2RyEG8sTeqJ+t5cJIInaBEdodZwo
 WlZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796596714; x=1797201514;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hF6oHPUAkLsJOPVzBfaAghIYxmRiAYQNDTy455hqb2c=;
 b=EPPoeTjoQGblLrbekFmpU9eJv9p+C2IAeXjSrruU/xL1c4oNfYAjvmMMtyQU+l8T0i
 vTArf77mlZbl8uYMP68YmrUFAISQEruP6jsEBZGBFaKhhpEpIFLqlNWKKvjGiG/xObi8
 qRuzc/KeRVHufVZI9mVyt0Xs4mTMshH9QPrK8ZHbY1x5xfB7TbdqybX/PPnI9exCoQjo
 ZXsrxHs86/gNSqzNEp3QQQ9yGdrrzdK6327I8mZmDb1DLUxKPpJVAV04QcMt8OdIqJIB
 id40UGQsv/T42SZl/KwVvxlUP/VvkDkiAL8/CI0G/Iol1SdqygXZmWvEvDZk6gFFVFk6
 JWjg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJ5IG09pe4HF6lmgQLZkleuCPFbIG/SHf1+OZgDvJ2a8Drt9oA6h51sEPSsUfh/uvrJH1mVzAxs+s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/r8UY/y8/FF0YAtWEfP5IAJNVb0UxyW+gU+mmcJWShafhwpZ76
 yuzJPUS1FCHbnPZ9d7IiustFw/OWCsXxIUbanIcGIH0oKiFSD5bPP00P
X-Gm-Gg: AZFdTZf8ZaM9AHfxR4wdjdNod64zag7JusQ8DhDra//YdtuudoIULmcptc7WnzJo/07
 Vp9HX6O/YBMd4XpxFHeFbyB1wYs+n+dpiHur+ln6LjclMhs0JvpftcmVTLwSDm5ktzZ3KJoqe+q
 Qb5i10ulecaLZb5Wk30lu/6BU0+nNNeXcdFl1l0jxjgGvc3gN3JQNDOfY3XIEkY2dHU81HCwjle
 g/jYtOQX/nIeKVaF5vxU7gARmvirw+xPAWBdoqS6awUKD7EEKwlHi0hF+Nb21lSfI/Uc5sCt0Z7
 spxb2eIJXhrNy7HYwxi4RXvaEJeCvut842vaboLMJEQfICvIUmAt7jeCNZ+jVRoV/uAFQEMTN4+
 ek73WniXdt3z3LsAzoeBX9Bn3F7n8sDAAmnEmRXRo7kMWUi8ry6YtxwfBBfBvQuE/e0isfdwdNR
 EQahotwHQJ/7sGRaY49aXVDaAC5+N1v8OKsGTu88685Ak0gs8afbggsPRnrKg2jJVQsM/nOGgEB
 Qzf0iuU9iWBN9jX2j6P/aUJ1B2bm72NHEPQXPTUKJeClMfHa9GhpfZuGHKfLXZkZUFRa0IsORzd
 CfWnsw6kv3uM+RLxWzezuKbxxyZDkmKmlzfB+g==
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr13392508eec.35.1796596714364; 
 Sun, 06 Dec 2026 14:38:34 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e1c55sm31789309eec.16.2026.12.06.14.38.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 14:38:34 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Ben Skeggs <bskeggs@nvidia.com>, Dave Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v9 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 19:38:26 -0300
Message-ID: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
References: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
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

Changes in v9:
- Pass `acquire` to `nvkm_outp_inherit()` / `r535_outp_inherit()` so
  peek calls do not leak `disp->rm.assigned_sors` on GSP-RM.
- Read `PIXEL_DEPTH` from pre-GF119 PIOR/SOR control registers into
  `nvkm_ior_state.depth` and expose it in `nvif_outp_inherit_info.depth`
  so pre-GF119 DP readback does not fall back to 0 depth.
- Route `nv50_display_read_hw_or_state()` using `outp->outp.info.type`
  (`NVIF_OUTP_SOR`, `NVIF_OUTP_DAC`, `NVIF_OUTP_PIOR`) so PIOR outputs
  are handled and Turing+ SOR `display_id` is programmed.
- Bounds-check `blank_px` in `nv50_head_read_hw_mode()` to prevent
  `u32`/`u16` overflow in `blankus` calculation.
- Update `nv50_display_read_hw_or_state()` callers in patch 1/2 so
  every commit in the series builds cleanly for `git bisect`.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 252 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   5 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  20 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  37 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |  17 ++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  57 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  16 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 715 insertions(+), 101 deletions(-)

-- 
2.56.1

