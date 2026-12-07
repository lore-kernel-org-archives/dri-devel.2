Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6869A606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLa4zdVk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF2D310E608;
	Mon,  7 Dec 2026 18:55:01 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC49710E61C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:54:55 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b5d5f12565so2600072c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 10:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796669695; x=1797274495; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JXwFQSvo+F6Tl4zujjQUO3KwcnfE3R1/zr6h5Aort/U=;
 b=JLa4zdVkYqU+xdI/iEuinL4PeI9CDeAQ+ogInbhtV26kqqiS8vzwFoGvXsvcXVHCNh
 ovLFXbHFT15a+wYkdg+8PFpa9+IyuQLs0taJx+jXwHKzYP6xEb3GdgxffgG4hljFlFU3
 X/aqQVH3kFGhlQstQelMjCgMJP/MJmWMSovhZphkFdoZAT1mTGzc1dQW3w5QXyFKyUiy
 swATn3nlReSZeUgmm20gnbXiBfIj4zW6qYd8Q4Wu3NeoMbvLmT0RX+eG7AMFi0VcNNOe
 F4bxYj8gZd7uotBjsP7VTBeufeQDAdF9LR23NDuUVupaKsWaVSfE1Xej30whNDJsGjxW
 Y6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796669695; x=1797274495;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JXwFQSvo+F6Tl4zujjQUO3KwcnfE3R1/zr6h5Aort/U=;
 b=1VD6RRlcLgEy6kl//CcOrY0VkCz3La1lgAn5snnc39hmgz7m8XvMbi1Sk6DKIl7bd/
 /LtfCev/XJa3mAL+7Idw7YHw9NGFtmnlEH3+0jH3qqMCc25olvQGO+x98pnpRHPnYBMr
 UbEq/T3YEWAcDXhe5TQaAJq5HVdPIZCKoKIHUogXYZm8p7hAghWc2MjWZsagXQ8Oafg2
 pi+MQ9Oy65DtzBCC50quIqdRpo+MQK7ooVpCDXcREVDlfdQR8hys0qvVibgwUcGb/NCP
 /1T5caSofvHj9Jjsc2Eic3k55rRTt4ABxOOsGxctSUdApc4DMHB+12xv2HihNH+x4o4r
 JnMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHI3Xtvd4FGQyG9iqnwVFAPXBMILmnl7UFpAUgefnpoWZI4uRvffIKVIZPDXlYBwAF6jCESEQ9H+SY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+s+ar6sSaxkDhS8bjFj1h4xWjTEN85LQ/7jpl1HsTyQJu5TA5c
 X4alBW5IBg5trg8RdN22SsKBs+ZW+HWh0wqFRR05b4/XhG6QRl4Ljfrr
X-Gm-Gg: AZFdTZcv7Y/jrg0ecokVLuXxsnGOB4bfIzJaR3uSjcdL3rWsq80eY1nkdZJyPBF7FqN
 ZVGREY3+sgPnOBVQfaXPPiH5kDH8m/Rr6Jp9jvpQERjyYb4g5t6ua89EU2PjacQDLYtqYAwfB56
 0BOfc2C+bmXhp3ZBlCL2jf5DDKoi9uakcpI7lVDnJvlrDjdrChMpuAwe7ejosDf8QtU/zPtM2WE
 yDin9mnvmeal17k2rVjgX0W0GnEr6YPuUMyM4cQweEUI7Ic0IrBZWGm+jJPWhgPs6Nl0jkHfJyS
 RncUdlEFaCiJza+F+Fg6sOwUY30CfTYzaeOTs7vZ6tvAXvnWn6vvvJTGdHjPkqn9iGNecm19+Js
 vSNSIt8z4Fi1jlckKlmkMo/JKmafXZBiO1zLq3XNnffD4GrmHS7uFItBAn+3geyvhb4LkwuvX0G
 Yikceez3CjR0w84S8Owzk3UhW+SGg0smd0UCXfHYnJlgewqLRUrvK+MwWJOJfnGfW4bo5Se7Kz1
 Cktz91pfCiQO2FhaHunNnMs7jQXYcuXQR0OilFo9Nkx79IKOySBZLGMoD5NkcqpD1Cd/r7T4x+Y
 hr39Qm5fQ7PoKkQ6dilxxYvAQX34Dxq4IC+e+A==
X-Received: by 2002:a05:701b:4346:b0:1b3:beea:eee5 with SMTP id
 a92af1059eb24-1b5d705ed11mr9504368c88.1.1796669694720; 
 Mon, 07 Dec 2026 10:54:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm37818840c88.1.2026.12.07.10.54.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:54:54 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v13 0/2] drm/nouveau: read back hardware mode timings on probe
Date: Mon,  7 Dec 2026 15:54:46 -0300
Message-ID: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
References: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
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

Changes in v13:
- Gate `ior->tmds.high_speed` updates in `nv50_disp_super_2_2()` on
  `ior->asy.link != 3 && ior->func->hdmi && ior->func->hdmi->scdc` so
  Dual-Link DVI and pre-GM200 TMDS modes above 340 MHz are not
  misprogrammed.
- Add `depth_valid` to `nvkm_ior_state` / `nvif_outp_inherit_v0` /
  `nvif_outp_inherit_info` via a shared `nvkm_ior_state_depth()` helper
  so pre-GF119 `BPP_24_422` (`depth = 0, depth_valid = true`) is
  distinguished from `PIXEL_DEPTH_DEFAULT` (`depth_valid = false`) and
  rejected with `-EINVAL` by `nv50_head_read_hw_mode()`.
- Check `!!outp->disp->rm.client.gsp` in `nvkm_uoutp_mthd_inherit()`
  instead of comparing `.inherit` function pointers.
- Document the Supervisor 2.2 changes and new `nvif_outp_inherit` fields
  in patch 1/2's commit message.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 272 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  19 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   7 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  23 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  22 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  30 ++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  39 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |  11 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  44 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  41 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  40 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  63 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   5 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  79 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.c   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/outp.h   |   4 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  18 +-
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    |   5 +-
 24 files changed, 698 insertions(+), 102 deletions(-)

-- 
2.56.1

