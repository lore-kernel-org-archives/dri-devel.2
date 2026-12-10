Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917DE606A331
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jlwHz8id
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE9BC1128C3;
	Thu, 10 Dec 2026 08:41:19 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 483B91128C3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:41:14 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so15028195e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796892073; x=1797496873;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
 b=jlwHz8idFeuY60kKp1nB9pEF9/fDfguXYsRd7iiFn0dccw+Tz4iuHDxHUV27mGksYm
 MfWGijx3K10Mw/PX43XhcUKpkTLJ8fbouMoP+1UY0msPDN8bdAEJ1qIDwsF9zWJFmJYa
 SxWSZNN3iqwK1H7jgi8h9NKv5Fje8k5k/hFJCH4adFeZGEO6DqezAwEAD1JZYFYs8EmO
 Yq63yyNO+4cOJrc1jEIn/eSTn8TScnmyJ5KHdpR6SPN59/z2Q2KpFTqnWp+Kez6pZvS+
 hT+APorWun/RTz79EsIAhjL2Xxfl1CQCyT8aLMC0vjV/KvaQlsdz8EWlzK7tmQo7iZjg
 P2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892073; x=1797496873;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
 b=vebZXg8dZ6sav60xC5ShJrXJnDPc5joLO+/eeSIoRf+rP8OCfaalnb/BLJYXhLRuoP
 8oUqcn34ttICOkBfRNFW6gLoB1qDFS/iP82NAxWBvyjHb5jXWIzgvz9VA7GkRDVP/k5k
 M9oPO4VfpUo8hlKIw/TY5uuhhHJz1JVXG37ap0Fi6ClOSzBqvJAevq3iLiVUaha8p6eU
 ifzWaD7/FQNzc899DLQ4Xsr01LW61+aSO88C1XfIOKZdfmbmS+iAE8QOncx2OMHxVqiG
 b4j230XLJAeCu3shfb1QDLTKo4N/7IRqn7W3KN5myFXNdm5HlxIHAnv/Dpt8Vsn8GQwD
 K6ng==
X-Forwarded-Encrypted: i=1;
 AL+hErHA77StvHHZvnh1wTwnzfhYDQnBXtpwmSo0qRkj+1a8Q0tenr5mvpIuv4ZgR08MJAD2poSDZOk9dgQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9vbDzMT0PkEeYBBiKyeLv66xHZn3pxNg2pmTtCbc6OAG2wfdyC
 kr1XSzKG1G9v1j6flAfWC7o9xwM/XFuTNmpMWpbLSpr1W5GlZE2GhgBhXOj4cL9iYMg=
X-Gm-Gg: AZFdTZdWJGwaB3MLumFLYs4b9MNiE9QcBymzbpIcpq/IbnDXkHWFky5GH2J/Pwwkjoz
 FSKS9kQnmpGPtm+zP4WPt2dhqMzvRwky+d3PfR9F3TZwSt9gYtWNHm/KxlDFumewShIBsnffmiO
 i/ax6kibLPozrq38cP+GjeasR25e6XxJoWKLELUs3UQRbJI3NZgmEDnZ6Y4NGa/D0pJZz0mME2v
 PFWhQNO0aWp/P9AvSW+eXOAJErgT6w2cMvJbVQJSNN6PwiCic6weX1x/FqIke7EbZTXTpEjiBv5
 V29+FKtHvv2ER3lzBQxxrXJVjcmunY90+nbp9GE1vX7CAVSggC9W2hvqbnF21bu64N0BjYguTId
 wlRGQDxHb8rN0s44PPHaR3T4vwMLLBb9YZAhr7NFNcgS09iO3zSxj/9sUHoabFDjXxwpbfof/Cf
 3iXCDbaNM3UCt11aNqmoP34Sf/3tiU8GhhUeYZIpb+eznfLRBCaOLneW2WysrRlUeKlLnZwtrU0
 nlR9P59zddzuVFDmgQ45z2dtHJVkgJ+Dkh5GythC5/67p/mtzaGd0nf0BWezkSsT12xrOKygmjX
 IgtcgI/Jhg/f+mzw/eydv2RU9rL4T0uM8koErXEZnOne/3+xhF6yJIpdqIUUPdGbTU0wPQ==
X-Received: by 2002:a05:600c:19d0:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bc0ed48247mr90358925e9.13.1796892072770; 
 Thu, 10 Dec 2026 00:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1aadaca9sm24040965e9.2.2026.12.10.00.41.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:41:12 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
Subject: Re: [PATCH v7 0/5] Clk improvements
Message-Id: <179689206833.3916230.5467822246621413030.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:41:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=MjAZ3QUqTWas0uKaYMv/9oO/5KmWv+fNCm9uHpu3gpM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqcsVy65Xe89trJv0+NzWJYKW3g8Y+ZZMLlzmN7s/6
 9YN7gczO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRvxWMDE33Fn3flGXhPFfh
 7L53NryeXMfqhTQ+3zfdeHOjXpXMdzZGhsn7Ga8wdGqWJs+vXBb59XxWjU11TLWwyO0KUbMyq1V
 F/AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to local tree (clk-rust), thanks!

[1/5] rust: clk: use 'kernel vertical style' for imports
      commit: d38f232f0dc16793b1d488dd4685b9aa885e5614
[2/5] rust: clk: replace `OptionalClk` with `Clk::get_optional()`
      commit: 6d35c16abd7a64a1a15d0bd717b7858f076bf186
[3/5] rust: clk: use the type-state pattern
      commit: 7bafe7b3dad6425c81d6f61627105c615dc208f0
[4/5] rust: clk: add guards for scoped prepare and enable
      commit: 0ec8e432ccec5494d6f4b04e5f67e843a9f815b1
[5/5] rust: clk: add `ExclusiveClk`
      commit: e27093f7c6374debc9a282c32d711391166dbfd4

Best regards,
--
Jerome

