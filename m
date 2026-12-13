Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977E8606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 19:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECBPN4rx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B59410E7A6;
	Sun, 13 Dec 2026 19:02:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7840A10E7A6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 19:02:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 235DE432AF;
 Sun, 13 Dec 2026 19:02:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76751F00936;
 Sun, 13 Dec 2026 19:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797188536;
 bh=j3xch6mFN5v9o/O4Xf4Uk3tzzYv9zckL5GCaFxSNYx8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ECBPN4rx7erVGQsaxxdXeh9QhVNqvJRvDrtrsmeuAeUPRsqDUFugnhBMbKSebvQU2
 0u5+wTVbOq3rt/ujPofJQhqarDHTtl0h7hHctYKJ5DRlyUq9SQ1uqrOqIVmg2nso+D
 ymdIeuwAPWBmiGIJQ2tj0IeBWnKRDMkrPJomgtBucMe5oCmQtnbaPMGXHigG6NTvED
 pWocYPRYZlAMb3nkmAGHnHv/IRTkR/Eq3AOZwK5dMITc+DZQ86LpyBa41IadyAW5MT
 O1lOtfNcN/nKY6Pxbfka8JcblO7/ZSaoSf3EpE+wAGqx3OhyP9MWXvgdVF1hDbUzl2
 PURGvXSaXD42A==
Message-ID: <sashiko-outbox-267154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261213185557.4160807-3-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-3-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 19:02:15 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio/pci: missing Fixes trailer for vfio_pci_core_init_dev() fix
--

commit c42a24b1e1423cd7232e50f763bf6ebe74d8b56d
Author: Manish Honap <mhonap@nvidia.com>

> vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
>
> vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> it has initialized igate and ioeventfds_lock. vfio_init_device() does
> not call .release when .init fails, so the two mutexes are never
> destroyed.
>
> Destroy them before returning the error. vfio_pci_core_init_dev() will
> also decode the MSI-X table and leave through the same label when that
> fails.
>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>

[Severity: Low]
This fixes an error path introduced when pcim_p2pdma_init() was added to
vfio_pci_core_init_dev().  Should this include:

  Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions by d=
efault")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213185557.4160=
807-1-mhonap@nvidia.com?part=3D2
