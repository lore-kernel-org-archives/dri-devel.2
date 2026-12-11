Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60115606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyprLuym
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3FAC10E45D;
	Fri, 11 Dec 2026 21:59:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDE9F10EEF5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:59:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7BC1B42CE8;
 Fri, 11 Dec 2026 21:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE7C1F01562;
 Fri, 11 Dec 2026 21:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797026369;
 bh=Ux+B6u/J/RWKFZN1/UcFmO1b4U9z6yA7gn6ekf7vptQ=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=nyprLuymJG5ETwbjABkkaC6AJ7gvIDh0ezOLcMnaNQ/JcopVwhRPy0j6Rx9HYBdF2
 +t2blWq95x1vMfHK0GaEUNyxoEFEZ4+HiMHI9y0uvffMKjqI6Y9QsHgCwezP4ITeuV
 HZ8oB7NA1t4CLTf0RZB8SEI9VpMr9KAM6mvHkIgjpSHjgnIKn9fZ3pV+kWbwsS4Cbs
 6UgX5/ohKRXMx94b/XkdXj2cQPvP5dB7BpkwYcWOscbmAi0ay57yHUJKMly8ASjr0Z
 OCtuP+Uv6jhhrTEfOAK9/yUhKTvduu5s0F3Q8IF4nzs2sHCZAPx7tG6JHFeQcF+xFo
 747NDQM77CMVw==
Date: Fri, 11 Dec 2026 21:59:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Manish Honap <mhonap@nvidia.com>
Cc: "jgg@ziepe.ca" <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Message-ID: <20261211215921.6187b0d6@jic23-hlaptop>
In-Reply-To: <IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-3-mhonap@nvidia.com>
 <20261208192825.443ecdb4@jic23-hlaptop>
 <IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 09:30:34 +0000
Manish Honap <mhonap@nvidia.com> wrote:

> > -----Original Message-----
> > From: Jonathan Cameron <jic23@kernel.org>
> > Sent: Wednesday, December 9, 2026 12:58 AM
> > To: Manish Honap <mhonap@nvidia.com>
> > Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> > sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.dev;
> > linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> > sig@lists.linaro.org; linux-cxl@vger.kernel.org
> > Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
> > vfio_pci_core_init_dev() fails
> > 
> > External email: Use caution opening links or attachments
> > 
> > 
> > On Sun, 6 Dec 2026 18:08:36 +0530
> > <mhonap@nvidia.com> wrote:
> >   
> > > From: Manish Honap <mhonap@nvidia.com>
> > >
> > > vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> > > it has initialized igate and ioeventfds_lock. vfio_init_device() does
> > > not call .release when .init fails, so the two mutexes are never
> > > destroyed.
> > >
> > > Destroy them before returning the error.
> > >
> > > Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions
> > > by default")  
> > 
> > As with previous, to me not a fix given only helps with very specific type of
> > debugging.
> > 
> > With the tag dropped,
> > 
> > Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>  
> 
> Thanks,
> I will drop the tag in v3.
> 
Hi Manish, small process thing.

Generally don't reply to say you'll adopt a suggested change.
It's nice and polite, but it adds noise to already busy inboxes.
Keep that info for the change log of v3.

(I send this message about once a week on average!)

Jonathan
