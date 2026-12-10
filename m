Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602D8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P6JMMjKc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5EDD10E267;
	Thu, 10 Dec 2026 04:01:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0DF210E1EB;
 Thu, 10 Dec 2026 04:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796875290; x=1828411290;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=iKirczU75fUYjfiAkizQHnctk2UCtTqXuxeZAAmRYmw=;
 b=P6JMMjKcmOm38I5moMYFNpsAiQdR2pjGrtoynCYAmQIb4gnuU+MYwovN
 RbtF7+NJfo3mu5/lhF2HTS3v2TM1yNhAaHhuahR9hvEHtc18Ghbzr3Thb
 oyPeJNCwD5azxdcn1/x7GBokhvKUkGP7TcVVlVowKflmTT26FzwJespEP
 KUseOag41t/mBXHm0Mm92MfgLhKgTIeeLGVb2pvJiAAIPevQQXuusqQSc
 Bt1lParjM7NHmfEzfjrWj8Hq5CSb9FxFIW2/FS3VMZDAOSSy9sw0BpzST
 9mk3v/jgKy/PWFM8aHo4tyHrveUnNCNR0Uh79vi4RvRarxSwRxfr06+CQ A==;
X-CSE-ConnectionGUID: MYXQnl8DSnqrm/iyBwJFpg==
X-CSE-MsgGUID: grncd3UQSHayT3sA2A0SMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5713780"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5713780"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:01:30 -0800
X-CSE-ConnectionGUID: 3VQ/hUezRFWM4tPVWnxHsA==
X-CSE-MsgGUID: 4YjrDuKQRxafHi/N3AFBZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15691502"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:01:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 20:01:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 20:01:28 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 20:01:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BcOIcRFgbxa57RkW7Z58NqytTPOLqHxGj1uA0CQt43ei8DOjsk3lHP+551DrOggnSpQnFfobnwd2VbkoTl9ygCrm9vJZ3n2XZsyVAYJM38PBQJB7KD4ND7j1lRfs8aL2kQvvBKf1AfdTyjU6i16scYchHo9mVZySkbk8aMAhcExiDuAIUXLjFSL3SRMDXTZ4eLO+tS+8GIeVXGbhWHk0ddIeBm+C6yOIyZ5noYkukiAJ6RMpbP3FlaN+ufQ5cLY32nxpJ2Nh9K5ZGVmbwrLmvW0SEJU56MWgUFPKWCTJpcVsIFaxisDVIGjw2ChpBBG+dQ8Mz0jx+XC7g7T3bCcm3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iKirczU75fUYjfiAkizQHnctk2UCtTqXuxeZAAmRYmw=;
 b=fP+XiuSyA7I9O3B3nQSP4JGw6ng5OlRxopMX9o1xd5Q9OBoCoaxlrWnPnV9EqVBvt0+puRHsz2E4iz7Zkg+t4QoQZwDT6Oo+UTcaYKfewEx6aHfsF7VSUCL87kviwX/skkP5fACN+LqCunK54yW9ZU311uZeoSZh78EwazcbWu3iGRz30a+3i/sJnvQIq5hBlLdMP6t3EBiMdKOt3bo/oyoZP2pvT4/brn9+N+Jk/mPLWyri+VgQb31eq0QJBCIDni6CxORHGWcq/pKD8lzhPWGHe7zdv/h7l/N0QCDWItl6V7eJwFL40mkm3+oNJdsMXYkxVXKz8SLvA7w1bB+sHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MN0PR11MB6208.namprd11.prod.outlook.com (2603:10b6:208:3c4::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:01:12 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 04:01:12 +0000
Date: Wed, 9 Dec 2026 20:01:10 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <hanindhito@bagus.my.id>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] drm/xe: Return the mapping error from xe_dma_buf_map()
Message-ID: <axokBm96mSGiYdIz@gsse-cloud1.jf.intel.com>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-2-e2c3d54001b5@bagus.my.id>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-xe-dmabuf-segsize-v1-2-e2c3d54001b5@bagus.my.id>
X-ClientProxiedBy: MW4PR03CA0131.namprd03.prod.outlook.com
 (2603:10b6:303:8c::16) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MN0PR11MB6208:EE_
X-MS-Office365-Filtering-Correlation-Id: bfa0496a-9ce4-4d0e-b1ca-08df56723ab4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|10067099003|261028144727099003|261026140227099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261022075727099003|261022105027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Ygp8gemD/no+PkHmOQB3SYQeK/zq5psD5EYLHgS62onVI1AbTjf/lJT6g4lOCB0jDTeE4hQr0Wa/IfxLBOtf6cv9fFUQ1WQ/Q8zlvfBdSKKhxSRETEmaQXGg3XatmGpmdK9Ld0VN4TeHipW1kPMPOyYuzst2AxLJ6o9xfqz0MIv4WhSYxk9dqY52cKu7MdtLqIgog53jq3yVfll20EvwQf3RgMSO+P/4821Sa6ZhM0UkrZuguH3CZWD1Od0aa85F9jHsjp4SipMaFFjI2lnXoAf0+M1z9Nk5N1b3XSueHNX2t98fk7zYdPhiBmoiAS81q4HkQkVt/9xQ0j6d5AolegNRXPWyIVSKJAXOzWyUbQoqSznFL5ihmNXQ+1+ncN3QahhDMDqZYf5UwOtLxO45hzbGWSUHti6wk/NL/wzdzKL+q31xHYC2fL8zYZSFPMF9l+sXBFOjFM9y1VluBYJpi74GH1PAJu/ti7kCdfRexfx/qGVQjND1R944Nd3WloopGYm5Xg4TCJpTILpRiq7XbZPKxi/AJ7L197cgRptfa3JTaaGJlSE6r+MRcccGtltybOAkwI3EhsTXjEPuJPJwXlhOAdMaXQJGZ88dlaCwuBQ6HpUSvoqVMOyyXgZZoK1SEkoy8JoTvw1hmwMmngkmcIeta4qHvvDmyuKkq935a3w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10067099003)(261028144727099003)(261026140227099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z4ZNWx9Zi9L/W2bXYNk/Qre1pz+WpI+rTfcf2jybBGby1jS6djrSLRZ3nZ7i?=
 =?us-ascii?Q?yXGaqp0hidMSev348tWbFAGlklzxr31aBa3hWDgZnESz38p69Pq5Xr3ShJZT?=
 =?us-ascii?Q?m4UvSJjBxQXzQvlbR6+EwMzxiCvfDcLqXmeUPAyjAaiV0M15PQ2XVYwpp60j?=
 =?us-ascii?Q?4JCBhqy4uzounBNHqoFiKQWny05DFJLiewtc58PQxZlIyrt4NCKXqjBinfEG?=
 =?us-ascii?Q?w0HmcFIusz0CNYqX7bjwM1CKLSHqX2i7kP63b2E9XppxboJbktsVebyscyyJ?=
 =?us-ascii?Q?dmNFT77PhXih8iwBV+YL/15vqAa0LQGVlRLlTgr2QtkzCyWWFJJXk29VN3Jf?=
 =?us-ascii?Q?tSCV9Sy+exWzCxuNJaRFIsn2LAyTjkW1WovIDfP2bd3XegVjfhS9irC7AIqi?=
 =?us-ascii?Q?e1H7QJCGcJMXibbYnotZyOcBTlKfAYasa1F/aJqEn9qFl8VQ/W1NoWsCGNTQ?=
 =?us-ascii?Q?M3rZpRlsjwNXBHMrdLeTjVF2Lae1PtiKPdK0O/TrRQOzfeWSi/v1FppGWFIM?=
 =?us-ascii?Q?kmozJQ7qRuDlAQiybzdTajaIhK2uDzmok4SRgpEH13fAN2m81utF67L2MQXk?=
 =?us-ascii?Q?QvlH7ISXmHK3s0+sGcQ+s3uz21vGqUaF+OuMEwwliX8C/HTM4nUVH7+aaSem?=
 =?us-ascii?Q?UPCWKzKk3RfeWl058MRklUY6dOxU+YOAnztR68GWW83O5XREyHO0JBcGP13A?=
 =?us-ascii?Q?ix2uW4BrCW15zXHzwHxTA1RzLckgRODB+u1rRphYcPRX/KpZeY5WdXdHK8RD?=
 =?us-ascii?Q?XSa1DXTyaTGgswl/c9jvDbGy+0qaH9pN94eevTWyauq6mZe4OB0f2Os3a5Bv?=
 =?us-ascii?Q?0inOSxsyN0BIwQPkxccDq57xjmPJtuawwwkqOZDg2dnKQBZA2viKB9BrtYOt?=
 =?us-ascii?Q?7CbkuViH8HGUgnk8HRbDqdPCrAwLMYIThzgCpty2WJoiM+N2H8YKZqyhgfea?=
 =?us-ascii?Q?KztLn3fv4CJS4gSsA1COaaux9hICETPOyzZWg55SYDCLgW2cJUsP2JXnLEPI?=
 =?us-ascii?Q?ILncTwgWlRTNDRbXEagheoLSNpCPv+9Id+jR+BssBAVumzHLCSILWZSK+6oH?=
 =?us-ascii?Q?VK2KiQjC05FNXyqrxn1dNsPP8aH/Nh1h8yRD38WFepg+PExUA1MVQHX40wGg?=
 =?us-ascii?Q?TF11xD7B1/54xv56GzFGmV2pIymSSnZqKz/Y8XJnf8W23jsCcfnmbQKDQ8jO?=
 =?us-ascii?Q?LPOIRpekZmTwa8zSokRcBJ4SNjXVwi3kaaYGvvSnIgCtGVUBK9aVRq/hO4Z2?=
 =?us-ascii?Q?FUv0E7S9P5J2XdzHJfFv0LUAewFhx4a+PpxoPmHfj155LIlQohlKR4gfZnz4?=
 =?us-ascii?Q?amOzqocCHdmYKDwVolOgmjlZvArZPS0/49WDM745SXGqOgviaqHQGtJ9Oxac?=
 =?us-ascii?Q?Aqmhzw1vfLvmg5Y5dfHolgjuZVcYU1wiF41lp8CvZPYOPjeyvaADrAoIa8Sl?=
 =?us-ascii?Q?wFKehnyQxPcb9+EIs39lvMb8QY65Zpsk5OX3PtkJYjNEIyHiDRDEaEUnU6xD?=
 =?us-ascii?Q?Qr63kQOZUQA1yUi9yZ1xSoflFCPipk6S6Mfr2Tu5UcUtpUJ2vgVqgmxv427+?=
 =?us-ascii?Q?7NlxiwFdl8cdeUTy2gok7HbiU0OEu+hV+mbzmRaQg8F1nMUG7C5TvpGe4imE?=
 =?us-ascii?Q?wyqc3DoRmXqKD1zKlRe9a3WtRdVtCCPWYganMrHCOWaiIabe7nQjV2zn6MNo?=
 =?us-ascii?Q?JqlH/sHnEoEcWSzSw8Esu9sStUPSug+OabABK2gpXNNNgsCDCEOZLOMBbdvP?=
 =?us-ascii?Q?ejYNPIDBVR62Br8shBSf+FutGCH3eNI=3D?=
X-Exchange-RoutingPolicyChecked: oKnxp7fV/mf5L3+4lPmAI/jtZPKoyLxKn5Y6Oa6NMN+uotS1icLeX9HtWCZZSwH/uLPJc8pohLwb0S/SJcuCEUFLpL1Ni7PlAKgiGohEFAmp827l2HgRYwzMpqa3oUyJ0ASgEejoviGhfI5vpFcAd7YKGIP7EiHDAWiiII+7b1iZofwpGXrik2Ed9KCBF1wBxLBcxCzcZiuVlCprNB8zJUf8XGTOcweRA5xrfI5U2oTIUtw5mdU+fW6juC4VZvL2WbJ6+PrDTqYKlLRvCxT/PVnMYrMWAbWxLQnOizjbaX2F7tdCV+vvDF5a0yZrV3YQ+vBJZxs2oIOM1vfDM/0PbQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bfa0496a-9ce4-4d0e-b1ca-08df56723ab4
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:01:12.2763 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlz0S2CycNnqHSBkcQq4CEkZcvUMIHqMSGCXyiY0gTm1xcoothT01tNh6dw3QLxwZw0U5Vb0z+SP6EmKLnbgEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6208
X-OriginatorOrg: intel.com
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

On Tue, Dec 08, 2026 at 07:55:25PM +0000, Bagus Hanindhito via B4 Relay wrote:
> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> 
> xe_dma_buf_map() returns -EBUSY when dma_map_sgtable() fails. The error
> reaches userspace from DRM_IOCTL_XE_VM_BIND when the BO being bound is
> an imported dma-buf whose attachment gets mapped during validation.
> For VM_BIND, -EBUSY means that a user fence is still busy, and
> userspace drivers retry the ioctl on it: Intel's compute runtime
> retries without limit, so a mapping that cannot succeed leaves the
> process stuck in the retry loop.
> 
> Return the error from dma_map_sgtable() instead.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_dma_buf.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> index 1339b0b48..da40beb79 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -158,8 +158,9 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  			return ERR_PTR(r);
>  		}
>  
> -		if (dma_map_sgtable(attach->dev, sgt, dir,
> -				    DMA_ATTR_SKIP_CPU_SYNC))
> +		r = dma_map_sgtable(attach->dev, sgt, dir,
> +				    DMA_ATTR_SKIP_CPU_SYNC);
> +		if (r)
>  			goto error_free;
>  		break;
>  
> @@ -181,7 +182,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  error_free:
>  	sg_free_table(sgt);
>  	kfree(sgt);
> -	return ERR_PTR(-EBUSY);
> +	return ERR_PTR(r);
>  }
>  
>  static void xe_dma_buf_unmap(struct dma_buf_attachment *attach,
> 
> -- 
> 2.51.0
> 
> 
