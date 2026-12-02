Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAAF606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=OFtnjpQ1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NRES69dk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D93310EAEB;
	Wed,  2 Dec 2026 23:19:58 +0000 (UTC)
Received: from fhigh-a8-smtp.messagingengine.com
 (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C744210EAEB
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:19:46 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 2E1EB1400155
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 18:19:46 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 18:19:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796253586;
 x=1796339986; bh=abDu2bx5g7+RgxQM4+GHvjf+WhQIoFTEsax6R3eIkcM=; b=
 OFtnjpQ1F5eiIP0G2MuiL2+mPsKKJYpTrVcIeJL4IjepCyz3tHcBG7Fv8uTOQ+6c
 euSEZFtvbQX4l7sZ9VC/Ac7VV2Mk8I0tYT2PIhiT4JN8k87wcg50MxeGIqpOFNN+
 Zrcxr0LuH0Dwabs5/1K47qAHXmRMTWD9ksJmE455L3qpM46ix85IEd1gRUBuZXGq
 mAXnC3Eg2C1v1j6QsBKR+Xbnm+TCSZogqI6xth0vYcw2g9b4EmSDVGn9ouYYF6dV
 /Gk8hox019M2vQrpnbnTF4xZ88pSEILZquTaqDqAszw6w0/BPONpBN9ptdYqFRP1
 eUhXkw4QCbV6FT9YxH/zbw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796253586; x=
 1796339986; bh=abDu2bx5g7+RgxQM4+GHvjf+WhQIoFTEsax6R3eIkcM=; b=N
 RES69dk8YV21OlzOVMuX1owrujclVuHqUGLNBylw/KIQGJfaWHsj0ZliHt59fKl2
 mJv182pyNzn1PALCdHNt05cCrhko4jNZFHEXYvPnzYVgwxym7qgfhxl+DgTvhKDZ
 LyUhA3TAMxhYsli90GFb60X/YNPJX1w36AI7l1PqnJeMcBxwBQOyWhtJlceqQr1A
 mGWYDrje11jWc4ricfH4Rg9EtI5SdSBHLofSf1rs9f7sxr0tCJ0AcScVsTIYJfsK
 hpVWOCs1UK464KpNXUXu7jdYePvRlPczI6ZQjuo6xrI6KxPSiXvTXj/oSFk2odut
 6M24u3D2Mb8E0C2o/vH3w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796253586; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:hqLLZxc2Snd2lnXAVVdTmugLHM7QPovOY3MyJvkrZypuRX8
 MmU8B9wNaRBUB0+47mUpZn4lUXyTvxiPl7GPPN9sX5VNElhBts+YOmj8+7Pj2Toz
 yVEf6m/g3kAPlBIEJ4+jHqCJZPqSRhZynd14eQH6B4fqxP7LOVDgHF+V7V/d8dOP
 AxOosEDjddJTdHGs0onBtnNk2v19/on+T799ZKijBlSFN6cUaxejbci8q8qMBt4Q
 xuOx7TMwKhBHYpbD1GS43/XZ9BGZ+fhxvX2uTHmCkBBMhRv2X6UKlT0L1ddHVuPY
 M0o4zvUk3Plmcp5NxfBklkyEepJ7E3x0piMIuVA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:VdkMEKqB0nVjxnz1KcToRkW46TD5ah+FrQFTkcpBgek=:9LV8F3kla2dw2hU8kWocUiPEFlOVWj98XnPQKI92muQ=;
X-ME-Sender: <xms:kacQaz73evb4yBqdG0-_q4I5s5ooEs4JRHZ-ikZ5YTL1LLr0oq0A_A>
 <xme:kacQaxDLo0hedql1bvCrgBERuPoGbt7tdKDPKXm8Njuk8t8tdbSG7fkwiewaNz1FV
 1NuqQ_3rAgKuUHSJ_9lz1hmVJ_yIXbzPFxV2PSIyf6Yx8SQ9Vz_QbQ>
X-ME-Received: <xmr:kacQa5_jhvI_xGjuk8SNO1TLdnL1suBex2SRuirotu95UgzTKFh0TbzcQ6qeyQ>
X-ME-Proxy-Cause: dmFkZTEXyJb/eDIsSuK7ylBpLNPCpyBiPHtP5oCEDymQX6axQbKaf//wvBpF5DodnHZQmQ
 CPcje2n4s4+jBJlsN5S4zJn5/+3MY94vy8XAJ5zfIVL9vALh9DKVxdzS4+p+FXyDMg3Qq5
 gCv7O1RNVQoPOK2cUfwQx8KrqlLE4ZKVuVahi8OTwdk1v0o4xuAJX32kPNM9Xxlm4sugYa
 hQIMy30wwn1jJAIi93mvI3Mj2yo8Ks3GSQbaVyIrn2V/fXGk345CghTD8xQ3I8y68y1+bp
 bwCW9rFjOYYdIvmp2b3gUCcXkFG16jep2G4r/+dNf77mkLDHUv/rGMo3vDMdWkfP5DoASr
 qBWcxEBWT8iu0wAYjyr2Sv+5OijNkiLn40bfucCdSFgRZPa5XOKin7cN4uvXOX+e+mTkQo
 FI3z2udHA+DWglBW9gjaZpgClFnoLEbDaWaoVTE08X3Oq4K1E5qQR+z0OTAOKqaYoFebr6
 s3A1IHrT5oVX/HTZHDeiTZpouxKKSHhYR8j/Z5yPLWe1ilDaTw5W0lOp6WnjQ17mHNUQY8
 jr7T0dJ3DE8LESAGXqTQ2sYXZJi0pBVhOZBRkBohR/dfrIqJ89k0Pej7E5VZPu0mzfTaDo
 uyUoQ2yvdh9xEOy+ro8a3CrHGSFuxc3WpChXw2bciHdvs4Sk+85kNS/CxBnA
X-ME-Proxy: <xmx:kacQa0FD7n4epXt1GL1tq_U-lABedJZ5n8V1YAkGzIkIX9vlTO4j4w>
 <xmx:kacQazQqu_Y-eBifT2gMdJzrfT-aaGDEaj8Z5nzUdnXVyhAX_VikoQ>
 <xmx:kacQa7RP-ZpnmBRybx4yexaH0e2KVX3PRWRZ4xQtIGYs6JOCbnm5ww>
 <xmx:kacQa22ynCTKihSL2yEibgd-bMWk4_4USHs_EM7auI18qvHh5QiWyQ>
 <xmx:kqcQa2aAFO5ksg5gQSsu14n6d2OQvbreH_r9RyRO8m4C7DOYam9wm8km>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:19:44 -0500 (EST)
Date: Wed, 2 Dec 2026 16:19:29 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH 1/5] vfio/pci: Move the excluded windows out of
 vfio_pci_core_do_io_rw()
Message-ID: <20261202161929.77d44151@shazbot.org>
In-Reply-To: <20261202093250.1683744-2-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-2-mhonap@nvidia.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 15:02:46 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_pci_core_do_io_rw() fills reads with 0xff and drops writes in one
> excluded window given by its caller. vfio_pci_bar_rw() sets it to the
> MSI-X table or to the part of a ROM BAR past the ROM image.
> vfio_pci_vga_rw() and nvgrace-gpu pass an empty window.
> 
> The next patch for vfio-cxl series puts the MSI-X table on
> a per-BAR list of excluded ranges, and a BAR can then have more than one
> such range (CXL component register region range)

The "next patch" reference should be avoided in commit logs, series are
an ephemeral thing that exist on the mailing list, and especially here,
it's not even referring to the next patch in this series.

> Add a helper in vfio_pci_bar_rw() that sends the bytes before a range to
> the device in a call of their own, so no device access runs into the
> range, and fills or drops the bytes of the range. Use it for the MSI-X
> table and for the ROM BAR past the ROM image. Remove the window
> arguments from vfio_pci_core_do_io_rw() and its callers.
> 
> No functional change.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/nvgrace-gpu/main.c |   4 +-
>  drivers/vfio/pci/vfio_pci_rdwr.c    | 115 ++++++++++++++++++----------
>  include/linux/vfio_pci_core.h       |   3 +-
>  3 files changed, 76 insertions(+), 46 deletions(-)
> 
> diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
> index 5ddec340b73b..432f6b9c2842 100644
> --- a/drivers/vfio/pci/nvgrace-gpu/main.c
> +++ b/drivers/vfio/pci/nvgrace-gpu/main.c
> @@ -787,7 +787,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
>  		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
>  					     nvdev->resmem.ioaddr,
>  					     buf, offset, mem_count,
> -					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
> +					     false, VFIO_PCI_IO_WIDTH_8);
>  	}
>  
>  	return ret;
> @@ -925,7 +925,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
>  		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
>  					     nvdev->resmem.ioaddr,
>  					     (char __user *)buf, pos, mem_count,
> -					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
> +					     true, VFIO_PCI_IO_WIDTH_8);
>  	}
>  
>  	return ret;
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index df8848087681..68008f28bcbe 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -12,6 +12,7 @@
>  
>  #include <linux/fs.h>
>  #include <linux/pci.h>
> +#include <linux/range.h>
>  #include <linux/uaccess.h>
>  #include <linux/io.h>
>  #include <linux/vfio.h>
> @@ -126,66 +127,41 @@ VFIO_IORDWR(16)
>  VFIO_IORDWR(32)
>  VFIO_IORDWR(64)
>  
> -/*
> - * Read or write from an __iomem region (MMIO or I/O port) with an excluded
> - * range which is inaccessible.  The excluded range drops writes and fills
> - * reads with -1.  This is intended for handling MSI-X vector tables and
> - * leftover space for ROM BARs.
> - */
> +/* Read or write from an __iomem region (MMIO or I/O port) */
>  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
>  			       void __iomem *io, char __user *buf,
> -			       loff_t off, size_t count, size_t x_start,
> -			       size_t x_end, bool iswrite,
> +			       loff_t off, size_t count, bool iswrite,
>  			       enum vfio_pci_io_width max_width)

I think there's a better shape to this series, and I think we should
keep vfio_pci_core_do_io_rw() as the variant driver facing API.  I'd
propose the following sequence replacing 1 and 3, interleave the virtio
patch as necessary:

 1. Simple conversion from x_start, x_end to a range.  Pass NULL for an
    empty range rather than {0, 0}.
 2. Split static __vfio_pci_do_io_rw() from vfio_pci_core_do_io_rw() as
    the helper that reads contiguous chunks, called by the original
    function that retains the range information.
 3. Convert from a range to a list_head.  Callers allocate the list on
    the stack and vfio_pci_core_do_io_rw() learns to iterate a list of
    excluded ranges.
 4. Introduce the per BAR excluded range list, populating MSI-X.  ROM
    remains a stack allocated list based on pci_map_rom().  Common
    vfio_pci_core_do_io_rw() call sites now use the list_head on the
    BAR, while ROM, VGA, and variant driver decide whether to use a
    list_head or NULL.  For example the nvgrace use case could pass the
    list_head from the BAR index or NULL.

Thanks,
Alex
