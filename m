Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D03606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2X0+WPM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01B5E10E16B;
	Tue, 29 Dec 2026 21:46:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCD9410E16B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:46:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7AD304031B;
 Tue, 29 Dec 2026 21:46:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 361501F000D9;
 Tue, 29 Dec 2026 21:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798580787;
 bh=x9ZBU8wVS7zJzQkdxTy995ishcULs5iq5V/5G/gonwI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l2X0+WPMpVvZUFDFQPmeiUMQdFckHFfY4pg0tTIAHFl5I0pibZsuLoFy/CRrQ6V8x
 8jEoU1Sha22ixsDZ1mrdJOxE8+t4FyWgu5UE/agS8Exaql+FQt/jFK21iV/xFXvaYd
 kJTVC4fd3ct5UKfbdsJzNvlQZlNEIYa7ZWjy/13mDM1zN2PrpNJhHYxd1KGQYSRIN0
 toW5fgSMqrch2MKxe6S3YWfgQSx8sR2MaPwSh4OQX1d4FYHytv5qzxAO9q5u/ayuko
 Aasdci3/S27cYmmArJjHd9wQ5XKoTnUKLlY9OIEkE3pxI8qHJa85Re5Io2pjCrFjn3
 27WpngmUW0y/g==
Message-ID: <sashiko-outbox-292111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] rust: drm: gem: add mmap() to DriverObject
To: "Deborah Brouwer" <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
References: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
 <20261229-b4-mmap_callback-v2-1-cd95df2112e7@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:46:26 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: drm: gem: missing #[inline] on DriverObject::mmap()
--

commit 0fc6c7fc356cccacc11e45ee273e2291cea999eb
Author: Deborah Brouwer <deborah.brouwer@collabora.com>

rust: drm: gem: add mmap() to DriverObject

This commit adds a default mmap() associated function to the DriverObject
trait in the DRM GEM Rust abstraction so drivers can hook into GEM object
mmap operations.

> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 00e38e10e58d2..9c799482c4bf6 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs
> @@ -114,6 +114,13 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &Driver=
File<Self>) -> Result {
> =20
>      /// Close a handle to an existing object, associated with a File.
>      fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
> +
> +    /// Called before a GEM object is mapped into userspace.
> +    ///
> +    /// If this returns an error, the `mmap` system call fails with that=
 error.
> +    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
> +        Ok(())
> +    }

[Severity: Low]
Should DriverObject::mmap() be annotated with #[inline]?  Per the kernel
crate Rust abstraction conventions, small functions and trivial default
trait methods (like BaseObject::device() in this file) should carry
#[inline] to allow cross-crate inlining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-mmap_ca=
llback-v2-0-cd95df2112e7@collabora.com?part=3D1
