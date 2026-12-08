Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D26606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=MJNpiLxQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ASyHob01
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F178F10E583;
	Tue,  8 Dec 2026 05:02:48 +0000 (UTC)
Received: from fhigh-b8-smtp.messagingengine.com
 (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55C7810E396
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:02:37 +0000 (UTC)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 9A3AB7A01C5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 00:02:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 00:02:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1796706155;
 x=1796792555; bh=wR0RfB6RizNpOby3VUCL/FSFYSVYh6MkrJlF9Doj9Rw=; b=
 MJNpiLxQSpdGuYVyIYd+NYAdoF0w9x3JpkuhG/3V0VwKIfXD9z26NFjCA2UPEHGQ
 43HItxwcwtMReySGZSEnpylj8TokI3jISKp921tUlubDlra6PQewkrp4iB4Ftwxk
 IS93PwGQMa57bparVYQKLhwUcZprU5VX+UviiS6p4hw0kMikbjTuNrIlNB69US6F
 /QL6DNoSoQV16+VJ/cH12PL5lZHuvj0bF2ak6zwZCrwu/Obt9mVKvLGofGcivnRO
 hGo2Fh0quuH5M84zkL6KeBTR8D880d0enrXjwjnA8BYbM8t8And3T+b2GRnqENkL
 ZbkVHDldNlfCRSCjOfFWsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796706155; x=
 1796792555; bh=wR0RfB6RizNpOby3VUCL/FSFYSVYh6MkrJlF9Doj9Rw=; b=A
 SyHob01oggoKyyCuEuI+113/iTp1JzubJp3737c81763OWzdKPIGRq3KTcXkoyYS
 Ny2JPrxtVHV2WmV+sSrrV348QPL3jTCB408+tqeDTvC8ORw79JAakAVOEioDMCe2
 SEpB3lT8KQeVC3LvFrRVXzcBQQwoLC97ODyftsTezwc3RVIQlxM6usrvrM3uoyl8
 3QRebEdhUKuXy9esyiA3e/nH0nObtondQzN6BnTwnXKCrHHZ29oT3UIuA01tfczY
 TSEXGr9rqA5oqeBvqcZGsVChqfxtvtuiBpwSRx75mEG/aBbhAyj4y6ko2VcUOf36
 yoxw1nV9KFBrbsZX3aXUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796706155; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:IplzciGF6v6XGTCafhXgXOKsxTQmO1kHtruzaUVkuhXM2Cw
 byJghVCt1q/cAW5ipFmFoBKRImQgXhQUAmxXctWir8VC1c0iwp3aB4AUagahRYtg
 cb1S0h92ZHTutwplKQrcLWS32klRQ0Np/w3uBu53Hn0Si1RUiGpt+jSnWYrgx6vd
 sjdyZ+vZmx+sHuIS7w5MTpJhNLMRFCczhEiwvYVkA/w7qNiXwAxsY3xq1/B025+u
 +6JhlyhfvWYRHvBnQRhaP8uBudJDvpdUgX6te58s4uqSiC1bwObi5ydso20BKDvs
 +xyvzUgLuTERrZivb+4RGa5hON+qQ9OZAfmKKww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:h07Huvld/orwRYHDaLgPI4Fx67G2zzAU+hqHwoG2P24=:DecqPGIDNAm4yTbDG0lHPaMEbKIjXRQZ8hmpRbKvCFY=;
X-ME-Sender: <xms:a48XawVEQB6msXApWw_lVeXKWP_xGi_CBSz0v1FmfIAzRjK6eSW1RA>
 <xme:a48Xa8tFFNRKYvK_zDqBQdLgjQZzzp41owD4Ip2crFuYGaxIhGmNfPx8kpUy1scQ4
 GZMiTvl5GnPGzpL6HrXLj-RW1m2jUWQg7C-p4ufbqmDNIAXQWuEhA>
X-ME-Received: <xmr:a48Xaz4nE66ndrYd6yGTa9rA7PuKD8c21vJ5YGAzZve2j6kvXwv6IjXHGcaSEw>
X-ME-Proxy-Cause: dmFkZTFjbMbKId/No/2ajUrc7qlqjhaJUdjK5yPS4OfHyygJZJ8JVKhC36YO1Tj/JitJgw
 ON6hcVzxnsI3iw4N1x2MDTV584/XPaAwcVLlmatnKinJjpZLcb/OKdWr3GLYAYl8DJjBUd
 2cdNeeAXiZgt+ZnL47RjVyInwn8/34yhqmzumqZAk/NpOeTH8tmkyO7DLfmq9+dkfBXOh9
 AjDHQT+xA7dKUIqPEyTEMiS1e9JB71zH22zg0fd6Ayx2YvoySO9BseWL5B/3ty3OgeAy55
 0uKqgNp9cP9KQLBOrnlT3SVrfjnVNI/uxj8V7/xTLdemJ8T4jiRzURaRWCiAqQfc2ZA7rz
 4KgS6/QEVE7zl6C+sAq8YT/HoqMuwY9hBkyYVjGa6iPDDkgnym9AxhyDDFiOkNkTfApThi
 v8S+fj0X8sPiHALo8Ixh1DfEYB9/1XuLRz4l2cOBRRjrB1S9QBE8ofPt8tqZV9KE/uBKE/
 ZuUmSMGENn4z1f5FYDaaS8vrjEEfX5S/ZnETTWvSKOSw+7vDbMbWWNkeS40qVUEYLcifaA
 KTeaxC33su19VwMIppTqurz0hnebZ5y5B8xC2LeNyceiHbgkYNok4k9wF0V9MRH7Pg82wd
 +PvOWBFpjS04D6dxTCv0Jbb0DK9LbyQ20n6/1ynD8t0QdFSrKBphQZQuYKYA
X-ME-Proxy: <xmx:a48Xa_Tn-5bprRgKz59tHTL8eImQyIoAyqQFoxliPlTnDvUXkUi8aQ>
 <xmx:a48Xa2sch4WRUpphTZQVcQyVgxX-DEOOTtx5-FeiPr-Ud2z-JFhMPA>
 <xmx:a48Xax_bIKBiAVXYLY5ojxau1x86p3ka3wRmIHZ3Lcq7sitQVI9h4Q>
 <xmx:a48Xa_wwWS4HP60fHp2ES1jCSlNjOecnosNruloauMtXZN7vRRVd1w>
 <xmx:a48Xaxh1-Psdb-oW46N8hprGV2jc7eiR6c5ne7wBILykbmCRk6DL6o6h>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 00:02:34 -0500 (EST)
Date: Mon, 7 Dec 2026 22:02:32 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Message-ID: <20261207220232.10fd380c@shazbot.org>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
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
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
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

I get that we only have one excluded range on the stack here, but the
MSI-X range cannot live in the ROM BAR and a comment to that effect is
more clear than the list_empty() test.  This is short lived anyway,
clearer for history.  Thanks,

Alex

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

