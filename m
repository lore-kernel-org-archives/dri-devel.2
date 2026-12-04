Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E24E606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw3Q4OqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B990910E457;
	Fri,  4 Dec 2026 04:29:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2BDA10E457
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:29:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1C00661CE9;
 Fri,  4 Dec 2026 04:29:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DD01F000C2;
 Fri,  4 Dec 2026 04:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796358557;
 bh=+3MGdrCbJoGxz/3nYctQhx5G4An3rPZ5L8c6eezaPQg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Sw3Q4OqBzuV1Y0luPsWLXDZauG2uA7WzUJklIrmFlVpxIaxCOSzJ7ZP1MYUa/Vy/8
 U9588zidscTPdJ7hdoBjQQLG36IMdjiQ6WaaX41ZWjJeoutgXwtA4VULXzdKAml3b2
 30kOsJ1uRN7RjMaEt7xls+j0C5HpKUyT26GjUSQWK8iU9C+cLhFlt5Mh3zjauj6pxO
 v4i/2XcwfklLJQCVZj4BG6hgETSDcqxT+t/RqBw8zo5UtAE2URx4ViYW2quFIdLmDx
 I3KhrO6Xe/Km6Qgz/5oBCjHDGwwIKCgr2cXgnQcQmz6/VP3+GZtGC+wPFLE9g60Ol5
 h0af2QpQj3UZg==
Message-ID: <sashiko-outbox-249089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] gpu: nova-core: gsp: cmdq: consume elements of
 unknown NVDM type
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>,
 "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 04:29:16 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nova-core: missing Fixes trailer referencing commit 3662e69cb0da
--

commit 721b27f79b9d3a1c4be62e37849784c6f0c7761f
Author: Alexandre Courbot <acourbot@nvidia.com>

> gpu: nova-core: gsp: cmdq: consume elements of unknown NVDM type
>
> An element whose framing is valid but whose NVDM type is neither RPC nor
> GMC currently fails the receive with EIO and stays at the head of the
> queue, which stalls it for good.
>
> Its length is known, so log it and move past it instead, as OpenRM does.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

[Severity: Low]
This fixes a queue stall on unsupported NVDM types introduced when
switching to the r000 GSP firmware.  Should this include:

  Fixes: 3662e69cb0da ("gpu: nova-core: switch to the r000 GSP firmware")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-r000-follo=
wups-v1-0-17164ae87e31@nvidia.com?part=3D4
