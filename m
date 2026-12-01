Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC63606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M7HGx2rk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99F5510FAEC;
	Tue,  1 Dec 2026 17:02:43 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010035.outbound.protection.outlook.com [52.101.56.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4CD710FAEC
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:02:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lxovouny8gwJEy6tpb/jYhT+fdYRa1IqWKkpkw+gX53pA0+uQp4QcwTfO0nkx6TFDSslggWhx6kddVszYx8epW7JhLrb688mKDl4/DyJcj2hKPuOrTDJv/y73KiDmLztsgEIoOtYZFzJs/MY03ZQDJ/afxpVQtMs25tgnmjcH8smcoEkpbC9lPv4HA2SZIsYC3zkgeRlvlKBHePBJozlz1fS8l3LwAeQNY/DnjSMCRpa6yw523NDHYT6Q2m/f5CFmL4AkuIZs4MQOM+4lluQob3vMLwpgdXkF8sbeXOZphjSAPep2IWb+0jCHFCi9obnzWkxywiQK1xRe5yGsx44vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wJZiLAPdx2r0pr+XXNB+5KeyFu3LmUlxGlMK6OPLXg8=;
 b=HvsbggPGXfEBjxd3M8oToB/edNtUUmg+h28Qm0snciGg6jz+Gmi9P365WWCFHhIgrQkawRgO5wAgvShZkhFTM4fYf5tyWtUzYv9NJjSIJLZpLfj3+g7MmR7p4to84A6KW+WIL1FGf7ZLdOA7jQInMdVcby+QA2tBoOoCeOC3MXS73fg1Md8IJGvdOqYYNnrkomXcTeydJyCGrfw2haKb7xAEY4jKrmQK2bCvhhMaOpIrTN37nKkR/3U/e/NbtuWSuhk7nbJGhqNTItviLZ7ixxs0lgwyGt2Pyh+iGPAyzMi8NQnUqhCr/OejgR8tk1OsnjPgKSC+HHlDJ3ztSdJqiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wJZiLAPdx2r0pr+XXNB+5KeyFu3LmUlxGlMK6OPLXg8=;
 b=M7HGx2rkn8pkptDcv+FOAxOMRr70fCv+u194H3eYBESmXkYPYr//FZeNFkMAcIZZUf7O7xYjjRDMbqfo8DVJ6Na95Ah6PFvt5p9ubVzYMz1smJd5Jyp631JEO4FwpGIiEq/b9LToK2Mk7Ce6Jph5xkScaRBU4kwJRAUYwRa29DU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH3PR12MB9147.namprd12.prod.outlook.com (2603:10b6:610:19a::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:00:55 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 17:00:54 +0000
Message-ID: <d4135517-6b93-4b90-8edc-6ffc4f97f52d@amd.com>
Date: Tue, 1 Dec 2026 18:00:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/panthor: Explode container fences to optimize
 pipelining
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
References: <20261201-panhtor-dep-skip-v2-1-1b38efda8a0d@collabora.com>
 <20261201175219.0ac7186d@fedora1.home>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261201175219.0ac7186d@fedora1.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0207.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ad::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH3PR12MB9147:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f28d9d1-e27b-4c0a-28af-08df4fcca980
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026140227099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Xju6mWov9Xxsy6J+eXDT+Kvf/9ayDn3SIRuCBtd4HhwVknNEtKB0nx9V7BmZcAAvW0C7NEupAbCSTjHdfq7QLyz7FVV1g7kCQ8m7VD1X1z/hUBhOI8bPBRWJUSCoeFezB7hme9OGrexiOZG06eEuxp0HAdnjBlVW75KQMNJicaMbpj8wtT4wt5rPUM2F+9HXu58Ev0KWGItQLGUermmJXGWTaF9meo4SnmHQ0unM3XIMYh8SqtVNZcgW/lmTTuoq1MkFNI+xj0dq5hzVPThyMpmXEQyJTwL89J0j91HizadAdUtZTJGJJf+Kf6x0IaZLJ4zTCh4jzSrZuJ5RyDeRmKcD0Yh3ir55czajm08Z7x5QxkQpxvCL8YPgYdCFTNkRlMuuUxG5MKwLjjp7vDQxogQkotn1SadXlrCRSFbgj9+u79NAUrMGIvslEyGEKJ+JBadXLH2tpdPMG5SKi5jGDAFezIy8WfIbGpvxzUJZhmVhC48L3oW/f5gajmM4QfxxUf4HOrRwXGfvOeUpi1OvIJgfdBOI0+oAiftCU4Si7W05EP9+K+E/LAhssm/geHjabuDffWccUqV5ivtanlj2Ksk/V9RtwsVNI6OWID8S0Jw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Sy95NWZ2K2VCRGVHMkFIS0VNUFFRdDhaS0dYeDl0MHdhSXVSdEhGc1A3aHNL?=
 =?utf-8?B?RHlhODVQeFVoWjRGYm14djJNc0Zrenl0b3I0NFFFZmlUbTBMZTVqYW1QQmdC?=
 =?utf-8?B?MUJvZyt0VnJHR3B6ZjhWT0tuZC9WSW45MndTTWxyRE5wZ0tkSWdBODRNNW8w?=
 =?utf-8?B?Tk0wZmJqQzVVYVN2VHM4TWxZVjRVMno2TWtQaUwwWWlPN2VNcXJtWHZmaWh5?=
 =?utf-8?B?TjM1aHdFQld0NVFJWDlJVlFNMVR4eFA3RkRHNlNiN3g3VjFzdnVEYU8xSEo1?=
 =?utf-8?B?MlNZZFRrNVc3YkJDMWgxS3ZiS2NIcGZDek1teVppOUZJeDN6QUpwdmtuM1Qw?=
 =?utf-8?B?eStwQm1neUhCaVcxZk5rRGxzMmY3SER5UnBURlR2Sk9mS1J1MTFLbWNURktp?=
 =?utf-8?B?WS83TjdpL3Z2c1JNbzQzRjFsMGs1bE9jSDF0V2FWaXFoanRNK0lBTTJPRkw0?=
 =?utf-8?B?UDhhK0xXL3ZNWDd3eWxJLzZyZ0JTQ2t3N2s5NjEycGZMakk3WEhzZHBMWUFO?=
 =?utf-8?B?ZDBWTjQvdEM1YnBia3BpS3ZuM3plbEJhd3oyd25Mbk5Cd21EWHZ6ZXM2OU1r?=
 =?utf-8?B?NUVzZTVCYnVUVE1QQmFyRStDLzkwem1Dem1TUERFVlh4ZmNZOStCZVFwMWky?=
 =?utf-8?B?YmVnNTBCQldoNzVqamlMKzhyZGZuZWNQKzZkR3B5TjcvbS9hVGh0a2lSTzFM?=
 =?utf-8?B?OHJLaTlvSW5PVFdYZ243MEY1a1VpaG1zeVRZUG1sVHdvVUQ3bmFORUZtdldZ?=
 =?utf-8?B?QWwrUlJTb2hhZVovMlA2VDQvMFNHNjk3UFppUDRLZFBwSUVNSHozUDdJdFVO?=
 =?utf-8?B?N3NzcEw1eHU4dTZKc05WK1h2eUNZY3lVNWdVcko2VTZLOWJ6VDBxUVZ6UEIx?=
 =?utf-8?B?Y1Z0dHN0OFdRNGNQbnU2MzJUOGUwWDNneC9JL2lXSjgzajhNZ2k3UmRVNnFh?=
 =?utf-8?B?WTAxdXlSY2tWTkYzM2htWXdKWXA5YTEzZjdaVGE2cEpZTlBlcWlrN0RQSE1a?=
 =?utf-8?B?YWVwa0RyS0xpd0IyVERscjZTVEdYWlczaHZPdXdUMTVibGN5UmhkWWdSTmNz?=
 =?utf-8?B?TUROTGF1QkFtZkdOMDBickFOdUF4N1oweERIT1BiTEMwMWZSRnJLbVBUZkZ6?=
 =?utf-8?B?cThnU2FnUnBFRXBjK1Z3NEV4RzJ2ek8zWDJPTnRGWWtOUHJWWndBQlVnenE0?=
 =?utf-8?B?b3ZJRDU3Zlp4MXdIdUF1bkNpeGl6WjFaNE1KRGYvVVlZSEQ4dVllQWMzTmg1?=
 =?utf-8?B?R0lBdmE0OGg1b1M0RnIrbFdURHdvUjd4QkNaV2NUTXNQdDdvM2laL1BJdkt5?=
 =?utf-8?B?SEhKSDVWc1gyTzRDZlRFcEN0eXZqcU1Xd09OK1N0ZHFiUnBXQjFBbEJKRnph?=
 =?utf-8?B?OFVGUzA3azE2cGdWNkVSYVViOEFHY25LK3BLeHJvQWpzS3REVmxRa3lRZ1VF?=
 =?utf-8?B?a2srTlFpNDFBSytsOHB0bVZpVGd6bGFyeFRFaSt3enZZS09VcWhvL3RENGs5?=
 =?utf-8?B?R25DcU9SaU9YeEEzYjhlV3h6U2ZUaHBxOElGL1pzUjZPK3ZqM2lrZHcrRVdw?=
 =?utf-8?B?bnRBbW4xeWdMZmtDc0xtOGN5aUFUZE1DOXdvKytnRTYzOStzK1ZCdFAvdit4?=
 =?utf-8?B?YkJFUjI0WXdpNzRBMmFwc0o5VFk2aXMvRXpVUmhqSGtRMWk2TkZoOG5HNi9k?=
 =?utf-8?B?NEVxZ2oydjRENC84YnZDblJFTHdzeWlOc01ITm9nUy9ReTNCTlFRNnQ3RFRF?=
 =?utf-8?B?RC8rRVJhK2xzekxzKzhKd3BiMEVwcXY2MGVjbFdoN1ZlWElIc1VUMm9YWG1N?=
 =?utf-8?B?UUlOdTY5dVpqSzBMa1FpNnBKWEpBWkJHQ3djN0tiRkg1a1VUZkdDZHQrem9X?=
 =?utf-8?B?QU0zSGtJRW4xS1JIWGZqR3Noc0Z1R3ZDMmRDeE9HM2hhaENVcEVSaSt5Zmc5?=
 =?utf-8?B?ZTRIMy9CSEJUTHhoZE8vZzlLR0UyV2c4RVNIMm9YSE55YWI3bFhDaW56T1Nz?=
 =?utf-8?B?VldmOFJSYUxwVWZpalRQZktIU3BFL2dyUTJtdnZ6ZTZTZDUvbWdHK3J3K05H?=
 =?utf-8?B?MFFIUmlFT0swQmUvRDJqeXdPSjY0TnRRMThGZzRlNkliRGVGOFFQdDRCaG1t?=
 =?utf-8?B?WmRhK00zb0JDZ1FZVGNtMVBzNFFKZnRocVEzU002dE12OHFaOTNONUR4ZHcy?=
 =?utf-8?B?ZDdtaTRhSnQrLzJHOXcra1dRUElGYkovMXBpN2ZBWENUQThNVWNqSDZTdXNp?=
 =?utf-8?B?NU0wSjRlazVYeFR6NmhQK2svVUdjSWJKZHdraCszZ1FpejNqcGd5QWxwejBS?=
 =?utf-8?Q?OjHfPss6RzZNrZ5WPG?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f28d9d1-e27b-4c0a-28af-08df4fcca980
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:00:54.7625 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: exVJ7EkXL7f7N6A56eqYwycvU/B17X7Kk28TE0rq2P8UBfxnS9TN38qwaafunPva
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9147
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

On 12/1/26 17:52, Boris Brezillon wrote:
> On Tue, 01 Dec 2026 17:35:28 +0100
> Boris Brezillon <boris.brezillon@collabora.com> wrote:
> 
>> If a job is passed a dependency that's coming from the same queue the
>> job is targeting, we can get rid of the dependency because of the
>> implicit serialization provided by the queue. This will allow us
>> benefit from the pipelining provided by the ring buffer (no extra
>> MCU <-> CPU round-trip to have the job pushed to the ring buffer).
>>
>> drm_sched_entity_add_dependency_cb() already has this optimization in
>> place, all we need to do is explode the chain/array containers with a
>> dma_fence_unwrap_for_each() when we add job dependencies.
>>
>> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
>> Cc: Xianzhong Li <xianzhong.li@nxp.com>
>> ---
>> Some recent effort to improve job pipelining [1] showed that the
>> MCU <-> CPU round-trip that lets us signal job fences adds a
>> non-negligible overhead, and this problem seems to be easier and
>> more systematically fixed if it's addressed at the KMD side, so
>> here's a patch doing exactly that.
>>
>> [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
>> ---
>> Changes in v2:
>> - Explode container fences with dma_fence_unwrap_for_each() instead of
>>   and rely on drm_sched_entity_add_dependency_cb() elimination instead
>>   of open-coding it
>> ---
>>  drivers/gpu/drm/panthor/panthor_drv.c | 17 +++++++++++++----
>>  1 file changed, 13 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
>> index dc8d0191aef4..a527ce86a113 100644
>> --- a/drivers/gpu/drm/panthor/panthor_drv.c
>> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
>> @@ -7,6 +7,7 @@
>>  #include <asm/arch_timer.h>
>>  #endif
>>  
>> +#include <linux/dma-fence-unwrap.h>
>>  #include <linux/list.h>
>>  #include <linux/module.h>
>>  #include <linux/of_platform.h>
>> @@ -612,8 +613,9 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>>  	int ret = 0;
>>  
>>  	for (u32 i = 0; i < sync_op_count; i++) {
>> +		struct dma_fence *fence, *inner_fence;
>>  		struct panthor_sync_signal *sig_sync;
>> -		struct dma_fence *fence;
>> +		struct dma_fence_unwrap iter;
>>  
>>  		if (!sync_op_is_wait(&sync_ops[i]))
>>  			continue;
>> @@ -637,9 +639,16 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>>  				return ret;
>>  		}
>>  
>> -		ret = drm_sched_job_add_dependency(job, fence);
>> -		if (ret)
>> -			return ret;
>> +		/* Explode containers so that drm_sched_entity_add_dependency_cb() can
>> +		 * eliminate fences that are coming from the same queue.
>> +		 */
>> +		dma_fence_unwrap_for_each(inner_fence, &iter, fence) {
>> +			ret = drm_sched_job_add_dependency(job, inner_fence);
> 
> Missing dma_fence_get(inner_fence) here, as reported by Sashiko.

Yeah drm_sched_job_add_dependency() consumed the fence reference.

> 
>> +			if (ret) {
>> +				dma_fence_put(iter.chain);

I had it on my TODO list for a very long time to clean that up.

Just send you the patch which makes dma_fence_unwrap_for_each() drop the reference with a scoped guard.

Apart from the reference count your patch looks reasonable to me.

Regards,
Christian.

>> +				return ret;
>> +			}
>> +		}
>>  	}
>>  
>>  	return 0;
>>
>> ---
>> base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
>> change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
>>
>> Best regards,
> 

