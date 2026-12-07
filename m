Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB53606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qysbWiuM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5497F10E20C;
	Mon,  7 Dec 2026 00:16:30 +0000 (UTC)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5BA510E46C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:16:24 +0000 (UTC)
Received: by mail-dl1-f43.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so2859791c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 16:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796602584; x=1797207384; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j9Ao3ItiC8oiQZec46fKaCfzf8OD13W4d3jwh/RVQKQ=;
 b=qysbWiuMi3xoWy2BhYdFS7QuiJ3l+9jWlUwQNq+qGrDPPrJ1zsfb09UK2bAUF6Y8cs
 obOf1liLb/1bH+tkVsxmSuF6IRzPMVmk+pM1LPSrEXAlNwpxuYalRjx3EeerqxKO9C85
 TuPLchZPz8Tal9ywqwM61ZznSZ0tHNAc55Xsccw2jy1pnYqTicQSVPp9xQJdoQM8/CT+
 IYU5VsXVm5oEnsbq5yBtFX0DucTPmcjzUn3ElGwLT9ziF148EX8Xb69SklXgVC28N5Ju
 OgaTFvXn87Om4TgVveJw+tIpue37Xzl8h3TkUAM6KkdqHWcYoxNjVZLvkUCoDibHA9sY
 BCFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796602584; x=1797207384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j9Ao3ItiC8oiQZec46fKaCfzf8OD13W4d3jwh/RVQKQ=;
 b=Box/HtbAgb7CeakaB8aqYlv7XeEUJ4W4dwhq8uebc8KvhnS2tOXfeOZdXqyCbaVl5F
 2M60SFuxeJO0yudxBuHX1NXDsUHRaxVo96V3vMHVa7oM7/g7SF1FQK7UfPoLWciwLRAT
 keJHTqPKPW1iJ5YYLT+6qfgjxnba5Ue4HQTEl6FmhBnJF1FdHqhIBfRIwPzA7LN0nA//
 KYiGlrfh90nwzoXbdMvUM4wWhp8ZdQuX5OajoGXCqInDQBDlBf+t2TS/DzMqWQFg8api
 V23GusjqOlHpTcHcmr+zP2G9m9mpz1vQ7nABLo5aknXRCvipZliaCOtZ00MFUJs5rPPa
 J6Fg==
X-Forwarded-Encrypted: i=1;
 AL+hErFXbHTJEHTI2Zhov91A2JggNEHadOW4rtyHHEQ9o3Ll4NqGSxTcmxSlwaKMgFHrm1RBolCfwCh2Stg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FazV/wq4lLMubtsHMzuWDuMt9jfm+lVrGFHfeU4h9UjUv4Saa
 tUyV+UqNrlYFz0dj4Gb65XtvAGdJUf3ulvaAbGV5N4rvHrYoSn1LmyKX
X-Gm-Gg: AZFdTZcK3oR54i7WNsOHVbQPiN1KhA8UI+daflstTG37zWK/wYUohN88AIufxRZWl5S
 nSIq1Rtbrf/1IFTTw+vxhpeKWzXn4GdD3QvBdRx/kxxbkW257yoN/nN+zQmzrRP3nara1iYD8x7
 K/fwRYeBdi1HtTBpE3JHtWTzyNrEpRh0Hp0KtMDYMqIpttWsYXou9t/m3errN5gwjur28AOxlNu
 JOHfhK6Ey4g/t5ra5eYH+3dsdYCCEp4qmxBurA6v1jkrowFSsz2JSH7MxhUQsZfU8W4QL1XDHHf
 xCdbw0S73ZgSMU8+qHId3MfOiQre2l7t4G4OSxDDkVhj/A/jCQQ2+0BPjKWd5lzvPj9UQ/r+waq
 FmvsBzjWRih8eQJlIV426CFxsQax1A0fSBZBJdUVPsVMLp2vjAE4OImJhyKvY8m+NVdDguPpxYF
 SB8lhIUuiT5Ca0EejJmCAv7DqoSkc+JvmYtj0MDQJfYR9GbnH9yKEX1RT44jfXzA+swWNlgh8eo
 McCsLg96584KXHIfez8QSl7GddwFJWni8omdIsAaNoFkRiN+ssDRExEoQ+lP8EYZCfhIno9YkP2
 cUGUOgM/5X7M1VuJ/BEDbnxtvRHo/syj4YojZA==
X-Received: by 2002:a05:701b:2906:b0:15c:1679:1cc7 with SMTP id
 a92af1059eb24-1b5d7270fcamr7797522c88.37.1796602583717; 
 Sun, 06 Dec 2026 16:16:23 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d644109esm33274004c88.8.2026.12.06.16.16.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:16:23 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v10 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 21:16:15 -0300
Message-ID: <20261207001617.7384-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
References: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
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

Changes in v10:
- Add a shared `nv50_ior_depth()` helper in `nv50.c` decoding all valid
  pre-GF119 `PIXEL_DEPTH` encodings (16/18/20/24/30/32/36/48 bpp) without
  a spurious `WARN_ON(1)` in `nv50_pior_depth()`, and call it from
  `nv50_pior_state()`, `nv50_sor_state()` (GT200), and `g94_sor_state()`.
- Guard `clock > INT_MAX / 1000` in `nv50_head_read_hw_mode()` so
  `m->clock * 1000` cannot overflow the 31-bit `HERTZ` field on GF119+.
- Halve `mode.clock` for `NVIF_OUTP_PIOR` outputs while preserving the 2x
  RG head clock in `adjusted_mode.clock`.
- Reject unsupported non-zero pixel depths with `-EINVAL` instead of
  silently downgrading them to 24 bpp.
- Preserve each cloned pre-GF119 OR's own `nhsync`, `nvsync`, and `depth`
  when calling `ctrl()` on an already-active head.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 285 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   5 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  20 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  37 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   5 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  77 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  16 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 750 insertions(+), 107 deletions(-)

-- 
2.56.1

