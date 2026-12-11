Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC8D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5ws0L/+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B89F010E918;
	Fri, 11 Dec 2026 08:48:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 602E310E918;
 Fri, 11 Dec 2026 08:48:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2FE0643794;
 Fri, 11 Dec 2026 08:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71301F0092B;
 Fri, 11 Dec 2026 08:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796978882;
 bh=pD+Wqvd4o1FmiCP50RYdv4b0lFNwBG+T66oSdOJvMFE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O5ws0L/+DjeKyiIc1KccWjobtQjohoHaryYD9dIbRstwBSnyJBAhk2A/fzBBmVoZ6
 DaC+SKmKKfkZ5uzF20KO/wJfmOqdKetQvOkSKHNg+8s4+Me+TLWriDNGWdPVSdpoVg
 db9H0E25zSTtqhqUCwLazOZbIOBrSW8fRQvRLl8Nu2KQSX9GsBkSt61+Das30aMBZc
 Ikd4a06tz3qqNho+uBumttgRahMytaEGgJbbizGB+wklm4gutu9NeASuK4SltEd+aM
 8rV4964y7IvxU0R6ytv/A0XDjC2pmywO/pJPlNxqm/iv3XMwYsuVn+MgpgV8qfLjN4
 SYF5T1SJLL78A==
Message-ID: <sashiko-outbox-262907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/17] vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-15-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-15-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:48:01 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio/pci: unused struct dma_buf_attachment forward declaration
--

commit 1b934be428107a66e0a23b68f800af2c48c0df15
Author: Alistair Popple <apopple@nvidia.com>

vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()

This commit removes the private vfio_pci_dma_buf_iommufd_map() interface
and its declaration now that iommufd maps VFIO DMA-buf ranges through
dma_buf_map_shared_buf().

> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 2f3fa2787737a..f5e9c1dff152e 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -256,9 +256,6 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *=
vdev, unsigned int bar)
>  	return vdev->barmap[bar];
>  }
> =20
> -int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
> -				 struct phys_vec *phys);

[Severity: Low]
Can the forward declaration of struct dma_buf_attachment in
include/linux/vfio_pci_core.h also be removed?  Commit 96ce2aeb15bd
("vfio/pci: Add vfio_pci_dma_buf_iommufd_map()") added it solely for this
prototype, and nothing else in the header references it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D15
