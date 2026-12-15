Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E88606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=ZHhZO9Z/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CiDYLJc8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7D8A10EB5B;
	Tue, 15 Dec 2026 23:13:30 +0000 (UTC)
Received: from fout-b4-smtp.messagingengine.com
 (fout-b4-smtp.messagingengine.com [202.12.124.147])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8E2010E2F1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:13:18 +0000 (UTC)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.stl.internal (Postfix) with ESMTP id 0BCC31D00070
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:13:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 18:13:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1797376396;
 x=1797462796; bh=pQ4KigsHcJ4aoC0LiG5cfpPpS2deThjXXSPrqJerq2g=; b=
 ZHhZO9Z/Dm6hmahPPKpVKf6gobskEVpI3exURECtP/VQ+ZaQEInynvzFJjAxvIqU
 sD7sAV7NAoG6HNK2bqn64gVb8lbUY7KLSNK9BfYvzTdDKO2cmtp3umXd0zVuoTq9
 JQHDVDIEX/+DWPJ1+1/Knv68SK3/vD+HSq8vDwfofvBxJpfPDfJI0SHFY3gXqHxs
 BfNIl0FxVrAMZVW98ybc7GGTQ/c2sod97wtid/g36VdoBSioFMZdal9hwGI3QqKo
 LzlmRxHe4/udaghPE5fSw/WcQz6KMjHvsDX6E9HI4qmfoAhBvdLMbCtToXT5KcAn
 vt0Q5DXW9l1VrjXVaEanvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797376396; x=
 1797462796; bh=pQ4KigsHcJ4aoC0LiG5cfpPpS2deThjXXSPrqJerq2g=; b=C
 iDYLJc8QGUzY26rfv0/TXCPMJBhZzZj5ZqH3q9Vyn4GZqPQGxloyjRKFea5yWOBT
 UVmTfkzaFi5O4VFzPiGVfscKFew1TqHi3koAeyaaqbTP2ZCLjzTPk9E84PQS88KY
 AT61/WEVBaSuyan1997/RZJoj+UFQKcDuoRdcRnccUUS6/bUWGmUfEQch23DLxAl
 iMl90V+RehsKuf79MQZC8R7OhZk3XwELL0Qwy8P7x5tbf3zC9g8rWMBunrty06Zk
 9BOeB3jVlnNavhlra9hkruE54oiN4Le87AxuJf6oba8dbrM1WkjTDbTZ08HqKJqj
 FHfeyw54/MDsuvVKmMr7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797376396; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:YQjDrOMaSrrri2FhOJmfCZGHLoQa/xNDSgU07sulTX2j3+c
 3Yg0UKRCc2voRIGlThTvajhJzdgG2bMGJ1AXIQJ2S8N1HRGdyMefFggFjGBEpVvN
 bmeUeYqUIhu9ScZ6jdsvuk0lD5UO6XEzBthrVgP6p7fsqDPgKrACh3RVmvWiGyTY
 aoE0mCmbNSVyQUj0z7wi2ldgsTUrUWise4TS0xlKy2RHdZs7E1HN/uzHiumZ8EY5
 XAlJ+a5Cd7qMgoccVr7/SwjzOEWUX2CNRddyfixNKdGtVQle1kfDnMwKfd65Jvly
 /xtA6YCZHRHlgKB2pbPfrty/EJnf6RM9u4FDvag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:yCX/LdmZtfpgmwCAOJMwZ0esaugQmEVC3qWcySTTX8k=:5BxXrYRL6w0fbxnVV4PVSW5gnId2UWqKqKby2d+4SDI=;
X-ME-Sender: <xms:jMkha_C0uAPvbr28chqfdAiv44aH2U_wRIWRyd6yO4k7skSjdr4-Ew>
 <xme:jMkha18dH6kqxVBg-RFsvr4QSuCesOMiF0T5kuaHQIZA1tanP15NUXfJoXKZ9txvj
 SjciM_bn-fIjdxCKcLK3QsDCRk4mQhidNlYU-msCmUQnGMnNz6fqg>
X-ME-Received: <xmr:jMkha6VLGs0RUjY_--77Fhgopx7_e4f62MbRWqSMrpsTy-oHBXgL3yFOQb1P2A>
X-ME-Proxy-Cause: dmFkZTGr/CH8o/MmPRfFfpUJ9eS7LdlnpIROtikmmKmk1EKeldyG18sd8m9b5Qs82uj9dk
 l0XBhwSZyj93Q5joQ2t+V5kwuiE9nhRvzdLM9XGEJitYnXBaLxilt8GGwPnEqdwAFaDYWe
 bZ0DQDIbmAd9bP2OF8uxy2FahftaVpzAKhSyOy3j/lfKWLLfBjvAP9Cn4cBLMUXQ36qMMS
 kgTpmCQxN9zfrC+vv0mhkCsBEd3xEKt/Vn22dowCd8F8QO9vAMzAQ/vdb4YFDZTecZ88cy
 38efyKLAFu1KjRsBHQXDjoEAMprlTLBALCpkrAnz8bTW2ear7oKAp86ZWl584TcA3r7+sq
 TJg65+wZDoZnVJQuhnEgDWzBsZd2QFxo1I3NlLHqr5Szv6jHCnu7ZZWyCOFv0Gx0HR4/Wo
 DwXU5nbZ0l1G7oXPtJVH0tZrkeiYhvxscZo7mG45C5VKffdzLTRTdGQZ/+eFZLNmbrAm25
 Zh1+21XLGsS0eUhp748ByKSI21Q1GvjCkovnL4CElWn5SVixSI4QaP5XhCbBtZP/09GhBf
 D1Zcb8McdK8/gBBv0/DnCieJvNqQUs3IwyYs3KDPCo5Jmh1bPX3NhoqHm9Hnfcp9AoHtVi
 yxV1+oNlY4lRrXfubZqFFIKckTvIAUlfSKAhR8R/YQSbvD6rbSypJRdNxjOw
X-ME-Proxy: <xmx:jMkha-JC1hzMKB-QY-ZnfEOfz3zgumRNjOy8XKbOIdjS_vZurFNV_w>
 <xmx:jMkha-CQVIbpN4gmQE3zyENxV_glo6GFzcReptzfIp78lq76PUAqjw>
 <xmx:jMkha-FOXq7CvZTqK73hyOfW7DB3oAb8RW2Mi6dX3Ylz5FDC7QEIEQ>
 <xmx:jMkha7JDw-JTgs2RJxJEc0DcHu8UsbCUZzSJuFvaovq6EmAlBMqwFw>
 <xmx:jMkha6khVwM1UkBe2QqjrAeFIoe9Hywr9X66dQ2RMupxme9grVg8DEDs>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 18:13:15 -0500 (EST)
Date: Tue, 15 Dec 2026 16:13:13 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>, <kvm@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linaro-mm-sig@lists.linaro.org>,
 <linux-cxl@vger.kernel.org>, alex@shazbot.org,
 jonathan.cameron@oss.qualcomm.com, icheng@nvidia.com
Subject: Re: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Message-ID: <20261215161313.007b7a64@shazbot.org>
In-Reply-To: <20261213185557.4160807-8-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-8-mhonap@nvidia.com>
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

On Mon, 14 Dec 2026 00:25:55 +0530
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

Nit, we pushed the MSI-X branch into the non-ROM BAR branch of
vfio_pci_bar_rw(), which I would agree is not a functional change, but
deserves an acknowledgment in the commit log since it looks otherwise
unrelated.  Maybe something like:

  With the single entry list on the stack in vfio_pci_bar_rw() the MSI-X
  exclusion range is pushed into the non-ROM branch to make it
  programmatically impossible to corrupt the list.  The MSI-X table is
  only valid within a non-ROM BAR anyway.

I can fold this on when applied, but I do want to give last call for
review on this series if Jonathan or Richard (or others) want to have a
last opportunity to find issues or toss in their R-b.  Thanks,

Alex

PS - Please Cc your maintainers and active reviewers when posting.

> 
> No functional change.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_rdwr.c | 85 ++++++++++++++++++++------------
>  include/linux/vfio_pci_core.h    | 11 ++++-
>  2 files changed, 64 insertions(+), 32 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index b5d54b818b29..ea014e981d1f 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -172,42 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct vfio_pci_core_device *vdev,
>  	return done;
>  }
>  
> +static int vfio_pci_fill_reads(char __user *buf, size_t len)
> +{
> +	u8 val = 0xFF;
> +
> +	for (size_t i = 0; i < len; i++)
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
> -			if (ret < 0)
> -				return ret;
> +	if (excluded) {
> +		list_for_each_entry(x, excluded, entry) {
> +			if (!(x->flags & flag) || x->range.end < pos)
> +				continue;
> +			if (x->range.start >= end)
> +				break;
> +
> +			if (pos < x->range.start) {
> +				len = x->range.start - pos;
> +				ret = __vfio_pci_do_io_rw(vdev, test_mem, io,
> +							  buf + pos - off,
> +							  pos, len, iswrite,
> +							  max_width);
> +				if (ret < 0)
> +					return ret;
> +				pos += len;
> +			}
> +
> +			len = min(end, x->range.end + 1) - pos;
> +			if (!iswrite) {
> +				ret = vfio_pci_fill_reads(buf + pos - off, len);
> +				if (ret)
> +					return ret;
> +			}
>  			pos += len;
>  		}
> -
> -		len = min(end, excluded->end + 1) - pos;
> -		if (!iswrite) {
> -			u8 val = 0xFF;
> -			size_t i;
> -
> -			for (i = 0; i < len; i++)
> -				if (copy_to_user(buf + pos - off + i, &val, 1))
> -					return -EFAULT;
> -		}
> -		pos += len;
>  	}
>  
>  	if (pos < end) {
> @@ -227,7 +246,10 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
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
> @@ -263,8 +285,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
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
> @@ -282,16 +304,17 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  			done = PTR_ERR(io);
>  			goto out;
>  		}
> -	}
>  
> -	if (bar == vdev->msix_bar) {
> -		x = DEFINE_RANGE(vdev->msix_offset,
> -				 vdev->msix_offset + vdev->msix_size - 1);
> -		excluded = &x;
> +		if (bar == vdev->msix_bar) {
> +			x.range = DEFINE_RANGE(vdev->msix_offset,
> +					       vdev->msix_offset +
> +					       vdev->msix_size - 1);
> +			list_add(&x.entry, &excluded);
> +		}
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

