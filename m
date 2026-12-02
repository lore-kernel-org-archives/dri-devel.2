Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A0D606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqlsuYyq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0672C10E98F;
	Wed,  2 Dec 2026 01:42:07 +0000 (UTC)
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com
 [209.85.219.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE2DA10EA82
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 01:42:00 +0000 (UTC)
Received: by mail-qv1-f51.google.com with SMTP id
 6a1803df08f44-9213922de73so115398596d6.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 17:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175720; cv=none;
 d=google.com; s=arc-20260327;
 b=DWyDxUlgIHSRHv4wiJ6PGW4RftWjv6rkOtuKcBhQSO5TIlBtwcAmoGVqhakA6DVWqv
 YxuUmDN8ZOl+3eJnfrfkT6gF8fF8gWorDTdnGtpEQ7QaihQvNc7n4HuW+yJeySy4moE9
 bpjL+/zuDaSBPOISW76Vi//yW5Hkjm11XDjcuKjKiFDwKjZUHSYqTPh7QVlZxAe1zafp
 SoGQpvkoHMu6U5QKIaaVReSluU9WxTSccasK85xXnE7OEdRK2JrgWRfYE2jl0JH0fD2g
 /ZH7NLJ/lK92jsS260uU0n0vMyH/mIaD3dVvkweNyCvKcEY3iJgRvHAIGv+3phQChIuz
 8oCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
 fh=S23j1oomS/MvrhzGWPjjjzmtdoln7nFzFIEQbepSmBQ=;
 b=swAePk5MVlQTjCw/tpsOsgfPfAsvHmaNe+QLijTHOn63CDJrV5xgBvNd3VSQTHC2ZV
 FaZP1WSA7/2+HoHveb88gCC1szZHZ+YbWlvUIrotMoyiVgWqTvxKBIzmIVLYYSk6RBBa
 M61WpxUXAGIh74B9lHnXQnlCYISeUMXTK05iZSt4IhIGCWs4WuYZI8Z4KWgKgAPUhj4W
 A6z8iSyVxqtuLoAuh3dJTdzrTuel0JgesWlgfgySjh8H/z1eimi0Sna5tG9I9MRL5t4l
 b3l5tpkNP5VsXsF8Cr4EQu3s9BZcJl6Nr/bgPKF1cb9eqQ69fdZbKw0Fn/sbs5DhYj6q
 leTA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796175720; x=1796780520; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
 b=cqlsuYyqYAsyrFikXV5nV3e4aCj1HUmTWxyWcI9cOVmq21zq4Ye5g+qLcAJ2roBbuQ
 1tYPH6k+Ye6krRBLGyfxdabnio0Eh2DpcSqQUjfjJH94y9uvD3E3SPW/sMUfly2X6DdS
 EEaW5fq3/yhJ6YBxH2kIwly345S6APhtR0bMSZPJoiWAMdUr6iYNNIL6NR6U3Ng+iwzH
 YMFlRHF2KJZ3U3NECu0JR4YX0DFCe5RwQfJzYZRxiVFZ2FfCfnwHvqg9cJgZdNolP6Bz
 prCt+5TpONLiFeKJUIBQHZ+cuvWiw2FE3rXffzqYJDVCx9kUuOMeprFRiU9UkP8JY4yl
 kcqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796175720; x=1796780520;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
 b=pnXagWvtMX8snNAePNrwqQFOGo8Vy0etsTzi9o0u56m6xnGOpk/Uyzvqt6SsBzR0Uy
 dvsDuwR5Ii0zVduYHPIJmByASoM9cjwbwACG4xBaQUyGRF8WoiDkFPWjGRAoqdcTWdC5
 TSTBqPC1gP4hNlHgyUqoZoKgaGr+shvY5LEUjzwsUSSbdeRbzGMYFXvU4Iv5AOn2uI1G
 8PIovt0E1/Il7VKAeiOAiY/cb7NNw2dUCPccMu9cmpd+dk2S76VGo3cQnWAbch9qwBWK
 qhgYcOxRiJ4ECpuHT13g2Yd7+YYa13CWdtb3TW/7rW0fREjzApk5UCjLxMhTRTMx6V34
 3aAA==
X-Forwarded-Encrypted: i=1;
 AL+hErF2EwuUJcVrsv76is8quDeppEREzIuZZZy7VKsBTc6Mi6eL1LRH1+v1wcB3ure4TYx0T6cHgZjszT0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z902ETTngzQuj5U5y36KhK+8fxfvut32oJo9VYVuiHIqTVKdDci
 3CF+1AsJgk0wdYu7MtcuQbQypXwdA4hvSBHvuOFjBwtVAqAbW5uhoO62HU3dX2VK6yz4BKphkok
 ++ol14TZeTBgX5rsbuQUobOSEDL21RqE=
X-Gm-Gg: AZFdTZeN+e4tIpwuX/mPy0M+eyXbt0eFFskZbP/CoWey1873S581zellh6/XgICLJvD
 6SGKlKvPk44FvxmKpc9c+Wp2/fvkXMHQHBDnp8sYMaytq8DJg8Eyfsn+ZbgC1XQJ+GLYPruPsFP
 tRH8+erp+h93Dsh7B+h+StCN6vyEHkiRDapllA/vZHH2r/dnHR7FhFpRaLNIEb2EUpGm+qXwsTT
 AODMOdEg+ZmewQtOV/dJ+0kb08VeAmt8Vg9Px2i3w4ZM1IK/JE9waALoUM1nLyYVbDS07qcENKf
 +aO8nAvOs6C6+Z6pB8IeVxI6If+mjov+acBhIkZJL2GOH2LhXyB9hwn5XPTS01cstwWLZkJw1M8
 QIPPiqRj4Kzt4y9DLrZMBpwjTnUe0+RmB9H33N21o/h/iz3SAohFa7G4KI3JRRZb9iTHyqyqi6M
 YPT95Z3x6BhD0z2fKCcHq7OA==
X-Received: by 2002:ad4:5949:0:b0:920:a7c3:669e with SMTP id
 6a1803df08f44-92134af7bdemr721104176d6.37.1796175719727; Tue, 01 Dec 2026
 17:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
In-Reply-To: <20261202013043.GC351887@ziepe.ca>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 11:41:46 +1000
X-Gm-Features: Aa3M54odhkQNsBt0EDBRQFJ7hlBehml-tWvzhsMJ1epnsVBq1GlpzSa54ARCfe8
Message-ID: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
>
> On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
>
> > I think this is clearly where the divide is. I'm with Christian here,
> > the exporter allocate the resource, then it owns the lifetime of the
> > resource. In order for it to have complete ownership of the lifetime
> > of the resource it needs the ability to remove the resource from other
> > users (i.e. importers). If the exporter wasn't to free some pages, it
> > should have all the information necessary to do so but traversing a
> > list of places the object has been imported and a method to forcible
> > unlink it from that side.
>
> If you change iommu mappings without telling the driver you will
> create data corruption as new mappings can fall to places the device
> is still doing DMA.
>
> The driver MUST be involved in any reclaim/move/revoke process and
> DMABUF already has APIs for that. Managing this lifetime is one of the
> main things it does.
>
> I don't like this notion we can trust one side more than the other, it
> isn't like the exporter drivers are amazing clean things either. There
> is a reasonable level of nannying..

This isn't just about trust, it's about lifetime and ownership. If the
exporter owns the resource, the exporter should have all necessary
information to invalidate the resource and give it back to the system.

> Importers are expected to unmap. I think we have to consider any one
> that doesn't to be broken. You can't fix broken with more broken
> things like force DMA unmapping and hoping that there is an iommu,
> then hoping no corruption happens to crash the system.

But we should allow the exporter to tell the imported to invalidate,
wait for a response and then have the exporter free it. What the
importer does in the invalidate is up to it, but the exporter controls
the resource lifetime and any things bound to it. If the importer
fails to invalidate the resource then that is a clear problem. But an
exporter can at least control all the mappings for the resource and
tear them down without leaking things.

>
> I just saw someone in drivers/media do the most insane thing with the
> new DMA API, unbelievable. No matter what we build someone will find a
> creative way to abuse it.
>
> We need to have a 3rd party "Switzerland" if you want to keep this
> direction that limits the exposure of either side to the details.

If I had rust for this I'd be happier, but we don't get a switzerland,
but we should at least be speaking in terms of ownership and lifetime
of resources and what can reasonable be defended against.

>
> > I think I'm still with Christian though. I think you need to export a
> > "dma-buf" with a list of supported both platform and device specific
> > types that it can be imported into.
>
> This was the entire idea behind the mapping type series, it came out
> of Intel asking for support for ualink.
>
> > for dma-buf the import meta-data is the struct device, the output
> > meta-data is a mapped sg for  that device.
> > for PCI P2P, import meta-data might be just the PCI address of the
> > importer, snooping, atomic access?, maybe we validate it can be
> > reached, but then we return PCI BAR + offset/length lists.
>
> No, the output is always a dma_addr_t, the dma api natively supports
> P2P. You have to decorate it in a special flow to make it work.
>
> Also nothing uses PCI BAR + offset/length. If you want to make that
> you can in your own "Switzerland" <shrug> but it is an unnatural
> interface in practice.

Okay maybe on that one we can give in, I do think path + offset/length
lists might make sense for things like NVLINK/UALINK though were there
is more arbitrary path to the resource than just what is CPU visible,
but maybe dma_addr_t can encapsulate that, but for some things it
might still make sense. A lot of this ends up being just "path cookie"
+ offset/length pairs of arbitary address that make sense for that
path.

> Even the P2P permitted placement selection shouldn't be open coded in
> drivers, this is a bit tricky to do well and none of the DRM drivers
> get there.

Because nobody has written the code to do it?

>
> > for iommufd, import meta-data is the iommu_domain, the exporter maps,
> > and hands back the correct table of addresses
>
> FWIW it is a huge pita to make things work like this inside iommufd
> and if it gets messed up then iommufd will explode in a bad way.
> It is so much easier to feed through phys_addr_t since we already have
> this infrastructure.

It's easier, but you don't respect lifetimes then.

> But if that end up being the only thing that we disagree on then fine,
> but no giving it directly to any DRM drivers.

Most likely DRM drivers or any exporter will just want to add it to
the mapping list and call a generic iommu interface to do the work.
The big thing being they can control undoing it later.

Dave.
