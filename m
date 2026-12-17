Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B62B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPsFflPr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E7A910E976;
	Thu, 17 Dec 2026 07:53:07 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1046112D46
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:53:00 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b41188c8b9so300904a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797493980; x=1798098780; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
 b=cPsFflPrGbns+Q/swgBlF2ynfebEdpIhhhioJ6Z8jGK2DTDqzrIAlrNjaGnAP2/8vI
 Muuex3OBVBO7eRcidWbrAGGO2Zm+WBXAY63zEFRU4VKIcbbU8mw5ou8rSYZGlnhvQBp/
 cJomss6mfbGkwjVAafW/opSknlUUsVHHMt9ZPcU8UdEX/AQReALk/dkVGVc9hqS3fz9U
 P02pLNYXI7WgO2L2Qb3DtigJCP7CflC/vPm6ibsnizfCwvpaZVRud5fAfB0JTVDRpanS
 JHGLklAs4xHsx2ypiJDM2YeiwuRbL73XDj0qu/L2AfhtTdwYNtzcDfoPWDKMEgxyaXxU
 obXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493980; x=1798098780;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
 b=Ryieiy36Bdd38EkdOvHPjssBW0PdFvn7/Zw7/ob2DkDlQSlohSBLJfb2Ef8fHxkn7U
 iXF2Pi0ngrBc1g7TgTSmtImd6PgbKARZqowlWLBbgK5O1pg4s93dOhUQ8M4sjQcnDEm9
 bENPz2hkNPEZ0Eoaufkylb6/2zgJ4p7aXP4/oI4pznRtmpGNYWtCCTMbHx1X4zzuKObk
 zg4zPJ5lrlgmR44ITLT0j5hxrMLyu1LiM2ABpgEjjLmeINKwIcu0dj9LmZvTXM57b487
 UzBQdLO1p7V2QQ6YVvGFgp0+M27WufKFo/vFFo9QQV1mNrxyIG0hs65VeFzgs3V+CBkc
 vbjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGK74dC5T7ma58X4IBGHVqboA1M08PWygCryQooHWbtCguxU94EHatjY5Go4+f2XLgMwKy9lfp8J3Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGlpdggqXH8LtSo/lyxzRfnSi74mLJe9GTlAfjkJ+MV6i9HPGn
 HPjyqVKFP4CZ8wOi1o4SUzzb0nPcDUQtohhfjnM0uiSu2nDiivbHXB9R
X-Gm-Gg: AZFdTZeU5HzPbkUnOaoC9le4KDTPoO2JTx48IYBwcNTkWK/4+hJ3CAjXYPBEJjOiE0Q
 oq4tsOuTleN17WBG8hzIWeP9O3IbI18pbR59jgqzvivxMMo61EeKKmwuTzah82yHZ5T7qHRX90+
 X48Iw/zm2uTazxLqD78TiJ0zRn6kVMHA4NsqgcT4ZpBf+DwWjEOvJCFcilFANbNRESOT4i2fHyk
 fPJtjq9ORjTHxYqjZHeNDrHsuSRUwts+qMNpLyxiyE4/rreW6DFBrF1lc0kRNe5inB6Ewk3gz0l
 F5Em+fWBc7VwctMzOQi3yvN6ak0IJwBT3wzxYaA8mWm/KRA+5a2hu2UuiAH7J1iTZQo+mI5eL27
 FqTamsMdRAdfdq76sIRmc7Qn8KemaCltm9B8xVzbjJRymov+you6ihawktCnJlB6ynNYxgJMTvQ
 Z5L7wH7indGU9YZs8myj6trUKwTn8WaDFahOBHUZSI6oF0JhMZdv1lhTEmPGslzPaO7/4vGZr20
 PepXmophvi/S7TOltyh/1tT5GAt97rnHHjQpSZz2kGDIdY19Few81lGjZppsU19UAIsfjlRpP5c
 7bxPP4KD8bTvk4eMth2kEBUiOxv9ixwWD1xdPP27gsFv324ru5iywQ6wgaTOQB12e1wElrt2ir/
 o+i2Vr5R+/UlfwbX6LCi5CJ5U2suUged+HdFyPEcZF2VrdMg=
X-Received: by 2002:a17:90b:42:b0:3b9:4bd7:fde8 with SMTP id
 98e67ed59e1d1-3b96f55c7c8mr795932a91.8.1797493979960; 
 Wed, 16 Dec 2026 23:52:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.52.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:52:59 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Deborah Brouwer <deborah.brouwer@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 llvm@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH 0/2] drm/tyr: retain AS resources on activation failure and
 handle timeouts
Date: Thu, 17 Dec 2026 15:52:30 +0800
Message-ID: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-84233378d89f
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

Keep address-space slot data alive when activation fails after hardware
may have observed the page-table address. Then remember timed-out AS
commands so repeated waits can fail promptly while the slot remains
active, and allow later commands once STATUS reports idle.

Patch 2 checks readiness before parameter-register writes and rechecks
STATUS at the polling deadline. The activation-failure and timeout
changes were previously posted independently in the linked submissions.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. The final exported patch emails pass
git am --whitespace=error on a clean base.

Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/

---
Shengqiang Zeng (2):
      drm/tyr: retain slot data when activation fails
      drm/tyr: stop polling AS slots after a command timeout

 drivers/gpu/drm/tyr/mmu/address_space.rs | 53 ++++++++++++++++++++++++++------
 drivers/gpu/drm/tyr/slot.rs              | 27 +++++++++++++---
 2 files changed, 65 insertions(+), 15 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-84233378d89f

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

