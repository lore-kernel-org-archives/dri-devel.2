Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6086D606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAO0uevI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96A0910E167;
	Tue,  1 Dec 2026 04:06:00 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B95B710E188
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-55d30c054dfso109437671cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
 d=google.com; s=arc-20260327;
 b=RR/icVzyGHc8iz06KqDeLjzQl0aRrr9uAN0GRvBRDNNsO0k4YoVPaA5vrBS+1Z9k6b
 aYNrRgnh3S6khFa3O1HnpV+B8cLS3QYyu23B6LdaTx4Gv/71DYw/bAUp+IR5zieCAKe+
 qJAdcVc6BeyPfdUkSn3H1BgfDz7NhlgnnEUL15MtisFUrZWXc1ogJiY25pPKHueHb7tU
 MnaD4dFZ7hrsWfWr1w50RFF9Rs1wu1nEf1X+RWS9OKmKoQP2gZxvEwZOHCtlvJfm4xLm
 sABsrKPj0IxvABXFbJYaCCpoJFRD4GSSmrlKCmfdLXniSRpE08dqJ750nTwxMILZ2vqa
 3IHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 fh=7OyzNSRr9xmgV1Pwkcz3HMdr6Ddi7Odz11cyMfYUHLU=;
 b=J/qCtzdkw0J0rc4fN5Xm+qxGrmd2KsFw2O6L6qR7KbKDwka/AdOpWkMR+6mX3iEAe5
 pxXuQr3pHo76IBUMiGIb/s0nGKGEkRtAC09x54bGw/WCiAydAzVJGl2VGV1MI9vm5ZuI
 37BASi7kaZIGvm2JvErFCRAzAIQ5CfKe4J9pro8f2bnBQGEmQxz75b5j7LNMUsFmCgk9
 M++EgdzUnMCeeki7qE50yDReV4UYRbFb/IUnvq2QH8UxP1erQU+lmRZeWTJjP+O1JFmz
 dpooFd8Cy7EQuBQ0Z8BHkwB7wVbTsME3mDVTMN/QNsDHYOeff0TMZQNIy1ol4fwyKXzr
 T16Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 b=rAO0uevIA31aIltH01e8BGzBrIBcpzUMl1OBBeNPK8vLmO4ugN1Ki+L2IwV53iD0n3
 2P3N3drXlINVYukV+7R6K3Fvd9MY+pLewH5ftSpWRF4B/pnVp9wxggHm4k/8A02/Skr6
 TNqdtq3bauK4R1rV7jUDJU5UF3nn3JQCBZbdZ0QvG4wT/Z1R2lU9UfYRdwkLaoaFY7tq
 eFVU0zE29smv+sJDKkP91aZzI1KBQoN4MRiP9YyKrbDj69U+PpQlCeidxmJXY5Mul86Y
 zZJzRgmo3HmBkNhLijD9cth4z2kKzpJgLykxzu2kqXtLr/OgW6pgEHZsLAx1vwfDHVan
 /wrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097954; x=1796702754;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 b=FhAJ35PTQkE+b6k1Pz/NCP6t7iRVkQ+JZfhF5F+xpmT+4KpiBtWIKRC4o2VVQkbcgW
 TKc+MIOqZ/1/X3XYPNQKlnbdjauF95eJ5PDYt8hVSKXT2ZZl1z/u9uyDVgX0pS7XNkoz
 Hd5idxrzerEEIwulJTSf9kWAy0QQYLDeJLQ/5aAxc8ni/iTE+fuS7NqwWT1pzbFXdwqe
 +UPWp8WyhlTw854ZwhVeO4keY7K28Ei/ZATqFEgmzt6KsYQjPvw8LNKt354c2m3bheo7
 VsJ3IifKh8EjMY7ASQruynXnTxtBm44Rng4OxpdshsCcis7cj2nxgD9fY7ktinBy3rgw
 /Quw==
X-Forwarded-Encrypted: i=1;
 AL+hErFmE9Tsqw+WAQz/S1V8vPHstH6tNgUNtJOtU/uDtyUiHFcoVSw3GzdaqLftEAfpj3z8EnZcTNli6dQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9w6gL7YHb6gPbYr1BLOuQjGR5N5RhsDILmqA3llxY67GrPPWtY
 FYaHASGgukmH4W1QvlUTw1acb9Z7/JphBv9+BHomhWfhPeHmYU0Fy4QDiwPVXYu9rJ4HZ+9p0k9
 OZuKjDnP+WAtTYsCuEmcSELFmLcRpgKg=
X-Gm-Gg: AZFdTZcJPW8m+anwhZfhBubK4fvaLKT3n7JlfA1fQiZeXYDIhpMToK16dROofQHw0Ql
 app7pznpLwAt/EwLxlKuGCUekNpsrmnxhZH+tdNO4jp6panUMBg9QiD7HFjk5cKcBez5u87aia2
 1Ib2KA+OPbks+8ZQcwoAkKGhHtmlZZ7SpxR4cyF1FxdJRw7z4iqMavjkuY9o1tbMhgJH6dA9PqK
 4xH5KUfn/jl1Mh9RMr8YYSb4PzIKbHT3rqAelqnE+2Bhrr39+8JIiaXfE02TdBbX50/AxIU/xbn
 lTf4jzMaF2xtJHgW0vDe5/1ofHGUMSCij/gDTL4zsbYkrsCrL9Yngbl2AW9ucVrKCdRKdvHsVvh
 24BTKHPKjbCULwwYz3WLofZcDRN5pWPkA8qbbRmAEyN3kjzgiN5FGdVSGGkWafe6BExftuA+MrV
 ZzZ09996TbFMo9l5N9SbSQrhQQpjn96zDFyTpuZs6lgL0=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com>
 <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com>
 <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, 
 Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
 Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com,
 jhubbard@nvidia.com, 
 chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
