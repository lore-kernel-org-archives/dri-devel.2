Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE93606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB+MrHyV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B19C10E499;
	Mon,  7 Dec 2026 19:02:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 187EC10E499
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:02:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 690B1435F6;
 Mon,  7 Dec 2026 19:02:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6A41F00936;
 Mon,  7 Dec 2026 19:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796670146;
 bh=dVa92KPqmtkXbZ4WvhGfCWPAPSoyZrWm3vbeAXtenjY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UB+MrHyVHQ1xXjJzD8Cq4gCpJUeVrqc8GLg4DKLtbB0U+mqW/JHOp53+DS3z64+9M
 cOYZPRS2Co0fIWYydTvYZNjFU/B3TlZ58sqxNEvmcxTHf9ocRCIbBe6SUuT/mQBIXd
 jYXBOi2iXSKxpDiVYrm/oHBMU6pm83R1WXuwH+iSAtr1+wcStbGzGz78+Mo/mpNYDS
 eFeNPA51yTj5+3t9sNA2EjuOff0izHyiruEXJSAeqmjAoUqfr8v/4FdpAEZfSWqAwd
 8xwFYffPtigcK+HK9qMoz1NC85kUYmj7u0lTV/pbxwFe7US+9PxIO70T1OjOhcxMUq
 YLEdJWVqCUt2A==
Message-ID: <sashiko-outbox-254814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/34] gpu: nova-core: populate VF information in
 GSP_INIT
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
In-Reply-To: <d8218646f43ae8ad09c575827db4202c24b79e5c.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <d8218646f43ae8ad09c575827db4202c24b79e5c.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:02:24 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: stale Errors docs on GspInitRequest::new() and
  GspInit::new()
--

commit d6ec8b62061b1e3fb013a37f0eb8606e102e28e1
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: populate VF information in GSP_INIT

This commit populates the VfInfo section of GspInitRequest from the PCI
SR-IOV extended capability when vGPU mode is enabled.

> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 1ed839f0eb155..6cfd6c48eac4b 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs

[ ... ]

> @@ -273,7 +318,7 @@ pub(crate) fn new(
>              host_arch: HostArch::host().into(),
>              bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
>              regkeys,
> -            vf_info: None,
> +            vf_info: Self::build_vf_info(dev, vgpu_state)?,
>          })
>      }
>  }

[Severity: Low]
Should the # Errors doc comments on GspInitRequest::new() and its wrapper
GspInit::new() in drivers/gpu/nova-core/gsp/commands/gmc.rs be updated to
mention ENODEV and EINVAL?

Both still document ENOMEM as the only error, while build_vf_info() can now
return ENODEV if the SR-IOV extended capability is absent or EINVAL if the
extended config space or VF BARs cannot be decoded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D1
