Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18A1606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeMyenyQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6A7A10E392;
	Tue,  8 Dec 2026 02:44:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA23B10E392
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 02:44:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A3D4F41669;
 Tue,  8 Dec 2026 02:44:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D26C1F00936;
 Tue,  8 Dec 2026 02:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796697884;
 bh=6J32z4nswzRRu9kkGCjA9J1wCdx03oxjPEF5m2I88fs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XeMyenyQPVeLWF9YOoSJ92bN6chBvCYKU+ycCyw8HOxEGwJ4l8+uqxvcU6o7ipybl
 k6OnOlXrEDRDNhVmLsBzZZiwP9MdTKZg74wtkZ5nOpgnO0VhmFeoIx7lNL8aXBL1qB
 n4OJrfA+GqlRmqRvcAM3+uSWGkhdmK9AdmvxLwL8xjQFkLTLZGGRoPY9xzqCShIl85
 YUKJLBX+A0i4Rn4YgiDC5mfAO+W8Kq9JzyZZb4+gEcYOponS7OJ2719Pf94JmLoAHs
 0bS45gm4JbZJgMIJ6ked00TsSIvDpT49KzIdZNYVVnkhv7dyd+GzH8gyq2KeackFDz
 KwQjgcrSWdlLw==
Message-ID: <sashiko-outbox-255656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 31/34] gpu: nova-core: vgpu: add CeUtils commands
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
In-Reply-To: <5dafd5ad303fd8ca85fb93177e0a66c6f70d27ce.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <5dafd5ad303fd8ca85fb93177e0a66c6f70d27ce.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:44:40 +0000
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
- [Medium] nova-core: alloc_ceutils() hardcodes swizz_id to 0 instead of
  WHOLE_GPU
--

commit 808ea5ffce17db7213e932de406302984294c302
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add CeUtils commands

This commit adds Cmdq operations to allocate and free a CeUtils channel and
submit guest VRAM scrub requests, along with reply decoding and semaphore
validation.

> diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-co=
re/vgpu/commands.rs
> index 1a5cc1a35433c..bce1a127e5733 100644
> --- a/drivers/gpu/nova-core/vgpu/commands.rs
> +++ b/drivers/gpu/nova-core/vgpu/commands.rs

[ ... ]

> +/// Allocate a CeUtils channel and validate its semaphore description.
> +#[expect(dead_code)]
> +pub(super) fn alloc_ceutils(
> +    dev: &device::Device,
> +    cmdq: &Cmdq<'_>,
> +    gfid: Gfid,
> +    chid: u32,
> +) -> core::result::Result<u64, CeUtilsAllocError> {
> +    let request =3D AllocCeutilsRequest {
> +        gfid: u32::from(gfid.get()).to_le(),
> +        fixed_chid: chid.to_le(),
> +        force_ceid: u32::MAX.to_le(),
> +        swizz_id: 0,
> +    };

[Severity: Medium]
Should swizz_id be SwizzId::WHOLE_GPU (0xFFFF_FFFF) in little-endian byte
order here instead of 0?

Both encode_vgpu_bootload() and encode_plugin_config_params() in
drivers/gpu/nova-core/vgpu/fw/commands.rs pass SwizzId::WHOLE_GPU for
whole-GPU, non-SMIG mode.  If firmware expects the same encoding for
VgpuMgrAllocGspCeutils, passing 0 can fail CeUtils channel allocation during
vGPU instance initialization or target MIG partition 0.

If the firmware ABI requires 0 for this command, a brief comment explaining
that difference would help.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D31
