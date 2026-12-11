Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7249606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvw43Tb5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23F7510E38E;
	Fri, 11 Dec 2026 00:56:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF2E510E38E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 00:56:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 68450449C9;
 Fri, 11 Dec 2026 00:56:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99B71F0093B;
 Fri, 11 Dec 2026 00:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796950583;
 bh=HxfGxSjOfUFji3MUjC8JAMD8KfIk6sd3zjETBwWpH3U=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Dvw43Tb5mYDo2fdo4YrEgnSef0VXOFN9YUFhjdZAPlSwedV6fxx9VJRHu8vC0TOhO
 faz0Dzgpk+2SBW+GnNLv6EZ3KzEhIUNjrwN/YABdUmi00ly+X6l7jjagDaxAgCkVFM
 m4m5CIaOGsHtVC1qbAUa0C2cZP/VW/tZBt/Mlq7qyLL0bP+uNN0YrkTgkDepNUys9n
 kY2upYEMOT4VXvwZaFThn05WNbQxbj+Q91LDaN+SLno6meNRTpqwmoTKckEZp+vqcD
 oNDFrJ5eqmk/K/Tc7XV4Xl3ogU4R5w1DH+7u79CJyu6zq/HZQ4Ah1PjBfnLE0K/01A
 qUlpKWBK9O80g==
From: Danilo Krummrich <dakr@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 llvm@lists.linux.dev
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
Date: Fri, 11 Dec 2026 01:56:16 +0100
Message-ID: <20261211005616.2850932-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:30:36 +0000, Alice Ryhl wrote:
> [PATCH] rust: io: register: assert RegisterArrayLoc index bound in offset()

Applied, thanks!

  Branch: driver-core-next
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] rust: io: register: assert RegisterArrayLoc index bound in offset()
      commit: 5d06c4fafb59

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
