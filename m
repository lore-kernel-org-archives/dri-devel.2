Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771FB606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kaOO8HYM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3F7D113259;
	Fri, 11 Dec 2026 09:17:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F22AB113260;
 Fri, 11 Dec 2026 09:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796980639; x=1828516639;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=F6iwOAkBDRHLTS5tLNK3iGjwFDKvxY999IKu8IJ9jOc=;
 b=kaOO8HYM7XwiieSZSnlYeLosAqO95MpV2lw4jwYsp5ANDH7cAUZ7NKgA
 i/NzoBdSVcHKt3LfLYDMFAuE0HVkshnv4u7IFU0zqAu+c1KKpFT+Bvwp+
 GWvFWip9fmDBPaPIsFXlrqlPHenMspnOEGrdf1nFuv6WK5BXBUB8glFMs
 3JQ7qsa7gdznB6dhZ8jfug/Mf05C44ATSEsfJY5m/ngvzXHmhZJEJZj5v
 BVQ2uJJkuxd8v4kLa6OTS+qo14dVHOjlj2PU+4vfAyaWhmN4Z84lnwqnB
 IazldSqTuMVho55y/WzuhTLHEtQKDxl6tP2WTRcvKtsDCO4jfErcYFqKH Q==;
X-CSE-ConnectionGUID: 9clZcQOIRg6EzolXOuTNdw==
X-CSE-MsgGUID: +Jriuhz8SIynszB7sz02/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6007188"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6007188"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:17:19 -0800
X-CSE-ConnectionGUID: ylZPUTV7T+qcEU8TUbqnsw==
X-CSE-MsgGUID: kkDhY6CiSoOg+QbcV8BdAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16003824"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO [10.245.244.175])
 ([10.245.244.175])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:17:11 -0800
Message-ID: <429082c4b6a5f340439c77b864eb01df518cec56.camel@linux.intel.com>
Subject: Re: [PATCH 00/17] dma-buf: Introduce dma_shared_buf and
 dma_addr_list to replace sg_table
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Alistair Popple <apopple@nvidia.com>, Karol Wachowski	
 <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
 Christian =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, David Airlie	 <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Rodrigo Vivi	 <rodrigo.vivi@intel.com>, Matthew
 Brost <matthew.brost@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon
 Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, "Gustavo A. R.
 Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, Kevin
 Tian <kevin.tian@intel.com>,  "Joerg Roedel (AMD)"	 <joro@8bytes.org>, Will
 Deacon <will@kernel.org>, Robin Murphy	 <robin.murphy@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, kvm@vger.kernel.org,
 iommu@lists.linux.dev,  Alexey Kardashevskiy	 <aik@amd.com>, Mina Almasry
 <almasrymina@google.com>, Baolu Lu	 <baolu.lu@linux.intel.com>,
 chaitanyak@nvidia.com, Dongwon Kim	 <dongwon.kim@intel.com>, Felix Kuehling
 <felix.kuehling@amd.com>, 	jhubbard@nvidia.com, Karl Mehltretter
 <kmehltretter@gmail.com>, Vivek Kasireddy	 <vivek.kasireddy@intel.com>, Xu
 Yilun <yilun.xu@linux.intel.com>, 	zhipingz@meta.com, Danilo Krummrich
 <dakr@kernel.org>, Vinod Koul	 <vkoul@kernel.org>, Frank Li
 <Frank.Li@kernel.org>, dmaengine@vger.kernel.org
Date: Fri, 11 Dec 2026 10:17:08 +0100
In-Reply-To: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Alistair.

On Fri, 2026-12-11 at 19:31 +1100, Alistair Popple wrote:
> This series is a continuation and rework of the DMA-buf mapping types
> series based on feedback from the DMA-buf maintainers.
>=20
> It aims to allow removing sg_table usage from dma-buf whilst also
> removing the private interconnect hack in iommufd. This also allows
> iommufd to map other dma-bufs. The aim of this initial version is to
> gather further feedback on the design direction.
>=20
> It is a simplification of the dma mapping types series [1]. Instead
> of
> trying to solve both the data-type and buffer placement problem in a
> single series it focusses on the data-types and the usage model for
> those. Buffer placement can be dealt with at a later time.

Does this mean that any interconnect negotiation and re-negotiation is
intended to bolted on top of this if implemented? That is, included in
"Buffer placement" in the above sentence?

Thanks,
Thomas
