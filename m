Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE374606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1ppA8O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C68D10EA7D;
	Mon,  7 Dec 2026 01:07:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0473B10E07D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:07:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B31342AE1;
 Mon,  7 Dec 2026 01:07:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A751F00936;
 Mon,  7 Dec 2026 01:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796605645;
 bh=2RUMuPV8Wr2xb3G8+CWk2ItNTYJCV7w31wbJTLrxo1s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WF1ppA8OBYz/cqhw4JK7UVB+K1qtq88l5OCmdIZLFGqMUXWCbIwPz0F08nRZV0KTZ
 xiwaIi09o/2OFnfK6szwbJYCVpF1XXYqUnGO9FHDKblxIUU8DEFAZe4zEPtzkkmKu5
 aQN3PMLFfs6RrS1wEObmRASh7jUqzB3vTQvNXPX3TaWo7QSnJszsE8YUHiHDpkH+jV
 AHQzJJlGCAPgDInEJB/TdxNZerZKzIERVUgdqCEskEL5t7VQHveVine5RrYhGIiW7z
 OaSovLqgd88+4a0pxUvzqYbc9glTC+Smd0NfhHzfhynj7sLZnaUu//BBf86g+ez8CZ
 f9ztIn8SQoenQ==
Message-ID: <sashiko-outbox-253078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
To: "Dave Airlie" <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>,
 "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev
In-Reply-To: <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:07:24 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nova-core: nova-core.bind_gsp=3D1 alone does not override
  nouveau
--

commit 9122ad4a63db7a762a36d36bfa1698a9d4933125
Author: Dave Airlie <airlied@redhat.com>

nova-core: only bind to GPUs when explicitly requested

This commit adds a bind_gsp module parameter to nova-core so that probe()
returns -ENODEV by default when nouveau is built with
CONFIG_DRM_NOUVEAU_BIND_GSP enabled.

> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/n=
ova_core.rs
> index 84f7778445926..f5481112d49e3 100644
> --- a/drivers/gpu/nova-core/nova_core.rs
> +++ b/drivers/gpu/nova-core/nova_core.rs

[ ... ]

> @@ -97,6 +115,10 @@ fn init(module: &'static kernel::ThisModule) -> impl =
PinInit<Self, Error> {
>              default: false,
>              description: "Keep the GSP-RM log buffers in debugfs after t=
heir GPU is unbound",
>          },
> +        bind_gsp: bool {
> +            default: !cfg!(CONFIG_DRM_NOUVEAU) || !cfg!(CONFIG_DRM_NOUVE=
AU_BIND_GSP),
> +            description: "Bind to GSP-capable GPUs, making nova-core the=
 default NVIDIA driver",
> +        },
>      },
>  }

[Severity: Medium]
Does passing nova-core.bind_gsp=3D1 actually make nova-core the default NVI=
DIA
driver?

In drivers/gpu/drm/nouveau/nouveau_drm.c, nouveau_bind_gsp depends only on
compile-time Kconfig options and does not inspect nova-core.bind_gsp.  With
both drivers built and CONFIG_DRM_NOUVEAU_BIND_GSP=3Dy, booting with
nova-core.bind_gsp=3D1 alone leaves both drivers trying to bind to GSP GPUs.

When both drivers are built-in, drivers/gpu/Makefile links drm/ before
nova-core.o, so nouveau registers first and claims the GPU while nova-core
never binds.  When both are built as modules, they race during PCI
autoloading.

Switching drivers at boot requires setting both parameters (nouveau.bind_gs=
p=3D0
nova-core.bind_gsp=3D1); the bind_gsp parameter description and the commit
message should reflect that bind_gsp only controls nova-core's own binding
and does not disable nouveau.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nova-nouve=
au-gsp-v5-0-44e7c28a72a5@redhat.com?part=3D3
