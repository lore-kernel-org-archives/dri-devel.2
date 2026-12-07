Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF22606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCYTKMnf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1758410E3C3;
	Mon,  7 Dec 2026 17:03:31 +0000 (UTC)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE90210E3C3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:03:24 +0000 (UTC)
Received: by mail-dl1-f48.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso3708748c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663004; x=1797267804; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sr7DjDYrZA8iwdinqS1jCJNLtbPHXx6oHfcno7dBe8A=;
 b=PCYTKMnfcOj2+4lnUP2QZ5xxDHFV4gMrSc1KOkm6cmjPf6mtkYYE+weqMU48Kl3/Yp
 D3uYglHZg/Vm4QLlVJ66+OcphBCEMicE0DN/7/IMoRrbocMwQwxJ+eOL1PJU3SNegPVp
 X/+ehCDwqHqUaX6s2tPDCM5D35ebR/QGAPJRgUGW4KmSL8Z7/ZnIc29lhTQYHY8IdA7u
 jyunzs7Wuv0aHeCxrLK42y85JvTNWoFVjAMCQkDxe1+Di9eVotBnZOpDW4ENnxb8SyKR
 KTYMsb1OMwB7ZyPTzhfz7C+bTFcuFjCgPf1h1Sh+PZbDbECb4rm2+ISa+DJErCzRlVm5
 N9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663004; x=1797267804;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sr7DjDYrZA8iwdinqS1jCJNLtbPHXx6oHfcno7dBe8A=;
 b=kFL/7cQdfmd1+U9SRmMd/8ACBhkNtOvuqH2c5kaEWCuVYHkcZrga2okbTWIwCMfec1
 pUjvLWXa8W4EDDUyQ0lOrq43n6bNAJlfnpo6BXrT4BOvRIcE0gbWCGxOjCTa/oEuMrWy
 eR+Qde7ep2HbOpmZ/c3LOScIBhLalR/0rD8JqIs6f14NPe2rlb8ZFRwVxWk/xlBoyKcG
 LaSHLJUA0KIuLXitIK+VR/aTJb9VtrwF/vg6CJoGo/HwxK+3GR83yR+GYO95BAs613tY
 RYC3T78hNTlD+BAhkP2CC/yJqlUBu9fKwnSflFdR4LXXa/79q4Dx00IFzg+hcUi5lcq3
 MmJg==
X-Forwarded-Encrypted: i=1;
 AL+hErFGrEPfU6lAoURpsz0dfQA5ATNVPi7HNr1S0hVk0Y8ulqkGBgfQy5bBnz8arrvwwJqhUBkD3NhtC4E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/5xUaFdMbWkjSYai7HXOfjK6QoERnC63E3aHicM1wzYAI/8nbz
 rRkJps4R3AfZRdKcTC3J5Yt7BnuVCf05bq8TAyG+1ZHNGARcWMA/e6xN
X-Gm-Gg: AZFdTZdIOJNAhsopx68S97tTmAAG6fYip8HbL1IVU0D9nl8TiwHaf+33OvdRSm4q+wt
 suoahTIIPkZFPurEQJrWTlyxe2fxFQQO3kef4AHILimAIOVK7x94Q2/a3k42Ivt77f/wNgflmoZ
 6ivmux7DQ1Xt8mVnQprh4lDl5n3k3PlKcETO1CNi0LhUKOgfxOz2QpskxqQDIU1FlmAEFRNo0+Q
 zLuN/8vHpmE3t1xxVB7lbQCwCouh4EdXZPXbpSp7c5tmlUwuap6dibELaSls117LUcIcwjKOsl6
 M8DqhTMFbLtppbY5x9/MA8s1hZVXmNQo5+wCkl2Ov3spL2+VM1d/6CYeNtHi4bxn7LZHccfDTKZ
 Svw1gzW/Lr1n+twg/9dBFB7Z3Rfg6XdxWaLw/yd0mzEgCh8rBprRyBI5hBx1qKdrbKLpmVKUjMN
 E+27Zodcj+PrYN/JVs8ezmcarGfjzAtkkE9lYC1yLXiOt78XcoORBedn2520K29dm++01scYgfi
 Q4EQaC3AEL9AdKUphhbHVOvAxSe6XpVky9c459N2XR8FYD+jGF9X/ji2fpEwKTx9j9WeCW0+8ys
 Afj2RjzHEuSYOCibEMBUzH9fnlZEmx+KQqS6tw==
X-Received: by 2002:a05:7023:e4f:20b0:1ab:fe29:5081 with SMTP id
 a92af1059eb24-1b5d7107c22mr10536707c88.20.1796663003481; 
 Mon, 07 Dec 2026 09:03:23 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d643dbd2sm37688235c88.6.2026.12.07.09.03.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:03:23 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v12 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Mon,  7 Dec 2026 14:03:11 -0300
Message-ID: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
References: <20261207010725.4103-1-muniquefeitoz4@gmail.com>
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

Changes in v12:
- Keep core channel assembly seeding in `nv50_display_read_hw_or_state()`,
  update `ior->tmds.high_speed = khz > 340000` in `nv50_disp_super_2_2()`
  for SOR TMDS outputs (HDMI 2.0), and skip probe mode readback on
  bare-metal NVKM (`!info.gsp`) DP and LVDS outputs where Supervisor
  1/2/3 cannot preserve untrained DP links or LVDS dual/bpc8 flags.
- Expose `depth_valid` in `nvif_head_state` and report `depth = 0` with
  `depth_valid = true` for `BPP_24_422` and `BPP_18_444NP`, so
  `nv50_head_read_hw_mode()` rejects them with `-EINVAL` instead of
  remapping them to 4:4:4.
- Drop the dead `outp->lvds.valid` field.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 266 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  19 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   6 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  23 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  21 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  30 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  38 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  41 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  53 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   4 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  64 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  17 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 655 insertions(+), 102 deletions(-)

-- 
2.56.1

