Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85285606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED27010E02D;
	Tue,  8 Dec 2026 17:27:16 +0000 (UTC)
X-Greylist: delayed 425 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 17:27:11 UTC
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com
 [67.231.145.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EE5010E02D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 17:27:11 +0000 (UTC)
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
 by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjfFJ2143768
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 09:20:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 pps82601-s2048-2026-q3; bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/
 1TtrCs=; b=Mm94Pd7ZVnTuVLyev1jS9z3JRZNsxYwYLdQS/Ze+a148daQUlz/kb
 CeddURwLPOJC5E6Fu3dpHhkb2llGZ2chWTqWOBioscryCQMF7TycentlGc/iQAU/
 T0f8nKR8lqqCnY2mOsVZ83zKueAR4H8KCx9Uf+C5VW5Of8ZFGvSg+puTYpof3kDM
 UEFdL0KsBP5I6s9gYzmhr1cIhHr6xAZAfuuDWSGXH1ry1z7Qif3EXvtXzBmW6u9s
 XHJgJEkNZ8zAYrMOyQgK5EDHnWwY3h8EhYXFjljHCr8Kjtp7tSX4fia7Dmvlcb63
 JbIF9K13ydjeIhm1KzDBXm//5DXCUwzXQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcet2jpne-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 09:20:06 -0800 (PST)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-86287b38a31so128122a34.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 09:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750405; cv=none;
 d=google.com; s=arc-20260327;
 b=SaVTtNxVPHNQ3iWlJp8ZsZDu3CQMUqLHheV0ZJiuTcjgv4kZdGGqPP8YvMNQwIbr7e
 Cs8QIvmX0Mg+Yk62rJqhCejXCJGsCH/Q6ihwWcmvnF4KLQtphdLTbp5FIuv2iEOiJusW
 kL5u1pP/MoDM6H4Up+dSN+Ywej6EC08XsT3Cfsziv6gJFihBKue5uMiBOUQnvRgrVGJK
 TKAInUf6uVXW/OjW6rgAya6hFT9o/A9YQFKbDp2BsJZOJlUKyiFpXDik41KrHtrgMtTp
 GjXIhy+66dCwkVdaX+X1lhNWU5cXPMH4vA7UAyanGaZEjeVv7hDG5xG6EW6qlG05fhVf
 sXaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version;
 bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
 fh=0yPCIDyebCt0isl+AUHKGbs0/LjGIQb6ZOLTJz13jlU=;
 b=Q/490D8j9ag7UWJ/b7y+FHn1iQDWL/ffZI9CY3jQLeFik+K6KCNvIu3orh3CkPnrO0
 0iwF9rDMAvs5ocoeqcYLqEz33NMRoGaIhGpvyWD+8sNn+jRoHARV1x2+j+ZExs59NkfK
 9ZMEGctsEHoriB96sYSW3tKDmnQRS+QQbACjS9Tf4S6wSdeXN8kJ2r8aPqxm0ORsxEPG
 m4vvGQF7tY2VyKH8YTvOoPPHAFl0jEIk+n/1r0TfxpGZSw6Nti53B0E7K//pRgwIw8Ri
 ZkyMvJvdbEQwmwvbvBF7hVJJnH3ziFe1e7BTA1LngxXGf8mLdlMm93U36Kmmdhh5Chr+
 UvXg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796750405; x=1797355205;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
 b=yDspBovqWzacY2Nm8bjP3Jq78ECNdJWBgLnbsHlNjYL2wf0oeedTbey9UBiejJ+AmK
 6dIy6ZgSRWk/J5Cu6Xmk9aSl0J6pMqk4K6xEKeHbPYioIYdYvAxlfMTFELHusT6VsBdK
 TTuqTwzNAj0M0ce9zITF0ODpYZ0sBCTi/y3JArisK6Z3bwa96gYF9zXbI9xOaqu0bjj0
 NssYiabwOxygxZc8Q7UiqHuhFES23j7qeFHEgwa5gyQMLL6jhzhgpLGHb27AVMolnF63
 rVs+jausXlqAKe0Or+Pg9TL3XHrEDGat7tzFq8Hdi6oGWUoi6HtHtX70q1sY1wOOpebx
 itIg==
X-Forwarded-Encrypted: i=1;
 AL+hErHixbU9SgCLR1QxzBSrBJRzlyMNVHPxdzJIeWPYyop3wDrC1w2YdIZmhjCcjFGiCVJVD8id4hTjfAk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+A9MMxMMkgV9UMpUwwQQZGHaJ278NAi2AJ82uvdLnLeAMcezFc
 Ow1E1IgTvlR46w9h1grO7DIL0cLykslXc/IHL3cN0pYyL7LDOvQ6gZ/lDobBRfXbdMDGjj7uhlC
 AoG6JEEDIvM4N+USOuSWpJZM/sv0StPKWjeEtdJ/OmwNUXLjnBgk4qhHi1OAUamUR/nOAcWuLD2
 aAWML5+jWekXWIWDXAMPUtUOJIm4hAs1p0pWttAJ9yjgw=
X-Gm-Gg: AZFdTZdVqYtg5LrOtKf8o2HAIchxWz/ymc+/8/fvmzA/7kRtiZM14gcyq/je08XqiBJ
 fS4W+/j8OGnRNfBVBmNIfawU62aHEKhrzXjTBVsXwrlhcdyNOO+gsTm5KFGMuaITlzLYGxVkbBI
 dRJlzFqmk3vHAL25R8SKyWOOyjBWSGhzlyUWZDMS8bSgceGVz+CHwrPCQ1Lro=
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id
 46e09a7af769-8643bed59a1mr52857a34.0.1796750405154; 
 Tue, 08 Dec 2026 09:20:05 -0800 (PST)
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id
 46e09a7af769-8643bed59a1mr52828a34.0.1796750404581; Tue, 08 Dec 2026 09:20:04
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260731211601.3033906-1-zhipingz@meta.com>
 <20260731211601.3033906-6-zhipingz@meta.com>
 <f4ff7ced-63b6-42e6-8e01-9f01d2e59843@huawei.com>
 <CAH3zFs24esHCGA=wPrkiH8oKQCv7SnOwcBbkMxrOEvOVtwstYg@mail.gmail.com>
 <20260924233058.GA163130@ziepe.ca>
 <CAH3zFs2rhg6-b-pVDps1V8LsM4Dn48t4J4LFVyKOZtT4axdY=Q@mail.gmail.com>
 <20260928172939.GK163130@ziepe.ca>
 <CAH3zFs1mCujYjB=5ywo+huAjPJZQoe9u7NM4evNRYr5_ZQbcXQ@mail.gmail.com>
 <20260930121349.GD3401365@unreal>
 <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
In-Reply-To: <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
From: Zhiping Zhang <zhipingz@meta.com>
Date: Tue, 8 Dec 2026 09:19:53 -0800
X-Gm-Features: Aa3M54oZ8y4UBkcvoqGkgChUA5yCQbOcJSG-d8UBIzGPQ6T4TwsCwtdU5NF5hrY
Message-ID: <CAH3zFs23ZR4_1DMkzZYDpdTgehG8JKNrPV2uNgBECR7yq=DhbA@mail.gmail.com>
Subject: Re: [PATCH v13 5/5] RDMA/mlx5: get tph for p2p access when
 registering dma-buf mr
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, fengchengwen <fengchengwen@huawei.com>,
 Michael Guralnik <michaelgur@nvidia.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian Konig <christian.koenig@amd.com>,
 Alex Williamson <alex@shazbot.org>,
 Bjorn Helgaas <bhelgaas@google.com>, kvm@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-pci@vger.kernel.org,
 dri-devel@lists.freedesktop.org, Alistair Popple <apopple@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: QCBxyjJgrr-eJQdc99SU8kvgV2W-7Uhj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX7kTDkF3ST2Cf
 2eaOCzAqIGOvrK6bupVfxx+eszxqZXW1B6LQ+PeHFgg2ybkZhXLoNDahmomdq8p+Kr5Xg+byHqv
 6nYCvv9ujcK6W+dm58tr3Qv124zJ8Yk=
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b183c46 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=VabnemYjAAAA:8 a=9jRdOu3wAAAA:8
 a=Dtomo983SWIi2ZQXzWIA:9 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
 a=gKebqoRLp9LExxC7YDUY:22 a=ZE6KLimJVUuLrTuGpvhn:22
X-Proofpoint-GUID: QCBxyjJgrr-eJQdc99SU8kvgV2W-7Uhj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXyi+RJUVu5iCt
 ej6zjLziMfN8YjFhaB4RKwtyKQk+4bjuhRq++0KOURB1sgwMuYhhmbM15HbCYKSS8jcwiXf2pJT
 bDJx+DtLiGEmhbCSTXWUYhqALa50pvlgSLyGnJBEGTI+dLg6F77cfVPdoEaHprXahSwT/tCRkAv
 fbliI8f+uMQZ/uTazLwlGkmmJSHnDqfUqv/CQXPiaEARQy7QCyO3AWCAIbiB3lXZIimdfdIskdj
 dW2CWmHSHRrf49SG/sxAl283BqW4W1SSGmJMwMLfE1vFJDDPxKlR7B2sHjSt4Gx+gq8eQwRiw6O
 IWR4zvNiBE4qSQf7GFpg7tR46+OIDUJ5nzJkX0enbF/G4IacwW6idkd7fA54RkWiJovkhE/HAxD
 vTGL1BopEZ0BkLVRDYaPd16OzYKKd1mH2zNXCf+5NfYWBlw5ipQ+C5OYoC8dFVZaCzm8cTWwRgX
 lw4mks5Y9EWrHERUmzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A quick update: I=E2=80=99ve implemented and locally tested a v14 prototype
that moves TPH selection to map time and checks the actual mapping=E2=80=99s
direct-P2P eligibility. I=E2=80=99m following Alistair=E2=80=99s latest RFC=
 before
finalizing the integration:
https://lore.kernel.org/dri-devel/20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0=
-b672717c7fc9@nvidia.com/

The mapping interface is still evolving, so I=E2=80=99m holding off posting
v14 until I can adapt and retest it.

Thanks,
Zhiping

On Mon, Oct 5, 2026 at 2:33=E2=80=AFPM Zhiping Zhang <zhipingz@meta.com> wr=
ote:
>
> Hi Leon,
>
> Sure, I'm happy to explain the TPH side. I see you've set the dma-buf
> patches aside for now, so I'll just put the requirement on record
> rather than ask for a particular API.
>
> On the mlx5 ODP path the mkey must exist before the first dma-buf
> mapping, and its ST index and PH are fixed at creation. It's the same
> ordering problem you have with ATS. At that point mlx5 needs the ST/PH
> tuple and an answer to Jason's question, whether its traffic to the
> buffer is routed directly (PCI_P2PDMA_MAP_BUS_ADDR) rather than
> through the host bridge. What mlx5 needs there is the answer, not the
> exporter's p2pdma_provider. Wherever the route gets computed is fine,
> as long as the result comes back for mlx5's own attachment.
>
> In my earlier reply to Jason I said a later attach doesn't change an
> existing importer's route. Christian pointed out in the patch 16
> thread that it can, because the exporter only commits the access path
> when the mapping is created. I was wrong there. The mlx5 patch
> re-queries the ST/PH under dmabuf->resv after each
> ib_umem_dmabuf_map_pages() and fails the fault if it changed; with
> vfio-pci the tuple only changes if the device owner sets a new one.
> The route check belongs in the same two places, which I think is close
> to what Thomas suggested.
>
> Alistair, adding you for visibility since you're picking up the
> mapping-type work after LPC. mlx5 TPH would be the second user of
> whatever lands there. I'm happy to help: I can implement the TPH side
> on top of it and test on a CX-8 and a peer endpoint behind a PCIe
> switch, including analyzer captures of the TLPs, or I can take on a
> piece of the work if that's useful.
>
> Thanks,
> Zhiping
>
> On Wed, Sep 30, 2026 at 5:13=E2=80=AFAM Leon Romanovsky <leon@kernel.org>=
 wrote:
> >
> > > >
> > On Mon, Sep 28, 2026 at 02:47:46PM -0700, Zhiping Zhang wrote:
> > > On Mon, Sep 28, 2026 at 10:30=E2=80=AFAM Jason Gunthorpe <jgg@ziepe.c=
a> wrote:
> > > >
> > > > >
> > > > On Thu, Sep 24, 2026 at 11:17:57PM -0700, Zhiping Zhang wrote:
> > > > > On Thu, Sep 24, 2026 at 4:31=E2=80=AFPM Jason Gunthorpe <jgg@ziep=
e.ca> wrote:
> > > > > >
> > > > > > >
> > > > > > On Wed, Sep 23, 2026 at 11:24:56PM -0700, Zhiping Zhang wrote:
> > > > > > > I don't think this belongs in the importer. Every in-tree dma=
-buf
> > > > > > > caller of pci_p2pdma_distance() is the exporter, in its .atta=
ch,
> > > > > > > clearing attach->peer2peer -- amdgpu_dma_buf.c, xe_dma_buf.c,
> > > > > > > habanalabs memory.c. There is no importer-side caller.
> > > > > >
> > > > > > Right, and they shouldn't be doing that, but it still has to be
> > > > > > checked that the st is going directly to the peer device not th=
e host
> > > > > > bridge. Not using the distance, but by the PCI_P2PDMA_MAP_BUS_A=
DDR
> > > > > > indication.
> > > > > >
> > > > > > I fear you will need some of Leon's series to make that happen.
> > > > > >
> > > > > > So probably the proposed change to dmabuf ops is far too simple.
> > > > > >
> > > > > > Jason
> > > > >
> > > > > Hi Jason,
> > > > >
> > > > > Thanks for the comments.
> > > > >
> > > > > Agreed -- the tag should not be handed out unless the routing is
> > > > > PCI_P2PDMA_MAP_BUS_ADDR. That can be enforced conservatively on 7=
.3
> > > > > with two changes. I can fold both into patch 4.
> > > > > ```
> > > > > In drivers/pci/p2pdma.c, make pci_p2pdma_map_type() callable from
> > > > > tristate VFIO_PCI_CORE:
> > > > >
> > > > >     EXPORT_SYMBOL_GPL(pci_p2pdma_map_type);
> > > >
> > > > No, that's been rejected several times already.
> > > >
> > > > > and in drivers/vfio/pci/vfio_pci_dmabuf.c,
> > > > > vfio_pci_dma_buf_get_pci_tph() gains:
> > > > >
> > > > >     struct dma_buf_attachment *attach;
> > > > >
> > > > >     if (list_empty(&dmabuf->attachments))
> > > > >         return -EOPNOTSUPP;
> > > > >
> > > > >     list_for_each_entry(attach, &dmabuf->attachments, node)
> > > > >         if (pci_p2pdma_map_type(priv->provider, attach->dev) !=3D
> > > > >             PCI_P2PDMA_MAP_BUS_ADDR)
> > > > >                 return -EOPNOTSUPP;
> > > > > ```
> > > >
> > > > Also no, this has to be done via PCI_P2PDMA_MAP_BUS_ADDR which also
> > > > enforces putting the determination in the right place in the code
> > > > flow..
> > > >
> > > > > Two properties are worth stating explicitly:
> > > >
> > > > Ah! AI!
> > > >
> > > > Jason
> > >
> > > Thanks Jason, I see what you meant by Leon's series now:
> > >   https://lore.kernel.org/all/20260928-fix-p2p-acs-v4-0-v8-0-404453b9=
c435@nvidia.com/
> > >
> > > Looking at v8, it seems patches 1-4 can stay functionally unchanged,
> > > while patch 5 uses dma_buf_p2pdma_map_type() on its own attachment for
> > > both the initial TPH query and revalidation. Is that what you expect?
> > >
> > > If so, would you prefer that I wait for Leon's series and rebase the
> > > whole stack on it, or split the series so patches 1-4 can land first
> > > and patch 5 follows after Leon's series?
> >
> > I would like you to join me there and explain to Christian why the
> > importer needs access to the exporter's internals.
> >
> > You are already second user for the same functionally.
> >
> > Thanks
> >
> > >
> > > Thanks,
> > > Zhiping
