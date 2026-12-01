Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B17606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=psqg/nsU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0693910F976;
	Tue,  1 Dec 2026 14:40:33 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012007.outbound.protection.outlook.com
 [40.107.200.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92FAB10F978
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:40:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ipgJy9+UcuIByLiv7F4YkSnV3g4jcVOhnN/9yWIt+p2V4zlXRO8PwKyT7jI+YUHXyX5X/L+UmTw27NbZDnR/qZ8VWwpcyaRgnwXfuwBjW2S4IGR1XUZsyE9njlP7rnTaNtHDb6L1YtSxijEyz6u2N5ltD59x3dwe6iIRjZDQMTaeIxsxxR5eU0ycquXUj5PBTFT/sk/pUroWoapnXMIicTf7RPTPnGGmNMhzJnSIswRZSUpVFHFAuskpzJuv8MeJduAElGTDZVhFTK63uh3mL3GnOMsf+0iRhFB9BXIZHXxDlHVNodzYyUV/xA6wEE095P5Rqo8q1Io6uL3An5oX3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bOiGMcOdazVHXHJAqFa76Y5yohXpvvrGgQYIvKmqvDs=;
 b=NPPyekoD8htuKWq8Y4eurCRHSNOdzZ5IsPRwLYPjXe8iMKtpdtRykWFT8fZ7fwlnpMzromX+Ug26Z3/YIHckCiPCZLQadm1oZK9D2AY8obPa86nVplL7JBgC9i5OYjIacFtEQWLik/1jdeZbSVXu4Shx3o+nNfEVJtFZz7I6K2bGzrwGOz4AvMBp+vPmxCARXBLuGUcpR5aDsB1l+nQHQy9SYf1ERM/sSfiPb3ePArQ4ooXXrmzY+3VzvaMGqaHkvVxZjyzr8xN71Br+woxDJRFkMaNKgiDc6E1kWVAg/vwl+KN4NwePjgj7WbQGSe8htwOyb4d4CqXerlzQFNAd5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bOiGMcOdazVHXHJAqFa76Y5yohXpvvrGgQYIvKmqvDs=;
 b=psqg/nsUc1K1PuXEjy7bjv/EkRU4H4PoKQ56eIwRhPDgxxWdofEKUFL20gKwHTLdG3KD3zsjZoxsApgKiMkWHyYv7xpFcu5Y+J1CXOQbp+k0W+cKAvsR/oMrjX9nMsqLPzkuvPZcoAjMrKX6B58g9ioBvlF72LXqakP6ex6kNw0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8413.namprd12.prod.outlook.com (2603:10b6:8:f9::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 14:40:12 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:40:11 +0000
Message-ID: <af10ec48-efce-4a2e-84e2-270113f74ecd@amd.com>
Date: Tue, 1 Dec 2026 15:40:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panthor: Skip job dependencies when we can
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 Xianzhong Li <xianzhong.li@nxp.com>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BL1P221CA0018.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:2c5::30) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8413:EE_
X-MS-Office365-Filtering-Correlation-Id: ac33fad9-4616-4512-56ea-08df4fb90090
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|56012099006|10067099003|261028144727099003|261026121527099003|261022113327099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: Zx7B04n+UAwaaEwKPu6G8uyVEf0bT4ob9BEN013y1UzNBOZ/bmBix+d1e2XrM/804NCQ/YfP609M8e6CVa2YTFW+nSSnDRLZx95QQb6jYUR/QTT20iDHRN/Ojzlx434h4ObrZunLeleNpa32Sk7mgXGxh2rGdgcz+eiGYtxqX66b9wXNaN3Mpc0F4cx60w/3OA0QzJYlFZLA0SoTx6jkEkqKulaeuzi8mhs+Ps7kpHBKz/umSRJTr8HTnshxVtQ1tj+wf92ljm7GgwAnDzrGrhyC2E+eJu7/lz8hQ2NRA8nyTit8DBaBYjFeuIne/qKkqRW1tbngfikT96GNIHRMJo+WynH4k7hDAgEk3VyFhja8Xu8yCVWxHiJnwDN+ifyUKezvh97FrpfxLQ2ZQqBr2FvkCZNdoc//CTVIo9G938oBgfE6haI6Wq6OJD/yvUpYeFBMiu2OsD6iHdf2Jz/JMaJWuf87qWIRjSoRi3YkmvO6pedXprS8PV4hLctlLqG+GZsOHucmXbhOUOukN/ecYi7L4a9zhaVN1y+vDSfhtfKrJod3jSXppG0hAT5AqRYT08+4kl5pIXyGADVyTHIKwn/ngOZXzKapoyQtTuP1OkU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022113327099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cUIvazR5SzR6MFJ0aFBpYTNQQmloWDdCMVhsYzhFV1FHYU9lbDRoQXJiRERz?=
 =?utf-8?B?MFpMZ1ROQTRBcXJtQlhHY3F2ZlQvMnJtcE05QlpOdHkvbUUwUG1jaDU1a2sw?=
 =?utf-8?B?RnFER2tGOHdEZEhOckdKWktzV1dRcjAzQUd5WnVZWWp2My80dGw0b2lKMkMv?=
 =?utf-8?B?SmNlakdjSU1aYmd4RWFOZ1dxcnU3WEg1clQ2OE1xQjl1eGpSTk80dTNUYkNR?=
 =?utf-8?B?MDZtZXB4S0lMWTlvUC9BbWpJNTFMdHJKbWh4NFljWnMzUk8zWU5jR2RpVFlX?=
 =?utf-8?B?SzROYmxlbnp5MjE1U2FYeWdlOW9XNmtkTmR4a24yUklPZFpQZjlvMWdndUEv?=
 =?utf-8?B?RG1iTXpKSUVvU1M0U1JQMnpVRC82R256Yi9YdWoyYVZ6aGFMSS9mSWVnQUpP?=
 =?utf-8?B?YkoyeWlsM3RmUzVXYy9rSUQ2VE83MmxVSFA2Mjh1b1VTUllmdUlhMVRpa2lP?=
 =?utf-8?B?dEZDWjd2VFlsaDUxckxQeUhldjhldTZJSTBaK0JBUEdXZ3FrSEx5dTlMcFh3?=
 =?utf-8?B?amlqaXlhWVVvZDRvdFkxMEpPWWRLMU9VZk9RVHdMS0tpNEdCemhzUEJobDYx?=
 =?utf-8?B?dTBUaHp6NmM5UWc0cDh2RE5IcURVbTB6V0ZVdllxNkxHSVlKeG8wM3BIck9S?=
 =?utf-8?B?bUJ3Y3VKd3hyK3JFL2xpTzN2bG5wVGI0NW9EQWxQSEVoUlUzOUdQamppWUpH?=
 =?utf-8?B?YUhOYUovbklrUjlzbnR4RnFKTHhOY0V1OUVjUzhoU3NrdS80bENSVExyMzBQ?=
 =?utf-8?B?bkZzeWVDVnRKbGUyS0tRYS9uaEF1NWlVRHJ6OEkxaDZEd2pLb1BiUUdrWEJX?=
 =?utf-8?B?ZGd4ZGxkV3hRQVR4Y0xISy9qUlBnRFhleTF1Nlp4VzBWckpCRWlBT2lPT2pJ?=
 =?utf-8?B?RWVYR1BiWVpMdC9sYmo1OTJ5TCtkK0ZJSVEwdVpsOEt6TVIyd1J3TzdGd1p0?=
 =?utf-8?B?eWtkQWdnbGxMVlBValJPZ0JzcS80YXV2Ynhjdm5ZQWxXZXg0VHd3QUtTMUJt?=
 =?utf-8?B?UmNQRGdYaEVXeWpOeWh5L1M0YVM0NWhHck1nOTVDWDlTOWNTNU1kL1lXOTgx?=
 =?utf-8?B?cW9DUVhza05lY211TFlZVkZWYU5za2UrTWdSaGhSQUNoSVBTNGZsVmRYeXBp?=
 =?utf-8?B?NWs3L3hIck5jb0NFcmcrQ010UmZzckdEM3BaM3QzUVJGTnRJeVlWYnFKcE04?=
 =?utf-8?B?N1VVZ0VnQ092N3c0Tm1DSnl2eTNWVmVPWkFhQy9FUDhHYyt6d1o0MnJDNlZk?=
 =?utf-8?B?QmVheDJ3SUxPVklmUDNnQjlndTczRWg4TnNGamFWeHJYZGF5R2U0MklFWFdX?=
 =?utf-8?B?WHkyUU80Vm5ZU3g5c2hDbzIweHF1WkZ5Nnd4RUtZbHVjM1JTa2g1cHhGUzVp?=
 =?utf-8?B?MHJyT1cxWm5zSkNnTXQ3UWVQMk1ycVRPanRINDl4bk9zdlRFUVVLQzl5Tkxy?=
 =?utf-8?B?VE5WSVpHaDNGWmpXajZNNjhnNnJldUkrc2tlcWh4Zk9rSnBkSHJKblJscVZK?=
 =?utf-8?B?M0IzMldSd1RDaXk0WnBTczVhK1V0M0oxc3l3ZktKbkgwVDFsZU42QWhicDVM?=
 =?utf-8?B?NGRIb0RVNUE5TkdhRTdiZEdXNHhaVmkyN2p3NThMeGdidnNqUVZPT0JTUGI4?=
 =?utf-8?B?aDhUVmNjbXZGMjNSRU51aEtnUHRMNWpGWENaTGJSbEpKVHhERnQxajdHZkJs?=
 =?utf-8?B?dC9NdHpuNU1KcGY5WE1jRW1hUi9GZjhmbk80b2RpY3dvcE1IVzlVLzRqSndQ?=
 =?utf-8?B?UUhzQThQVmJkYVBhZUtCSjFJUjZGcUVQeCtYZnBaWGpkaGVkcENLSUpGTXQ0?=
 =?utf-8?B?OFFXTUdDSThMS0orNkh5Uk5DcFJBWTBvTWQzQkhXWElya3QzNHR2YTYvZnc5?=
 =?utf-8?B?cng0MjlkY0RneDhPV2RteVNVL3J3ZnkwYTFlc0dmcmZzdFNvVEZ1WjhkdUJW?=
 =?utf-8?B?c0RuVjNiNkNmRmIzTVVyS3F2UlNFci9RSk1JaUVMMmVlR29PSk5jRmFWYW00?=
 =?utf-8?B?Y2V1NU1XNHE4UDR6czNYOUxRUnIxd1NOTzBJSFlwRG9QbE85bnR6MVltN2JZ?=
 =?utf-8?B?bHRJUGoyM3NaaE9uRk40d042ZGtVWitnYzAwaWRhaHJHbEt6VEpmR0l2SWhi?=
 =?utf-8?B?Sjh1ZmpMZmJCcHdVZ1BHS2Y0U0tYVmZ2VTVwQlVlcjFtZ2kwb0VTTjBrOWJ1?=
 =?utf-8?B?eE0yRU9Ob1RMcGVHZ0IyNmdvK2dEMEVndkZNOTNXUnhGZHpmWGg3d3RqZ3JQ?=
 =?utf-8?B?MzZpcWFNTCt1YVl0WXQveC9QOHlQZzN2UmVFVzE2enhKVGxDMGR6VDZSZjZr?=
 =?utf-8?Q?A8Mka+HCUxd3cVKIWg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac33fad9-4616-4512-56ea-08df4fb90090
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:40:10.8880 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7cHo4aGKkm8oOT6/Hga3B1Dmxt+WUOVTA4ZB/pIQ06Cx7hWBcbMy+JfQIeA+eWbl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8413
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 14:58, Boris Brezillon wrote:
> If a job is passed a dependency that's coming from the same queue the
> job is targeting, we can get rid of the dependency because of the
> implicit serialization provided by the queue. This will allow us to take
> benefit of the pipelining provided by the ring buffer (no extra
> MCU <-> CPU round-trip to have the job pushed to the ring buffer).
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> Cc: Xianzhong Li <xianzhong.li@nxp.com>
> ---
> Some recent effort to improve job pipelining [1] showed that the
> MCU <-> CPU round-trip that lets us signal job fences adds a
> non-negligible overhead, and this problem seems to be easier and
> more systematically fixed if it's addressed at the KMD side, so
> here's a patch doing exactly that.
> 
> [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 41 +++++++++++++++++++++++++++++++++++
>  1 file changed, 41 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef4..cfffb9e2dec8 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -7,6 +7,8 @@
>  #include <asm/arch_timer.h>
>  #endif
>  
> +#include <linux/dma-fence-array.h>
> +#include <linux/dma-fence-chain.h>
>  #include <linux/list.h>
>  #include <linux/module.h>
>  #include <linux/of_platform.h>
> @@ -591,6 +593,40 @@ panthor_submit_ctx_push_fences(struct panthor_submit_ctx *ctx)
>  	}
>  }
>  
> +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_fence *fence)
> +{
> +	if (!fence)
> +		return true;
> +
> +	/* This fence comes from our queue, and the serialization happening at
> +	 * the queue level makes it so we can skip the CPU wait.
> +	 */
> +	if (fence->context == job->entity->fence_context ||
> +	    fence->context == job->entity->fence_context + 1)
> +		return true;
> +
> +	if (dma_fence_is_chain(fence)) {
> +		dma_fence_chain_for_each(fence, fence) {
> +			if (!can_skip_dep(job, dma_fence_chain_contained(fence)))

Recursion is usually not allowed inside the Linux kernel even when like in this case it is limited.

But you can use the dma_fence_unwrap_for_each() helper for this which should make the code much easier to write and understand.

But let me send you the cleanup patch for the dma_fence_unwrap_for_each() helper as well.

Regards,
Christian.

> +				return false;
> +		}
> +
> +		return true;
> +	} else if (dma_fence_is_array(fence)) {
> +		struct dma_fence *sub_fence;
> +		u32 index;
> +
> +		dma_fence_array_for_each(sub_fence, index, fence) {
> +			if (!can_skip_dep(job, sub_fence))
> +				return false;
> +		}
> +
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
>  /**
>   * panthor_submit_ctx_add_sync_deps_to_job() - Add sync wait operations as
>   * job dependencies.
> @@ -637,6 +673,11 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>  				return ret;
>  		}
>  
> +		if (can_skip_dep(job, fence)) {
> +			dma_fence_put(fence);
> +			continue;
> +		}
> +
>  		ret = drm_sched_job_add_dependency(job, fence);
>  		if (ret)
>  			return ret;
> 
> ---
> base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
> change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
> 
> Best regards,

