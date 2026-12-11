Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D438606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YVeK0AHi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C90810E93C;
	Fri, 11 Dec 2026 11:14:43 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012067.outbound.protection.outlook.com [52.101.48.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E04F10E93C;
 Fri, 11 Dec 2026 11:14:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q5NbLJgaXCgLVuIzd9aKaMlKyK4w2S880DZ//jsjG+Pu/v2p7ydT5shR2D6DRfFp7fYn8aeDwKN8WKh2vioRrfTwgconzzLx/b6zVP3VybLkFfCrSkdHd0qgjuU+P/31v76/z+VBr5x2uaPSZ0XrVRivlyviCEXY0QF4zN3aNofy+mHvTLZRjoOW3zdyUxTbNFFFAFQ1poCvKuUfI3++Jppw+xdd9lgbp0jUG3Xe6QicZf/1p34TxH4oa6ZaAGmTOg8AKGSpq1COxMCNb9/IFDkTizHAm6uH3zUg0O3udzCiHhrKr7r1I1qKU0LLeU3UIUn27xNYTyaersFfGfh7MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wtMAxIwO31ig9ElbGgLdbbE0mNZPPHqOGfs1vzaxQzo=;
 b=sCL6+5iEHfn9VeCik8RlMKaxwHOAO2DZWtqTs+qX5gXf1CWYxlG027/5RSoW/fhCZ1027IBtVOFoECU+xaq1CloR/5D5892OXJg7Dr9lRTmuTufRu3BaVJJA2j6MpLFdkrMzSGJma/Pbf7tdm+cxP7cOm3DOC+MjvHrT3/DlB/znU42885jJ7onF1drv7fzdnNVuTO/lgrZGesvhD7nnHTRZfrWcUgYoGWbicuvZ+UbyHtAG0TKWUY/ngACKHLldUHhCGrWInaG6EbP8HvKIm5Xj/YQEcMekLtqt6jbfWgIKsjA04nhf+49NkjLA4llZIaPSI47d0Swqpa/nUC+Z2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wtMAxIwO31ig9ElbGgLdbbE0mNZPPHqOGfs1vzaxQzo=;
 b=YVeK0AHiFs1bcCS3sgHEktWsl34qtV/zwhVAN7N0BiXpVfx6UYEnUaYR5H0II2jQFl2HiXqqfybP4WpIqAL9y2w0Bv11krxfIsEf7EKck6slEBLjcHokLiX7FAMF5FNJvRxaRipRc98V68zKg2Dh4xh2i/j/w95ig9NoJay53yA+MiT7xQvOT5U0I0asjn1DlXNT/bOWVNd1U0uKUna6kDAr2zghbGSNh984+jHIYdke4TumxMKrbJmDcDgpzZcxm1/TnFF/gQ6aQcao0DROa5HuMY0++XwhK4Q2mILKhOO3w7+0UaIl3B9Gk7YkmRZju/CXu56ZRIgy7DsJhLv7rA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by LV2PR12MB347031.namprd12.prod.outlook.com
 (2603:10b6:408:417::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 11:14:33 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 11:14:33 +0000
Date: Fri, 11 Dec 2026 22:14:27 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alex Williamson <alex@shazbot.org>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, 
 intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, kvm@vger.kernel.org, iommu@lists.linux.dev, 
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com,
 Dongwon Kim <dongwon.kim@intel.com>, 
 Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com,
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com, 
 Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org
Subject: Re: [PATCH 00/17] dma-buf: Introduce dma_shared_buf and
 dma_addr_list to replace sg_table
Message-ID: <axvYkrDfjZNDE5pl@nvdebian.thelocal>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <429082c4b6a5f340439c77b864eb01df518cec56.camel@linux.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <429082c4b6a5f340439c77b864eb01df518cec56.camel@linux.intel.com>
X-ClientProxiedBy: SY5P282CA0171.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::29) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|LV2PR12MB347031:EE_
X-MS-Office365-Filtering-Correlation-Id: 46662f47-4ccf-48a6-c3df-08df5777eedf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|7416014|11063799006|4143699003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261022113327099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: zoDIl8NS7kffcNfTha14Fu2Z2ln2Bh45nOCOdGABCyxWuGL0mCBS4NMV72WquQt5lIFE7VpP+LQtfRgI+T4g754W1sB/pYz7TH+KJyaep50MqWBLE1gNiBmW+TLX9vNcyYWvSL8T/B5j8sCiThnf8qbOvOU5BrYnyou+HHHyKpafCdDVoTv2oSs9oIchnnk4Y4/daLTM5qxPOjU9DPjPLMlDRS9B3RwnrnYAVUuqNN2sdhSJezUuN4NGKC10qezZhnLjYiKSsZ/n0aD5lTxx2zlSfduTi194IQFqUz1zbebCO6BGPd06Ca2o58+v5cG4Xgf14EaZAPozvugAF8PZsT0P///TA3JON4fpJKwW1ZGl/a8k72jUu1utVS0xxNB+EhZHqR7qB6wohUY3fbv0MvfjpQn2hs+5e3Z+kCoBwEIM59GvYmfpd00FFXOYGFRaXwqxRewifwt3VjuD0zx8boUF8tQWUsoIO4WCNC5njzCZ170hLh12xfDCx5oRCM/VqE6MBG6f2uf+chhkBa8PeOxlx+u/MwbYFFGDySRyVq7nz+QNnujggI6SSt5XHLih0oC0FSl5Stvl24yHRcfZ085Dj7hfLgeZPbwEHJqUrUtBtLf/9PnxPkSMb6pMs3WbwxZu4XlC/8WlW4hoWAj986x6n8WB9PfxnIbRNeVrT5k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(7416014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022113327099003)(261026140227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?R1dgYiTRvPWatPwClqOR+lh8Ofya1hcvMuBuSImOzXCH0JlzHbRv1bUmZV?=
 =?iso-8859-1?Q?9m2wxzYvx7vfaZdRWPF0I9Lr4F8dwbJjccpzmguI2m+F90wwKinG9CdgCM?=
 =?iso-8859-1?Q?0/YW10xcL6ZIHnpXCLIEI2/JdOsnXIkkPE6e35fxnFT9OaRX8DY94h4bqA?=
 =?iso-8859-1?Q?6KkiAo+Pcr0IYQV5dQhCDWCmY6WRarSoIz/BdySYtuRQQCrBluFc91XWpu?=
 =?iso-8859-1?Q?J0RU3EMEsSXpcO94WZshZ9b0B3gKlVgseMD6xmpd5VCoFYjQjY1pqM3zIC?=
 =?iso-8859-1?Q?tmttU5Zd5QcJ+xKddIaXYjO+42FsrIV6ji3Vt5iwOV3f5e8ItOkUuv6vgr?=
 =?iso-8859-1?Q?gtTGmIRS6snUPQi7LsVwC/7pOyGn43HevPXco/ElRw6usZ2Int1Gati3DK?=
 =?iso-8859-1?Q?HpGDTFrknYm+1N1pwaXflGICa/c1MQZKfyj82j6uAg032H0rQz5j4ZOJkX?=
 =?iso-8859-1?Q?E3xIZsXTl4Y9me99PvAdntU5bjvsWk3sfi6DUuMVsm1YG8eThKy7CadI/7?=
 =?iso-8859-1?Q?0dnjrYqCLz0Pg9ZILlo/bqL+JbROb0VM6t83d0Z8jp5NfRkgfzM8fewU6j?=
 =?iso-8859-1?Q?oSAUrypNsC8VwzYfvsCwHqDEVNUiuekIMqhL/fsENAQAq6RLLC3FjjvSQj?=
 =?iso-8859-1?Q?eGavp51GLz4hBE3MDiQsfytbu36daUdrW9qFdyGd9mwn+KZByLgwlIOQMw?=
 =?iso-8859-1?Q?odMt9RxdnYAByEzisdo7mFTErLxz14WZU5ehTps18FQnTlRfRPF7LEHgBv?=
 =?iso-8859-1?Q?g+53AFpNe/ZQiJG2mtd4dafsc8+b9pXpIbOv565WvsqWo4UChmOxukT5IM?=
 =?iso-8859-1?Q?knDuW+gv2vVSi1S9ot+rAuNifXZjQaDBYQHpv+wEKNMt2zSgw72I08wFoT?=
 =?iso-8859-1?Q?NGz0XXdaAdDc39hG1KNdnqGtEPz3YuErkigkNs25tEJgfj9SVaP/9Ff3Hy?=
 =?iso-8859-1?Q?X1ZgD9PJZ9Ft1tC8NDaXKwio3RYesyaL3F1c65uez3inILiLavGC/a2cU0?=
 =?iso-8859-1?Q?VW+XSFmYRZhbeu6mqT809uMz+Ixp2cbYF3JyJbF9QZaiDRpPyRjDa4W6Wm?=
 =?iso-8859-1?Q?D7teKGfmoCuOqKJjw29H7iwQ4SuPM1RpAhc7N9ShWgh8/J9IcW8++W/iQ5?=
 =?iso-8859-1?Q?9StmevQF0k4t41Z3i8adgxfj0cg08cijfntFCqztHX1wyGsAPL/AdnCAvE?=
 =?iso-8859-1?Q?hZxWY6MPD6PeTxmZg7gKyrsRp9QVKJ4SLKTvlDeHMZPKIjA5MRFISATwUg?=
 =?iso-8859-1?Q?jiZXBc53QwCCqoT/OxPf7z2zv/iBMiDFZ5MEbU0MU8C6bJkCjbEUUT9v1+?=
 =?iso-8859-1?Q?n2n4+dC/bLf93DR7S+XlbQFtEDOCh0MT9YhNG976jLvQWHJGu2sxv1mPWg?=
 =?iso-8859-1?Q?agPdE3yu3x+thPMT02i7JUU7MfTdAsf6AGQIH+8/nr+bSA1Kwt605rSY9b?=
 =?iso-8859-1?Q?miqydD8iVxYNvVRQBa7tUb1dNXeBtqUujRqF75xnYTpmM23+Q0bXATudzr?=
 =?iso-8859-1?Q?w6kM7il1IisSer9CEzHFXC5B82LvQpnZGO27dykzVRPh+JVQF+dv5tlbHC?=
 =?iso-8859-1?Q?KOLw2nr3eonQbvxJ5kSH5D4EYGoMlNvalOgmUHrw6VbjN+s8D6XzZLhNkn?=
 =?iso-8859-1?Q?Rp8ri+ve549pILxKx3+5jlJBnOCbKius2ih3xgZ15/5EXpJAGpBc9xfOFt?=
 =?iso-8859-1?Q?cmokCLMQS1okCyixlfYubHU7grqF92xt4bchED51Ux9Nu81Ob88vlu3RIb?=
 =?iso-8859-1?Q?cOIXN2JpRjZRE1PhsWlWTndBRftKGhj2mw7xivNKuQ7kXS/WDV50C4rsI6?=
 =?iso-8859-1?Q?X4S27ZfR/Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46662f47-4ccf-48a6-c3df-08df5777eedf
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:14:33.1196 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IMClcQUPTwH7IhIQwxkFsms8eRjFE2XJgMEsb5Az0I00p4j3X8qzj9UOUq2ckV+nmaUWVtTmEtDP1fyxA0LOkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB347031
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 at 20:17 +1100, Thomas Hellström <thomas.hellstrom@linux.intel.com> wrote...
> Hi, Alistair.
> 
> On Fri, 2026-12-11 at 19:31 +1100, Alistair Popple wrote:
> > This series is a continuation and rework of the DMA-buf mapping types
> > series based on feedback from the DMA-buf maintainers.
> > 
> > It aims to allow removing sg_table usage from dma-buf whilst also
> > removing the private interconnect hack in iommufd. This also allows
> > iommufd to map other dma-bufs. The aim of this initial version is to
> > gather further feedback on the design direction.
> > 
> > It is a simplification of the dma mapping types series [1]. Instead
> > of
> > trying to solve both the data-type and buffer placement problem in a
> > single series it focusses on the data-types and the usage model for
> > those. Buffer placement can be dealt with at a later time.
> 
> Does this mean that any interconnect negotiation and re-negotiation is
> intended to bolted on top of this if implemented? That is, included in
> "Buffer placement" in the above sentence?

Right. We haven't really managed to get to any sort of consensus on most of the
issues around mapping types. So I want to start building that consensus and I
think that's easier if the scope is limited.

I do intend to do the interconnect negotiation/re-negotiation though, and I
wouldn't be opposed to re-integrating it into a single series if we can at least
start to get some agreement on what an acceptable implementation of mapping
types looks like.

Thanks.

 - Alistair
