Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33C0606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxOirwuv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E5C710EA55;
	Mon,  7 Dec 2026 14:38:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CEF210EA55;
 Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45CC34444C;
 Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE07A1F00A15;
 Mon,  7 Dec 2026 14:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796654306;
 bh=Hn/q3fKozSeB4vhfD/ULtMDGLpELrtRGCghlh/QcNm4=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=gxOirwuvHXUsA1X4de2Vnxk/W+Lat5gF6Z/kJj2v99GnZ702Aiyyqy0v6V9Bf7KPc
 lL7KMR5cu3LzSBjkIHyuI1xqpEGSwjWL+uelFZXOnMpSLKdUz/izQHX/JmzKgtV5wW
 IAXLer+8Dh0KyxMYvPdiIrENee2IfchFb04Dp4sbsPXcc7ZUfhvfasE847cukwlrAs
 QWB3l+EqezZKDAJLGvu/m+A19LCrj0EzrpfucqK10w9pAR80zXSwE1L4LjzIbmw7Iq
 MCHGTXIleQkrCPzupy00JmZ8ITc1tllX9DJK6gEyouOCl9BS8ZsmEhYl3lgQYcqEe2
 hb90K7zyE3EIw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 15:38:23 +0100
Message-Id: <DNEKSOK3PYZ4.CA4J2RBOITGL@kernel.org>
Subject: Re: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
Cc: <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>, "Alexandre
 Courbot" <acourbot@nvidia.com>, <dri-devel@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>, <nova-gpu@lists.linux.dev>
To: "John Hubbard" <jhubbard@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
 <286ba5e4-6358-44b6-92a7-63f08bbf8184@nvidia.com>
In-Reply-To: <286ba5e4-6358-44b6-92a7-63f08bbf8184@nvidia.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 6:48 AM CET, John Hubbard wrote:
> Can we please go back to the old days (v4 of this series, to be exact),
> and let NOVA_CORE_BIND_GSP default to "n", with "depends on NOVA_CORE &&
> DRM_NOUVEAU" and the nova-core default set to:

As mentioned in v4, I don't have a strong preference between the two; both =
have
advantages and disadvantages.

For instance, consider that eventually nova-core / nova-drm will be the def=
ault
driver and then DRM_NOUVEAU_BIND_GSP becomes default 'n'.

I think it might even be cleaner this way around, as nova-core won't have a=
n odd
Kconfig bind switch. Of course we could also change the whole Kconfig optio=
n
once Nova becomes the default, but I'd avoid that since it could be confusi=
ng.

The fact that making nova-core take precedence requires setting
DRM_NOUVEAU_BIND_GSP=3Dn intermediately seems like a minor inconvenience, w=
hich is
also only present if DRM_NOUVEAU is enabled in the first place.

> Also, the commit message (and the bind_gsp parameter description) say
> that nova-core.bind_gsp=3D1 alone switches the driver, but we actually
> have to set two boot args, right?
>
>      nouveau.bind_gsp=3D0 nova-core.bind_gsp=3D1

Yes, and I'd love this to be a single switch as well, but that's actually n=
ot
straightforward (and it is the same in v4).

A single module parameter needs an owner accessible to both drivers. Puttin=
g it
in either driver would introduce a dependency between them; otherwise, it n=
eeds
to live in shared code.

nova-core deliberately does not depend on DRM, so putting it there is not a=
n
option. I don't see an obvious existing common component that should own th=
is
policy.

- Danilo
