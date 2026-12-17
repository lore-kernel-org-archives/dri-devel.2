Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958EC60A6F4A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efP41d/g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2879113246;
	Thu, 17 Dec 2026 16:54:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81E5D113244
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:52:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44E5141B38;
 Thu, 17 Dec 2026 16:52:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E032C1F00AF8;
 Thu, 17 Dec 2026 16:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797526377;
 bh=AhvbrQMxSVa9nqNnlbxsxDeN3Nr7djZZx2X2k2Y9oc0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=efP41d/g1hEmJRUvtuh3kyrokUoEHxrfTBYrpHJUGwwaRY/RY/q1q8Fa8QmbQL3TU
 6TE98tegh/CUPXUCua5Hu9d3huv05VHCVuvXV6Ph6zQ6tiiEBEwmQxRCAJCmF4Cu1U
 D+YIT7HikrbFD+uGuodDs0cgJHr7Ucrns77m8jyWEv1nGQS6WNJPJC5BcCryA6+4Vd
 qAu+8XTX7e5XRdFooKtZ9RRUYV1/CFVZPDpHkfeCVNWSAD8nbyKwD4XlKI72Q7mfbm
 YjNkSMdMlo5qz6c2lxd26RhQhGrzlNG/3kmijHTi/sw9/uqyBfwPfMcKhJ9DjXNuJ5
 iqr8g77dcyn7A==
Message-ID: <sashiko-outbox-275703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/14] virtio_pci: support VIRTIO_F_DMB
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, dri-devel@lists.freedesktop.org,
 nvdimm@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-14-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-14-jaspwise@amazon.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:52:56 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio_pci: vp_get_shm_region() does not verify IORESOURCE_MEM
  BAR
--

commit a269ce07ed894048ac211888d6fc7b5bac10666c
Author: Alexander Graf <graf@amazon.com>

virtio_pci: support VIRTIO_F_DMB

This commit enables VIRTIO_F_DMB negotiation for modern virtio-pci devices
with a coherent Device Memory Buffer and implements the get_dmb_shm_id
config operation.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwis=
e@amazon.co.uk/

> diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_p=
ci_modern.c
> index b9a19f504feb3..fdfea71b8a012 100644
> --- a/drivers/virtio/virtio_pci_modern.c
> +++ b/drivers/virtio/virtio_pci_modern.c

[ ... ]

> @@ -384,6 +407,31 @@ static void vp_transport_features(struct virtio_devi=
ce *vdev, u64 features)

[ ... ]

> +	if (IS_ENABLED(CONFIG_VIRTIO_DMB) &&
> +	    (features & BIT_ULL(VIRTIO_F_DMB)) &&
> +	    (features & BIT_ULL(VIRTIO_F_VERSION_1)) &&
> +	    vp_dmb_mem_type_supported(vp_dev))
> +		__virtio_set_bit(vdev, VIRTIO_F_DMB);
>  }

[Severity: High]
Can accepting VIRTIO_F_DMB here allow a malicious or non-conforming device =
to
corrupt host memory by pointing its shared memory capability at an I/O port
BAR?

Neither virtio_pci_find_shm_cap() nor vp_get_shm_region() checks that the B=
AR
has IORESOURCE_MEM set.  If a device exposes an assigned IORESOURCE_IO BAR =
in
VIRTIO_PCI_CAP_SHARED_MEMORY_CFG, vp_get_shm_region() returns its I/O port
base address as region->addr.

Unlike other virtio_get_shm_region() callers, virtio_dmb_init() treats a
request_mem_region() failure as advisory and passes region.addr to memremap=
().
On x86, an I/O port base such as 0x8000 overlaps low System RAM, so memrema=
p()
returns a direct-map pointer that virtio_dmb_op_alloc() zeroes with memset(=
).

Checking (pci_resource_flags(pci_dev, bar) & IORESOURCE_MEM) in
virtio_pci_find_shm_cap() or vp_get_shm_region() would reject I/O BARs befo=
re
they reach virtio_dmb_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D13
