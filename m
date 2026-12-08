Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD20C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9Z4JC6g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16BD710EB15;
	Tue,  8 Dec 2026 19:26:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32D8710EB15
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:26:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 358776113B;
 Tue,  8 Dec 2026 19:26:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D2B1F0092B;
 Tue,  8 Dec 2026 19:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796757989;
 bh=hWkdumRJt7GvN/47RYifzo200f2f+qR/E4HMXri7e2A=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=O9Z4JC6gBNL3328j1XSoNauyMdJsoNwsqWRhx99gcGqcwvNJedetUEMCwZt5Dp7ZG
 knTSNPf/mKJR2uvRmBUlFR7D5ioxVgqYddW5kCxj4Nspt4wEhvtCFE+d5kuUfNzKbE
 /nldxjabOS93SDTTnkrV7pVuHcdq61+VDA62jMa7w3FXtVIuz7bOsRM9STvunQF3xk
 hhGhXCHUalrmtGSd9HOFF9t95dNMwmUDsKp0gH9ZSwWO/IftBQWIs8yd5CeG2ZgFO0
 BK/CGC2ARGr+4QCI41KTu5lISBkyWs6WGTR7my5Bg9AyeZhxO8RMQScO4YwybQVIFh
 ngP1hVP2WaK3A==
Date: Tue, 8 Dec 2026 19:26:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yishai Hadas <yishaih@nvidia.com>
Cc: <mhonap@nvidia.com>, <jgg@ziepe.ca>, <sumit.semwal@linaro.org>, "Alex
 Williamson" <alex@shazbot.org>, <kvm@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linaro-mm-sig@lists.linaro.org>,
 <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Message-ID: <20261208192628.3057e8d0@jic23-hlaptop>
In-Reply-To: <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-2-mhonap@nvidia.com>
 <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 10:15:36 +0200
Yishai Hadas <yishaih@nvidia.com> wrote:

> On 06/12/2026 14:38, mhonap@nvidia.com wrote:
> > From: Manish Honap <mhonap@nvidia.com>
> > 
> > virtiovf_pci_init_device() returns the error of
> > virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(), and
> > vfio_init_device() does not call .release when .init fails, so the
> > mutexes vfio_pci_core_init_dev() initialized are never destroyed.
> >   
> 
> Skipping mutex_destroy() here has no real effect, as the device is freed 
> right after .init fails. vfio_pci_core_init_dev() itself doesn't destroy 
> its mutexes on error either. So this is more of a cleanup, and we can 
> consider dropping the Fixes tag.
> 
> Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
Agree that Fixes tag not really appropriate for mutex_destroy() but
good to call this anyway as maybe it'll do more than destroy the mutex in
the future. If nothing else, saves us checking if there is anything else to
clean up.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> > Call vfio_pci_core_release_dev() on that error.
> > 
> > Fixes: eb61eca0e8c3 ("vfio/virtio: Introduce a vfio driver over virtio devices")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >   drivers/vfio/pci/virtio/main.c | 5 ++++-
> >   1 file changed, 4 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
> > index 123ff5193812..f1ca774889f8 100644
> > --- a/drivers/vfio/pci/virtio/main.c
> > +++ b/drivers/vfio/pci/virtio/main.c
> > @@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
> >   	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
> >   	 * only when legacy I/O is supported. Now, let's initialize it.
> >   	 */
> > -	return virtiovf_init_legacy_io(virtvdev);
> > +	ret = virtiovf_init_legacy_io(virtvdev);
> > +	if (ret)
> > +		vfio_pci_core_release_dev(core_vdev);

I'd put a blank line here just to make it a tiny bit easier to read.

> > +	return ret;
> >   }
> >   #endif
> >    
> 

