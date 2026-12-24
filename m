Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A23606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfhnBVms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BD4010F271;
	Thu, 24 Dec 2026 00:36:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43E9110F271
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 00:36:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F02994164A;
 Thu, 24 Dec 2026 00:36:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7CA1F000D9;
 Thu, 24 Dec 2026 00:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798072569;
 bh=5GGKyeq9A3TX12FfiofRQXJ+3W2PoYgCrKxU7xFy61w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nfhnBVmsv/ayfVGx2+H6Vy3iVOeKoFjgIh7fxxG/BLahLBML3i6AQGbW3KH89aSd7
 bdEFup0bVUT1/mpw1WfvXtcAmEmJ98aOegYPHhniVzmVJGPrvNrdM3UM5j0wvs4w+e
 IcJRIATpD47LKDYUNt9CbfboaPyQRfZ5rhPffjplVX49lZysJAARIqsMJnWTRePXNk
 fizQ5AHaMYATnu27KPWRMxXx9UBEPQvUPV0SHIXr007JQFnwrtT3LoY+VwDbMBZrLW
 sO3ICNYMFy3urTcZzNWY675L4zb4Zfy2VildZRfEcgtWUOa6S2CzvKz2uAOhqxP0WC
 zUlKVoTOOAujw==
Message-ID: <sashiko-outbox-286677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] rust: drm: gem: add mmap() to DriverObject
To: "Deborah Brouwer" <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
 <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 00:36:09 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: drm: gem: missing #[inline] on default
  DriverObject::mmap()
--

commit 47a8bc347527391f038cd3445468547fd7e4b977
Author: Deborah Brouwer <deborah.brouwer@collabora.com>

rust: drm: gem: add mmap() to DriverObject

This commit adds a default mmap() associated function returning Ok(()) to t=
he
DriverObject trait so Rust DRM drivers can provide a GEM object mmap hook.

> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 00e38e10e58d2..fc28b7de73aee 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs
> @@ -114,6 +114,11 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &Driver=
File<Self>) -> Result {
> =20
>      /// Close a handle to an existing object, associated with a File.
>      fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
> +
> +    /// Called before a GEM object is mapped into userspace.
> +    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
> +        Ok(())
> +    }

[Severity: Low]
Should DriverObject::mmap() be marked #[inline]?  Small default methods in
kernel crate abstractions are normally marked #[inline] to allow cross-crate
inlining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-mmap_ca=
llback-v1-0-b20e6c9e5943@collabora.com?part=3D1
