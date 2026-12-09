Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE52C606A33F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=afgnG/8H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2818110FCC3;
	Wed,  9 Dec 2026 07:13:10 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010068.outbound.protection.outlook.com [52.101.56.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1BDB10FCC3
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:13:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SEpL8W0kV3d1NBe5ETyaBHSLAbY4mN8l9w66SkARpVnLp59StVhRJnlWSGAKe4p43Rsmm1gt7sKX6A8oxuZrRQye30jYhxnuTfhCX2wJGBNDX/srM90PskbaTcYXcE/jPm/YzphEQbzXFmnMHHJWkHcaAdoy/o0sgSY0DsnX5oJmZWUR6nF+n2vcjjImhkvZvMt0ptbJYbq60/ko+rxiR5CiZFKTUuWtQV/YqcEan0it6p19QIrJ9YPko2R6UEtkRMC/nXNbszP3gM6EP4F60lvg3AbUVJah6TkcKs9iOshFfQJoT01GvIzvk9vhfDPC1VPVhkOHJsynJp8LGVWehQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ElLjBWgqXzv7Xr3nttpH5poZ/MUaxXJK+K7CJyAlFq4=;
 b=W59zuAfhODdrXhJbPhLPnCG6G7cpNh1mO/jlgYWkEKbMwAz15RDxiVgATmPSVznnty4GpdqKY5kSPv4mQh0ehfPiIfeFtIN953cqageKg/xYBDDYcFdxznLBQ85zGdgdPUWghyPzqePzj9/nhO+gGluI8Ys4vWErR01xzufffYgxlyxtc7QwnrTdf/i91Vs86pvAHUofgk61Mg24ZejuXrBkZw5TaWvj0uJB0mYOwNDkkK1th2OmfUmrCXqOZnbrMu/vrCzh/hd/Qjj02wSIDNRBRyvcK7OWC380zwp8X9+vFFsTK8jHXNOIR2Ye5VAzr9P5A+hyvL1mQ7F+lPJV7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ElLjBWgqXzv7Xr3nttpH5poZ/MUaxXJK+K7CJyAlFq4=;
 b=afgnG/8HXw4AoscnLvjYQatSFYQmSJ9LJSiVjqqB4+kUxM7He8feLj+uH30CAesSP5udYh7mYYavq5lQLSyfuFULovuALsfELAFxfN7kglGufVLENsslJul1KuwWxiASCdCQyFmv05tqLV/Tq5IEJkqCCHCOnqxQdtCxv3zg3GOby9UqdR2PMpphOz0HWpr0Fi3ZPtvwQs0eeqpaT9a7oRrrg4cbi60YI0UkV5iLk2KMavWuY5ypZGDriGA4Cf3GF7cusQZWxuj1F2z1zBYOA+wcAg5bml6w48X6GMrm5bpU7KwRmCkZus1K1iXchhuXvQzA63xoPXDjG5pCfere8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BL3PR12MB6595.namprd12.prod.outlook.com
 (2603:10b6:208:38e::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:13:00 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:13:00 +0000
Date: Wed, 9 Dec 2026 15:12:53 +0800
From: Richard Cheng <icheng@nvidia.com>
To: mhonap@nvidia.com
Cc: jgg@ziepe.ca, yishaih@nvidia.com, sumit.semwal@linaro.org, 
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 4/9] vfio/pci: Refuse ioeventfds at an unaligned BAR
 offset
Message-ID: <axj-8ISeZ4AIReMA@MWDK4CY14F>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-5-mhonap@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206123843.1727988-5-mhonap@nvidia.com>
X-ClientProxiedBy: SG2PR06CA0246.apcprd06.prod.outlook.com
 (2603:1096:4:c8::25) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|BL3PR12MB6595:EE_
X-MS-Office365-Filtering-Correlation-Id: e983a5df-ed53-4a70-63ca-08df55c3db57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|260925021311599003|260925021911599003|56012099006|260925022911599003|261009223027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|22082099003|18002099003|11063799006|4143699003|10067099003;
X-Microsoft-Antispam-Message-Info: QdQ+BJnE5rw7LTDLk1OmbM+2BvuA8NZu/mpdsYg1eVJWgihX58P0XQ9naiNXRCgd49PnL4KYuz6E+WuSDQzl0qS4pjDBpIgcTH7uaNgXMk0gFYzwIY7o3Ul3qHWDofO7rkzsUJqTip/HyyCZs7JpfDS8XwsPxXNZ3Bh3xeJw/n+F+nuhwjb4vbRxjMwxk1SDA9DeRNf8vrDBTqbS+BeM21nkJlKV18BKEPv0H1CAGN74br2LdQE7+HqEjOFsmeqSY5KUVMWXZEWIUXSWWj3mqnbhyBvhfQzRUMNucpVsQat+V0dN7aJKRuGDgy0ifDuOGo0j9d9GJ0VPybtUV8xi0DzYGOD13HlphPPPvZEc859I48J8ae/8lmfd9UkSN7jfrTtAaVFTbW36ZxbzItgdwbzIfyR0N6uN0sXqusNgqAMxeQWz0WlucxvcZ4PlfhySV380BU9ictoPVmIwc9jsGjyy38/c+8EghKABfhmGM0gQEMeKR2a91L7HL0p9fZedMwRd26LDyd1eFbNaOIsC7khGr+t4mXJi5JuGGSDlsSoR2SiPYHYWgYyU0+Bvs55NNXv/G6id1N9anK7zh4iMAHjio4R/JrVqVOVpSpMcQvfFVc0wRjudgjVzf8w032ADGPkv1eLBUUfwyM+CVLFKhCOtFykfd5klQ1b2n8GiJHc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(261009223027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xZarESO9doaxkmRrWYh2Hw5kgn56ShVsuivKX2IkhehOmlJ02ompQOEFHYGe?=
 =?us-ascii?Q?7AKBK4Wv0uMPw2C7TpACYglz6Vg+TOyfnDVAkIp8nfTE7GZXZ7azRbrLUa3s?=
 =?us-ascii?Q?FwA/E2hLlMfzOiX+fh9WDSvG5vb72fxFKuyFduz0md65xi8qiqxTcWJLCNxC?=
 =?us-ascii?Q?/WTYq6nfrquUkYCO0vL6x0kCYH/g5thmV3VPPfTsSezYF78gTMP38OBrj5e5?=
 =?us-ascii?Q?qTaNd9ntCdwos0vZxqwTjqvtH7icS6ri97puRXwOdhysEZ02vpzwBmP+2XA6?=
 =?us-ascii?Q?dO9cMm478Xq4V+41M5O24g0f+/G9WgxIG0oVkCd6lF0USM26WbrxojcE9WAB?=
 =?us-ascii?Q?RmeL/d6GpeyXd6aOJABJEN1IqzI9NPZUq7K6KwqEiT6M6zTvtV2tbtVGWX9R?=
 =?us-ascii?Q?PIQ80wRFwrCOe+3OnQIdtUW5Sscq+7sUA6fjVfC+sRW4yqnll+1CR5Mjoger?=
 =?us-ascii?Q?ShoJBW9k5uvAHwqUjKO4/5kpGhJ/48cHay4KmopLx7RMtlGnwVfMgKkfyW+l?=
 =?us-ascii?Q?nDCnq5s3bkLD169/r5NQl8YcSWcBEC21v7V/LiIJS2Z8LHj7DQEVPB5J9Rn1?=
 =?us-ascii?Q?NpPGZMwSSw9hz4DvUBgFgxTtidfY7WRCcd3At7bVb4ujlt9S+LS1uSndvy7R?=
 =?us-ascii?Q?YKnTdQfp7wUHv/qxH+UQoqSY9kaLiOgiWc1kEUfCJZoVtmvyR94i9el1SS++?=
 =?us-ascii?Q?vDQehWczqh1m+jumRMgsIQTlwbBge2KMDZ0epyvxR4h0tPxXa04GJj+6VSDn?=
 =?us-ascii?Q?40oI+xpt57NofW90YQrChZkoU5huMN1jn0nmHcAzc5T1Tkvwq+khBJ6YZAjw?=
 =?us-ascii?Q?b7PG7cKzScfCHAb2vskjhrIH+luG+LT8Me3igA9rlkIcC/xkjwr8lx+FGHRh?=
 =?us-ascii?Q?BboboguY7QX/FbmS0V2PeFPdZ4pQmJ+pYsvxIhcm2x8m3aVIWJud1NJhjQXO?=
 =?us-ascii?Q?Qc9tg84ozkvEQ6KszcsKzBQSrwBALBPQFrrvY0hRsYJ/+O+EQf9MYhffHFOF?=
 =?us-ascii?Q?Fv0m4aGIKYMctYsO9sE6ZIvXUalFIHrIefyijas+4z2wKw7RPpLL7+rAIdaW?=
 =?us-ascii?Q?pU+ckBzxdOFyj1883QBaSvmnTjRZXvHlXvseiZgxoECXqZai7BRRsyryu1ZD?=
 =?us-ascii?Q?UFsNWRGo8ohXMTSIBHbH78k0lmV0lxq1/8xS+9FZvqLISJ/Hj21xJqxGrEZv?=
 =?us-ascii?Q?JiG3eDZ1FW0wKvle4JdE75F4q4VCfCnQT5KPoma8Y4SeF7Yy8Ng8YuwJjUcr?=
 =?us-ascii?Q?hFNjfF3zjiJDy2qtJr5ZZJCFPcN81kR1sobX/RpostgzZU4Z/eubAsVPfZgd?=
 =?us-ascii?Q?wfWmSRC/yZZlge+Ho+fs7EH29MWSioBCuVDzGST11dDQl46IVF7XgaVKWjc1?=
 =?us-ascii?Q?fLqoQ8tG3uV41+2zSiCzboM2m2k6nb6CKdAJO68Zc8yYJkLVuRkArg2m2wWP?=
 =?us-ascii?Q?t5qOwHPkl5mgwTq86yC3ulwvISGOigIrvf8QSRPBSlXA+imQipJzX8yEj2oD?=
 =?us-ascii?Q?hJd1Uli3VlSm47z04yCbfojKiCwVrPxBNVfCJdlPjOLS+qNbvD1w6YNM6MJd?=
 =?us-ascii?Q?xpdzQFkKgiQrNiZmsbIgO9sFMS8eiphTaYhfYYuYLo7BO7gpIsCpP8ashZ7O?=
 =?us-ascii?Q?ZKYUBmwzbVYndbgRdnesEDd1NyRFwXJ5O+D0Z9medmkM+0FBLGhvNFSjDBxf?=
 =?us-ascii?Q?68ZXYQ9K8CrUQ+hc6OLZ93281SXJEy9jEgNhtRisfPY5loESBJ564groIl2L?=
 =?us-ascii?Q?mTqRAxIPUg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e983a5df-ed53-4a70-63ca-08df55c3db57
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:12:59.9685 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T9UYl+BBc96/uLpgqVvbSF4aUJccXucw8ieJdKtPX9XXUbiWltbZ33YSpJQEjKYedqg8Awr6F5w0C3eazSFO3g==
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

On Sun, Dec 06, 2026 at 06:08:38PM +0800, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_pci_ioeventfd() does not check that the offset is aligned to the
> write size, so an ioeventfd can make an unaligned BAR access, which
> vfio_pci_core_do_io_rw() never does. On arm64 an unaligned access to
> Device memory raises an alignment fault.
> 
> Refuse an unaligned offset with -EINVAL.
> 
> Fixes: 30656177c408 ("vfio/pci: Add ioeventfd support")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_rdwr.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index df8848087681..5cd033b78093 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -414,6 +414,9 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
>  	if (bar > VFIO_PCI_BAR5_REGION_INDEX)
>  		return -EINVAL;
>  
> +	if (!IS_ALIGNED(pos, count))
> +		return -EINVAL;
> +
>  	if (pos + count > pci_resource_len(pdev, bar))
>  		return -EINVAL;
>  
> -- 
> 2.53.0
> 
>

So we can make sure arm64 alignment issue is good here, but I think this
applies to all architecture and to I/O port BARs too.
Where in the spec or any architecture says that unaligned ioeventfd
that was accepted before should now gets -EINVAL ?

Best regards,
Richard Cheng.
