Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54107606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=lWcvmUZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB4E710E87A;
	Fri,  4 Dec 2026 20:40:38 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AF5E10E87A
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 20:40:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796416830; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=SHQ0v/MezI5woCJ7ppHOOzu5IkJmSRm7yb2ziYOMPGfe0kU//Ezp4E+hNwn+PJySXKuJFSjLN82bRsWmODUPH7oq6VU0r2E7bWGZNOwpSrAKZO6+1anQa1PgTnoqYibif7lEPJm3d2wUg+Z5IEpZ2Cgj+cmSyR4dMdB7Zy0jJUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796416830;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=AkutBrBcKwWgAEFE7pZvNr8t3b6GHgdzL38AMaNQe1g=; 
 b=MM4hHmBLwaKG1530g76eR6VX/I7l0Rj5zYzQHy1VRKUpSSX422na+wYo7USHVcv+hsGKPnMpwcNmdPPPrFQalCcgus/dyTJ3xqwJ7HmUC7a5r+blqBkAh7NrmiccSTW5zNyKH0OB73Xe2pLPXOQ2m8cXoEBNtK/jfe1p8bvw4OU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
 dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=lWcvmUZzdZSYMH6LvJlgxKA8x3ohGBz1qf6yGFyrS8eIGcifmJJxCe/hvNm9pW3o9C4IgsYcOQbGyeZ93eBLXXRqgDfOdevdKKvuf8Hr3IzyWApTizN9tFq0QKkWUvZt7PCQdtmE9H3p0Q1ymdKUO7xubm+F2r8czktVsgCVyQ8=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=AkutBrBcKwWgAEFE7pZvNr8t3b6GHgdzL38AMaNQe1g=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796416827407425.85404001004827; 
 Fri, 4 Dec 2026 12:40:27 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 2/5] drm/gem/shmem: Initialize private objects via
 drm_gem_shmem_init() too
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-2-8ca393e83e20@jannau.net>
Date: Fri, 4 Dec 2026 17:40:08 -0300
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nova-gpu@lists.linux.dev, Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <17D9ABB1-BDB6-4C3B-B1C2-92668C3C16FA@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-2-8ca393e83e20@jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 3 Dec 2026, at 07:14, Janne Grunau <j@jannau.net> wrote:
> 
> Rust drivers need to initialize private gem objects when importing
> DMA-bufs. As with regular objects the ideal way is to allocate the
> object in Rust and initialize it via the DRM gem shmem helper. Expose
> the `private` to the exported drm_gem_shmem_init() function.

The `private` parameter, perhaps?

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
