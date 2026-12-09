Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394CE606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HUusNPqo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AA1B10FC11;
	Wed,  9 Dec 2026 07:09:56 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010050.outbound.protection.outlook.com [52.101.61.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84E5310FC11
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:09:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q4kbQpFQdWZVo48yKIyOzpUYxq7RN/sC7ktFNcDDbvq7EvSVmhffgUrmp6Ev96bICKoPHBp57mfCNmsXRB+6JZy8IN6PA534Nh4IG9lZvYQD3HY8nD1QaT8oEc5JCB/Dp7LIJGuJX0p3hmd5XUWGZbj2CNN7Pq0stkE0a1LOo+lfCLNGx8+6qBRXlS7aFWAK0jYj+ztZtLJkcBqoSuB2sokwFVvTnw/QxqPP+9sez5GwzezVxwG1ya7FhjeeAII7lbDsZVv3Jwro4TzqiwS5NtcpdykJh7Qnj7jePXo2R+UHsIVFRiHejiCF/rW2Iw64dB0HKB+Kc7XlCawyLa25lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+EEOLkk6W+7y+wWF9F+TaRxFtIJt/mCPQMy1sVCwWFY=;
 b=FqV3ibqD989ZNBDEMDrZ11q8V/O4CY4v+hULLHJNcU/up72abNA0WcUdlO2pLPgX6QyacFwarGT9TBdRAezvDwBRz+kx5KEtnZTkhT2tWwW5SmvV24xpnENWHKKu9ntxXdAxfCYmHdEXGJH80CLnDigiqx4sdS/T72E4mUg4wJ35kvxwYiTVjcwmbIhwNH331w0glkkMdq5gS+Q+qtes6lPR/Xhl2MaKPy2r04hgkPqeBgxeJlcBiRTayiniAYRM4x8Sj8RnUoYdfsZU1nJxdNxu2vqgXDUPtFS3D46F7YJWRQpC0ZRqD9AKU0HicT4DKbZR8rZwoEd4STy7XqO33w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+EEOLkk6W+7y+wWF9F+TaRxFtIJt/mCPQMy1sVCwWFY=;
 b=HUusNPqoJylsrjj1GKU2xBfkKzNhiq4U+vry+/bagehBsv9NinNQmJvngAI+9dfMYMqTA9x7FXIOy1iZXw8/kjUz9Hc2wqn8iW70cu1HYbHtVQw+wfu6TRSujXX4KAh0sTp+H3VPBkQuJhw3R2tIKcQzkZzV44B6OAJ8EdCCaXT8zgj7NhT/Qj8zXh95L4jnHTIKivlIx13BrpdpKSX4XlspGk5y5pkieISAwVGEU+wHhbCsP3bT4fsjNmcNVmoJF2T1/74jP0Rd8DNxMvqYDNFpW45ELxrpjxvFlvimWhEMXJsFhmYiLJRgTCq10yKuTigPjX6WJ9HXGMQRd1aRsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BL3PR12MB6595.namprd12.prod.outlook.com
 (2603:10b6:208:38e::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:09:46 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:09:46 +0000
Date: Wed, 9 Dec 2026 15:09:40 +0800
From: Richard Cheng <icheng@nvidia.com>
To: mhonap@nvidia.com
Cc: jgg@ziepe.ca, yishaih@nvidia.com, sumit.semwal@linaro.org, 
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put the
 MSI-X table on them
Message-ID: <axj1yZ7hhinkxnZu@MWDK4CY14F>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-9-mhonap@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206123843.1727988-9-mhonap@nvidia.com>
X-ClientProxiedBy: SG2PR02CA0150.apcprd02.prod.outlook.com
 (2603:1096:4:c9::25) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|BL3PR12MB6595:EE_
X-MS-Office365-Filtering-Correlation-Id: ee435766-bac4-4d24-8f56-08df55c36812
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|56012099006|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|22082099003|18002099003|11063799006|4143699003|10067099003;
X-Microsoft-Antispam-Message-Info: N9KbnPoeHjN0ShMSg5FAFGbegUbk3u/fGbaA2NhKaR0rV0uX29PbcV5hVJp6FF92yqIDHGRY8HxmafCFUJ5gzeOvum/hwaXV+DRwhsuwK+igc2w4ktMQG8AGxTnzkC0Hrl/cymWU4NO3Cm03jkUM95W9PFdwlYGAzxuAFO6X3P3FgdaY+BiGwFV+CIG+ZrsnwlAe6PTgdxEB6t8byq+qeRNT3lrRsVsOAeb/5cHr/yg3ZCKrNDy5Sc9kZVBmDrinhBW/wxC9XBgn0AmmT7taCe6pHAwfodY4nxCNFt25fmSf7UAXDvbprOA14DhwlOlaQu1XP88BanvfHv7ydWcJzypDJULbn63JiI2gyuQDTLDCKgbCgpwb5LLVawvtyCf2cETviWYqQM0Sbylob/jsuklxssXyFIv/l5lcE9xhhAc9qPv0Xb5ej/CVrdE5NkvakhfLFFEg4WhM7bWhNpxs8GqdZiSn6DXSvsKRyhtmMZNhfYU9Is0FYGum7KIf4nffvxG7yN9HbXqR5bq1cEY056hO6t8GZx8Sp36A2szKrPXPD24dkkl21ssxfuaj+3g8QjbaqVST4Fef2MB1AVFjAwbTeSpXh8T5IVeSK1NcS4FcbjiwrEfiNNu5z4cpowl3A/OMxt+7PzGUd2L0dxlzaTwgXDUsnI/GS5wGHZsBBpQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?h1Zf4w1ECIvl/p/m4KZkkKTr4XAnAwOUsAkY8jcVfPqkvJ0tWLqiO0zDV2g1?=
 =?us-ascii?Q?r085fJVOipKeMWmAaeoQStRc5VCLMB2LatxldwLhwW/o6GC2fnYQH00Jxj0U?=
 =?us-ascii?Q?PH31eyFP1Uj/Ax2tfohfPf67n3XMrlZ+NA63bQG/fEAKDuuiFZl4NpC+gpc/?=
 =?us-ascii?Q?FNt5iTKaXefmcyjYKK60MAyTIJjXJxQmnA0LhbjuaQ+lWz2Tl5Xeld3gKmfC?=
 =?us-ascii?Q?d4+0S1hxCOZ9UazPLOftknuEVjnWZR1QOcZMjdms4GFuwFZlOUFSOLQ45CpB?=
 =?us-ascii?Q?df4uudpaFeN8U8nqmzk17uWzSFA32fhGiDBFMenF72ehJRYR74vqL5juwxJn?=
 =?us-ascii?Q?szt4/7uBnTRwAXx7W9oEi5hzTrfCiRvUJinNU8mHNvui2VYbf59o450hUW9h?=
 =?us-ascii?Q?JKlOx0aYu/0zZo9jTNmqgobS3x3R/4/44YVjehjXsNNrZAHTQfmj8o12F5kP?=
 =?us-ascii?Q?cfXj8wLD/RTgB92VGaGTrObNnGbXz/NigJCoOevmMtw05Bcg6L5ij7uWPTW2?=
 =?us-ascii?Q?WbD+kEYh+MigymAb1Go9C4YONzLR4BpS/AHqljiUQ7ObUfKnQSIj/2FtUyoe?=
 =?us-ascii?Q?fVEoWadz4YyfAUfkN6IMXcz3oIi/GObvxzyh0KO6dUd3ncIrgFknas232c22?=
 =?us-ascii?Q?Z+vhjdle2raLdrm+3ah04MSNK46SPs1cfdg+wJZC2rga0Gf2w4Nv3Ea6VJqt?=
 =?us-ascii?Q?4kmOyxmIrgZZedjUOIVrNcOjEM9Rl4VF/ITJybFVT8Dj0k+j+AOfv9+f1QLb?=
 =?us-ascii?Q?VLNw7/iKbkNF5YOwnXbFRJyNDn14LhPDOiQHLGxcQMKJxUMuNKPt0ba5Sl3V?=
 =?us-ascii?Q?nTm8JpFvdOYKJXYsBXI1CRH0i7U6wBL3TF0HwpwZOMZmg8vHo8qM9qi2VfaW?=
 =?us-ascii?Q?j3oy5+nVjR8G7vdONI4cYAdWakx1JTO4BLCTJcW6iZtrz65vBzXsTlX4KxuN?=
 =?us-ascii?Q?qxDguJvE7R4X35+UCOVHD8glaL3ha353cf4/5XNP2PlkAcyp62ityUEGOlEm?=
 =?us-ascii?Q?z/KXO2r5y52bzvLXrXuWLH7Rh9eBEVuuWXBvKdxShYWS7xGk7Qam+ETIAugi?=
 =?us-ascii?Q?fsa9tnv0mRmITokUhxYpQ3wWuu/DsUkpuaFZDPwPOSH4wgqHBpZRi08Kl3TT?=
 =?us-ascii?Q?WrJ8LJn4tgT5bgVLwYTpG4jXvT5GQBuOSLOprvANHaO4XkwD/RJz6Yy9ShvP?=
 =?us-ascii?Q?y5P3U0jWwE00J/P5/DIo20JXgBYZ1+wu0wMLgBsYsXKbNvqPYLiMEAcaPrRX?=
 =?us-ascii?Q?F7ZatD57sKtNURv8qjtwQclm7bpatuKqz36rMj5ag4k9hJUrTvtOND0/Rm09?=
 =?us-ascii?Q?GCl7Xc6yjQFhNvap9GNxdmN32ymIVpO2B6F6jgxdZonZ450uYRMv9pSvQu3a?=
 =?us-ascii?Q?foqNNP7OgNRXq1WeCcUGUMT7U4G4s7zai5UMimR5nlDt/RCkzdH3wn9GLuSk?=
 =?us-ascii?Q?bfDcD2lEJfsyvX5VlutxK4UlfFkBj6Utdd+IMfSQqkaIEx1ISLeiRg19iK4M?=
 =?us-ascii?Q?066ZGFLJkdDaAg5Ki0MK+BExcX18CCzXYZWGNQk2mM7KZ/dUWNPK0qdjqqND?=
 =?us-ascii?Q?2wG3Cyd1QFkwTfc1cPJeVqHDQNXhmNdy8AWaGaKskFMMFhq4ooYYIjBCDRRN?=
 =?us-ascii?Q?8ScqjDpEpDQLbVNFu7Ejs96voWJ6TH2yaGqhqlEEacJQYEl4PARt3oDJug5I?=
 =?us-ascii?Q?4l5LE014YDp9/nRvQAbLVr569NfWaCEkIhrLpsWprLIc9rji7kypH5/J1UpW?=
 =?us-ascii?Q?gSlEy7bIeA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee435766-bac4-4d24-8f56-08df55c36812
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:09:46.5731 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ShhwtZuRt6/fwT+G7m2cnIY+117VSvvYZJ37cI1NGhtFYy0cPgyJj7RWm6p2JIU5VD31ddti460JG1LQDN4q6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6595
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 06:08:42PM +0800, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-cxl will add the HDM decoder registers of a CXL device as a
> second excluded range of a BAR.
> 
> Keep a sorted list of excluded ranges for each standard BAR, built in
> vfio_pci_core_init_dev() and freed in vfio_pci_core_release_dev(). The
> lists do not change while the device is registered, so readers take no
> lock; a range added after registration gets -EBUSY and a warning. An
> empty or overlapping range, or one past the end of the BAR, gets
> -EINVAL.
> 
> Decode the MSI-X table location once, in vfio_pci_core_init_dev(),
> instead of at each open, and put the table on the list of its BAR,
> clipped to the BAR. A config read error fails the init with -EIO. A
> table whose BIR or offset is outside the standard BARs gets a warning
> and no range. The ROM BAR keeps its list on the stack.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 136 +++++++++++++++++++++++++++----
>  drivers/vfio/pci/vfio_pci_rdwr.c |  16 ++--
>  include/linux/vfio_pci_core.h    |   2 +
>  3 files changed, 127 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 92887de0c83c..84d178d72bcf 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -580,7 +580,6 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	struct pci_dev *pdev = vdev->pdev;
>  	int ret;
>  	u16 cmd;
> -	u8 msix_pos;
>  
>  	if (!vdev->disable_idle_d3) {
>  		ret = pm_runtime_resume_and_get(&pdev->dev);
> @@ -629,22 +628,7 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	if (ret)
>  		goto out_free_zdev;
>  
> -	msix_pos = pdev->msix_cap;
> -	if (msix_pos) {
> -		u16 flags;
> -		u32 table;
> -
> -		pci_read_config_word(pdev, msix_pos + PCI_MSIX_FLAGS, &flags);
> -		pci_read_config_dword(pdev, msix_pos + PCI_MSIX_TABLE, &table);
> -
> -		vdev->msix_bar = table & PCI_MSIX_TABLE_BIR;
> -		vdev->msix_offset = table & PCI_MSIX_TABLE_OFFSET;
> -		vdev->msix_size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;

MSI-X table location and size used to be re-read at each open.
With this change they're read once at bind and never updated, while
vfio_pci_get_irq_count() still reads PCI_MSIX_FLAGS on every call.

How can you guarantee the table size/location won't change during vfio-pci
stays bound ?

> -		vdev->has_dyn_msix = pci_msix_can_alloc_dyn(pdev);
> -	} else {
> -		vdev->msix_bar = 0xFF;
> -		vdev->has_dyn_msix = false;
> -	}
> +	vdev->has_dyn_msix = pdev->msix_cap && pci_msix_can_alloc_dyn(pdev);
>  
>  	if (!vfio_vga_disabled(vdev) && vfio_pci_is_vga(pdev))
>  		vdev->has_vga = true;
> @@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct vfio_pci_core_device *vdev)
>  					      VGA_RSRC_LEGACY_MEM);
>  }
>  
> +/**
> + * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from read and write
> + * @vdev: vfio PCI device
> + * @bar: BAR index, below PCI_STD_NUM_BARS
> + * @start: offset of the range in @bar
> + * @size: length of the range in bytes
> + * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
> + *
> + * Ranges on one BAR do not overlap and lie inside the BAR.
> + *
> + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once the
> + * device is registered with vfio, or -ENOMEM.
> + */
> +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device *vdev,
> +					    int bar, u64 start, u64 size,
> +					    u32 flags)
> +{
> +	const u32 valid = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
> +	struct vfio_pci_excluded_range *x, *pos;
> +	struct range r, bar_range;
> +	u64 bar_len, end;
> +
> +	if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
> +		return -EBUSY;
> +
> +	if (bar < 0 || bar >= PCI_STD_NUM_BARS || !flags || (flags & ~valid))
> +		return -EINVAL;
> +
> +	bar_len = pci_resource_len(vdev->pdev, bar);
> +	if (!bar_len)
> +		return -EINVAL;
> +
> +	bar_range = DEFINE_RANGE(0, bar_len - 1);
> +
> +	if (!size || check_add_overflow(start, size - 1, &end))
> +		return -EINVAL;
> +	r = DEFINE_RANGE(start, end);
> +
> +	if (!range_contains(&bar_range, &r))
> +		return -EINVAL;
> +
> +	list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
> +		if (range_overlaps(&pos->range, &r))
> +			return -EINVAL;
> +		if (pos->range.start > start)
> +			break;
> +	}
> +
> +	x = kmalloc_obj(*x);
> +	if (!x)
> +		return -ENOMEM;
> +
> +	x->range = r;
> +	x->flags = flags;
> +	list_add_tail(&x->entry, &pos->entry);
> +

Hmm can we keep "pos" just inside the loop instead of using it outside ?
if you want a var that can live throughout the function lifetime you should
explicitly name it.


> +	return 0;
> +}
> +
> +static void vfio_pci_free_excluded_ranges(struct vfio_pci_core_device *vdev)
> +{
> +	struct vfio_pci_excluded_range *x, *tmp;
> +
> +	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++) {
> +		list_for_each_entry_safe(x, tmp, &vdev->excluded_ranges[bar],
> +					 entry) {
> +			list_del(&x->entry);
> +			kfree(x);
> +		}
> +	}
> +}
> +
> +static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
> +{
> +	struct pci_dev *pdev = vdev->pdev;
> +	u64 offset, size, bar_len;
> +	u32 table;
> +	u16 flags;
> +	u8 bir;
> +
> +	vdev->msix_bar = 0xFF;
> +	if (!pdev->msix_cap)
> +		return 0;
> +
> +	if (pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS, &flags) ||
> +	    pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE, &table) ||
> +	    PCI_POSSIBLE_ERROR(flags) || PCI_POSSIBLE_ERROR(table))
> +		return -EIO;
> +

Originally, the read happen after pci_enable_device() and the function
reset, and its result wasn't checked, now it happens at bind, and it
can fails where it used to succeed, I think the change is correct, but
have a problem here, if the device is inaccessible, e.g. return all-ones,
can the bind fail cleanly ? read an inaccessible device doesn't seem
a safe choice.
 

> +	bir = table & PCI_MSIX_TABLE_BIR;
> +	offset = table & PCI_MSIX_TABLE_OFFSET;
> +	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> +	vdev->msix_bar = bir;
> +	vdev->msix_offset = offset;
> +	vdev->msix_size = size;
> +
> +	if (bir >= PCI_STD_NUM_BARS ||
> +	    offset >= pci_resource_len(pdev, bir)) {
> +		pci_warn(pdev, "Invalid MSI-X table location (BIR %u, offset %#llx)\n",
> +			 bir, offset);
> +		return 0;
> +	}
> +
> +	bar_len = pci_resource_len(pdev, bir);
> +	size = min(size, bar_len - offset);
> +
> +	return vfio_pci_core_add_excluded_range(vdev, bir, offset, size,
> +						VFIO_PCI_EXCLUDE_READ |
> +						VFIO_PCI_EXCLUDE_WRITE);
> +}
> +
>  int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  {
>  	struct vfio_pci_core_device *vdev =
> @@ -2185,6 +2280,12 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  	INIT_LIST_HEAD(&vdev->dmabufs);
>  	init_rwsem(&vdev->memory_lock);
>  	xa_init(&vdev->ctx);
> +	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++)
> +		INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
> +
> +	ret = vfio_pci_exclude_msix_table(vdev);
> +	if (ret)
> +		goto err_destroy;
>  
>  	return 0;
>  
> @@ -2200,6 +2301,7 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
>  	struct vfio_pci_core_device *vdev =
>  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>  
> +	vfio_pci_free_excluded_ranges(vdev);
>  	mutex_destroy(&vdev->igate);
>  	mutex_destroy(&vdev->ioeventfds_lock);
>  	kfree(vdev->region);
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index 66616dfbe63e..f4654b565da8 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -251,7 +251,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	struct vfio_pci_excluded_range x = {
>  		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
>  	};
> -	LIST_HEAD(excluded);
> +	LIST_HEAD(rom_excluded);
> +	struct list_head *excluded;
>  	resource_size_t end;
>  	void __iomem *io;
>  	struct resource *res = &vdev->pdev->resource[bar];
> @@ -288,7 +289,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  			return -ENOMEM;
>  		if (rom_start < end) {
>  			x.range = DEFINE_RANGE(rom_start, end - 1);
> -			list_add(&x.entry, &excluded);
> +			list_add(&x.entry, &rom_excluded);
>  		}
>  
>  		/*
> @@ -300,23 +301,18 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  		 * worked reliably for years before qword access is enabled.
>  		 */
>  		max_width = VFIO_PCI_IO_WIDTH_4;
> +		excluded = &rom_excluded;
>  	} else {
>  		io = vfio_pci_core_get_iomap(vdev, bar);
>  		if (IS_ERR(io)) {
>  			done = PTR_ERR(io);
>  			goto out;
>  		}
> -	}
> -
> -	if (bar == vdev->msix_bar) {
> -		x.range = DEFINE_RANGE(vdev->msix_offset,
> -				       vdev->msix_offset + vdev->msix_size - 1);
> -		if (list_empty(&excluded))
> -			list_add(&x.entry, &excluded);
> +		excluded = &vdev->excluded_ranges[bar];
>  	}
>  
>  	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
> -				      count, &excluded, iswrite, max_width);
> +				      count, excluded, iswrite, max_width);
>  
>  	if (done >= 0)
>  		*ppos += done;
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index c13d3e5ef6b1..d8e6dd6c6a2c 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -152,6 +152,8 @@ struct vfio_pci_core_device {
>  	struct notifier_block	nb;
>  	struct rw_semaphore	memory_lock;
>  	struct list_head	dmabufs;
> +	/* Set before registration and freed at release: readers take no lock */
> +	struct list_head	excluded_ranges[PCI_STD_NUM_BARS];
>  };
>  
>  #define VFIO_PCI_EXCLUDE_READ	BIT(0)
> -- 
> 2.53.0
> 
> 
