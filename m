Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF928606A68E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lojxn2Rj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53EC110E0E3;
	Wed, 16 Dec 2026 02:37:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8713410E0E3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:37:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E7F940313;
 Wed, 16 Dec 2026 02:37:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1D01F00936;
 Wed, 16 Dec 2026 02:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797388649;
 bh=3R+PvHVjWEYhATqWvZdldooxOK7/DE/ftBTtDmS0oWg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Lojxn2Rj7t8eGR/A57CtfL3MzkrBtBB393fJ+BW93cupBfYiqcEEojJqvhCwBgrTN
 V8UgtToutNEvMpZttc9wAfR3cBE+2PKPWZVPed1fqAobR4Bw0F9WJFeXkGTs7GMZCa
 Ae1gJBYf5qMrjSmdCPQzvTMNubaCzdC+HBj1WAQtT/N6jNxo5jwYCmCXFfTEXw4ZbP
 Dlg60LQImu0t84euzRzd8r4vhPDgmgP6zmP5kPlgXekAEeMHR47/q4g+mixGzb7j+1
 mMTB5KqZcJk7lgaNNSMdm6thruCbDN6Z48qsE/bd1dhqr9q/e9Tz/7WoTiTtA8HBH6
 K2odOqKudpRYw==
Message-ID: <sashiko-outbox-271889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/18] gpu: nova-core: gsp: populate VF information
 in GSP_INIT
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
In-Reply-To: <20261216-b4-r000-switch-v3-5-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
 <20261216-b4-r000-switch-v3-5-613f7bf5ec08@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 02:37:27 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: GspInit::new() doc omits ENODEV and EINVAL
  errors
--

commit e6a92217d69d04d4d37ce90a7560b5a01bf90cc4
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: gsp: populate VF information in GSP_INIT

This commit populates the NVKV VF information and RMSetSriovMode registry
key in GSP_INIT when vGPU mode is enabled, reading the VF topology from
the PCI SR-IOV extended capability.

> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> index b0058398b3d0e..a2aeadeb9fc91 100644
> --- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs

[ ... ]

> @@ -57,9 +58,11 @@ pub(crate) fn new(
>          pdev: &pci::Device<device::Bound>,
>          chipset: Chipset,
>          sys_timer_offset_ns: u64,
> +        vgpu_state: VgpuState,
>      ) -> Result<Self> {
>          let mut encoder =3D Encoder::new();
> -        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(=
&mut encoder)?;
> +        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns, vgpu_sta=
te)?
> +            .encode(&mut encoder)?;

[Severity: Low]
Should the Errors doc comment on GspInit::new() also list ENODEV and
EINVAL?

GspInit::new() propagates errors directly from GspInitRequest::new(),
which now documents ENODEV and EINVAL when vGPU is enabled (as well as
EINVAL for PCI BAR queries), while GspInit::new()'s doc comment still
lists only ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-r000-sw=
itch-v3-0-613f7bf5ec08@nvidia.com?part=3D5
