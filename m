Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098B5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KY6w3f4Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75B0310E7C1;
	Tue,  8 Dec 2026 19:51:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 054C910E7C1
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:51:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B36704379C;
 Tue,  8 Dec 2026 19:51:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07D41F00936;
 Tue,  8 Dec 2026 19:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796759491;
 bh=uZyP5PMIoi2nYJT2rtHcC8+P5/beJvxXunlFxfL3uC0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=KY6w3f4QHrSN3NQM57JW8oN9omggr3EgUxVYyGD/Ih/7JOEZTx9iZ1BkRMscETjT8
 6MzdG46rdGObZsnEIhyrXiVdFQbH+eJcwjikR5f+sKRCH110TXYErNjGplEYhbhirr
 8DZIpAsRngJAgrP/ml60pa0KK57LavooOTasmfM2xa2hEXWcjHxgUEG/Ql8NkmIEJE
 Tr9tmxD1cVIB+HlB2X0VEFNGHuHvYTGDRqq3HB/zsE3AVaFUojSG38vFsyWLhoX7cZ
 AeyIDQtsXZT1iVEOtOuYIzqiGG4KF4Cdqr1M4vovxbcAsg/LXVCUGWkxpJb9SxcmOm
 Pe90ZyN9mi/hg==
Date: Tue, 8 Dec 2026 19:51:26 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Message-ID: <20261208195126.53254ac8@jic23-hlaptop>
In-Reply-To: <20261206123843.1727988-8-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-8-mhonap@nvidia.com>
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

On Sun, 6 Dec 2026 18:08:41 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-cxl will exclude the HDM decoder registers of a CXL device from
> writes only, in a BAR that can also hold the MSI-X table.
> 
> Take a list of struct vfio_pci_excluded_range, sorted by start, in
> place of the single range. Each entry says whether reads, writes or
> both are excluded. vfio_pci_bar_rw() passes a one-entry list built on
> the stack; VGA and nvgrace-gpu pass NULL.
> 
> No functional change.
Same thing about blank lines.

> Signed-off-by: Manish Honap <mhonap@nvidia.com>

See below.  This needs series need restructuring. Look to avoid churn
where at all possible. Currently you modify the same code 3 times.

> ---
>  drivers/vfio/pci/vfio_pci_rdwr.c | 71 +++++++++++++++++++++-----------
>  include/linux/vfio_pci_core.h    | 11 ++++-
>  2 files changed, 58 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index b5d54b818b29..66616dfbe63e 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -172,40 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct vfio_pci_core_device *vdev,
>  	return done;
>  }
>  
> +static int vfio_pci_fill_reads(char __user *buf, size_t len)
> +{
> +	u8 val = 0xFF;
> +	size_t i;
> +
> +	for (i = 0; i < len; i++)

	for (size_t i = 0; i < len; i++)

now acceptable in kernel and cleans this up a touch.

> +		if (copy_to_user(buf + i, &val, 1))
> +			return -EFAULT;
> +
> +	return 0;
> +}
> +
>  /*
>   * Read or write from an __iomem region (MMIO or I/O port) with an optional
> - * excluded range which is inaccessible.  The excluded range drops writes and
> - * fills reads with -1.  This is intended for handling MSI-X vector tables and
> - * leftover space for ROM BARs.
> + * list of excluded ranges, sorted by start and not overlapping.  A range
> + * excluded from the access drops writes and fills reads with -1.  This is
> + * intended for handling MSI-X vector tables and leftover space for ROM BARs.
>   */
>  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
>  			       void __iomem *io, char __user *buf,
>  			       loff_t off, size_t count,
> -			       const struct range *excluded, bool iswrite,
> +			       struct list_head *excluded, bool iswrite,
>  			       enum vfio_pci_io_width max_width)
>  {
> +	u32 flag = iswrite ? VFIO_PCI_EXCLUDE_WRITE : VFIO_PCI_EXCLUDE_READ;
> +	struct vfio_pci_excluded_range *x;
>  	u64 pos = off, end = off + count;
>  	ssize_t ret;
>  	size_t len;
>  
> -	if (excluded && excluded->start < end && excluded->end >= pos) {
> -		if (pos < excluded->start) {
> -			len = excluded->start - pos;
> -			ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf, pos,
> -						  len, iswrite, max_width);
> +	if (!excluded)
> +		return __vfio_pci_do_io_rw(vdev, test_mem, io, buf, off, count,
> +					   iswrite, max_width);
Rethink the patch break up.  It is very hard to follow the way you have
it here. I think too much effort has been made to break it into steps
and it just results in churn.  Maybe a series that does:

1) Introduce the range list, but assume for now only one element, pull that out
for the inner code - fail if more than one.
2) Jump directly to the end goal of list handling - so that's all the functional
   changes currently spread over various patches.


Why is this path needed?  If nothing in the list we still hit the final

	if (pos < end) {
		ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf + pos - off,
					  pos, end - pos, iswrite, max_width);
		if (ret < 0)
			return ret;
	}

which does the same as this.




> +
> +	list_for_each_entry(x, excluded, entry) {
> +		if (!(x->flags & flag) || x->range.end < pos)
> +			continue;
> +		if (x->range.start >= end)
> +			break;
> +
> +		if (pos < x->range.start) {
> +			len = x->range.start - pos;
> +			ret = __vfio_pci_do_io_rw(vdev, test_mem, io,
> +						  buf + pos - off, pos, len,
> +						  iswrite, max_width);
>  			if (ret < 0)
>  				return ret;
>  			pos += len;
>  		}
>  
> -		len = min(end, excluded->end + 1) - pos;
> +		len = min(end, x->range.end + 1) - pos;
>  		if (!iswrite) {
> -			u8 val = 0xFF;
> -			size_t i;
> -
> -			for (i = 0; i < len; i++)
> -				if (copy_to_user(buf + pos - off + i, &val, 1))
> -					return -EFAULT;
> +			ret = vfio_pci_fill_reads(buf + pos - off, len);
> +			if (ret)
> +				return ret;
>  		}
>  		pos += len;
>  	}
> @@ -227,7 +248,10 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	struct pci_dev *pdev = vdev->pdev;
>  	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
>  	int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> -	struct range x, *excluded = NULL;
> +	struct vfio_pci_excluded_range x = {
> +		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
> +	};
> +	LIST_HEAD(excluded);
>  	resource_size_t end;
>  	void __iomem *io;
>  	struct resource *res = &vdev->pdev->resource[bar];
> @@ -263,8 +287,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  		if (!io)
>  			return -ENOMEM;
>  		if (rom_start < end) {
> -			x = DEFINE_RANGE(rom_start, end - 1);
> -			excluded = &x;
> +			x.range = DEFINE_RANGE(rom_start, end - 1);
> +			list_add(&x.entry, &excluded);
>  		}
>  
>  		/*
> @@ -285,13 +309,14 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	}
>  
>  	if (bar == vdev->msix_bar) {
> -		x = DEFINE_RANGE(vdev->msix_offset,
> -				 vdev->msix_offset + vdev->msix_size - 1);
> -		excluded = &x;
> +		x.range = DEFINE_RANGE(vdev->msix_offset,
> +				       vdev->msix_offset + vdev->msix_size - 1);
> +		if (list_empty(&excluded))
> +			list_add(&x.entry, &excluded);
>  	}
>  
>  	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
> -				      count, excluded, iswrite, max_width);
> +				      count, &excluded, iswrite, max_width);
>  
>  	if (done >= 0)
>  		*ppos += done;
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index d311534b185d..c13d3e5ef6b1 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -154,6 +154,15 @@ struct vfio_pci_core_device {
>  	struct list_head	dmabufs;
>  };
>  
> +#define VFIO_PCI_EXCLUDE_READ	BIT(0)
> +#define VFIO_PCI_EXCLUDE_WRITE	BIT(1)
> +
> +struct vfio_pci_excluded_range {
> +	struct list_head	entry;
> +	struct range		range;
> +	u32			flags;
> +};
> +
>  enum vfio_pci_io_width {
>  	VFIO_PCI_IO_WIDTH_1 = 1,
>  	VFIO_PCI_IO_WIDTH_2 = 2,
> @@ -198,7 +207,7 @@ void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev);
>  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
>  			       void __iomem *io, char __user *buf,
>  			       loff_t off, size_t count,
> -			       const struct range *excluded, bool iswrite,
> +			       struct list_head *excluded, bool iswrite,
>  			       enum vfio_pci_io_width max_width);
>  bool __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);
>  bool vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,

