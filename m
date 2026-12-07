Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5068606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNReJNCL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B04210F38D;
	Mon,  7 Dec 2026 13:55:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 684F310F32C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:55:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E090762162;
 Mon,  7 Dec 2026 13:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE601F00936;
 Mon,  7 Dec 2026 13:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796651745;
 bh=gg+61byOmwJ+SjdXGL53bJhIpr0WfHrg0sP5NpwMRXI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TNReJNCLWk5DTTPfGPl55CSaOJRBc7FwGQ4podJpbgbs408Z2lrfPflGv90Ktrr66
 8Nfoe47zOKMAUoYTtgRsfQAH45AAhwKWUKxr0xBT58OEDNZKaGD8fNu9E2BuYv2MnX
 j9xLCaQkhy7mqPobRPUuSvxmtiNGQBJTK9SDDFJW2AalwH2tFHDBSTqr9s5uIbSnkw
 PeM7BAdba2g19P8EeJMJzj/ej+kxzF+0UKsPjTzKEu2UOCVFNLDK7X6STkrWIrPGcS
 X5REDWyJPUysaIcWJPG/Y0hcGjLVox1H8SYXN/uVCoTzTU4mjZHH8P71z78zs+8d8d
 zRKFExvbm+HJw==
Message-ID: <sashiko-outbox-254181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpu: nova-core: gpu: return None for GB10x PCI config
 mirror range
To: "Eliot Courtney" <ecourtney@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Alexandre Courbot" <acourbot@nvidia.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
References: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:55:44 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: missing Fixes trailer for GB10x PCI config
  mirror fix
--

commit cea97fc4a7d69b2360836376292ab1f87d0f1540
Author: Eliot Courtney <ecourtney@nvidia.com>

> gpu: nova-core: gpu: return None for GB10x PCI config mirror range
>
> GB10x do not use the PCI config mirror range. So, make
> `pci_config_mirror_range()` return `Option<Range<u32>>`, add a `gb100`
> GPU HAL returning `None`, and map that to a 0 base and size.
>
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

[Severity: Low]
This fixes GB10x sending the GH100 PCI config mirror range to GSP-RM.
Should this include:

  Fixes: ee9414e6055b ("gpu: nova-core: Hopper/Blackwell: new location for =
PCI config mirror")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-gb-pci-v1-=
1-c7b7a8891002@nvidia.com?part=3D1
