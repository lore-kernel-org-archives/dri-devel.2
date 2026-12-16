Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC0B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqIY0HFG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D82E010E760;
	Wed, 16 Dec 2026 01:26:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC3FC10E760
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:26:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EFAD760DF7;
 Wed, 16 Dec 2026 01:26:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16061F01562;
 Wed, 16 Dec 2026 01:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797384405;
 bh=FvINUSIbOe0yKrAjGo21lEOpd3DfzTvHS6FLpFiOWcw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RqIY0HFGSHoKpwqc6HSTMEKJYBxvXPwivGdN9pBsSNydNFbWhwCAQEecbeu44+0Im
 51ZUolix2du8uFFQdcSmUQsdGJ6PksQBypZrenS1yt/2e6r37wU2u0RP85Fs4knHaM
 yO715Bz5+UQRe3AoBgMNnD+PJfE7IJMMAHjf9aFHniL/gg+oQrVocut3N5sDUeIykh
 UsMZ1etszhlhno+oBZdM6nqYAN5nItB+P24aZuitpKQ3Di+IhjMzg/AdAxVr4bKgVK
 6ScUB0SaJF5DgNTjmGcDjGmHAv7B5ohC2RfUmqmBOQGfKf0FUOxfbkHpt3S8r+UrU2
 eFrP79CG+UiqA==
Message-ID: <sashiko-outbox-271782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/8] rust: vfio: add PCI variant driver abstractions
To: "Simon Song" <xinmengs@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com,
 kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 "Lorenzo Stoakes" <ljs@kernel.org>
In-Reply-To: <20261215012447.2730289-7-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-7-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:26:43 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio/pci: RUST_VFIO_PCI_ABSTRACTIONS depends on promptless
  VFIO_PCI_CORE=3Dy
--

commit e8742d918f6a6b0e712a7a1c324dbafe348972ac
Author: Danilo Krummrich <dakr@kernel.org>

rust: vfio: add PCI variant driver abstractions

This commit adds Rust abstractions for writing VFIO PCI variant drivers
using vfio-pci-core, including Operations, Device, Registration, I/O
callback helpers, and DMA buffer export support.

> diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
> index 296bf01e185ec..e108804524e32 100644
> --- a/drivers/vfio/pci/Kconfig
> +++ b/drivers/vfio/pci/Kconfig
> @@ -7,6 +7,16 @@ config VFIO_PCI_CORE
>  	select VFIO_VIRQFD
>  	select IRQ_BYPASS_MANAGER
> =20
> +config RUST_VFIO_PCI_ABSTRACTIONS
> +	bool "Rust VFIO PCI abstractions"
> +	depends on RUST_VFIO_ABSTRACTIONS && VFIO_PCI_CORE=3Dy
> +	help
> +	  This enables the Rust abstractions for writing VFIO PCI variant
> +	  drivers using the VFIO PCI core API. Say Y here if you want to
> +	  build such a driver, even as a module.
> +
> +	  If you don't know what to do here, say N.

[Severity: Medium]
Does depending on VFIO_PCI_CORE=3Dy leave RUST_VFIO_PCI_ABSTRACTIONS hidden
and unselectable?

VFIO_PCI_CORE has no prompt and is only enabled when selected by a driver.
When VFIO_PCI=3Dm or VFIO_PCI=3Dn with no built-in C variant driver,
VFIO_PCI_CORE cannot be set to y, leaving RUST_VFIO_PCI_ABSTRACTIONS
unselectable even for modular Rust variant drivers.

Should this depend on RUST_VFIO_ABSTRACTIONS and select VFIO_PCI_CORE
instead, so enabling this bool forces VFIO_PCI_CORE=3Dy?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012447.2730=
289-1-xinmengs@nvidia.com?part=3D6
