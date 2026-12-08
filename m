Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31665606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFAI+xtt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9034D10E769;
	Tue,  8 Dec 2026 14:19:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D6B010FAA7
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 14:19:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0587241A90;
 Tue,  8 Dec 2026 14:19:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBB01F0092B;
 Tue,  8 Dec 2026 14:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796739589;
 bh=M1YBtuIyuZ24tgdA5VtIJ1A0rXSNxh2k33ijV1T5GEU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QFAI+xttO/fTTV3po+PCeRNOoBE2hRGY/FTJ9jNO8jLJnHMp9imG65h/OhJhw0v6R
 XDSCfFnJOD9Pg1YDJotKqz8GFFOMZ6FOvnW5gWY000o112WUA3tHGroEmAQfg0o0rM
 44rSTK8XvSUgwyHYkKw7lD49/wDWkZQpDlBIhAvBXLUx4ScKN5lX7JjZ62bKdvRkf8
 dJ+VBLzGsUvzH60VxJHaBSfNIwQBHBAteagnduyteyPSSSjZNo5g0b8jJCZQy2OBKT
 K5qhfua6CppWHdKbtvUNm6VmqIIoUmasEw9dqFTxiRzCeNM+VgyN/aMnIwqFvK9/Ux
 udYyB4k5FYHAw==
Message-ID: <sashiko-outbox-256724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] rust: impl_flags: add conversion functions
To: "Andreas Hindborg" <a.hindborg@kernel.org>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208-impl-flags-additions-v4-1-e4590231cbd4@kernel.org>
References: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
 <20261208-impl-flags-additions-v4-1-e4590231cbd4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:19:46 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: impl_flags: unqualified Result, Ok, and Err in generated
  try_from()
--

commit 622ef0efcccd2a39f2706155db74cae27caa394e
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: impl_flags: add conversion functions

This commit extends impl_flags! to generate From<$flag> for $ty and
TryFrom<$ty> for $flags returning a new UnknownFlags error type, un-hides
the impl_flags module from rustdoc, and drops the hand-written TryFrom<u32>
for VmMapFlags in tyr.

> diff --git a/rust/kernel/impl_flags.rs b/rust/kernel/impl_flags.rs
> index 6051487f6e28b..016d9908a7607 100644
> --- a/rust/kernel/impl_flags.rs
> +++ b/rust/kernel/impl_flags.rs

[ ... ]

> @@ -115,6 +159,26 @@ fn from(value: $flags) -> Self {
>              }
>          }
> =20
> +        impl ::core::convert::From<$flag> for $ty {
> +            #[inline]
> +            fn from(value: $flag) -> Self {
> +                value as Self
> +            }
> +        }
> +
> +        impl ::core::convert::TryFrom<$ty> for $flags {
> +            type Error =3D ::kernel::impl_flags::UnknownFlags;
> +
> +            #[inline]
> +            fn try_from(value: $ty) -> Result<Self, Self::Error> {
> +                if value & !Self::all_bits() !=3D 0 {
> +                    return Err(::kernel::impl_flags::UnknownFlags);
> +                }
> +
> +                Ok(Self(value))
> +            }
> +        }

[Severity: Low]
Should Result, Err, and Ok be qualified as ::core::result::Result,
::core::result::Result::Err, and ::core::result::Result::Ok here?

Because impl_flags! is exported with #[macro_export], unqualified paths
resolve in the caller's module scope.  If a caller imports
core::fmt::Result, expanding impl_flags! will fail to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-impl-flags=
-additions-v4-0-e4590231cbd4@kernel.org?part=3D1
