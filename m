Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2263B60A2636
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3dBqXlL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80EF510E3EB;
	Tue, 22 Dec 2026 13:44:42 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B34F010E37F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:44:36 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c8e8so406350f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
 b=v3dBqXlLNSLbKMNOI2cmWE+TcS3HHKnvGROYHwUHtw2HUl8eCSEykNXfjSpc0s0fcV
 OYopMwiLaBn6axvzAMrdYBs1LYGebbAOmXioe5gp9+Ur6pbuDVswbBiIqBrIuO8nNIyO
 FBh7OwkOY7mgSk/th70vOBKadSVzs88/MgNswYCe/e5y4klCLXeL4nMqofsaQusp0bPc
 Fp2yM8qabIopZnJl6rq1sf8VlzKIh0xcwU2yKkFGvhxwkcV3iH35gw0tm9rbiuuq7NFD
 JI2+B8mphv8q/2FuX0MmV9wymWqRiusYlVMMc1UQvy82tt4E/mMDnIB8M3Kr4JS5vFi4
 /tRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947075; x=1798551875;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
 b=qh+8VrPic3DdgzveBNAH6oL1JZQDL+76DUPaWj9APwccocZfa1Lf7TEJLxh7m1sQpC
 pMHSUZW12JlMLKlMs1RGJbbRuqU6eEKC9ap956Qbzr8tsD2hornWMMhKWyfBxI6d7Avw
 NnClUo2IH2vqThOIKAs2FJUr1ShhIPHU9LryMscauICZ3ffDLN4TtLoMLyOsAJZgfCy/
 qk1jkuctlBMdc6i+1/B5ddTHSKBfVGvZPvo+kPJiKCBpGcDhlLTvVAumUPMD2ybvj5o6
 CFTFEby2oKqbL3sVbr7InkTwWypfJQf8akDL5oybM/ohzOu2PKkl5AzrDf2xc9IW7hWM
 gSUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHbd4Jb6Vs+z1zTOEfvM1kSm+O1skIVEt0iBHod++Fot7A9aCZXEHJQ3i18O6kK5Ha7IMTuA4HWZbE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+kxfU+w/K9Gd+3TYD641ReAkkPIQF3A/22rqO41d1e1HzP88u
 aBRBDcuAHB0EGDaPKkJLINOR49XeUBHUwAzgDqPv0lWpiQFiv/wDoKf+
X-Gm-Gg: AZFdTZc5hXrwz9mvN7Fql8O+jfhgO5dmoQpcKt3lp8ZT58baluzd7P0AxiaMkqKqMIm
 LT6MN1oCtIEcQwDSUjdXg/UpeFNQX6YpnSdb2UPssGVqETUFicw+/eXFGVpMYILo+LfzH5zUowv
 01q9786Iw2HbRfn8CI+/VfqT/oSTeidSJ38J39G/56rxuXjj5UPJLBQdXqEoPn87KHA2IapHGwl
 9JnrQ2+PO62w/LudD1paYCzhU3ydu/G4Cgh2JBNP5cVQCf5W0oW4oM1hPq3fxa57pGGIeNUqKja
 ofIir6UvxYTot/2my0VH7ksKz7kwOlbJSRnW4rJpslJfTncsSf2/oRKUEZBhD7aumLlYIaJbwdt
 Wgv9bebAon939ESPCW9SNdWq8uWvUhZzH9lBDkKgCvKlhkXum8u2v9JeMznlg/h5AlmPypJkRUm
 8dg6X4GZAWW9/eQvQgmAs1x7R2h6/A8OUSA+P2Xh0YOjB4rwehpGIZ6UE7PLe/g7HMCQ7RR3yK0
 DUHX6UIkHBvt46TO5DyEJKQcGb+7iTo4nhp8wywN3bRqLho3OrLdlX/v0ZnvNg9nQYciLudpSB4
 lnCwwB13sBsbn8BA6GC24OnBL8ir/57c2yeSsjcmDyqf6prNHc29nMvqh1quBdgoM8yMFYgKx9u
 PCF7q1rAV2jP7mElkYDHe
X-Received: by 2002:a05:6000:481c:b0:4aa:2afc:e63c with SMTP id
 ffacd0b85a97d-4f00deea051mr4207634f8f.38.1797947074740; 
 Tue, 22 Dec 2026 05:44:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:44:34 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator
 (driver series)
Date: Tue, 22 Dec 2026 14:44:25 +0100
Message-Id: <20261222134433.120031-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v13 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are in the separate DT series ("[PATCH v13 00/05] RK3568 NPU
device tree support"), which this series does not depend on.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 03/08: pc_data_amount_scale is now set for BOTH SoC data entries in
  the commit that introduces the field and the ROCKET_MAX_REGCMDS(scale)
  formula (2 on RK3588, 1 on RK3568).  v12 left rk3588_soc_data at 0
  across the intermediate commits, which made rocket_copy_tasks()
  reject every RK3588 task with -EINVAL and broke bisect.  The former
  06/09 ("Count the RK3568 command stream in single entries") only
  carried that one line and is folded into 03/08, so the series is now
  8 patches instead of 9.
- 03/08: the RK3568 PVTPLL compute clock (SCMI/TF-A managed) is now
  programmed by the driver in its runtime resume callback (new
  npu_clk_hz soc_data field) instead of DT assigned-clocks:
  platform_probe() runs of_clk_set_defaults() before the PM domain is
  attached, so an assigned SCMI rate can be lost while PD_NPU is still
  off.  The DT series drops the SCMI entry from assigned-clocks
  accordingly.
- Commit message of 03/08 updated to describe the scale and clock
  changes (sashiko Medium/Low).

checkpatch: the whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags are ignorable).

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (7):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

-- 
2.39.5

