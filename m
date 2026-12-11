Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C970606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyU4cQ0T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B72FF10E204;
	Fri, 11 Dec 2026 22:46:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C62410E204
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:46:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 34BBB61CE0;
 Fri, 11 Dec 2026 22:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40EE51F01563;
 Fri, 11 Dec 2026 22:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797029160;
 bh=8w0ItNCut+EeJeKTjXCYnRKLfBI5oeaSHlmYg2o7q+s=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=UyU4cQ0T1po6PMp+IA6XVfFDM5HgXBVvdt0svdW46daXFBUU03pOwQumJz1/QEXna
 dAsnhwXlWjL2fDyiFhFvAjWpsy3y/M2SoxH48yZdJq3lCsV8ofta2oNtpY9oa+0lr1
 F/ku+SugfHhOdWf1ft4ygC2uTC9p9CJEigWH0aTlik7KDUC1rPLoyOK/93UUEo5xJI
 O/307WmEYLPRmW4qnnEbWOZHavUgc9r2sCPy42bwTSP3YQ2JhO8hTAsFfxAKQX1az6
 bQmNzw3K9CHS7xEOlVDa3qVhVwe/lBooCPXemwd50a1MSg2cr0CoG1QG4Rv4Xp0CRV
 YDqTK+rLaqusg==
Date: Fri, 11 Dec 2026 22:45:54 +0000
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
Message-ID: <20261211224554.6819bee6@jic23-hlaptop>
In-Reply-To: <20261211215921.6187b0d6@jic23-hlaptop>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-3-mhonap@nvidia.com>
 <20261208192825.443ecdb4@jic23-hlaptop>
 <IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
 <20261211215921.6187b0d6@jic23-hlaptop>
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

On Fri, 11 Dec 2026 21:59:21 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Fri, 11 Dec 2026 09:30:34 +0000
> Manish Honap <mhonap@nvidia.com> wrote:
> 
> > > -----Original Message-----
> > > From: Jonathan Cameron <jic23@kernel.org>
> > > Sent: Wednesday, December 9, 2026 12:58 AM
> > > To: Manish Honap <mhonap@nvidia.com>
> > > Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> > > sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.dev;
> > > linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> > > sig@lists.linaro.org; linux-cxl@vger.kernel.org
> > > Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
> > > vfio_pci_core_init_dev() fails
> > > 
> > > External email: Use caution opening links or attachments
> > > 
> > > 
> > > On Sun, 6 Dec 2026 18:08:36 +0530
> > > <mhonap@nvidia.com> wrote:
> > >     
> > > > From: Manish Honap <mhonap@nvidia.com>
> > > >
> > > > vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> > > > it has initialized igate and ioeventfds_lock. vfio_init_device() does
> > > > not call .release when .init fails, so the two mutexes are never
> > > > destroyed.
> > > >
> > > > Destroy them before returning the error.
> > > >
> > > > Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions
> > > > by default")    
> > > 
> > > As with previous, to me not a fix given only helps with very specific type of
> > > debugging.
> > > 
> > > With the tag dropped,
> > > 
> > > Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>    
> > 
> > Thanks,
> > I will drop the tag in v3.
> >   
> Hi Manish, small process thing.
> 
> Generally don't reply to say you'll adopt a suggested change.
> It's nice and polite, but it adds noise to already busy inboxes.
> Keep that info for the change log of v3.
> 
> (I send this message about once a week on average!)
> 
Ah. From another thread where Alison specifically asked the
opposite, seems we have differing views on linux-cxl at least.
So feel free to go on replying.

I'll just scroll through a few more emails.  At least this list
isn't particularly high volume!

> Jonathan
> 

