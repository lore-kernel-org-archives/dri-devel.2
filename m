Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C1E606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=GndzfIa9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF9EB1130CB;
	Fri,  4 Dec 2026 17:40:34 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3588F1130DD
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:28 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so641050b3a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796406027; x=1797010827; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
 b=GndzfIa9tE+UOC0Yuji29Vuf8243c2Mm/dMngvLif0vfXjJVgylNZtrDaHr9d4zr2h
 l6hTX7Tdd4hncWkUhgYSmipSp8wLax2uDN/yELAakIW9QSnOrDbbMPKZKPf+tU8GocxA
 OEyVVkllhLbz0Noa9d7UaJ593p1EBGPUrIZx4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406027; x=1797010827;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
 b=lR6cvqAMzwZVAyZoVPKkBGvpeir6V/pbTyAIpBranQR5f2+hQStvIadMEXl1U60NcX
 HoJQnabCkl9anfM6mnVzKorEokgvqJcF9BR7K2DFqmw3BDJk/cPD5Tyf4MYNZkp4Ku1I
 h2RNqVq3Di+sO0wdc0dV4IJqWmAKpfrD/VDCYjn+fqRFbhQOqujjtTxsjR6H8WZFXA3C
 yP9uHd379BhBZVX7KHtuvrffpA10L5sJqPVqU9HfzdeFaKKTB5qoyo+/OfONq8bEId9Q
 DhgLHu9VHB72k1OdrA/8f69HKloYhU5/Y4ThIVQC2TD6CuJHboV2eBXrEXzHQnbMnu0t
 zTiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF6FMBiq+rdVTb9XoxTLZTwrujz9u0pB9J/q/7a2k5NF/GOaoqEHTTMkq5r0kf3GxFSCi989+4w+5Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+qkaO9oS7QYy1gi2QarlZNMmoKG2cCBs9IokKFyLZIgvWwFytl
 yAf+fhtSqSOxaQ4BCe17ZpKIzcSsxb/t40tn8miPPGk4D/aXVI0Y8Mrvf5K16KxHDAg=
X-Gm-Gg: AZFdTZedN5CaveSdWWnS1OcxaLZ/Au4T+shOV+YaenfVQaKqsIB+MzqdnrS0NiYds5I
 J7t2IvL8/yepCqCEMPNNT8EGaFx/xRUsSDOLEvl4rc/7vyJHkzVzT4S6NB4GAOvljV+3EJC04JK
 0seC2bmuiO0DegOTMAIl0jGlVkZ7eBmFUEatuqSNc73Tfn1sciz/r4INGIxnRwcO615D1VXJ9lf
 hE3WUmXXri2L4lLdBmUIW8GwILiZqxoWY2SjmG1Bvdh4c6ROZgvdCAUZsvf4dhU31ZSa3DRVCvl
 kkD6WjPIwbXO656/RoNBpWg5VEI5XaAg+jnWIv4Uc6TwreXAUxDK/4YH7ufaIeYJwHPfPxcMO09
 aZKAY1yiij36Q/QZzZn6ORznOrPIbrG7XGUVlJrbzFR2aloHZj9aTsl2jRJnIqebUzz9CDN8brL
 GVLfe8FjSFrZ7C+tfDGEcxSAMUzWsLEtQCmWungQvkEkovdZClrGeZxX/V7m9eoz3I5fXs/GZkL
 fxOo1Bp7hUm1O2MIw+dwTHxCtWNOMAkKkBgH4ltQjdytSz1zNpi9rA6eDxjbwHf+gS/HfuweOoz
 9riC8Ym6nJeG69Ea+B/OTexU3TFOB7WRnpHiNYGtUEct9xNU/tLp7qBWLWTvY69Wdb976NzGnn8
 WuHZXlzp6Q9R5
X-Received: by 2002:aa7:8895:0:b0:8dc:6d4f:3cea with SMTP id
 d2e1a72fcca58-8de2e4d5df5mr2352275b3a.44.1796406027572; 
 Fri, 04 Dec 2026 09:40:27 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:40:27 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Sat,  5 Dec 2026 02:40:06 +0900
Message-ID: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three bugs in drivers/accel/rocket/rocket_gem.c, based
on drm-misc-fixes:

1. Store iommu_map_sgtable() return values in ssize_t (avoiding int
   truncation and leaked IOMMU mappings on >= 2 GiB allocations), size
   the drm_mm node from gem_obj->size, and unmap short mappings on error.
2. Skip dma_sync_sgtable_for_cpu() in rocket_ioctl_prep_bo() when the
   fence wait fails.
3. Wait on DMA_RESV_USAGE_READ in rocket_ioctl_prep_bo() so PREP_BO also
   waits for in-flight jobs that published read fences on input BOs.

Tested on a ROCK 5B+ (RK3588).

Changes in v2:
- Dropped "Reject zero-sized BO creation". Its description was wrong
  (the ioctl already fails with -ENOSPC, nothing crashes) and Hu Xinyao's
  patch [1] covers it. On top of [1], 1/3 needs "git am -3".
- 1/3: rebased without that patch.
- 2/3: reworded the commit message, dropped Cc: stable.

v1: https://lore.kernel.org/r/20261128063844.1537615-1-sidong.yang@furiosa.ai
[1] https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Sidong Yang (3):
  accel/rocket: Fix iommu_map_sgtable() return handling in create_bo
  accel/rocket: Skip CPU cache sync when prep_bo wait fails
  accel/rocket: Wait for read fences in rocket_ioctl_prep_bo()

 drivers/accel/rocket/rocket_gem.c | 37 ++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 13 deletions(-)


base-commit: ae720e1e682846a3c23ba572d96a38f46709bef0
-- 
2.53.0

