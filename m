Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA69B606A33C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpaqwxBF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05527112E82;
	Thu, 17 Dec 2026 09:33:49 +0000 (UTC)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C67F112E82
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:33:42 +0000 (UTC)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e07f81c279so458109b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797500022; x=1798104822; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
 b=QpaqwxBFzmKlfY8KwrNyae1TgrDQo5P4EVmGsh0ARPUL3V46oj4IBdXaMsODRPZ8Zo
 hTl7ffUWfUQfmAvVMSlERCBpgGLYI4WsYDKANCDP5KqTQrvhAX0J431eujPRIyzkVhp0
 HqjSmrANP3ozgfbzg2/F2TTTNgvN7hj7Uj7ebaMcmzW0QMPCqmYeUr70DGgvri1EW6ez
 oVAaAJjmNEudV9/AAMZ6oSJiFgrue6LJvLcFhr7Sz7XjhYnflt+T14QuokAk3sza0xoJ
 TdvnjjVn5hUzPZyvYETZ9NcNuN9fHPuaKilqJxPVFh34lSPs9Bz/OGVVyuOIFFb6OkO6
 maLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797500022; x=1798104822;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
 b=X7scbVgHjlDsrY2wZxpODKtbWiCLfTnGylefFSEChqv6E5JsgHgcwmcQKrv9qGajjq
 L896MlO8GTITv/wTwCN0M4TLDEe5bDA0z9OIsmsysSN93y73i6kxFj58rt+v+qsTbIMU
 1cJoXDYLcwgXHDKZQY+5ZBVrwu2m/22IP1PLZR6thiuU5Qq/lmNgwSSABIlExXLS+85E
 jEDtgApWPHZ32WuM94WbvADtWwsM17qzTzXlfpEHU74Um5q2J1aTDXtljk1Fbcdkrr/x
 kh0U1m3rb9LjIyxlIGtwdaUGC5+AkzIwdJwZNYkB1RceCE7qXY0d9g10N92kPb5MY+iZ
 UOcg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+L7hMwK8sE2GbR+ljw+IBV4EPf6r/0spo+Ikr562GxoU3FqH7PhB8NTK6+UatzqMO6BkjLvV2sz4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCExWDQPhQnvZTbhvNvxEx5oWgXZ67qRBNzKtCpFEqMKkCzc/9
 8sEc8RN379VXBhHB+fOpLXQ83QSupATFuj7wWugTSU5WfLPsVCfTkDtt
X-Gm-Gg: AZFdTZfcfytUkAqiZDm0zmhe/+BxdniRGKgcCOXpYX3apWpOUuKpnt6uE7Ds8Dlk1eL
 ilIKmLhrG8d6AHrRrFph8yMb5KiIEdyfnCj2JDKxxoW+WwJGDfTywshkZ7E5m8qSmME8A/Gor93
 oqPXs9zHbAcvdU1zHaYJ8SOYC+BEbXGio1uIDwNHQviCordHaDT+SI/szAuctSCQr49CxT4XOPI
 BXzKB4XysWgwvGK3du7J80eVlrG+qPeFCwNm6LfA4MTkolUuzu2rRcPbnDr9bIqV33vxX8eImZr
 lsl/4dGA1AMTRbbYXdjTSzM76RXoV2hv7tmcj9P/0rUR8Wt+HbpB6FqrQ0eej+fLTVqsu0NliR7
 J1dTioHx9cYDMub6B5wd9jyXG0E/ZWrucClC8PNWId8ETzkgm5hCElSG+YdSXxZGCAJBFBtcTZx
 2OY0Ypl2t7PzKVCoGDuf/jbXYxlukPPY3QRBPKIKo/MShvW9xaL56fWyPvr5P3b5cybpCObU1FF
 K8sBtS8v7cyTLJPLoFTPbcU+dvbPllYd7GwHRfehaQgtSjbpcVeDUzO0cR4VrKhvHxyJQMmywwd
 7L3kGmsJrbDy/K2/U32g30nYx5wmGiIob4RzsBDlRvSt3O39UZZUahEZpacZ8HZOBsmCCpBA1os
 g/Ve8GZYMeyQImAjBeu63Zu+Kgrxu9aa5pb0ySONcXuIzLKdXGDmf7XLE15tiYhqn6qON
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id
 d2e1a72fcca58-8f20f861ad3mr1003882b3a.6.1797500022257; 
 Thu, 17 Dec 2026 01:33:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:33:41 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abdiel Janulgue <abdiel.janulgue@gmail.com>,
 Robin Murphy <robin.murphy@arm.com>,
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Deborah Brouwer <deborah.brouwer@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH v2 0/3] drm/tyr: configure DMA segments and synchronize
 firmware buffers
Date: Thu, 17 Dec 2026 17:33:04 +0800
Message-ID: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-d702039ac7b1
X-Mailer: b4 0.15.2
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

Configure the DMA segment limit, provide scatterlist synchronization
wrappers, and transfer firmware buffer ownership around CPU writes.
Kernel-owned firmware buffers use cacheable mappings so those writes
remain consistent with SWIOTLB bounce copies through the linear mapping.

The series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. A source-derived host model preserves firmware
bytes across bounce synchronization and detects the former WC alias.
Compile checks accepted explicit unsafe calls and rejected calls from a
safe context. The exported patch emails pass git am --whitespace=error
on a clean base.

Changes in v2:
- Mark both scatterlist synchronization wrappers inline.
- Map kernel-owned firmware buffers cacheable so CPU initialization and
  SWIOTLB bounce copies use compatible mappings.
- Keep the DMA segment configuration unchanged.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com/

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs    |  3 ++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 35 +++++++++++++++++++++++++++++++++++
 5 files changed, 70 insertions(+), 2 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

