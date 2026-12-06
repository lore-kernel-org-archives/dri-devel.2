Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9591A606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2IJFYDv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E140610EE80;
	Sun,  6 Dec 2026 18:00:35 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3377C10E219
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 18:00:29 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so3397415c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796580028; x=1797184828; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
 b=A2IJFYDvFfBQeNG066/MEKkmmHh+xIetN0WbA4IBCV9xx4KOIraWaNzVcDZ7oLyyg4
 Q2ByCoslqBVfmveRKriZDztxt0XLfjbVsG7HCjDt5cPJbpDVLO1A4Q/IWeEYiURT5lMc
 WzY7wIA4vf5BwufT1l6KdrIggG+GlVw4QorcsggvJ9jfxpgba5tpNb24MnQs4GWHaWuT
 zgEyPxpp642IYRYCDaqWA/mpVvdoMnMLEuXgBlAmyEr9Z51e8Z1ZHmTuX1flJFR9cMe4
 WvuSDkM1b7L7KU6XMG10A/7QpRqNxH1cMzNaSO3lre/2UouA1LGKayRxgxys4IpShWqu
 F/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796580028; x=1797184828;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Nbz8eUVWdFuetFbzn/7+4grKWr10bUnWMlWgToB+1c=;
 b=yF97Hi1JShF1OBllhgvrub4XQAaYSm4GDIm64Xh0RSV+HWinoQqKaBcf8mk2XaGU4E
 4AGnYizzlQdQe0TndjobGbHPO8Wzd5HVZ6ljEgyg/uq+9v5wstZkjpRrwtjchxmH/hN1
 vYCgcYec7fliLuKwAKV1F9pm4vEkBFiTRELvh28qHOabavim4gljr4qWah0THRZZ6WvU
 499XHEK9NGCLOicLD+d7PY7/hhL3Iy6bbQGI1SR85R1wJE/Dhduerj7wxO4BBsczjLmc
 1pxOdtfbeO9tCZ0f8kMyiPfnfAUHHmyW4ZhHPX1LuiIcbZGl4wvmjE0D+xROCfuKX4zu
 yDcw==
X-Forwarded-Encrypted: i=1;
 AL+hErHS4BLPA0lHTULQAE9xt/RvdnkSfTS+v/E2iNA9RzjpgcJpuZmQNgosFJ49TH3Dmag1jdx51zzQeeo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/2xpLXelSYzN2dDpWdB9EgbItO2HA3x6LRIErA/emM3C1ugTk+
 mjumIHb8omEg+y/6GF9HLcdpV1UpHuxYVW8VKZ6etna25hqBlckJoD4m
X-Gm-Gg: AZFdTZdy8gJ4fBCVRoOwh5nMC+cYcj6z3WC0wy274gfvoUSQ5dRgc/N6sQiX8teoGZ5
 wg+QF40pxhbeGIrybrUstGiwJMJBTSjZ8Gve0sPKmNLtS7GmBlM+I3xn3YvzGoPsytcgoSr39iA
 1y6grLiGLV72z81UaWH8m5rtvzJeUSqUKzRb5tRGQ3bGTt7rkLQT5NkY2yVKm7YTzcVKQOQWQcr
 Q2EdN31HXHSy3E70Z2tUnoA1HOA90WdrTX+Pra5rsljxfVp8LLdYNRMEAYR6Wbn08dwOi8UAOjA
 mxu7VCLKREQAnzETbzlgKk7ttBVZRDfpUNGXpAovMNjmJheCnOdYCv2KpBWzEAhTzEz6VH+NagK
 to9CdlMLub3IPypnFrBgUfBqLZy+rIrh7MuzmMvkd3MRWBof22x4JMxIm6kW8TtH1aQlUhk3waX
 x0+tkxPLV8g6c3HWHbIwFn27/eqn1jrkUoh6g8+K2YDnBm89jsZy1c621X2wyngttWcBT/hl2g4
 EXWerxkBFmAknVDVwuntki3qXnKmztkfdPYUVsK0gpKfWKl5xru1v/gr7JvS3AuuQV2Fo3xmsR4
 +dz/w0mjSyzs0EYPiiTlFvsNmnjyng4siMWs1A==
X-Received: by 2002:a05:7022:ea81:20b0:144:eaa7:2763 with SMTP id
 a92af1059eb24-1b5d70d63abmr7227083c88.16.1796580028153; 
 Sun, 06 Dec 2026 10:00:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25680653c88.10.2026.12.06.10.00.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:00:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v5 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 15:00:06 -0300
Message-ID: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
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

Changes in v5:
- Handle CLK_25/CLK_28 presets via nvkm_head_clk_hz() on nv50 and gf119, returning 0 Hz for inactive heads (htotal/vtotal == 0).
- Expose sync polarities and pixel depth via nvif_head_state and derive armh->or.{bpc,depth,nhsync,nvsync} from head state instead of connector/DPCD during probe.
- Preserve hw.vtotal for interlaced modes, reject vtotal < vdisplay + 2, and release inherited OR on readback failure.
- Program HEAD_SET_HEAD_USAGE_BOUNDS in corec37d_init() and corec57d_init().
- Tested on NVIDIA GF108 (Fermi, dispnv50).

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  15 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 142 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  17 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  21 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  28 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  18 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  15 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  13 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  31 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  18 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  29 ++++
 14 files changed, 342 insertions(+), 25 deletions(-)

-- 
2.56.1

