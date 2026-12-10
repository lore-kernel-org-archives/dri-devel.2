Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAEF606A6A4
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IE/FmAnT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EFED112975;
	Thu, 10 Dec 2026 10:19:39 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013067.outbound.protection.outlook.com
 [40.93.201.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDE4C10E2DA;
 Thu, 10 Dec 2026 10:19:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CaRcVjsQW1zs/8lahSYkrOXrlLb9wnyUxzlGUmSVEY8CYXxdRLXvr3HvkhIEXtowWcoTlofjdeLXokslJZh01+Bf6tNRoGTyIQXo8AeDRPFYke7HsN/Xcoe6bNiW0I9Cp5zEABtX03N/Wb3OmgnQdIJx5ORrUOEYDUZ8rVevSGoEeG9oJPuXTS6VPy/HRZkFAJuRaZU2u7VenI28ZPabqCgQ5+kVmLTWS4+ay9I/QYwHgWXegeeGgfY8uOjlbAMcjigRnxz4Ow7C0JPo+Vc0l4blPe534sIjFSinW8LZW3lV2D5IydlzbR4gwC4V6NrTm0HV0TBr0/XL7N5XmMBoSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHIidygoV9vprf8LS1oe33AILejvFHXto3JlZEshs7U=;
 b=CEOPowzQFcWxI2hKHePJ8JLg08DJaNmYJDkQnisJVt4Ug4QNMZI+YBMsWkoKz71hmwmwIEYsXJULbE6IQH7AFyQDYs1tF4qtPg6unm9XQvB6rm+L1SRP0hDCIjIdHoWHyIfsz/P2cXjXRCgrLG4V1BQ6cl9h/A+oXjdAjI7xbOlL6WPTr30l6h2SBaTZedkYhlIi2wT57iS7dgCGpzVZOJEpPHHOuPZLCkSk3KbBYSYR4s8YjxGPgYdFHQmjOnk80QJCoHnKOTuBRn79VnnWM3eVI1rK4u7DMVAuvkhsVIvD+Mr1fSltWlPqJ14O1qSRw7APMnby+pgpBA7tiMDAhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tHIidygoV9vprf8LS1oe33AILejvFHXto3JlZEshs7U=;
 b=IE/FmAnTxjZFR0uxFW9qOKbp2XeNU5Q/hPVMRedUwqzMsVHQ3F7pbCLcQJT/chNOwEmfrM5Bb+HVACIihxgGEedZ1zsJH5TyRwzqb9SZ+Ky/2O6/GqEP5omnqD7G24ftAoXDTxYP+7SJjLRk7ZluNk5m0L7x5biNv/NjgMr+UR4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by CH2PR12MB4245.namprd12.prod.outlook.com (2603:10b6:610:af::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 10:19:28 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:19:27 +0000
Message-ID: <844efed4-8dc6-444b-b60d-b84c05e38b9c@amd.com>
Date: Thu, 10 Dec 2026 11:19:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] drm/msm: Add MSM_INFO_SET_CACHED_COHERENT
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Simona Vetter <simona@ffwll.ch>, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linaro-mm-sig@lists.linaro.org>
References: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BL0PR01CA0099.prod.exchangelabs.com (2603:10b6:208:25::14)
 To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|CH2PR12MB4245:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bbb1713-3a64-4ad5-ad2b-08df56a71237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|11063799006|261009221227099003|3023799007|261009223027099003|18002099003|22082099003|261022075727099003|56012099006|261102123227099003|10067099003|261102130727099003|261021135927099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Us2ZZaXUNWTt65ML7/eoa+ilbYwzGOIHNj13DVJPWHr0fbjPeSpIYKAnEDkhlfR3wRG0XmciPSMg7lXLpFVt04zNdi/IzSppPfBjub+NWcfp5+K1HBuysOnBf3tA/J+LQJOL8LRLlKOQLHpqiPahrZfKLr6ZvOcghfyu6vANMxfmuOmrV3eRbP/pg3Gk/1F+AZOMERVtSGgzHk64SdgP7sajYVhU8mjLHLqenzD37nyKZaI7Soe132TCdqyu/irieTNu+ta58BRi/OvWIearCJ4kkq+b4j49GFVmHdZmTCeWFBVnTVf1EGun6AGFDHOzWiwW1V0iKNnE4oxdSR3Wqn3wEiwT8HN43p5bXX/nwcIwv7XXcEh6NDZMDEBPV7BZfa3aqU4AtHPsaXxX1y8Hqk59ebDdxU2fqqSJsNsekephTDWb1hqC9Yh89VxxXaXIjkRF+xFG89bOyvj9F0pQrc8MMB6jYQpLeCXNUQL/lmTWjXfTuE02rgFrLKMOVY8h8iNYO+/bYkGFiutCIPxhLrbsDjkuQ17PreHyaBSjL1I4OTiv4IhQfKrHzCNmSIwaeAoe+QGb1goMQv2C8ZKU7j19T1cNk8Gymcb9LRzVgVffoZzS1vX0iHimZ0KfthhrrpOjdpqPobnNuSkaIwgY8VKBeBvFwSsqJYnib7vkxO8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(11063799006)(261009221227099003)(3023799007)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(56012099006)(261102123227099003)(10067099003)(261102130727099003)(261021135927099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkVMdnRMVy9nWjcrbW1jdDJCSEN1RUFmUEhOVytCL0Jlb3A3SEV0TlZyQ0tK?=
 =?utf-8?B?NzRrVWtzOUFUaU5HVGMrVU5XalgxUDNOZjcvTlRRMjVzRGpRMTN6MFJBMzV3?=
 =?utf-8?B?NDd6a1E1OTRXUkRMMER6YWVEbXJOelp1ZlVjRVlvNk92MmcyYkRxTU5xYVVq?=
 =?utf-8?B?bUJwMCtRTSsrUmJBNnFLazZ4QURkaVlpNld5d3Rza3lQZzJjV1dZdWxkNzNW?=
 =?utf-8?B?UGFZRng5SkZhVUJnd2VMZXd1dHdPdVBseDczekRqem5RN3ZvUXdGOVJZdll4?=
 =?utf-8?B?NmJWaVdCVXFjNkE4bU03VDB3OEFvTzI1NTUvWlgyUFdJbnQxNDNBV2p6YjBO?=
 =?utf-8?B?eHBGNXZvU3hNZ1NheWNQZjJpVDdUd0VJVGhGQmVlZjN3SUhPZ1ducHo3eSs4?=
 =?utf-8?B?NG5wR2c3a29wN3NoeW1oTXFmM01qaFNqSktONW1EOWVnbXlHeWY5UXZtYWw2?=
 =?utf-8?B?cTR6clU3SXJFZzdQS0JGZEFGZjM2Z0RMM0hlc09reWYvYkE2UW1Ka252alZT?=
 =?utf-8?B?WUJIQjNtOHROa2QyeXVmcGZTTHVRVDkwZXJDSFUvVkFPYzhZODIwbS9GbzQ4?=
 =?utf-8?B?ZnZDRGh3Q2RUMWVud092d2VrSlNmMzd3ZDkxYmVWVVRuVGFUZTBYTTQ5ai9R?=
 =?utf-8?B?OWgwSFd1clBtQ01CblRiQ2FOTTYzMXdBQWdyU1dpNGhKYXAySWVNQ2hWUmlB?=
 =?utf-8?B?Z2sxNnFuaUtjMDUyamNLTCt4K0VicUtEc0IvdVBkbGxDblh2ZTE3VnhrUHRm?=
 =?utf-8?B?dlZSRERpbDM4VisxOERjT3lMbWJ0cUFMM2RlcUxCZkdjaVhFQkxlRVFkQytX?=
 =?utf-8?B?UVY4b1N1WnBjTW9ISW1WUFVpT2wzSVdpazVDOUh3bSsyRS9OemhOMGpTZ1k0?=
 =?utf-8?B?OUxRd1h2REloRzQ4Z1U4Zi9lbmd5SWVJUXE2ZTV6bUF1Q3cwbm04cTRsc3Vo?=
 =?utf-8?B?ZFVHemVxWC80QXh6bW9qS0xwY1U0cmREenVSNWVFbkQ0RmdKRjlJVjdjQ0JC?=
 =?utf-8?B?MXZjWjBZblpQK0R0Yy9IbUtnTFpSeFRVUENlS0FhWU0vQ0dsSEU5VUYxbG9S?=
 =?utf-8?B?ckdJUUxlbTJOSzNQMHROdEM2QUlhT2FUQ2h4WUE0blVPTmZraG9BNkZWTVZv?=
 =?utf-8?B?Q25BNEV3enlzV3kzeVFCMVZ6U0pVbnZyN2t6TUsxendPNVlzRk0vcmFQWkV4?=
 =?utf-8?B?ZnBTdm42WStvUkh3MDBPRllXSUJBVDJPUm1qWmo2YjN1RGNQQVRwNExoM2w0?=
 =?utf-8?B?ZC84MWpFaWNJbWFVcmpkL2xob3BqWDhKMG9TT0E5VTN6SVUwR1J4V25PUE1Z?=
 =?utf-8?B?R3ZWTzBwcEFBb0ZzMUFOcCtLd2Zna3RMaFp4dHJnNUc5V2NJMDh2dExmRmh1?=
 =?utf-8?B?cU1TOWZpNmZJamtGOU9FQkZBQ2o2VFpPTDhlQXVOODNXYlhYaWpDRHZhOUNr?=
 =?utf-8?B?bDBQNFNXY0lzb3M2KzJEY24yQ3ZIeSt4a1o2Wm1PZ2NPbkxoV0lIbTlJemxH?=
 =?utf-8?B?eXppNUprb3lCa0tDRUh3YWZzbDQ3QUFobFRzc2tHWU0wZVZtL1JVeVBEMGhk?=
 =?utf-8?B?Q0pnZXhCdnVCUElBWlZ3Q2ZNUkxWSjU0ODZtR0JaZmxweWdqOHZHYUJrYk1j?=
 =?utf-8?B?NTdBT0lDOTFxc3QvdTVZNzQxL3BtYlJ1RENsSndLdWs3b1R4SFRpOWYvcisx?=
 =?utf-8?B?cnA4dGVHOHlRN1Nob1FvMkZFVXVvRnpiVG9ML0F0VnpxQXJYU1A5T29qTnpY?=
 =?utf-8?B?SmVsVE9VK3F5ZGlxT05JZktPOUZrQ3RKMyt5N1N4TGxWeElhUWw1b0M5ODVY?=
 =?utf-8?B?bmNEMi9ENTNZT1A2UnZzN2dvV05TNHcyUjRaUnlQRmEvQXRDOVVGVTRaQ3Jw?=
 =?utf-8?B?MzVFVDNJSnhCK2s0b2NreTZjZ0NTK0owWnF3QmIwMjJscFpxRFJma3dySEJ2?=
 =?utf-8?B?clVqTXFvYTZ6R0tjZktYVGg3bkdNWUl1cjNQRDk1YXhYYzVGak1KVForWFVL?=
 =?utf-8?B?K2N3MndWaythVklzS1MzdGdCZ3FTa0lBcHQ4Sy9uMWlHRmhmb3BJWVFIdlBn?=
 =?utf-8?B?aHBYTHJjWmpocjNwMHlOSU1Ib2dVTDU4Q1NqaEhyUnJoZFRIVUFaWXRITnhz?=
 =?utf-8?B?TERFUTJtZFdIZVJTU0Nkc3ZyU2V2Sk5yaGgvYWZ4TEFERGdKamxkcS9KZEIv?=
 =?utf-8?B?c1R4VGZrbC9hdVRtd2pHcWE0OHFHT0pIcnpXbVhTa05teTc0cjhUeFVsZHlQ?=
 =?utf-8?B?SkhrbERteU96QUloenR5VVBQSm4wNGszSWlhZ0hQeHVENkx6M3NObWFLdjc1?=
 =?utf-8?Q?ZJJs+2CJohN84BxFb9?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bbb1713-3a64-4ad5-ad2b-08df56a71237
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:19:27.6438 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r202o8X1OI8hSSAVMPi6Tw63wOuLo7HtljhhXIdOLF9su0INSROAVcWnkI1UXYHJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4245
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 21:42, Rob Clark wrote:
> Allows for mapping imported dma-bufs to the GPU as cached coherent.
> Restrictions:
> 
> 1) Only allowed on imported objs.  Otherwise, set the cache policy
>    when the object is allocated.
> 2) Only allowed if the obj is not yet mapped to the GPU.  Otherwise
>    it is too late.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
> I don't exactly love this, but I'm also not seeing any better way.
> 
> This is to provide a way to implement cl_qcom_ext_host_ptr_iocoherent
> in rusticl.  The scenario is a user/app allocates from the system
> dma-heap (mmap's to CPU are cached), and wants to import it into the
> GPU as coherent.  When the fd is imported into the cl driver, the
> app sets CL_MEM_HOST_IOCOHERENT_QCOM for the host_cache_policy.
> 
> Ideally I'd like to know about an imported dma-buf, if it were to be
> mmap'd, is it a cached mapping?  As-is, I don't see any good way to
> determine this.  Ie. if it is a cached CPU mmap, use cached-coherent
> gpu mapping.

Exporters can mmap() the buffer in a way where CPU accesses bypass the CPU and/or allow userspace to flushes caches using the DMA_BUF_IOCTL_SYNC.

But an importer always needs to assume that an exporter gives him buffers with CPU caches dirty, there is no communication channel to support use cases like USWC or completely uncached CPU mappings.

So on the importer side you always have to assume by default that you need to snoop imported buffers if the HW can do that. I'm not sure if that should be changeable by uAPI or of the kernel should handle that itself.

> Alternatively we could add something in dma_buf or dma_buf_ops.

In general I think we shouldn't add functionality to the exporter to flush caches when an importer generally can't snoop them. That would create un-testable code in the exporter and we need some kind of coherent access for DMA-buf to work.

What we can do is to give the necessary information to the importer by adding a flag or something like that to the buffer or mapping but I think there is quite a bunch of variations in the possible architectures. So finding common ground might be tricky.

Regards,
Christian.


> 
> Suggestions welcome.
> 
>  drivers/gpu/drm/msm/msm_drv.c | 18 ++++++++++++++++++
>  include/uapi/drm/msm_drm.h    |  1 +
>  2 files changed, 19 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
> index f7a0d43cd06b..e9c533b7bf16 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -662,6 +662,7 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
>  	case MSM_INFO_GET_IOVA:
>  	case MSM_INFO_SET_IOVA:
>  	case MSM_INFO_GET_FLAGS:
> +	case MSM_INFO_SET_CACHED_COHERENT:
>  		/* value returned as immediate, not pointer, so len==0: */
>  		if (args->len)
>  			return -EINVAL;
> @@ -742,6 +743,23 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
>  		ret = msm_ioctl_gem_info_get_metadata(
>  			obj, u64_to_user_ptr(args->value), &args->len);
>  		break;
> +	case MSM_INFO_SET_CACHED_COHERENT:
> +		if (!drm_gem_is_imported(obj)) {
> +			ret = UERR(EINVAL, dev, "only allowed on imported buffers");
> +			break;
> +		}
> +		// TODO scoped_cond_guard().. but kinda need cleanup for drm_gem_object_get/put()
> +		// for that to work
> +		scoped_guard (gem_lock, obj) {
> +			if (!list_empty(&obj->gpuva.list)) {
> +				ret = UERR(EBUSY, dev, "not allowed on mapped objects");
> +				break;
> +			}
> +			struct msm_gem_object *msm_obj = to_msm_bo(obj);
> +			msm_obj->flags = (msm_obj->flags & ~MSM_BO_CACHE_MASK) |
> +					 MSM_BO_CACHED_COHERENT;
> +		}
> +		break;
>  	}
>  
>  	drm_gem_object_put(obj);
> diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> index 3d363f12f66a..9de5561d051b 100644
> --- a/include/uapi/drm/msm_drm.h
> +++ b/include/uapi/drm/msm_drm.h
> @@ -187,6 +187,7 @@ struct drm_msm_gem_new {
>  #define MSM_INFO_GET_FLAGS	0x05   /* get the MSM_BO_x flags */
>  #define MSM_INFO_SET_METADATA	0x06   /* set userspace metadata */
>  #define MSM_INFO_GET_METADATA	0x07   /* get userspace metadata */
> +#define MSM_INFO_SET_CACHED_COHERENT 0x08  /* see commit msg */
>  
>  struct drm_msm_gem_info {
>  	__u32 handle;         /* in */

