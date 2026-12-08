Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16400606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7mbPLGj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8865F10E75C;
	Tue,  8 Dec 2026 14:22:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F155A10E75C
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 14:22:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4243861B4D;
 Tue,  8 Dec 2026 14:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA88A1F00A04;
 Tue,  8 Dec 2026 14:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796739763;
 bh=YurXqaSVKkBP5QWZOSRFD3l2lAEiZAl8bJ5zNoHEUFY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S7mbPLGjW3ELnBRj+P34YsflsLs5wREkoI7igW5cqmTnrIi1oW/L4x4IZdV7rqXMA
 6jQ5ycjOGAJBcwsmCWSDR5A58VeFJM22XeP4fQQfdgTHi2ZKkvUCv+tJFrHGQ5TJwL
 0USHK5ll5lyXgy0qu32u7g5ll2ISR7xnaOWtx5gNzF6hRsGOxkYwU5dOouF4Qq5c26
 QAlJ/Wt7C8ouecC7GsZvzh1wg/l/KarCmjuB591XL5IWKCbCSlEo6eht3HX1T/e624
 K2RZy3//klQAYi1YcnKre2uCgt5uQLa5sTIUARdxc5TJPtvaCZPxV+0+14kMgGdlPZ
 WmEymSymGo9Ig==
Message-ID: <sashiko-outbox-256738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] rust: impl_flags: add bitwise operations with
 the underlying type
To: "Andreas Hindborg" <a.hindborg@kernel.org>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208-impl-flags-additions-v4-2-e4590231cbd4@kernel.org>
References: <20261208-impl-flags-additions-v4-0-e4590231cbd4@kernel.org>
 <20261208-impl-flags-additions-v4-2-e4590231cbd4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:22:42 +0000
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
- [Low] rust: impl_flags: unqualified Into path and duplicated
  bitor_assign
--

commit 3a97f1219d91ffa36699a3c7bc77cbfd3f28b3c4
Author: Andreas Hindborg <a.hindborg@kernel.org>

rust: impl_flags: add bitwise operations with the underlying type

This commit extends impl_flags! to implement BitOr<$flag> and
BitOrAssign<$flag> for the underlying integer type, allowing individual
flags to be combined directly into raw integer fields.

> diff --git a/rust/kernel/impl_flags.rs b/rust/kernel/impl_flags.rs
> index 016d9908a7607..43bfd165ff146 100644
> --- a/rust/kernel/impl_flags.rs
> +++ b/rust/kernel/impl_flags.rs
> @@ -309,6 +309,22 @@ fn not(self) -> Self::Output {
>              }
>          }
>
> +        impl ::core::ops::BitOr<$flag> for $ty {
> +            type Output =3D Self;
> +
> +            #[inline]
> +            fn bitor(self, rhs: $flag) -> Self::Output {
> +                self | <$flag as Into<Self>>::into(rhs)
> +            }
> +        }
> +
> +        impl ::core::ops::BitOrAssign<$flag> for $ty {
> +            #[inline]
> +            fn bitor_assign(&mut self, rhs: $flag) {
> +                *self =3D *self | <$flag as Into<Self>>::into(rhs)
> +            }
> +        }

[Severity: Low]
Should Into<Self> be fully qualified as ::core::convert::Into<Self> here?

Because impl_flags! is exported with #[macro_export], an unqualified Into
path resolves in the caller's module scope and will fail to compile if a
caller shadows Into.  The other trait paths in impl_flags! all use fully
qualified ::core:: paths.

Also, bitor_assign() can delegate to BitOr<$flag> via *self =3D *self | rhs;
instead of repeating the conversion, matching the other *Assign
implementations in impl_flags!.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-impl-flags=
-additions-v4-0-e4590231cbd4@kernel.org?part=3D2
