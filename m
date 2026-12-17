Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EF8606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KT+xFvHB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87AC910E2CC;
	Thu, 17 Dec 2026 07:52:02 +0000 (UTC)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A427B10E2CC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:51:55 +0000 (UTC)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso345139b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797493915; x=1798098715; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
 b=KT+xFvHBM5hZvCkAvpafBC2avLqxMZy/R1dN7fEFUjaxf6OGdl5a57XRgWqPoTM0zk
 2KdsKIwAyxMnpyhv81yIYIlBtm/UbZ1Nwydiv52fPPBbn3F4YQEvE2Z9cQtwCDu4vKAe
 NSV0c6/ZCEJ6oOy9J7PBnR0v9x/tnL+nzop1K2tKOIsUSSqvYNug+conf7MoHmdbk5qm
 clsIqBGqJkdVqX9vZvoR/i8iUfbFGinLvHDK22XKVl8GoGEjyxNKFRv5YtldCH7X5beI
 EKM04i4pKENGPgP+4Hzm8w1d2BN8w6qZFAZsQAwAEhJTN3LhFBJ8Tfu7mh26ED3DFX4/
 dyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493915; x=1798098715;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
 b=NKoFpnIgN4JIN89f6eReEjACdaN0Q+2hW5q8aHV24sxCfnqRJ1gT6Ja+7Y9qucATfH
 bsb+TkoqvU3WsphSDTlJftLFe5I26FqGNkIyCdzGQkoVaLFLS1gpzmwE+nHVLilMIJ8o
 FAOq0G9fz2a8bKqVPc9KkjPMqBgespa6HaGO7qK5e1Qb2opRuNH7bEjmwLyNqf9OED12
 yP5Av9Tu999n8AmZSrVKCcmP0amcvLzXCobECHOUO/p/c9q7wJVTfF+nUmKfw+BVcGfb
 nWO4g2FwssRtBI9ELB+tML/sA5upcw7YZlWVh1Q4tMGTeI5dOV/LcaxjMw1R1Kms6rLa
 hcqw==
X-Gm-Message-State: AB4q+uFljDCzfWJV6tUSMCN/YlWl6ykBvdG35b8m028bd4DOlP0B8ZAc
 YQ6DepKg/xAxn/cU7r8LVraaPMkvoKaR7Fc8tTeHGG3EGWmsl1f5+vPV
X-Gm-Gg: AZFdTZchJcm8CBrUnmn+HgBshWpMWLhuLHde4si4aq80Pu2jmi3YNmF7DLRcYedZvm4
 sqSicx+AxaCjBWq68H4bYpf+8hZePSSN8OwCydxx7XB2i6zDN5ndMkbpFs4AuG03x3SQDfuFUOs
 q8cknpiKbHtHfCdjqATxiwJe+EQFbf6uYWmgTJ8fvRKDqPTZSK7Spjp3PpIF5X7x1exbHfN80GP
 UzijZOPWH2bxAeQpXvmc6IsJGco+6oYVaohzPqFvtgX1tHezLclysjQayEP4l8SP8nWYK/8JB9i
 mhL/0wzyqVbs0CQeXH/Lv0w5lYDHSqpVuYiBsJGQHyH48ainSQNWLuKAPftS11Of7Xc9NFLNFdV
 /WJ0RNrafCyvNJOJyzCFXSm9ywsk4kp636pmPZulzkOiQOhShu+986qkKzgJ9x30++7/koUU6nl
 U1u0T+jVyAxqVL4c8mhaxUt9N0IyDT91dxhedoUUBI9Cnb3x+taRKTnvAc0Na3GBqqxHxH4A5ce
 amf9X2NI1ca6dgOeuCjUXwFo87QrZFuKdIn8DUV832Hvg93FwN6SOYYNz8LGQNR6eRmwmqFkZCu
 u4dfPsnSXiOAnxfHsab9a0ofJRNgeccu5V17X1ke4xynxzcHcG9gZUGnjrqq630aSmgnYP9lqzv
 uLsGSeHdssT2T+gWWb3RIXdm5BYZW6YYTEm9BrL+zxCg+Vh0b
X-Received: by 2002:a05:6a00:a257:b0:8e0:5374:19a7 with SMTP id
 d2e1a72fcca58-8f210f22944mr762130b3a.13.1797493914803; 
 Wed, 16 Dec 2026 23:51:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.51.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:51:54 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
 Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH 0/3] drm/tyr: configure DMA segments and synchronize firmware
 buffers
Date: Thu, 17 Dec 2026 15:51:26 +0800
Message-ID: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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

Configure the DMA segment limit during probe, add scatterlist ownership
synchronization wrappers, and use them while filling firmware sections.
The firmware path transfers ownership to the CPU before writing section
bytes and back to the device before starting the MCU, using the same
bidirectional direction as the shmem DMA mapping.

This series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. Compile checks accepted explicit unsafe calls
and rejected calls from a safe context. The final exported patch emails
pass git am --whitespace=error on a clean base.

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 33 +++++++++++++++++++++++++++++++++
 4 files changed, 66 insertions(+), 1 deletion(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

