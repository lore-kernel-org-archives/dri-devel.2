Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDD0606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 00:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itQLriUD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BEEE10E215;
	Sat,  5 Dec 2026 00:36:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E74A10E215
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:36:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EFCE344EA4;
 Sat,  5 Dec 2026 00:36:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1217C1F0092B;
 Sat,  5 Dec 2026 00:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796430990;
 bh=zv6taD+H1XaW9+jciGS4G6PyJajef+WvGTmIYUZ3MtU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=itQLriUD6obBE+rIZEo294z6YjLwBiFmOhIa7enraT2ksqMXRFunpR+ACePm/3Jy/
 WYfmJaPaOy96Sqiub9u1cXd2bR1x+gDvqiJnnjNk4AqbzRb/wAoex9Qq9R74Pg+39E
 mtyIW2KUlHgvoQ/lLFUJ4Y8SPTtFDH6PxkvfDi89RoCAgReGA8xcsveG1EdL2cFprr
 C1hGp88+P3zjjqx2g2fPW7NQQPWJInnpV83PPHGhrocdnVB9VSf4d6jAfl2JFLKamO
 PLCQz+RbDrp6+Wzv3ssEbuUUw0O5p6Or9clgLFqTjn8KI6AjclkBRaaS8dZTCx9RPF
 T7Uq+YgfuDwMw==
From: Danilo Krummrich <dakr@kernel.org>
To: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Alexandre Courbot <acourbot@nvidia.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: Re: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
Date: Sat,  5 Dec 2026 01:36:23 +0100
Message-ID: <20261205003623.3803219-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
References: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
X-Patch-Reply: applied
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 10:53:52 +0200, Ivan Tverdokhleb wrote:
> [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] gpu: nova-core: firmware: use ENODATA for empty TLV values
      commit: 34cd87656cc8

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
