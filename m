Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CC6606A680
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUF7BgOP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8682410E2AD;
	Fri, 11 Dec 2026 06:31:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C583112170
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:31:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F96B44620;
 Fri, 11 Dec 2026 06:31:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01FDD1F0092B;
 Fri, 11 Dec 2026 06:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796970706;
 bh=K2JNMjSVoKoclBiMfMaDOtMHijaMoCFCdJZ5bLdK6hk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cUF7BgOPNUjIARSR7HA4NtRVVAEA4ni9MjW+0fgrpxQtPFFZQ55FIHg5pPDFLX3g7
 WBDppDTI2nBDDHdoG2C6I26/AVt5gCjMe4rHzohil79ItaVpBrwuCcQRU9tNFtYNJG
 6rYb5RTxpRlGH+7u7WWWqUx/MWRRWYh10gEJGDSb+PezhLaOG2f6qEDC5TiTrWcZiC
 vAaXRoV/ccLY4pZx9LFHpDo+3iG3JCx2OSKFxtSeTjWxe+4p7S5ASXPcBEjJFAkerH
 Ry3pwCLFQ5Uxk0+NtqBAZ9FnjbuGX80gfvlQbp6i5ptiqfljSYYDZR1LUIP/tNfi7X
 NGIfW5hFLIpqg==
Message-ID: <sashiko-outbox-262685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/17] gpu: nova-core: gsp: add the GSP_INIT command
 and its reply
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:31:45 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] gpu: nova-core: hardcoded BAR1/BAR2 indices in
  GspInitRequest::new()
- [Medium] gpu: nova-core: non-yielding 15s udelay busy-wait polling
  GspInit completion
- [Low] gpu: nova-core: zero_padded_array() omits NUL on truncated GPU
  name strings
--

commit 15e0b1986129ee7d180a50ecfaf077511f778083
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: gsp: add the GSP_INIT command and its reply

This commit adds the GSP_INIT GMC command, populates GspInitRequest from
the PCI device and default registry entries, and decodes the NVKV reply
into GspStaticInfo.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> new file mode 100644
> index 0000000000000..b0058398b3d0e
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs

[ ... ]

> +impl CommandToGsp for GspInit {
> +    const COMMAND: GmcCommandId =3D GmcCommandId::GspInit;
> +    /// Largest reply that the driver accepts, in bytes.
> +    const MAX_REPLY_SIZE: u32 =3D cv!(GMC_MAX_PAYLOAD_SIZE);
> +    /// `GspInit` can take longer than 5 seconds to complete on some SKU=
s.
> +    const COMPLETION_TIMEOUT: Delta =3D Delta::from_secs(15);

[Severity: Medium]
Can waiting up to 15 seconds for GspInit monopolize a CPU in a busy-wait?

CmdqInner::await_gmc_reply() passes COMPLETION_TIMEOUT to
CmdqInner::wait_for_msg(), which polls via read_poll_timeout() with a 1 us
delta.  Since fsleep() maps delays <=3D 10 us to udelay() and
read_poll_timeout() never calls cond_resched(), this spins without yielding.

On CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY kernels, spinning for
over 5 seconds on slower SKUs (or up to 15 seconds on timeout) starves
runnable tasks on that CPU and risks RCU stall or soft-lockup warnings.

[ ... ]

> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 7938ad45e39f3..5273ed93f5f7e 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs

[ ... ]

> @@ -408,15 +470,71 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {

[ ... ]

> +impl GspInitRequest {

[ ... ]

> +    pub(crate) fn new(
> +        dev: &pci::Device<device::Bound>,
> +        chipset: Chipset,
> +        sys_timer_offset_ns: u64,
> +    ) -> Result<Self> {

[ ... ]

> +            gpu_phys_addr: dev.resource_start(0)?.into(),
> +            gpu_phys_fb_addr: dev.resource_start(1)?.into(),
> +            gpu_phys_inst_addr: dev.resource_start(3)?.into(),

[Severity: High]
Are the hardcoded resource indices 1 and 3 wrong for GPUs with a 64-bit
BAR0?

On Blackwell, Hopper, and some GA100 SKUs, BAR0 has IORESOURCE_MEM_64 set
and occupies slots 0 and 1, shifting BAR1 to slot 2 and BAR2 to slot 4.
Slots 1 and 3 are zeroed upper-half placeholders, so this sends 0 for
gpu_phys_fb_addr and gpu_phys_inst_addr to GSP-RM and breaks initialization.

Computing the BAR1 and BAR2 indices dynamically from IORESOURCE_MEM_64 (as
bar1_resource_index() in driver.rs already does for BAR1) would handle both
layouts.

[ ... ]

> +/// Copies `src` to the start of a zero-initialized array.
> +fn zero_padded_array<const N: usize>(src: &ArrayVec<u8, N>) -> [u8; N] {
> +    let mut dst =3D [0u8; N];
> +    // PANIC: `src.len()` never exceeds `N` per the invariant of `ArrayV=
ec`.
> +    dst[..src.len()].copy_from_slice(src);
> +    dst
> +}
> +
> +impl GspInitResponse {
> +    /// Tag of a general-purpose region. Any other tag marks a region th=
at GSP-RM reserves for the
> +    /// use that the tag names.
> +    const FB_REGION_TAG_NONE: u32 =3D 0;
> +
> +    /// Returns the GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NA=
ME_LEN`] bytes.
> +    pub(crate) fn gpu_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LE=
N] {
> +        zero_padded_array(&self.gpu_name)
> +    }
> +
> +    /// Returns the short GPU name, zero-padded to [`GspStaticInfo::MAX_=
GPU_NAME_LEN`] bytes.
> +    pub(crate) fn gpu_short_name(&self) -> [u8; GspStaticInfo::MAX_GPU_N=
AME_LEN] {
> +        zero_padded_array(&self.gpu_short_name)
> +    }

[Severity: Low]
Does zero_padded_array() drop the NUL terminator when a GPU name fills all
64 bytes?

GspInitResponseSchema decodes gpu_name and gpu_short_name using
TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, ...>.  If GSP-RM
sends 64 or more non-NUL bytes, truncation strips the trailing NUL and
zero_padded_array() fills all 64 bytes without one.

GspStaticInfo::gpu_name() and gpu_short_name() then fail with
GpuNameError::NoNullTerminator, which makes DRM_IOCTL_NOVA_INFO fail with
EINVAL in GpuInfo::new().  Decoding into MAX_GPU_NAME_LEN - 1 bytes (or
forcing the last byte to 0 for name fields) would preserve NUL termination.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D3
