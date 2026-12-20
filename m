Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE8C606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 18:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7PkBwzb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8548110E14B;
	Sun, 20 Dec 2026 18:38:57 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDC0610E04D
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 18:38:46 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c56c646b924so280172066b.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797791925; x=1798396725; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
 b=q7PkBwzbDu76vp/II4d/4CITZ6BVNrzBxANhIF5iMAk7Xr1KiR5/vJI8tE64K/F4mJ
 upWT6Z6lcnq+KEhhawFpXQxbUN054odVk8lkFYI9A4eiF36wyFXDbDrfm26vUtIet2lR
 4Xo2RS78kHoI2j5MPe82EZs2tGWZTGXe5WrIL2V+kQR0+gkPUHzvTpVUdVZQyBsFZWYU
 fi377MIQyC4jqKTarbHsdxeeXZVqWR5AQ+LGYrj3FqAVuhz2gFrCNB0qtCV3u1SJwnpi
 bQ57/Zn5iOcFuLdBb2kDUG9I8JHWSTC/Wr+dp3XuKx8KXpBvfHYvBq35Rx7Lw2XbltmI
 lTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797791925; x=1798396725;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
 b=HesFi2GWBgGQN5KzCnm7tp6orcQhHZaJUSSyWSOjdPEBrrYS4sv4YIGB/LOGnVQA3O
 fNZl4Qx5FfbYp9mEt+HQ+a+8aAORxZZGMZQ+FvekQvzBHJgWpt5yNFFIaGaHpQelHryC
 KViZzskcWUKnclv02m07WfXFArpGjpHc9fOEoHkA+nJSnVW1ewsGX1gWKQROySya1ggc
 2G+BlbADQoOyMyG12W7cso0kERWM9rzrYTB7MZekDNBHPK1lW0JPg3U0YggXq41HR8Ra
 Fy1cYv8BztJSk9f64DiKOd2qO6GA62SIv3U5fGA0e1wcZoTnL4KJO10Myv+aZwrxkrsH
 SPsg==
X-Forwarded-Encrypted: i=1;
 AL+hErHz2yWq0RC51gj1gtQglv84f2L9m+gqm0dYyNP6NsodcIQhpaZnZrUsHD5bwM5KK0nUfyPQ3tBpE0o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbt8aQcTj2z1N01bspDwfvMU8afsanuoclxhrmAFKZAHz8J3FM
 jI92Yg7VsMq7v6BeCBklHGXPnukE4DVgSo4jigN6Sy2IHWMw4xr3Txsu
X-Gm-Gg: AZFdTZdXrqkxq84BaTRcHWoElDRd2RMS5IBe9GpmPFAbaZVZlCqU8xJsM5Fb9nrU4Dr
 i4XGE0KcrlNZ+3yXxHdq7Vi7Bo4IvwgJaLwArBGpk7KNK8mfQY7x6u1WisV1SMxPu+zGBpCmYG9
 1M5ertg0zBP/EVzoS0TdEfYCI6aUWSHQn5z0cRuO6gHp3n6ODPvV/8KnrMFu5E3FpW3KmPZNr+C
 tp5TxY65ZgM8MyKR+qf9Com0ObdPa7/MF5GedACZcDy3R5tXkHLXYjeIIwR5AVFOyAlwiECbuwh
 74l3iNEAT/105RrjKuETJyI63XNFW95kdU6/V9MzfVOrrEY8Gn/1vYyc5FHnxp1MF89/emlORA8
 TVYZosQqdiYkSXviNJNFQrVYZ6v66qwa+XfX2wSl/qvRAYdxADvx/8iuZoRwSD23Jt+y4ie5ZLC
 n3imeEyvRTxQPmImpnvVK7Sec/Ho8STKvBkz8kDSPV7J3OgIJAePZYeF/S0HMPd5daZ4SfLv+ae
 qKhtWWiRio7mCYnfkoDovJdyMPrFNm8H/D/HD8i1/3JtnizAALKDK39Jot9FeHV84V3ygu22q7v
 7kfYsVx1ZK0/ycgNbqHlmcp4+/WHHfk9CZdMKiS0tkjx91ll1VHbZffWeYqOmsWV7rx49nL9Nvo
 FIJv8O9VFcQ7hTrXoeb+IAE72riXlnQ==
X-Received: by 2002:a17:907:7ba0:b0:c55:6192:70f4 with SMTP id
 a640c23a62f3a-c599c70c180mr277567466b.38.1797791925035; 
 Sun, 20 Dec 2026 10:38:45 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 10:38:44 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Alex Hung <alex.hung@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v4 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung
 TV
Date: Sun, 20 Dec 2026 19:38:41 +0100
Message-ID: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

An RX 9070 XT mostly trains a Samsung QE65Q80T (2020) at 6 Gbps x 3,
where 4K 120 Hz needs DSC. Windows on the same machine trains it at
10 Gbps x 4.

Patch 1 makes LTS:3 program the TxFFE level that the sink requests, as
hdmi_frl_poll_status_flag() already does.

Patch 2 handles the TV's slow wake-up. The TV raises HPD seconds before
it answers link training, and since c953b39f9487 every hotplug runs the
destructive link verification, which lowers the rate after each timeout.
For this TV, the hotplug handler checks the link again every second, for
up to 15 s (3 s at boot), until it trains at the advertised rate. I
based the wait on the existing quirk for the Gigabyte GBT 0x3215, which
sleeps 10 s in the same handler. hdmi_hpd_debounce_delay_ms can't
replace it: the TV answered up to 8.2 s after dropping HPD.

Other sinks may have the same problem (#5709, #5749, #5780 and #6161 on
gitlab.freedesktop.org/drm/amd), but patch 2 limits the wait to the TV
it was tested on.

Tested on 7.3 with a backport on 20 December: all 12 link-ups reached
10 Gbps x 4, and 4 TV wake-ups needed the wait, for up to 8.8 s. The
series builds with W=1 on amd-staging-drm-next, and the amdgpu_dm KUnit
tests pass.

Changes in v4 (patch 2):
- A suspend, a GPU reset or a shutdown ends the wait without a connector
  update, which could commit while a reset holds dc_lock.
- A failed check doesn't end the wait while the sink stays connected.
- pm_runtime_get_if_active(), a shutdown check before the SCDC read, and
  KUnit fixes for CONFIG_PM=n and slow machines.

Changes in v3 (patch 2): the wait decides under the caller's dc_lock,
takes dc_lock only with mutex_trylock(), holds a runtime PM reference,
and waits only once on a cable that can't carry the advertised rate.

Changes in v2: dropped v1 patch 2, and replaced v1 patch 3 with patch 2.

v3: https://lore.kernel.org/r/20261219175604.404346-1-andrzej.piatyszek@gmail.com
v2: https://lore.kernel.org/r/20261217193842.1626986-1-andrzej.piatyszek@gmail.com
v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 208 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  12 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   4 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 511 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 778 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

