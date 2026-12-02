Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08DC606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 02:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhUnkUj5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 304F210E0E9;
	Wed,  2 Dec 2026 02:04:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 125C110E0E9
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 02:04:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB3D3408AA;
 Wed,  2 Dec 2026 02:04:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D18D1F00893;
 Wed,  2 Dec 2026 02:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796177078;
 bh=jx0ehDyqHBC8IyC1buIDXpSIshJvSsOT0NJ6aAkujUY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UhUnkUj50e5IS2FlJcTx8OlLz6osHt2q0livGhR5tb2xYAaRUiCVyWcoKgWnXkCzt
 PLBTXQjInB1Jh32rZF9LYFQ05Gj5p0mz2MuLBrhQKCgdbyi2Died1yIiYoE7xJyfDz
 Qm6TOlWPFfyVFKOr5j9BMKL35UEXYoh56t4XEfiYdhi6afgwjvHUTis/B9j+Qb796W
 3QyEj0pKIlCxdqh3Of46YZQ5glrwibIUuq73Vdk1/INp0NgCQqSH6lmJ21lMwEC1Dx
 jV0hxwb4fu6zrGr1uaoVIkYwquxLk4aabT2q1XqI+xDxCH21Bf0/oJyZ24zxw/8Zrl
 2PQ0VdulXs5gA==
Message-ID: <sashiko-outbox-244619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] gpu: nova-core: gsp: retain debugfs logs on
 teardown and capture logpmu
To: =?utf-8?b?QWd1c3TDrW4gUGVyZWlyYQ==?= <agustin.pereira.ro@gmail.com>,
 "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, ojeda@kernel.org,
 gary@garyguo.net
In-Reply-To: <20261202015304.152927-1-agustin.pereira.ro@gmail.com>
References: <20261202015304.152927-1-agustin.pereira.ro@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:04:37 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpu: nova-core: unaligned stack slice in
  PmuLogBuffer::capture_event()
- [Medium] gpu: nova-core: RETAINED_LOGS KVec memory leak in
  DebugfsRootGuard::drop()
--

commit de98d34f69a2abc89f1f11708b2ef5d8075d83df
Author: Agust=C3=ADn Pereira <agustin.pereira.ro@gmail.com>

gpu: nova-core: gsp: retain debugfs logs on teardown and capture logpmu

This commit moves GSP-RM logging into a dedicated gsp::logs module, captures
PMU UCODE_LIBOS_PRINT events into a debugfs logpmu buffer, and adds a
keep_gsp_logging module parameter to snapshot and retain non-empty log
buffers in debugfs across probe failures or device unbind.

> diff --git a/drivers/gpu/nova-core/gsp/logs.rs b/drivers/gpu/nova-core/gs=
p/logs.rs
> new file mode 100644
> index 0000000000000..9044315f18db9
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/logs.rs
> @@ -0,0 +1,450 @@

[ ... ]

> +    pub(crate) fn capture_event(&self, contents: (&[u8], &[u8])) -> Resu=
lt<usize> {
> +        let total_len =3D contents.0.len().saturating_add(contents.1.len=
());
> +        let header_len =3D size_of::<UcodeLibOsPrintHeader>();
> +        if total_len < header_len {
> +            return Err(EINVAL);
> +        }
> +
> +        let mut sbuf =3D SBufferIter::new_reader([contents.0, contents.1=
]);
> +        let mut hdr_bytes =3D [0u8; size_of::<UcodeLibOsPrintHeader>()];
> +        sbuf.read_exact(&mut hdr_bytes)?;
> +
> +        let hdr =3D UcodeLibOsPrintHeader::from_bytes(&hdr_bytes).ok_or(=
EIO)?;

[Severity: Medium]
Can UcodeLibOsPrintHeader::from_bytes(&hdr_bytes) fail with Err(EIO) on
valid events because hdr_bytes is only 1-byte aligned?

UcodeLibOsPrintHeader wraps rpc_ucode_libos_print_v1e_08, which contains
u32 fields and requires 4-byte alignment, while FromBytes::from_bytes()
returns None when slice_ptr.is_aligned() is false.  Whenever the compiler
places hdr_bytes on an address not divisible by 4, capture_event() rejects
valid PMU print events and fails the KUnit tests.  Using
UcodeLibOsPrintHeader::from_bytes_copy(&hdr_bytes) avoids the alignment
requirement.

> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/n=
ova_core.rs
> index a8f6dc22057be..028e368f1b831 100644
> --- a/drivers/gpu/nova-core/nova_core.rs
> +++ b/drivers/gpu/nova-core/nova_core.rs
> @@ -35,11 +35,52 @@
>  // TODO: Move this into per-module data once that exists.
>  static mut DEBUGFS_ROOT: Option<debugfs::Dir> =3D None;
> =20
> -/// Guard that clears `DEBUGFS_ROOT` when dropped.
> +kernel::sync::global_lock! {
> +    // SAFETY: Initialized once in `NovaCoreModule::init` before driver =
registration
> +    // and cleared in `DebugfsRootGuard::drop` after driver unregistrati=
on.
> +    unsafe(uninit) static RETAINED_LOGS: Mutex<KVec<gsp::logs::RetainedL=
ogEntry>> =3D KVec::new();
> +}

[ ... ]

> +/// Guard that clears retained logs and `DEBUGFS_ROOT` when dropped.
>  struct DebugfsRootGuard;
> =20
>  impl Drop for DebugfsRootGuard {
>      fn drop(&mut self) {
> +        // Drop retained `debugfs` scopes before removing `DEBUGFS_ROOT`.
> +        RETAINED_LOGS.lock().clear();
> +
>          // SAFETY: This guard is dropped after `_driver` (due to field o=
rder),
>          // so the driver is unregistered and no probe() can be running.
>          unsafe { DEBUGFS_ROOT =3D None };

[Severity: Medium]
Does RETAINED_LOGS.lock().clear() leak the KVec backing buffer on module
unload?

KVec::clear() truncates the vector to length 0 and drops its elements in
place, but keeps the Kmalloc capacity allocation.  Because RETAINED_LOGS is
a static item, its Drop implementation never runs when the module is
unloaded.  In addition, because NovaCoreModule drops _driver before
_debugfs_guard, unloading the module with keep_gsp_logging=3Dtrue unbinds a=
ll
active devices and snapshots their logs into RETAINED_LOGS right before
DebugfsRootGuard::drop() clears them and leaks the vector buffer.
Replacing the vector with *RETAINED_LOGS.lock() =3D KVec::new() will drop t=
he
old KVec and free its backing memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202015304.1529=
27-1-agustin.pereira.ro@gmail.com?part=3D1
