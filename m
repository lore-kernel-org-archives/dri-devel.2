Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF01606A68C
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHBbQc5C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22C8C10E2DA;
	Tue, 15 Dec 2026 10:43:41 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FF0110E2DA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:35 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso299013f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
 b=QHBbQc5C+VDHzFIN7V++mNG+Fu0iM9AWOceBlVHpnis9jp1fAiFZvmLhLtak0d7WPB
 Xxa2KPdBEBg9p+aIpvfovcOetqWPFjv7FyIaXklsDVBuqT//TbgWEisFYoGhesLfOYnr
 gb20kg6AZl+GajNQL7+mJrIump5/XOoZgr/VXm76nlXVGuiXsUo4SP+CQXAeq0iS7Vip
 I5jw7ZGPGvXstirMTT/eAvVyqlp4neNgjzfwkFpstiUE9ChCGGqZ5ih8crG9qVPz3MqA
 UzwriqJugA51bZhzgMI32u15m/UcRuvzB0VGCXvfi84MT1G8ANfNzXh8xtQ9YvA5lo/F
 1dtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331414; x=1797936214;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
 b=jqJZfcEAF6rdxYZ0OgftyDvWPmkYI5cg5S4Y0lvae/B6TEb2ZNhiu3LIOuERfXq7HN
 mCUVGSE3fekapBwinaFZY5qUGyNUC29eiNyRG4LGRzBk0f8vm3wfm0XMbgjeX3qO/Kdf
 5U+gEo9o/ShhJCiChxIllDStjso5uy1zSpqzkHXdoYMVP0+WD5L4s5hgy6rVANanRyMn
 VrXZlsSh4lZarpPCvCbby4AbwyHfGf5qcYLbb8jbTecYcAgwJ3mifyhPD46xY0ab55ss
 GhmuWhjGvtdz5KHZ+KhofsKd0cv+lqc6EyeLxOfzLpfErrQ4FYxPjUKRWtsfQJK94LNu
 K2tA==
X-Forwarded-Encrypted: i=1;
 AL+hErG5/N50XFnGUI4qRm4pOsY1Ce/dhQ7rZjLmhKek9XW2zELhd7wMiDSzCqPcgutAVJ/vsAODDlcUsZM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfpwh13SFE/MpaSdShvuK5MYWActsH8ieL7xM1ms8FKQMj8Ayb
 LLIWtoYi41enal5ak8vWKBotYW8G9ZhiI/XASR4rHxQhI5Yfn7ZYodxr
X-Gm-Gg: AZFdTZfWu8EA5/uuo0Gc/I1a3+zPDiz61UTRy1P+LeyDfp+d2C0JM/sLT9j6H5mS/Ih
 vKwsVs0bg5n6G2JOzEZ5uTxT+BJmM4BsYMOlByYB07BAO7P/AZyWWoNMiyqfUGuuyh+RoyLzK5E
 Ys6rAJ9H9U8ABpoANSahQnJ5Iq7WeSYS7Cno2KQe0D9czmZSg2y0QivKRNSaJMHXTkubBDMWqFE
 Ki4XplAftkD/BT7zZLx0uYJOt/Ja7HqYcURQNO1GYndLLGMRlRPYcQozRgLeA/5dlBoubsDJ6Sm
 IFml0U3qTqX+eNJKOAfPKzcuC/Mv39WwLPDBHYDPm/QevrwLpLeZcei6JLRTo6lBaYJfPrO1v57
 9sxNip+z4v/JwU76kn5j3W/w/cEqM2pkR2pFeX6hG6LrIiAHLeNaw0MoOn4EIKLi6c6SSOU9+sV
 /kgNNYfwo8HBEBZ6sgCO+UjeOwnlQZu+y/TwJW3OE4Tx9Kxe+dRi3ouLs5MYRzNe0dcZvdG5cK/
 0o5GiR/zsmbWtWzKQ9/MI8j7YxEulpvj6ERRv53T5Gl1hQWcKehCKDqB2wjFVoZibOvtFg8jbqD
 zdpbU+pQUAmMpFGSUBBKI1nD3dS0CodiiSDS5m/WhfAeCqCHixvNqjuEmqCbfQTX/hSG5iTb0mA
 =
X-Received: by 2002:a05:6000:4b12:b0:4a8:647c:f965 with SMTP id
 ffacd0b85a97d-4e9257de7cdmr2932792f8f.41.1797331413432; 
 Tue, 15 Dec 2026 02:43:33 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:32 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Tue, 15 Dec 2026 11:43:17 +0100
Message-Id: <20261215104332.1959585-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Midgy BALON <midgy971@gmail.com>

RFC v5: RK3568 support for the mainline rocket accel driver, on top of
v7.4-rc4. Tested on a Radxa ROCK 3B (RK3568, 8 GiB) with Mesa Teflon
(gahingwoo's rk356x-teflon branch): conv2d-cal int8 matches CPU with
maxdiff=1 (stable across runs) and MobileNetV1 int8 classifies cat.bmp
with top1 match, maxdiff=1, exact=99.2%.

Patches 1-5 are the generic teardown fixes (also posted separately as
Arun Iyengar's accel/rocket v4 series). 6-8 add the DT nodes, 9-10 are
Jiaxing Hu's two fixes (command-stream scale=1, no probe-time 1 GHz
clock kick) with his Co-developed-by. 11-12 fix the NPU MMU compatible
and power the NPU power domain on ROCK 3B. 13-14 are the 8 GiB fixes
found while testing on the 8 GiB ROCK 3B: the RK3568 NPU AXI master and
MMU page walker are 32-bit, so both GEM pages and IOMMU page tables
must stay below 4 GiB. Patch 15 is Jiaxing Hu's submit error
propagation (from Armbian build PR #11860), kept with him as author;
his rate-change quiesce patch from the same PR targets rocket_devfreq,
which does not exist in the v7.4-rc4 base, so it is not included.

Known issue: a WARN_ON in rk_iommu_domain_free fires from
rocket_postclose when the last file closes with the domain still
attached (harmless, output unaffected).

Tooling disclosure (per Documentation/process/generated-content.rst):
portions of this series authored by the submitter (notably the code and
changelogs of patches 1-8 and 11-14) were drafted with AI assistance
(Mistral Vibe), then reviewed, modified and verified by the author
on a ROCK 3B board as described above; patches 9, 10 and 15
are Jiaxing Hu's own work. All Signed-off-by tags are the human
authors'. Testing: conv2d-cal int8 maxdiff=1 (3/3 runs) and
MobileNetV1 int8 top1 match on the board; series builds clean on
v7.4-rc4 (aarch64).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (14):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching
  accel: rocket: Keep the IOMMU domain attached across jobs
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add
  arm64: dts: rockchip: rk356x: Add the NPU and
  arm64: dts: rockchip: rk3568-rock-3b: Enable the
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs

 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 +++++++++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 24 ++++++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++
 drivers/accel/rocket/rocket_core.c            | 20 ++++++-
 drivers/accel/rocket/rocket_core.h            | 20 +++++++
 drivers/accel/rocket/rocket_device.c          | 16 ++----
 drivers/accel/rocket/rocket_device.h          |  3 +-
 drivers/accel/rocket/rocket_drv.c             | 28 +++++++++-
 drivers/accel/rocket/rocket_gem.c             | 17 ++++++
 drivers/accel/rocket/rocket_job.c             | 53 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 25 +++++++++
 11 files changed, 242 insertions(+), 29 deletions(-)

-- 
2.39.5

