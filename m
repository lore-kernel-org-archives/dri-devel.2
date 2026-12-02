Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7341606A686
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 00:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfjDaBks
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D050F10EB2B;
	Wed,  2 Dec 2026 00:47:48 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44DB610EB07
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 00:47:43 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-53634b8328eso117057861cf.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 16:47:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172462; cv=none;
 d=google.com; s=arc-20260327;
 b=NiKWm2KhXxi2aPYJfuaFdF1cC7POWMEyvpKpfivtmNIG2e3iViKSP9fy+QCqnPGjIp
 08RJyzqYeixOTXOYlL4K3ciDbBMMFNoFcWJNJxfTVIDiu5K9JQ6fWyfK/LEQS2sO3Dnt
 I8H4avDScqrHpJst/xhgzJk171NNw94R94Q5QQGdz+HQKQ/yrtaAHcVVe5eyRYivzoyC
 x9ewFnhesoBpSifLeb9YPfwypDM6lSCWd15X5cTT3MZBwPoLB7CZDKpf/wbDRA8oYsxz
 SRSHub8sfYos1G0IeCCDBVLFxoaZEo45GSCEpALmxLBrK28VBSL4HgYHBJkFwVlMiRrI
 LL5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
 fh=MCFg9GxLFdTE2XgIvUVjVueBr3S1aDSS/WNe68erGwE=;
 b=fHfy1WMEVnM900gHtB4J8+qVlKbAz76mv72ptw8YFc9FlCNUtOAkw1z1u3Kp2KTSpn
 kM+8rNfUJLkyGBji04rvemnZ8MkLqTruQJdp2PafAGH/X15LeCuKFSmcMFzcRAMIFfI3
 AIVVs5daW2a93QIgz9NXK6ibOvqW1e1GO6xjqa28HUh8uXrnsX00Eiq/uDoMnduvtqnO
 9IUz2J9pAC+splQWO25rbtgPdsVvK8WAKH+bH+YzQO3kfFXpnHobYqsrwi+OF4D7aLxV
 bKq6eAt6bY7q5/oZ/sUfsQgWsyGptQd3MdM6x4rXtoTCaky9wTPH0TvgpMJJRNOFpiG1
 2cyQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796172462; x=1796777262; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
 b=CfjDaBks1ihOFjUcemVcgNcmRZ0zHYnVa97IXdLvOI+NTJPbTEVM3jns8fyOkvWBjM
 2xUz4TmaqcJruMb9VGM6lZGGqEkrKyjj8DHo9TFk2HuprsGTMTsRj+VKyE+Y7cSZN8fi
 Yy96KsZE2425wMDzmj6BoDBZCJap63AADb75H5Zdzfq3nfgXSJLR59m9MP2WZBMmE/Yj
 HlA0yAfVTzj7XxnhovVanieDElKJ8d2pGF6h3mMjcPm23AD3KpJSHx3eJ4nkXWKpADl0
 dTVeO8EdKoz31DV+NcMbsoOmqtzL7Cn7Rcm2h/etdZZcRjTpxXcmg7Ib/CblA9o6aEIc
 nC8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796172462; x=1796777262;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
 b=WZt58QEysBQZqeESrrgVLhX4S7pN0+EN/fUVkYkvU/SYRBmn9HZuBubJKSP8e02j/S
 Ds31hFnUcpw7vqBO2IXRMc/p6rRYA8iU0z2YZvUHUDGt2iwPrBoaAwq669rmlmxUidZl
 RSnSysfKRbr3nxp09WCwrugOGedcTlZPYWB4UPxtONtTclg5MRshRhxF9qeobvLMpeZ7
 aWQJLsmwrGm61Sc86UhiKbotZvuNaTPPzz2KW8tG+D1KnNyAzDzzR6NspGgeDuSgSErL
 XI39ovt57mJ4DDTYGOHf5MkcuhM+Ap4AMmEf2nRqSYhUWn6YglbqmZIXK1bwcQghTxzK
 tU5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG+VKQhhkh7UwMccYv5LVRUyM5Igc+TUrGl0gEocpfV9zoYW+6KFNbZYaJwyagExA6aDGEW/iZdsEg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9HUuzfZQS4y3yjAkFEPqqX8Pj1+yajzc/5A79/55Ya/cZRegqo
 UsGe7Hm2QmqGcqriKpag8f9ZcLctN4tsGTsUMKW4Qkga2WfDAPKPBKZrykyLIslneHTrDSFK1DN
 +9ofSUCv4IQRiKsKoxk3bKzdCKtx7dcU=
X-Gm-Gg: AZFdTZf+UtrrOSS3jvCU2DqnTuTosRFFDKDPsut7S9xxz6kN6HNnw3wdUBTtlYv2wVe
 TY8LqBGBjHFTTnayw2rzWKFiQebhQQ7Vh9Kl2ABn22erhjL2F1K+Gx2aCfbbC3SIcyr1N8SonLe
 CXefQzZbHcJSSYBSPJM5JC7sd2jb4gCxLCBjr7VV6ZcjM6JIA3pt5TB/E//ZGQWSaTix01b42iv
 VNOuvFfGWGfAKW7CUKPsETjzJr8U4GzHkfWysvMSiLUiqBFDzaAYGcCEAZIENw9eQQcd9vnHntl
 RpAXSTMiR/zLsvxNvkvlFqKA7cHcoDtZQizrTjEyhzosVUwmNDDVBmALtZmV8zyjYAc2h9pmB+S
 nYTnDzqRTHL118Dj5Z6SZgbcF9rEe0J2O5KjFJLwgJ3ce2fC703IcTxqSETPv3kNvAIx5eKVisV
 Awxg76lZddBjORegJxBhV93w==
X-Received: by 2002:ac8:6906:0:b0:551:53f5:7e4f with SMTP id
 d75a77b69052e-55d76a269eamr645222151cf.22.1796172462067; Tue, 01 Dec 2026
 16:47:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 10:47:28 +1000
X-Gm-Features: Aa3M54qmUPEoBGH-IsZUx4oBESfv_rPJJ2QJl1jfdsOqORh1OzgdLVC_fx7cFcA
Message-ID: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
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
Content-Transfer-Encoding: quoted-printable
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

On Tue, 1 Dec 2026 at 23:25, Christian K=C3=B6nig <christian.koenig@amd.com=
> wrote:
>
> On 12/1/26 10:33, Alistair Popple wrote:
> > On 2026-12-01 at 19:11 +1100, Christian K=C3=B6nig <christian.koenig@am=
d.com> wrote...
> >> On 12/1/26 08:13, Alistair Popple wrote:
> >>> On 2026-12-01 at 15:05 +1100, Dave Airlie <airlied@gmail.com> wrote..=
.
> >>>>> The problem is I can't figure out how to build that low level API.
> >>
> >> Seconded.
> >>
> >> I can give you quite a bunch of requirements based on what the high le=
vel DMA-buf API and uAPI has on functionality and based on what I have seen=
 on use cases in the wild.
> >
> > I think a bunch of requirements would be helpful, because they've kind =
of been
> > scattered across threads at this point and I concluded it was kind of i=
mpossible
> > to build given the constraints.
> >
> > In particular the one thing that PCIe P2P, IOMMUFD, KVM, etc. all need =
is the
> > physical address. That is the vendor agnostic thing below but providing=
 that has
> > been consistently NACKed and I can't see how you can make any low level=
 API work
> > without having the physical address.
>
> Yeah good point, let's start with that one. There are multiple problems w=
ith using physical addresses.
>
> First of all a physical address is only what the CPU can see, but there a=
re a lot of use cases where you need to access resources the CPU can't reac=
h. For example hidden device memory or even system memory where the CPU int=
entionally has no address for because of digital rights management reasons =
etc... Taking a look at all the use cases I have seen I would say that DMA-=
buf actually contains more non CPU accessible resources than CPU accessible=
 ones.
>
> Then especially for PCI a physical address is only halve the information =
you need. The importer can also need additional info to stitch together the=
 TLP, like SH, snooping bit, atomic access ops etc....
>
> Then there is the reason that we have seen a tremendous amount of cases w=
here importers abused the physical address and/or struct page pointer which=
 was unfortunately accessible through the SGT. To be honest I can't count t=
he number of CVE entries given to such bugs.
>
> There are some use cases for KVM for example which need physical addresse=
s, but to be honest they look like corner cases.
>
> Ideally even the exporter shouldn't work with physically addresses I thin=
k. For example even when you have a PCI P2P API which fills in your mapping=
 it should work with PCI BAR, offset and length and and not a physical addr=
ess into the BAR.
>
> > I know in the past you've suggested passing all the importer context th=
rough to
> > the exporter, but that is also a complete non-starter. It lets arbitrar=
y drivers
> > implement the mapping wrong and likely get all the life-times, which be=
long to
> > the importer, wrong. So until we can solve that I'm not really seeing m=
uch of
> > way forward here.
>
> WOW, wait a second. With the exception of the old interface which pins th=
ings down the lifetime of the mapping belongs to the exporter and not the i=
mporter!

I think this is clearly where the divide is. I'm with Christian here,
the exporter allocate the resource, then it owns the lifetime of the
resource. In order for it to have complete ownership of the lifetime
of the resource it needs the ability to remove the resource from other
users (i.e. importers). If the exporter wasn't to free some pages, it
should have all the information necessary to do so but traversing a
list of places the object has been imported and a method to forcible
unlink it from that side.

This directly conflicts with Jason's idea that I'm not giving
exporters the importers iommu_domain. I think we have to break this
deadlock to move forward.

I think I'm still with Christian though. I think you need to export a
"dma-buf" with a list of supported both platform and device specific
types that it can be imported into.

Then the importer has to give the exporter the "dma-buf", the type of
import and a set of meta-data about the type so the exporter can
create the mapping and track it, so it can clean it up later no matter
what the importer does. The exporter owns the lifetime of the object
and all things created from it. The exporter then gives back to the
importer a result of per-type meta-data.

for dma-buf the import meta-data is the struct device, the output
meta-data is a mapped sg for  that device.
for PCI P2P, import meta-data might be just the PCI address of the
importer, snooping, atomic access?, maybe we validate it can be
reached, but then we return PCI BAR + offset/length lists.
for iommufd, import meta-data is the iommu_domain, the exporter maps,
and hands back the correct table of addresses
for UALINK, import meta-data is some ualink handle, and the result is
some other ualink handle.

The common theme being the exporter has enough information to always
be able to clean up anything it exported.

If neither side gives on this I think it will continue to be stuck.

Dave.
