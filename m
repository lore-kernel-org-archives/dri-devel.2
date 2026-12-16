Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6E3606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYdLpvYM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC4E7112883;
	Wed, 16 Dec 2026 13:03:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3A23112883
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:03:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 08AB060CB6;
 Wed, 16 Dec 2026 13:03:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E211F00936;
 Wed, 16 Dec 2026 13:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426181;
 bh=cP0WpQI8snV1ZeGlyxOKCJLjJhT4uwhk1wbzKX9DopU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iYdLpvYM0rC27xaeVj9BkPzOcLMmuKa5xhhk9xGas6Sfo8xCfiyxw+Alw4MzXT167
 gPPhJ6PKlwHXnZFcUEUdT/5aQJDk1gf4GQt581R3QuIV+5l29KhS1s2iQMvmK2CgRu
 ek14nCV1R1fHkquB7cK6vgcdK89o9ziRLdLVT0sMkHhb/i63wpCKUBfIvALX3OfKi9
 A5S/8Lt0SKa5oO5MxdNwGtgu5ST+BFb0hldA/l1EJqf5U4KsMNCjuaPz8iXjrTCrkL
 xozFNSdEI9jg7SPn00Q9STfpUpH2Khpt1NPx3NilxTIVKRoh5Id8sNRnlN5sq/NIAS
 JHIUxO6al7x+Q==
From: Danilo Krummrich <dakr@kernel.org>
To: Adam Elkerkouri <adamelkerkouri@protonmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
Date: Wed, 16 Dec 2026 14:02:53 +0100
Message-ID: <20261216130253.3036781-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 23:28:53 -0500, Adam Elkerkouri wrote:
> [PATCH] gpu: nova-core: fwsec: use zerocopy instead of transmute::FromBytes

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] gpu: nova-core: fwsec: use zerocopy instead of transmute::FromBytes
      commit: 82eec08ca036

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
