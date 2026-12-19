Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CC9606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8NmDzct
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9694210E3C2;
	Sat, 19 Dec 2026 12:26:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C08910E3C2;
 Sat, 19 Dec 2026 12:26:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 060BE44F63;
 Sat, 19 Dec 2026 12:26:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AF31F000D9;
 Sat, 19 Dec 2026 12:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797683164;
 bh=HiiCCRMxKMycroU9AIQZOxDCPAHFifwHB5WOF3nffWQ=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=k8NmDzctbWc9YHNuHBhuyy4SvmuSb5fsnYPGTrEJozOt7lbhYqoVlh5zfAhjmPs4a
 EvLhOSt6owKSR+0N+VD7PSS/WLcLR9QXZV4j5ua7/Rh068n3+EpxtdsaIRNu4iEfuC
 nW3sIzijsv90Sfs32/IAASuhdp77U2Xz//vmGDAnVJ6OqZokh1fGVho+mHdT/ThM7y
 3wCr06u1+Em0R9F2ZLLOv+w/bLrO9vr3Vye5W/RdeUSjSU5/4YQncT2isCCokZF4eX
 kRuqg1SN7l3mklUrU/Grb2CnUzYFceULGhTxq6pbXevBj6aT3Ydg9GVW+IFwkPEudB
 UetqnJo/+vplQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 13:26:00 +0100
Message-Id: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Cc: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com"
 <jgg@nvidia.com>, "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>, "acourbot@nvidia.com"
 <acourbot@nvidia.com>, "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>, "aliceryhl@google.com"
 <aliceryhl@google.com>, "lyude.paul@maintainer.cc"
 <lyude.paul@maintainer.cc>, "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev"
 <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org"
 <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
To: "Arthur Rasmusson" <arthur@vgpu.io>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
In-Reply-To: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 19, 2026 at 9:27 AM CET, Arthur Rasmusson wrote:
> I am writing to gather early architectural feedback before preparing a
> patch series to upstream vgsp, a GPL-2.0 pure-C VFIO mediated device
> (mdev) host driver (proposed at drivers/vfio/pci/vgsp/) for GSP-capable
> NVIDIA GPUs (Turing TU10x and newer).

The Nova driver project provides the designated upstream solution for the
hardware and features described above.

As a general rule, the kernel does not accept duplicate efforts upstream [1=
].

Thanks,
Danilo

[1] https://docs.kernel.org/process/3.Early-stage.html#early-discussion
