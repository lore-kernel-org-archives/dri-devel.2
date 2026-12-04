Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A00606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCo3OajR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 979F1112FBC;
	Fri,  4 Dec 2026 14:21:59 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EB1C10EBF2
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 14:21:53 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso6816525e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 06:21:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796394111; cv=none;
 d=google.com; s=arc-20260327;
 b=HWMOW5u5KyYvLBB1yoyqjs17k3VTUkOTJRDrSt1ftxUEmuADa/+8pKIIe150HzBY9m
 f94HvwVUfXM129j+wBMxMNDOLSGCrpl3IYzDtuRmm41/O2Pv097VUj/rmcN2/G1WA21T
 2d22G6e3H/FCzhYaT9M2uF3NVn8Pu0GTv+L+47FC2IvsrU9MdQeOHbXAJaVYMX/FA8dV
 GwNfPZ7Tdd1bauGTC6mj9rVsVlHaPbdzBgVJZegtis41BjfTV/WPBwR4v8/r88Msf4Le
 gHBY2HbpMofCrZOAcK9NEbqn69VKzHzh3faTEYuec3ElDsTfHtCfSLyE7J7BkLBMPZG8
 tzgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
 fh=ZhVUrMy2r5PNd2MKRAHnuzn2hnWrogtPe8FsQ70v984=;
 b=atIbDWCnFcPTROSa8wbh3/1+3Ha2Qx7qHnb8CfFpaw+kT7bKC/UKWGEr501b5c2wsX
 dYIv4Zclw1NIOSbvMqd581WIc31uzTHQFz4UMxlJy4J3RacTtAV5mHdro2KbBsdG7FNb
 PhmNUlvFix6ZyyYdIqLtMrHf+Tuj3XIaV16QLgtG/t1VnElzaz1H1W7UsGOlN8ARZU41
 3x39rx+didHNAgi3hXClj+gJVN571A5WTmgSbuI29kVGvBd8/Ymd3pYRS6+ifBzdMCwq
 mS+vv+kq1QzV+48gUzFeIBrrTDG2M8PCwXUWYx1jbbULfOjEe5DFdSOyNtGQE1sjQHh1
 yLcg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796394111; x=1796998911;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
 b=kCo3OajRC3bTDks5eXibZ1cVccXmn0d4mhZclqFBr+rux0PJw7DGrIvOLiGIOlFZgr
 sySwFo/wCx6o1FupgO3oRHC0S15LuuJUgUQy8acnAe18ITi5yDmO6N+KKBFAYX//MM/1
 N9B9f8mkwGaV1XkyuqaJcpd5AxU7Y/yP988qSx6HjY8UAIbQqs7tSOORrDPiGU4HBGfo
 psYEJ8vsCvhLdEbmjbRH7sjD07S5qXgH9msOiVIOowcx49F2fRjpgNsLG3/nab6CK2sH
 ubQbSnN4K5u8BrUGdmLQ/v7JFNjCCwRWkcrY4b32CZMb3JsKmVGpEjibF94gDZSvHIqr
 qiSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394111; x=1796998911;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
 b=ih62tLNCiP1Ddc3Oovxgsy9edf6dXUzIBf1e/XLiWixJhXz5qKtDnQpERg3Xb5gmSq
 nUmMv/ul5GwU2ccokNdiPSW9FrnM/AJW97B8SLvKadh0HD3ChP5GDvHYVT5Y40GuoE8L
 ogWk2+inhkyCiq9dpZ72aa4OoeRMNXCQgWIoPv/H8CIfdWQO+Vgmg42TrT1QZ1OFYscl
 X8kuzIQ68x6DULfh4jdlYvFIQciT4/DiG6t0tr/1QxYLchlRd3KjgXwBHuFKr5Oqscwy
 UVLm7FpIGmkv1aCAWni+2SFtFXvBQ4HDr3HnZNDxJVFTUqI0hUPtwvvjT/8Ic5IHuM6y
 uP+g==
X-Forwarded-Encrypted: i=1;
 AL+hErE88xtE2XvD3qGWZWfcTaa2nSk38sraj+i5Cy2YwDDCzDq3heTr8VMGdE/kHwGc3QQfjDg2EWwAUWI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Zo/RGvLAA/msQniQwsK4l+8TYivfPqdla2A9ZQbB/FINFlbFZ
 +SEPvGq+GV2SuKCyQWZUFJF72a0XVnct33Pdw3dH8PdSQvNTq+czqt5pr4a9/SbDFrHd5vf8LAp
 OUmB8UPH139FxGb6bMiiXVW7ZnM5jrpcuejWZHoKi
X-Gm-Gg: AZFdTZdYeKFzVYiHaoY4BPzgjwVnJYKwQTDNzYFI/BuuiVcjIPMsHt7Um7hpzcTKeue
 qsA5mcJlr8JG8cpEC/DxW+Dk1Zdbth/i3vjCuTm7ScoB234GgCOwuHYZB6uDLYR4x02NcG6fPnI
 d53pr0le9A0Gr7PxK1PUrFtTkVt0TtIcQQsZpG6T8W4/acXEdRSuObQiJY+dIavx1CU9QuSSX42
 ZM4Lji+kHNPJPQ34Dpzc2HVgCegNBnJFy7owiV6d9D5GAY3kyjAKR/0n4Z6rHIdixYe3KntV3mm
 DrhKmZgoy0uTrtUJNMPI5CwXYUEuNa9aplhOtly8tysBViXwDLg7MsNcGI6cuA/L114p8AVWsFL
 O6v5Q0LZpsbPx8ISiy3kZ5gnvHJc9lPBV4NjJXNMH63ARE0Fr86wtxtlAOhnoGkwdy6aiuqzPm6
 PjLVHvcVxM9SlhmaT9F7mBz00mEwI+/xa/i+xfTUo2z2w=
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id
 5b1f17b1804b1-4bbeb8cb08emr39599935e9.14.1796394110211; Fri, 04 Dec 2026
 06:21:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
 <20261204114914.2151379-1-aliceryhl@google.com>
 <20261204135108.GB6047@robin.jannau.net>
In-Reply-To: <20261204135108.GB6047@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 15:21:36 +0100
X-Gm-Features: Aa3M54qfrxRl2xKeEciQPPGgdkLyfNfyb560x4_qLht08bDrXKd3X2DXzFA7a-U
Message-ID: <CAH5fLghyVRNdR2eTVYKt+YPnPHK416pytfLSGSdF2NUYd4GmLQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
To: Janne Grunau <j@jannau.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>,
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 stable+noautosel@kernel.org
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

On Fri, Dec 4, 2026 at 2:51=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Fri, Dec 04, 2026 at 11:49:14AM +0000, Alice Ryhl wrote:
> > On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> > > GEM shmem objects imported through gem_prime_import_sg_table wrapping
> > > drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> > > SGTableMap::drop() must not free it since it will be freed on exporte=
r
> > > side once the DMAbuf is not used anymore.
> > >
> > > Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> > > Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_tab=
le()")
> > > Cc: stable+noautosel@kernel.org # no in-tree users
> > > Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> > > Signed-off-by: Janne Grunau <j@jannau.net>
> >
> > The code change itself looks good to me. Could we also update the
> > `# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
> > document imported objects? Something along the lines of:
>
> yes, thanks for the suggested changes.
>
> > diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.r=
s
> > --- a/rust/kernel/drm/gem/shmem.rs
> > +++ b/rust/kernel/drm/gem/shmem.rs
> > @@ -98,6 +98,11 @@
> >  ///
> >  /// - `obj` contains a valid initialized `struct drm_gem_shmem_object`=
 for the lifetime of this
> >  ///   object.
> > +/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was ini=
tialized at import time to a
> > +///   valid, pinned, DMA-mapped `struct sg_table` that remains valid a=
nd unmodified until
> > +///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in=
 `free_callback`.
> > +/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is own=
ed by `sgt_res` (initialized
> > +///   at most once by `SGTableMap::new()` and unmapped/freed when `SGT=
ableMap` is dropped).
> >  #[repr(C)]
> >  #[pin_data]
> >  pub struct Object<T: DriverObject> {
> > @@ -105,7 +110,8 @@
> >      obj: Opaque<bindings::drm_gem_shmem_object>,
> >      /// Parent object that owns this object's DMA reservation object.
> >      parent_resv_obj: Option<ARef<Object<T>>>,
> > -    /// Devres object for unmapping any SGTable on driver-unbind.
> > +    /// Devres object revoking SGTable access on driver-unbind (and un=
mapping it for non-imported
> > +    /// objects).
> >      sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
> >      #[pin]
> >      /// Lock for protecting initialization of `sgt_res`.
> > @@ -582,14 +588,18 @@
> >
> >  /// A reference to a GEM object that is known to have a mapped [`SGTab=
le`].
> >  ///
> > -/// This is used by the Rust bindings with [`Devres`] in order to ensu=
re that mappings for SGTables
> > -/// on GEM shmem objects are revoked on driver-unbind.
> > +/// This is used by the Rust bindings with [`Devres`] to revoke Rust a=
ccess to a GEM shmem object's
> > +/// [`SGTable`] on driver-unbind. For non-imported objects, dropping t=
his value also unmaps and
> > +/// frees the underlying `struct sg_table`; for PRIME-imported objects=
, the `dma_buf` attachment
> > +/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM obj=
ect is freed.
> >  ///
> >  /// # Invariants
> >  ///
> > -/// - `self.obj` always points to a valid GEM object.
> > -/// - This object is proof that `self.obj.owner.sgt_res` has an initia=
lized and valid pointer to an
> > -///   [`SGTable`].
> > +/// - `self.obj` always points to a valid [`Object`] for the lifetime =
of `self`.
> > +/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initializ=
ed, valid `struct sg_table`
> > +///   that is not modified or freed for the lifetime of `self`.
> > +/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.a=
s_ref().as_raw_shmem()).sgt`
> > +///   and is responsible for unmapping and freeing it on drop.
> >  ///
> >  /// [`SGTable`]: scatterlist::SGTable
> >  pub struct SGTableMap<T: DriverObject> {
> > @@ -616,21 +626,27 @@
> >          }
> >          let _lock =3D DmaResvGuard::new(obj);
> >
> > -        // SAFETY: We acquired the lock needed for calling this functi=
on above
> > -        // and the GEM object is not imported.
> > +        // SAFETY:
> > +        // - We acquired the `dma_resv` lock above.
> > +        // - Per our type invariants, since `!obj.is_imported()`, `sel=
f` owns `shmem->sgt` and it
> > +        //   is valid and initialized.
> >          unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_=
shmem()) };
> >      }
> >  }
> >
> >  impl<T: DriverObject> SGTableMap<T> {
> >      fn new(obj: &Object<T>) -> impl Init<Self, Error> {
> > -        // INVARIANT:
> > -        // - We call drm_gem_shmem_get_pages_sgt below and check wheth=
er or not it succeeds,
> > -        //   fulfilling the invariant of SGTableMap that the object's =
`sgt` field is initialized.
> >          // SAFETY:
> >          // - `obj` is fully initialized, making this function safe to =
call.
> >          from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(ob=
j.as_raw_shmem()) })?;
> >
> > +        // INVARIANT:
> > +        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized=
 at most once under
> > +        //   `obj.sgt_lock` and dropped in `free_callback` before `obj=
` is released), so
> > +        //   `self.obj` remains valid for the lifetime of `self`.
> > +        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for impo=
rted objects this reuses
> > +        //   the pre-populated `sgt` (valid until `drm_gem_shmem_relea=
se()`); for non-imported
> > +        //   objects it allocates and DMA-maps `sgt` exclusively for `=
self`.
> >          Ok(Self { obj: obj.into() })
> >      }
> >  }
>
> The changes look good. If you want to apply them as separate commit:
>
> Reviewed-by: Janne Grunau <j@jannau.net>
>
> or I can fold them into the relevant changes and send a new version.

I think it's a bit big of a change to make on apply, so I'd appreciate
a new version.

Alice
