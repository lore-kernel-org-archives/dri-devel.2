Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13B3606A680
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuPXPFob
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25ADE10E5EA;
	Fri, 11 Dec 2026 16:28:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3D7D10E5EA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:28:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9FCAE456A0;
 Fri, 11 Dec 2026 16:28:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B142D1F01562;
 Fri, 11 Dec 2026 16:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797006529;
 bh=RUalMhAB6E+Mga+3wa2hEXwbIatgRi/m29w7qm72TsI=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=XuPXPFobH1UGEiMV9724LKa07Vg+H4Sjjo39YjzXJiLgzvzHq6t3FtYNSLJd+Ho3L
 rok5TadD6SEOojUp+x5q7o1LKYFvavqRVX0HKq/wAD83mpzYEB3sxof7vmI0sSha/K
 ptdRzIXuRz9wPyTjAGpdZrhL1YL2TEiai9JSDdDkJ7KGiqrZYERGeuNXj83AA4Ljy4
 b9uQnzCoBvyEQNYpGvczxCzPAGuJz09pjiy4VsCrd66x94hea20Rj/557Ku01zlUp3
 ZM2mvThy+W1AQ6xAAFQOOE1puPKzOkIXm436G+mQjA+BDMU0LLCK5KXE2HTJfH0ogv
 DeGjtnwPcqpxg==
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Janne Grunau <j@jannau.net>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Deborah Brouwer <deborah.brouwer@collabora.com>, 
 stable+noautosel@kernel.org
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
Subject: Re: [PATCH v4 0/5] Fix import of dma-buf buffers as DRM GEM shmem
 objects
Message-Id: <179700649318.307773.2025028340414025885.b4-ty@b4>
Date: Fri, 11 Dec 2026 13:28:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 14:17:05 +0100, Janne Grunau wrote:
> Fix import of dma-buf buffers as DRM GEM shmem objects
> 
> Hej,
> 
> this series is triggered by the discussion of gem/shmem.rs SGTableMap
> issues in [1] which has an additional issue with imported objects.
> Imported objects are supported since GEM shmem's AllocOps use
> drm_gem_shmem_prime_import_sg_table() as gem_prime_import_sg_table which
> sets the same function pointer field in struct drm_driver.
> 
> [...]

Applied to drm-rust-next, thanks!

[1/5] rust: drm: gem: shmem: Do not use drm_gem_shmem_dumb_create()
      commit: 6820a3afcc725479e4b2813c63a614306fdef42e
[2/5] rust: drm: gem: add an is_imported() accessor
      commit: 9f8af643b20cdded720ff084c8b88eff5f5a819d
[3/5] rust: drm: gem: shmem: Do not free SG table of imported objects
      commit: e865da302039b08bb79f975b1d833d23b18d4bbe
[4/5] drm/gem/shmem: Initialize private objects via drm_gem_shmem_init() too
      commit: c4f13fcdc3a6e9c65dea9cb08ed31d61a0660f85
[5/5] rust: drm: gem: shmem: Implement prime_import_sg_table callback
      commit: b02086adbd53e36fab6d81202c518ffc1e0978eb

