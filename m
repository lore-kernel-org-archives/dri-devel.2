Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052B7606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUm0Er/o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 363AD10E617;
	Wed, 30 Dec 2026 16:11:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA2410E617
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:11:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7138040610;
 Wed, 30 Dec 2026 16:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33B0B1F000DA;
 Wed, 30 Dec 2026 16:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798647064;
 bh=0lTWg3I34Vv0YCWjERi9PdxlCIikPIqFP0Fh2FoPIeE=;
 h=Date:From:Subject:Cc:To:References:In-Reply-To;
 b=UUm0Er/o+VuiPSU53vp9oGzjeeOgOIgO1Qkv06dF0qmShloEkwh9zqpcO3jRQr4Ee
 bFPKOf0EBJK26gNS9mnBpg4KzHSYUuRuMTJMpcOsyJ7PnCEr7p13hjBc1MBR3gi53G
 DvPX6ty8jHLxRsO6P0/nkTpNHPhvmi1C1fm8/UygSFAlq4z47HO3el7CEAlHY7tYo+
 M8n76tueJ/lGdT/UwLRlKgG07OTgi/hKzRddLvJBLpVPksGFy5XO/k9hseA5/QhS2r
 13N4pQwjcanPkmlQzk/q/+dXaDbp6s6UArRMCviKarf15gSOIq08Pjw+ThvY7vdvWx
 bFu8A2sO4P7rg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 17:10:54 +0100
Message-Id: <DNY761XTLSLO.3T4WVMZKER4SX@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 1/1] gpu: nova-core: add fwctl driver for firmware
 control interface
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
References: <cover.1798620169.git.alkumar@nvidia.com>
 <22165a091f415e1a5dca886687af767060f05465.1798620169.git.alkumar@nvidia.com>
In-Reply-To: <22165a091f415e1a5dca886687af767060f05465.1798620169.git.alkumar@nvidia.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 30, 2026 at 10:30 AM CET, Alok Kumar wrote:
> diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfi=
g
> index 2e11e46c99c7..457e0213bd05 100644
> --- a/drivers/gpu/nova-core/Kconfig
> +++ b/drivers/gpu/nova-core/Kconfig
> @@ -17,6 +17,18 @@ config NOVA_CORE
> =20
>  	  If M is selected, the module will be called nova-core.
> =20
> +config NOVA_CORE_FWCTL
> +	bool "Firmware control for Nova Core"
> +	depends on NOVA_CORE && FWCTL=3Dy
> +	select RUST_FWCTL_ABSTRACTIONS
> +	default y
> +	help
> +	  Enable a firmware control device for each Nova GPU. Userspace tools
> +	  can use it to query supported vGPU types and manage their assignments=
.
> +	  The FWCTL framework must be built into the kernel.
> +
> +	  Say N to omit the firmware control endpoint.

I don't want this to be behind a Kconfig, it increases the test matrix and =
I
(currently) don't see any value excluding this code from the build.

In the majority of cases the plugged-in GPU isn't known in advance and coul=
d
very well support vGPU, so this should generally be enabled.

I could imagine some embedded use cases (e.g. with Tegra chips) in the futu=
re
where we truely don't need FWCTL. But even then I'm not sure it matters too=
 much
pulling in FWCTL, as it is as tiny as a subsystem can be.

In any case, we can always add a Kconfig later on if we really need to. But=
, if
we start considering this, I'd rather have this decoupled properly by movin=
g it
on the auxiliary bus.

I also don't think that at this point we can entirely rule out that we won'=
t use
FWCTL for things that are not vGPU exclusive, so let's just keep it within
nova-core for now, without Kconfig.

> @@ -178,6 +190,22 @@ fn probe<'bound>(
>                      NovaCoreApi::new(pdev, gpu),
>                  )?
>              },
> +
> +            #[cfg(CONFIG_NOVA_CORE_FWCTL)]
> +            _fwctl: {
> +                let fwctl_dev =3D fwctl::Device::<NovaCoreFwCtl>::new(pd=
ev.as_ref())?;
> +
> +                // SAFETY: The device is newly allocated, unregistered, =
and parented to `pdev`.
> +                // The self-referential borrow keeps `gpu` alive until f=
wctl is unregistered
> +                // and its callbacks are drained. `NovaCore` is dropped =
before `pdev` unbinds.
> +                unsafe {
> +                    fwctl::Registration::new(
> +                        pdev.as_ref(),
> +                        &fwctl_dev,
> +                        NovaCoreFwCtlData::new(gpu.get_ref().cmdq()),
> +                    )?
> +                }
> +            },

What happens if a user issues RPCs when the GPU is not in vGPU mode? We sho=
uld
not register the fwctl class device when the GPU is not in vGPU mode.

Thanks,
Danilo
