Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262DD606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D7A8TJKk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 978E910E124;
	Wed, 16 Dec 2026 10:00:17 +0000 (UTC)
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 878E41126A8
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:00:10 +0000 (UTC)
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bd84319f38so12737995e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797415209; x=1798020009;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
 b=D7A8TJKkKnO69pYDLYJIdYH6xh6tKNyaFVXQMtE1FfnsstNXl4oyCOJkml1T3TJTC5
 k/OGVaeY2qUB/AqVJNQw2HRw2v1fC5ttJ0vU0VIw8+qaxzrMKip/K4SQmJAkqvDPoaBy
 tTtwe0t8fsrprZKc0h7aw4+7oPrK5AUgGMzq/cpbEi2b0YANeK36lJ5KSb2Zk88IqYos
 pHRczbAcCXUSRAJGLKPNflZtTjnG/wzd8zC78yctIo7EhqAV+ne06inlj2cmn2uVzEXS
 sFyGUuvXQHKtsVGEnlmOIxQSf7hYgHmVq9kQTWy6DMEgr24WXsSXBA0ZRxMvTgRYGZ6d
 v6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415209; x=1798020009;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
 b=yA465v/jre+zUf3KQQsn6qtA6UyE+zguoWz5jlwuZlnYgKstan+U4uYcG6kW5R54B/
 yr3T96MuIrftS3g5h/tEBZtTue85+IPpbVqUc2Lf6bAH5mBGmX5oTwlmNmcyU7a32bkQ
 S845QFKzM2d0h0UK0k6yo7o2T2VxsQ+18M6qCX7NFt+o578Q/qaTMZ+k7yxKvhdwv6ka
 Ck242NrA/DpZF4bGMlXX//CQicN3k4WUyzG4dygmarNXoR/BztwNwaw2x+tBB2Ev7zYL
 KOzpXgGrkCSwlevYygiPLUX7yE0U+krSiuvIhF8tfbfDN1XMZnAKgFVTFBGpbo46Ru0x
 t8Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErHlittlC7EHIxYLQfkQCm3zFNdjqG5JVCH2jd92A9X9zK4jejyBB7wO0XDRuVTGhX6olQRrVyd/jGA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHo+NFULWQz5RCvLXJdhxm9MDBLnFZgnlKifDCFIkuZTiFFEbZl
 eFFgpukMzEmpYiGQ5ffNyOoAV91upfKOFxqXwD9rqNQu8Sb3Yp/nxvVN34+hCbMmh9KqwLHrYJJ
 yhYtqKEY4yODAQSHMtg==
X-Received: from wrry1.prod.google.com ([2002:adf:fa41:0:b0:4dd:ba26:dac9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8519:b0:4bd:92a2:7456 with SMTP id
 5b1f17b1804b1-4bd92e49c77mr35943505e9.32.1797415202236; 
 Wed, 16 Dec 2026 02:00:02 -0800 (PST)
Date: Wed, 16 Dec 2026 10:00:01 +0000
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216100001.652348-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers as
 inline
From: Alice Ryhl <aliceryhl@google.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Sumit Semwal <sumits@kernel.org>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, 
 Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 "=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>,
 linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:05:58PM +0300, Kerem KIRMACI wrote:
> When building the kernel with CONFIG_RUST=y using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> trivial dma_fence wrapper symbols are emitted in rust/kernel.o:
>
>   - Fence::lock
>   - Fence::as_raw
>   - <FenceGuard as Drop>::drop
>   - <Fence as AlwaysRefCounted>::inc_ref
>   - <Fence as AlwaysRefCounted>::dec_ref
>
> These methods are thin wrappers around C dma_fence functions
> (dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
> dma_fence_unlock_irqrestore) or trivial field accessors, while callers
> such as Fence::is_signaled() and Fence::seqno() are already marked
> as `#[inline]`.
>
> Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
> underlying C functions directly without going through Rust wrapper
> trampolines.
>
> After applying this patch, running
> `nm --defined-only --demangle=rust rust/kernel.o | grep dma_fence`
> produces no output.
>
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
