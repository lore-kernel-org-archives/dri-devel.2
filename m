Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D9A606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nBCXA61L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C469F10F800;
	Mon, 14 Dec 2026 16:49:45 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 534EB10F800
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 16:49:39 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so30982035e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266978; cv=none;
 d=google.com; s=arc-20260327;
 b=KE+edGBqoHl9w+fxYJCPDBb0N+Dw8dx68EREC7caFrUHry4ln0IYtylpCRMPx7FW0A
 Ovl/mZuTyh7e63KYMWX5RY4SS9SIs+JXIGJtXJLrfOznratuy+xRX6nuyHDK8s8JP1xW
 korhR+h70cs1he337XAFFNBjA4JdQIpuWgINQ6vo/3KnXtv5mQ2W/YwO2XhCpk8HCQ+t
 QQ72XJYD10u9RxeBBEfLz2oTgJlKL1b2NdAQr23tUwNyKj47CVx7Zm8+EvbDlMhBc8hI
 OkE15D5iQ0nikeo+wJpt3j4goxCv9KAXfPuPxsG7JYLyLDOCUfiKTlpbHrUc/zjT99MB
 dILA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
 fh=tD9w/IpTwjngsBeftZvAtiCegNYsPUd08BQVgp4yxy8=;
 b=dXYbobcSmGSkA9QGY7h9yAZWmPL/67989474zAeRukc99STJHu93iV7bgkPKFJMkO2
 OOBd9r6q9672J6NnAV3XmFsDXcIZhTjO4OkQDl5NlMRmLDxmIvsCAPJuFzD5oAL4jBs4
 +nuuILg4Yff/D3ZnTNuWVPMxd+5dywsyoe0EnRUIVKljWeicOG4HJV2J4Dqg/Vnzflgk
 KDWPP1w2nctNj/6Dz+zqa7Sw/2a6wAnNyZ12xnjIHPKys351NZJujCa4n2rJkcm9i1lW
 jUUQ0C9hKnffNEOtnbqnbbspyoTELpw9hB/85jrAtml3Rg/uDmnMlW/P0Uc1ByKNwARK
 bW3w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797266978; x=1797871778;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
 b=nBCXA61LcZmGSLPdyHvdlHsf7+lLflJHxjw0FLWhGqVoTeL3iMR3d1fRv5dUweFyjD
 jzsWlbi6gXCMeqT5AqmsjVeywk2u+kPL/GWecSMH9ldJjHXHBlB6XW17t+9GH9DRJDfH
 WJ98YkUyQ2tzj25dobyTNwN5QbrsMiLLFitKb1/wzl34ISnofpO6FQJwyzwcGU1ANOjn
 mflnwLxzAbX2ZZgp1h8WRkc3L4AFk4BWxV9/vBJ4ABET/3jD28kBnyB2jv70OthlzEud
 ULBtQ48yB6atJrdMDtkjs/cINIW1pcl84cOcpTRK+AIj22K7Vxo2paB+FOQdOpu79st2
 yUJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266978; x=1797871778;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
 b=wz0HTXmfxE4fOBu1HdGcSMhO9mXKiQzgdkSBhH1S6HrGOvXMbiU/sGARS4seDDMHqk
 0CqckkBATBSeraXbDczwb1qpCn8f5jvs1gcURBo1onkJ0dvgMRLpuRocO3dG5sy8y0UF
 PPKTFURCaO9XcrsyzJkRd7R/NY7r1qdr66Zy8g5BKYSZjgihmqZSndXE6tC4Ef1iqfig
 HJBv81tuogxLEgruiK9ffqdSzOZTOay6/DGSnahUjamGe8NMb9GvB+3NH95J92e6kCOj
 wTXN3HDRkthbWz1dQdMk+mGkv0fgsjMWLuANwU3ga1ZUq44YNphUdfWoSfTeFsKW5FxV
 zgDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEdNLaw7Y4hA6UBJxvI2OwWHY19HfGn8Op4Jrbe2+1NIul9++EFQ7gxMOlxMWHkVTi8+0ZR3igCroo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/uJ2kAqZfoa0/Ky577BkbaxycPhsknKYgAXr8jM+KAkM7yoG0T
 /r/EaYa44eqzEvXyheQWE714WVxaQnkZdAAvgkVtv1p6DB2MHslawyktymmOVOqQY/5P7oUv3tp
 vAPco4klV8z9BVhrWsTdD6Y+eiKiDihlRTcX3AAYE
X-Gm-Gg: AZFdTZefZNfvC0ioa1EoRgvGkxxEazNzuREiD/zqPilJ68PQ3mCkJx1k2mROaA6Q6Jc
 mUokoXsTH4wvzSj9Mu+iK9v9n7OCuwclKyzo73gN+FWrvhlxOMXQ5mypzlszsqAa+g8JPw3w1rm
 UpBqrNEKM66dpxLQY1ANzXZpoE+fYN037WYZNNfHffKlKIzEXr/QUAMeGKeQgdWoC/QVUuqzjsx
 Xwg2prGdbus1zqfwYJbmpla/eQrWc22LT54YXf0OXK2uL7opkkrULhcoU4udkTsLG1c6vYDfZ98
 458hlCLUr3X2B2nMQdhpL9JQuK0MvbAG2gjnUuDnqCCm+q+LGDuhGim+4lvxd4r3SDnVr9NsOj/
 fVJOg5+ngkEPWr3j5B2Y/Qc0cIZzOc42f1XLeS9HfdaY+g6T4E3thnwfUZ5KB1hpzdYe36AwQgK
 lS8ohk7cCunOB13PPqEwYoD2yNlyDxO7nbvEk=
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bc36816e4amr134470265e9.1.1797266977298; Mon, 14 Dec 2026
 08:49:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org>
 <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
In-Reply-To: <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 17:49:24 +0100
X-Gm-Features: Aa3M54ol95TRAldS8qlAEgigigf7MrLjWLegGhCKpJsgIXN6hTPxiOfzNv2xLAA
Message-ID: <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, 
 Mark Rutland <mark.rutland@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
 Robin Murphy <robin.murphy@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 2:15=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atom=
ic
> memory operations. This is the concurrent-safe counterpart of
> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> `memcpy()`). Because of the atomicity at byte level, when the copy races
> with another concurrent atomic access (or when a normal read races with a=
n
> atomic read), or with an external access (from DMA or userspace), the
> behavior of this function is defined: the memory is copied at (at least)
> byte granularity.
>
> The helper is the building block for higher-level copy operations that ne=
ed
> to remain defined under racing accesses, such as the `SysMem` I/O backend=
,
> which copies to and from memory that may be shared with hardware or user
> space.
>
> The implementation forwards to the kernel's `memcpy()`, which is
> implemented in a way that byte-wise atomic memory load/store instructions
> are used.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> index 6d27898add42..d25627fa6557 100644
> --- a/rust/kernel/sync/atomic.rs
> +++ b/rust/kernel/sync/atomic.rs
> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: order=
ing::Ordering>(
>      // per LKMM.
>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
>  }
> +
> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operatio=
ns.
> +///
> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverl=
apping()` (the equivalent
> +/// of standard C's `memcpy()`). Because of the atomicity at byte level,=
 when racing with another
> +/// concurrent atomic access (or when a normal read races with an atomic=
 read), or with an external
> +/// access (from DMA or userspace), the behavior of this function is def=
ined: the memory is copied
> +/// at (at least) byte granularity.
> +///
> +/// Implementation note: this is currently implemented by the kernel's `=
memcpy()`, which is
> +/// implemented in a way such that byte-wise atomic memory load/store in=
structions are used.
> +///
> +/// # Safety
> +///
> +/// Callers must ensure that:
> +///
> +/// - `src` is valid for atomic reads for `len` bytes for the duration o=
f the call.
> +/// - `dst` is valid for atomic writes for `len` bytes for the duration =
of the call.
> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do no=
t overlap.
> +#[inline]
> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> +    // SAFETY: By the safety requirements of this function, the followin=
g operation will not:
> +    //  - Trap.
> +    //  - Invalidate any reference invariants.
> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` =
is a byte-wise atomic
> +    //    operation and all operations by the Rust AM to the involved me=
mory areas use byte-wise
> +    //    atomic semantics.
> +    //  - Copy between overlapping regions, which `memcpy()` does not su=
pport.
> +    unsafe {
> +        bindings::memcpy(
> +            dst.cast::<kernel::ffi::c_void>(),
> +            src.cast::<kernel::ffi::c_void>(),
> +            len,
> +        )
> +    };

It was previously believed that bindings::memcpy is not treated
specially by LLVM, but it looks like that isn't the case (or if it
used to be, I don't think it is anymore). Should we ask Rust about
using the unstable volatile memcpy intrinsic instead?

Alice
