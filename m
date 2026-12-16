Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F03606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=GA5jcXse
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD50410E979;
	Wed, 16 Dec 2026 15:47:53 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09CAC10E979
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:47:48 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jqJG82QDtz8vr5;
 Wed, 16 Dec 2026 16:47:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797436064; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IkWJ1p+nSKHuyRaERQlNXyScUV+54CyDBW1h6ijmsz0=;
 b=GA5jcXseck200RsHGzSVkBv/QaMDtFkbrhDyhHe7vcGNLIau0gJYSA6QfKcubeFRBiCGCL
 TYrQdVPKhCdZlWWUaqdJXIho81LfE4aJAgRyhS7tgK8uzjXrWdgIGfv8RXVWZzgSydvfY2
 gEMwJg8dtyN1KmTCD01q91QtbnMPPQvXuXouRIefGeKPbus2GhPCU6BvEJbcsi2ORf2ezc
 Df6zlS9AnTVNG3vtM15yRlp4eu+N7FRCH2aILtNAPIoXuDbRjAIPKCPYCexHjLtn7IQsNP
 si3dB90DkYInuppYPm/q+eo5DOQo+swVA8nnO+LkD485tZ73wVR8BDVfQrHp8A==
Message-ID: <81ba8763e7b10996394e0258eea14b8655a0c41a.camel@mailbox.org>
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers
 as inline
From: Philipp Stanner <phasta@mailbox.org>
To: Kerem KIRMACI <kerem300yt@gmail.com>, Sumit Semwal <sumits@kernel.org>, 
 Christian =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Alice Ryhl
 <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Daniel Almeida	
 <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=
 <work@onurozkan.dev>, 	linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 	linaro-mm-sig@lists.linaro.org,
 rust-for-linux@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 16:47:41 +0100
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
References: <20261215150558.1359-1-kerem300yt@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 75af41cba218d99d547
X-MBO-RS-META: fc1dbc7jro4ep5x4zsoqka33koeay4pd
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-15 at 18:05 +0300, Kerem KIRMACI wrote:
> When building the kernel with CONFIG_RUST=3Dy using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> trivial dma_fence wrapper symbols are emitted in rust/kernel.o:
>=20
> =C2=A0 - Fence::lock
> =C2=A0 - Fence::as_raw
> =C2=A0 - <FenceGuard as Drop>::drop
> =C2=A0 - <Fence as AlwaysRefCounted>::inc_ref
> =C2=A0 - <Fence as AlwaysRefCounted>::dec_ref
>=20
> These methods are thin wrappers around C dma_fence functions
> (dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
> dma_fence_unlock_irqrestore) or trivial field accessors, while callers
> such as Fence::is_signaled() and Fence::seqno() are already marked
> as `#[inline]`.
>=20
> Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
> underlying C functions directly without going through Rust wrapper
> trampolines.
>=20
> After applying this patch, running
> `nm --defined-only --demangle=3Drust rust/kernel.o | grep dma_fence`
> produces no output.
>=20
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Acked-by: Philipp Stanner <phasta@kernel.org>
