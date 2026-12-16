Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD693606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olxY9+ZO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F67F1125B3;
	Wed, 16 Dec 2026 08:51:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A683D1125B3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:50:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61876418D8;
 Wed, 16 Dec 2026 08:50:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F2D1F01568;
 Wed, 16 Dec 2026 08:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411054;
 bh=7x1Nmf5KONMJQ8n2g1WS4nB1dUWXYB53ozc9X7nXuLQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=olxY9+ZOqJSeqfGVQ9qzIDz8KnJZtIj3BkBnhdM5p0Q0fMXWctfXoxCfdIsvvALYt
 95BJfpzy3zR4t9DcIJuhOUimjBTp918HBUMxWJI377vzEc7XZi6ROUoMvgYDbylWF7
 9gmvQ9U6ATQSH+AnQKE3nbI53fAIM4eSdlfXkUMcE4NCLeIKff3sR3jxf30i/pMP7/
 jkPCwNjSv5Q5luut5oND+rjB+jlqRCdCmmpw7ivdnaro7Za/Nroq+c4xHQ0l7dDabp
 WwNFgJL4GRDwbLf1R7gJAhLaVlGtcmSQE6aT+aFpLMSEBZhRiDZ1Gkih/fDwsX+ck1
 noXm9Ghohr9ng==
Message-ID: <sashiko-outbox-272569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] rust: drm: add encoder abstraction
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-3-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-3-6d6239c260c0@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:50:53 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] rust: drm: non-vertical import style in encoder.rs
- [Low] rust: drm: missing #[inline] on Encoder::from_raw() and
  Encoder::as_raw()
- [Low] rust: drm: inaccurate Encoder invariants comment claiming an
  inner pointer
--

commit 038650c25b224bbe729963a9250383dac5059f6f
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add encoder abstraction

This commit adds a minimal Rust abstraction for struct drm_encoder in
rust/kernel/drm/encoder.rs and exposes it from the drm module, providing
from_raw() and as_raw() helpers for DRM bridge attach operations.

> diff --git a/rust/kernel/drm/encoder.rs b/rust/kernel/drm/encoder.rs
> new file mode 100644
> index 0000000000000..bc176175d1e27
> --- /dev/null
> +++ b/rust/kernel/drm/encoder.rs
> @@ -0,0 +1,33 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +//! DRM encoder abstractions.
> +//!
> +//! C header: [`include/drm/drm_encoder.h`](srctree/include/drm/drm_enco=
der.h)
> +
> +use crate::{bindings, types::Opaque};

[Severity: Low]
Should this follow the kernel Rust vertical import style from
Documentation/rust/coding-guidelines.rst (one imported item per line with a
trailing // comment) to avoid merge conflict churn when more imports are
added?

> +
> +/// A DRM encoder
> +///
> +/// # Invariants
> +///
> +/// The inner pointer is always a valid, non-null pointer to a `struct d=
rm_encoder`.
> +#[repr(transparent)]
> +pub struct Encoder(Opaque<bindings::drm_encoder>);

[Severity: Low]
Is this Invariants comment accurate?  Encoder wraps
Opaque<bindings::drm_encoder> inline by value rather than holding a pointer,
so the invariant is that self.0 is a valid instance of struct drm_encoder.

Encoder::from_raw() below also casts the pointer to &Self without noting the
#[repr(transparent)] layout equivalence in its safety comment.

> +
> +impl Encoder {
> +    /// Creates a reference to a [`Encoder`] from a raw pointer.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must be a valid, non-null pointer to a `struct drm_encoder=
` that
> +    /// remains valid for at least the lifetime `'a`.
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_encoder) -> &'a S=
elf {
> +        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
> +        unsafe { &*ptr.cast() }
> +    }
> +
> +    /// Returns the raw pointer to the underlying `struct drm_encoder`.
> +    pub fn as_raw(&self) -> *mut bindings::drm_encoder {
> +        self.0.get()
> +    }
> +}

[Severity: Low]
Should Encoder::from_raw() and Encoder::as_raw() be marked #[inline]?  Both
are trivial one-line helpers in the kernel crate, and without #[inline]
downstream DRM driver crates may not inline cross-crate calls to them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D3
