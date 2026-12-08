Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742EA606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brWG4UMA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDDEE10E386;
	Tue,  8 Dec 2026 03:02:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4CB810E3B5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:01:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4386941351;
 Tue,  8 Dec 2026 03:01:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E891F00AD7;
 Tue,  8 Dec 2026 03:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796698914;
 bh=BkbS1po+lr/tLajyRxg4ALfPHpG/mFxn5CVOQuur75s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=brWG4UMA1HvWaqDb0fkiv45eTkGBw407ak6fWYpSDktDymJbJxMxXFt3OqvBiU7V+
 KynZ9HqyEDHLkqsTCGUb3yEbxgsO5N74mAeUn/kp4uPo9vSH4bNzlz+dHUcA17xDfm
 J9LqLexdVr0UQu64VgDCnuuUekDmYzanid+kaQT6+sadQehUYck98Iouhp7xvMv5I+
 NimsTdJaswRm+VVEtQ4Ju4k19CyWZZq91i92Weix71yqS6uLx1VHpbdECk/2/LndNU
 knhm2qmD4mLZU3hWb3YhX64G8DEdPrhZLGjoS6wwvq8r+AhIyrsE8MWy9PTYYTsNbj
 q6ZLnlanWkG7A==
Message-ID: <sashiko-outbox-255673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 32/34] gpu: nova-core: vgpu: scrub guest VRAM with
 CeUtils
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <8ac9f4fdb54b5e9d416f172bf1b1dc18d14681fb.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <8ac9f4fdb54b5e9d416f172bf1b1dc18d14681fb.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 03:01:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpu: nova-core: bootload() includes reserved CeUtils CHID in
  num_channels
- [Low] nova-core: vgpu: scrub_guest_fb() maps semaphore after
  submitting each chunk
--

commit e457d78c643fe5c4daa210f634ab750452d7a450
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: scrub guest VRAM with CeUtils

This commit adds CeUtils guest VRAM scrubbing to the vGPU instance lifecycl=
e,
reserving the last channel ID in each instance range for CeUtils and polling
a temporary BAR1 mapping of its semaphore page for each 4 GiB chunk.

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> index 381c1842d7239..986beac40964c 100644
> --- a/drivers/gpu/nova-core/vgpu/instance.rs
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> @@ -246,7 +288,7 @@ fn configure_plugin(&mut self, dev: &device::Device) =
-> Result {
>              self.dbdf,
>              self.vgpu_type.vgpu_type_id,
>              self.vm_pid,
> -            u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
> +            u32::try_from(self.chids.len().checked_sub(1).ok_or(EINVAL)?=
).map_err(|_| EOVERFLOW)?,
>              self.num_plugin_channels,
>          )?;

[Severity: High]
Should VgpuInstance::bootload() also subtract 1 from self.chids.len() to
exclude the CeUtils channel ID?

drivers/gpu/nova-core/vgpu/instance.rs:VgpuInstance::bootload() {
    ...
            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVER=
FLOW)?,
            num_plugin_channels: self.num_plugin_channels,
            channel_mapping: channel_mapping(
                fifo_engine_list,
                u32::try_from(self.chids.start).map_err(|_| EOVERFLOW)?,
            )?,
    ...
}

VgpuInstance::initialize() allocates self.chids.end - 1 to host CeUtils
before bootload() runs and keeps it until teardown().  Passing the full
self.chids.len() from self.chids.start overlaps that host channel ID in
the plugin's boot channel range.

This also contradicts the reduced count sent by configure_plugin(), and
can cause firmware to reject bootload or expose the host scrubber channel
to the guest plugin.

[ ... ]

> diff --git a/drivers/gpu/nova-core/vgpu/scrubber.rs b/drivers/gpu/nova-co=
re/vgpu/scrubber.rs
> new file mode 100644
> index 0000000000000..ade630b5a4907
> --- /dev/null
> +++ b/drivers/gpu/nova-core/vgpu/scrubber.rs

[ ... ]

> +    /// Scrub the complete guest VRAM and wait for semaphore completion.
> +    pub(super) fn scrub_guest_fb(
> +        &self,
> +        dev: &device::Device<device::Bound>,
> +        cmdq: &Cmdq<'_>,
> +        bar_user: &BarUser<'_>,
> +        mm: &SharedGpuMm<'_>,
> +        fb: &VramRegion<'_>,
> +    ) -> Result {
> +        let mut offset =3D fb.range().start;
> +        let end =3D fb.range().end;
> +        while offset < end {
> +            let size =3D core::cmp::min(SCRUB_REQUEST_SIZE, end - offset=
);
> +            let work_id =3D commands::submit_ceutils_scrub(dev, cmdq, se=
lf.gfid, offset, size)?;
> +            wait_scrub_complete(bar_user, mm, dev, self.semaphore_addres=
s, work_id)?;
> +            offset =3D offset.checked_add(size).ok_or(EOVERFLOW)?;
> +        }
> +
> +        Ok(())
> +    }
> +}
> +
> +/// Poll the GSP-owned CeUtils semaphore page through a temporary BAR1 m=
ap.
> +fn wait_scrub_complete(
> +    bar_user: &BarUser<'_>,
> +    mm: &SharedGpuMm<'_>,
> +    dev: &device::Device<device::Bound>,
> +    semaphore_address: u64,
> +    work_id: u32,
> +) -> Result {
> +    let pfn =3D Pfn::from(VramAddress::from_raw(semaphore_address));
> +    let semaphore_map =3D mm.with_locked(|mm| bar_user.map(mm, &[pfn], f=
alse))?;

[Severity: Low]
Can wait_scrub_complete() leave a submitted scrub unawaited if mapping or
validating the semaphore page fails?

Because bar_user.map() and the magic check run after submit_ceutils_scrub()
on every 4 GiB chunk, a BAR1 mapping failure leaves the scrub in flight
unawaited.  For framebuffers larger than 4 GiB, remapping the same
semaphore page on every chunk reopens that window on each iteration.

When scrub_guest_fb() fails, VgpuInstance::initialize() and teardown()
record self.failure and retain the instance's VRAM slot, channel IDs, and
GFID until device removal.  Mapping and validating the semaphore page once
before the loop in scrub_guest_fb() would avoid these failures and remaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D32
