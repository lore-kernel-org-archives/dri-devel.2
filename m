Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F751606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI2nJQ+l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0959910E3A0;
	Fri, 18 Dec 2026 07:36:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44C0610E3A0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:36:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B6CC60AA3;
 Fri, 18 Dec 2026 07:36:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB2A1F000D9;
 Fri, 18 Dec 2026 07:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797579388;
 bh=fp1biLPfRiru7UYOXHJz4vDZQGqEva+Aa6UOGtlPeBs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MI2nJQ+lqQGbBeWn5CD/pkzrYU7boMg9QOfeydTQmiVEnTEJNWLEsPNsipA/+oiQK
 cqvgPlImR5sJP+Tw6+/WXaUzrqRisXYrvFHh8TnnG8B6+/tIg8X1zPVznirjJnjCCt
 ozGfWzJyI0eq3Wxmw2WoWIARrRIIpthv2AeV9q8K08yc/foTVpSqQCz+WCL45l7lAa
 63BdljLd535EXx3C07wyXQZ8Igj2JbAJpf1jNMlIlXXmYFpAezNGzoiAzeHl1CB7Qn
 XR/IXVp8+cyp9S/hCw0SGiFY6+iOYFHX70puZCfBMXutlHbCoBwNFDUuMtuz798UoN
 +NmSMsbVdJOhQ==
Message-ID: <sashiko-outbox-276925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] gpu: nova-core: add fwctl driver for firmware
 control interface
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
In-Reply-To: <e5be492ba0eb44feeda12066ff5d10017fdb94e3.1797576992.git.alkumar@nvidia.com>
References: <cover.1797576992.git.alkumar@nvidia.com>
 <e5be492ba0eb44feeda12066ff5d10017fdb94e3.1797576992.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:36:25 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpu: nova-core: unconditional FWCTL=3Dy drops NOVA_CORE in
  allmodconfig
- [Low] fwctl: non-sequential FWCTL_DEVICE_TYPE_NOVA_CORE value 8 leaves
  UAPI gap
--

commit 7ab44bc07fdbfd3f6a6d05623f2c1b23763aa636
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: add fwctl driver for firmware control interface

This commit adds a fwctl driver to nova-core that forwards seven vGPU
management GMC API commands to the GSP in the configuration scope, along
with the new FWCTL_DEVICE_TYPE_NOVA_CORE device type and header.

> diff --git a/drivers/gpu/drm/nova/Kconfig b/drivers/gpu/drm/nova/Kconfig
> index ba16c74401f8f..0214c5662678c 100644
> --- a/drivers/gpu/drm/nova/Kconfig
> +++ b/drivers/gpu/drm/nova/Kconfig
> @@ -5,6 +5,7 @@ config DRM_NOVA
>  	depends on PCI
>  	depends on RUST
>  	depends on !CPU_BIG_ENDIAN
> +	depends on FWCTL=3Dy
>  	select AUXILIARY_BUS
>  	select NOVA_CORE
>  	default n
> diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
> index 2e11e46c99c76..3431cac7f3ba1 100644
> --- a/drivers/gpu/nova-core/Kconfig
> +++ b/drivers/gpu/nova-core/Kconfig
> @@ -4,8 +4,10 @@ config NOVA_CORE
>  	depends on PCI
>  	depends on RUST
>  	depends on !CPU_BIG_ENDIAN
> +	depends on FWCTL=3Dy
>  	select AUXILIARY_BUS
>  	select GPU_BUDDY
> +	select RUST_FWCTL_ABSTRACTIONS
>  	select RUST_FW_LOADER_ABSTRACTIONS
>  	default n
>  	help

[Severity: Medium]
Does adding an unconditional depends on FWCTL=3Dy drop NOVA_CORE from
allmodconfig builds?

FWCTL is an optional tristate (default n), so make allmodconfig sets it to
m, failing depends on FWCTL=3Dy and silently disabling NOVA_CORE.  Configs
with FWCTL disabled or modular can also no longer build nova-core or
nova-drm, even though fwctl only exposes seven vGPU management commands.

Should fwctl support in nova-core be gated behind an optional Kconfig
option or a separate auxiliary driver instead?

[ ... ]

> diff --git a/include/uapi/fwctl/fwctl.h b/include/uapi/fwctl/fwctl.h
> index 2d6d4049c205c..0e336cbbeb6bd 100644
> --- a/include/uapi/fwctl/fwctl.h
> +++ b/include/uapi/fwctl/fwctl.h
> @@ -46,6 +46,7 @@ enum fwctl_device_type {
>  	FWCTL_DEVICE_TYPE_CXL =3D 2,
>  	FWCTL_DEVICE_TYPE_BNXT =3D 3,
>  	FWCTL_DEVICE_TYPE_PDS =3D 4,
> +	FWCTL_DEVICE_TYPE_NOVA_CORE =3D 8,
>  };
> =20
>  /**

[Severity: Low]
Why does FWCTL_DEVICE_TYPE_NOVA_CORE skip values 5, 6, and 7 after
FWCTL_DEVICE_TYPE_PDS =3D 4?

All existing entries in enum fwctl_device_type are sequential, and 5
through 7 are neither reserved nor documented.  Because this enum becomes
permanent userspace ABI once merged, an unexplained gap risks confusion or
collisions with future fwctl drivers; should this be 5 instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797576992.gi=
t.alkumar@nvidia.com?part=3D1
