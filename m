Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0990606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ntrCmQ+w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3875B11271F;
	Wed, 16 Dec 2026 10:32:54 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012014.outbound.protection.outlook.com [40.107.209.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BFF3112709;
 Wed, 16 Dec 2026 10:25:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ALFMgEDPaIAmc+YPYfZEzxDnm/ov+DXxgonexYtsEXnb0rMX6czIX3QOJiqnbMk9m/EjjtUz8MIGoZRJZMdKUGobfgN/oe+1yPTlnF2Qi4+NIzJ2L6lm9P4ZQGhorUOglJQozMDpF7asbsZFyX5fw9TEMeDokAF3Tqc01/4nUYw2X5jERm/zmgurRnGfzbJAQGb8n00XF3s3HaIhODCpp6J91HsLz2vemrlFs7+/XLx9Yp4qe70CMwgi2cUMAVTSAyfoBCa+RMc5tNnKrC6zrQJ0FapOb4AtQVl5vj0jqywcfVMkDFvRyDKBVcdLG6H7H1sq165onKeL+ssZn/wVgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a1VS/Yg25ONBQ81hboqSJyYF0xQ129ETkvEK6PeXphc=;
 b=HSoxytGHzX3xlo5GBLqvYVrP4era/2/0wf6Fw9iLP5Sj6YAY/0E/7yb4P80/7apA1tRcAblrI2JJh3JzHuw9VbFCTNA5mYWtnHoMqz68cxPTpswyFRd0I8KKHrj1l//iWKj2J7dQOReUJxiGobSZpParG6PFiECrkx9BjVWweawD9GKPp9dufl472FWlSBr+q/SgpB1J8JgWoXGTuQXLLHb0TIYUdMjYItOc7WiJe1siILJ2pyxdF3+7+uaYP1TBDJljcHu43gxlgRaAsB3+6FH6y0GdMhehGWRAmKJgMiykdqtYOTZ+V5LrnFVdYgXhTCWk6Z9kp1QNpvtjzCD6pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a1VS/Yg25ONBQ81hboqSJyYF0xQ129ETkvEK6PeXphc=;
 b=ntrCmQ+w7ctxWxug/fC8vfiZrjk0XW0Fa7D9gGv/MsC4w7a6pDP7MtvJ0ADpJgit4n652llxxzqECAsdgymir2CthJlj1FVSHzZtMKzMjgx2sdGF7MuckIkU+M1ZVEbHQ1wENoFoWIDu9qFjF5eku7BmU5B/IZZ7Q2VYCEHfR6w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SN7PR12MB7021.namprd12.prod.outlook.com (2603:10b6:806:262::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 16 Dec
 2026 10:25:32 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 10:25:32 +0000
Message-ID: <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
Date: Wed, 16 Dec 2026 11:25:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] dma-buf/sync-file: Allow split
 allocation/initialization
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 "open list:SYNC FILE FRAMEWORK" <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK"
 <linaro-mm-sig@lists.linaro.org>, open list <linux-kernel@vger.kernel.org>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0053.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cc::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SN7PR12MB7021:EE_
X-MS-Office365-Filtering-Correlation-Id: 2882cfd5-5009-41f4-8f3a-08df5b5eea22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|7416014|1800799024|366016|10067099003|6133799003|261021121427099003|261021123027099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261022105027099003|11063799006|4143699003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: NBjIzquf6kpYSZN9sf74I6VU1NmGJzOFtpv29qj3yzHtfhT8VAZRcje5odXYpHULV18T1yGWmSCg0ITagf9pA+POGutekuasl0nnPdcdDcrVvl0clQli4NvjO0syGIC4KqZul8HA5txFtYipXaIF00/x/nZZ6eOSP/OINKY1UXz163lUF4G91L4rHOQ9MPjuY5kguvluzTtfP3gGRZSF+LaTZ6pSXVqrql3TIYf4Ei8R/82Z/kY3SBck+AJGuzviqdioBNd5kHRpyyHbRlevHivUBM6h2eutU8BpgN4lTVTiNJI5nHRpHwmDvoSyj6dlWfj2azh+tovmQM2fIGgMmraDHB5ML7IBKlk6S3BljSdSFqaI5ChhAqZhZ7DZiCkxsu5je72250k122pmwunMXT9F8XRqQbjZwGqRe5rfUufemwUsukeYxExg8dwMQTCD2WVX7rxnPxWs1zs9YVlTBIR9+OEY4mk/8Kg9r+ilpL5HFLEJjiqe3pwErJqCdaH5Ym1/JxCpWvTPrLGXBM7h0UPItAtDWzGJoifqGR1NL5TIgVpDAjEySrx2G0N+fv1wY6iigP0MRsmMg4MwjQK3AfcCFKCi7walO62Z8cJlQC8WwSku5sGvPgm/QHkjv+7JS0lyAQaRlNnLKdVlgNSv69NBN/KkzOQ64QP9RUT+TRA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(10067099003)(6133799003)(261021121427099003)(261021123027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022105027099003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MEdyYTVRYnJrMHBRVEhaL1pWVUlOMHRyNmp1bVNabkVtUUpINlk5Ry9GRCtm?=
 =?utf-8?B?bnBLZTRqeU9zUUZ1T3gzeXJmaWpCcWJZQkdXdGdnNlZBemtVMytuZG5YTUdw?=
 =?utf-8?B?U3lGem0vbkduaXE2UDBEVEpjdm1YWHR6RGZGdW4zNkJWeHhyYjJQZERJQjBF?=
 =?utf-8?B?QVl4TG1HWm05K2hQVVIwQkh0RkpnSk9iVHlqNExzUFJoYTUzamlCNk9RSWV0?=
 =?utf-8?B?T015TFhQMk1WeFg3VmxtNTh3dDVQVmFjd1N4a2prbmxVQUxMdXQzM1hoeGJo?=
 =?utf-8?B?b0pCQ1hjeFYxSlhyUGozT3YrYmV4akYwWHhxL210aER6UWZscmQrbkNSTFpG?=
 =?utf-8?B?UkJZVkQ5MElyZHIzUCszbXkzL1RrV0h5c0trRzB5Qko4N0kvSXU0YXI0VjAv?=
 =?utf-8?B?ekFsSTJ5bEJSd0xSRGplN0tPTGJldU9ZeGx5VWtraXV1T28rS1FJYXpza2xh?=
 =?utf-8?B?cWpMZFp2STVMRGQrK2xvMTVicEZ1SGtEOUZxVGpQODFqTCtDWFNuMjdPc0V1?=
 =?utf-8?B?U1pQTjVqaW5zRWNBMzB5bWlGMVlFYzZ3cDliTXM5aGZpTGN6TzJCUmNvR3J6?=
 =?utf-8?B?STlZZ3hCbUtjbWZZNktIS1pQTDdPcHVHajREbmhndFd0VHR4TWFWV2wrWW1k?=
 =?utf-8?B?c2ZnSXBmWTR3dEpEYnE4Q2l1WEdnTkRNb3BFUDdrVjUwMzRaUkx6cHRIcjdC?=
 =?utf-8?B?OHNLRU5yMFo4QWpOaC9QZWdFYS9DcUJVejd0MnFVbnN4bmF4dXE0WXVoSVJr?=
 =?utf-8?B?ZGZDYmpVeDNDeWNjM0FCMGlOTkJLT1lUTExGc3lGL0hFOS9JYTB1a3B2ejNF?=
 =?utf-8?B?OEtObWQxa2JwUjNWanhHNzVtWjhuR0pEMFlNUTZwdWQxNkRiRmRjTGdxMHZk?=
 =?utf-8?B?aUZMV3hDTFNFMGUvaytaZ2NGSkV5ZW1VTldLUlU5MjBIWUhmVnJqeWNITzNG?=
 =?utf-8?B?NFVRRGNVZzUrL3JIUzJZRjBmV0tjTkE5YU5pQWkyb1ZpTUJFR1A2NUdheXBV?=
 =?utf-8?B?OUF1azhVdVo4djN0VFFBeU91QXgzTjM4ZjRkam8rc1hMNXJrMVA4TVNobzQ0?=
 =?utf-8?B?enZzQnh1ckkycnorYkVZcVN3bVE3a3d5bkNUZ3F6T0V3TXcwaTk1MVd2aENm?=
 =?utf-8?B?SnlnQzZGdi80dTNTbHprS080MnkvTnNsSkdQVzgxc0ZZbkNJbDR3ZjBydHB0?=
 =?utf-8?B?cDd6emVzTlcrbytEV3NSY3FlcTNFUFQ1WGprc1R2L3hVSWRXUzZjYWM0MGlt?=
 =?utf-8?B?Q3hJTmduY1B2cHdDWCtkcDdvR1Fja2pDVnlwUkJVM3JLQ09JWUtndFcxTE94?=
 =?utf-8?B?dU56ZHpLVTZ0YW1GbWNhUitTZ0MxNURzSk4yZkIzdEJVRWk3WCtUS0pETWhh?=
 =?utf-8?B?eEdmTE1yNWdpRlVsbFpYWSszYWk3V0JZKzM4a3RQdFhsZ3lRcUpneFlQR0Ry?=
 =?utf-8?B?WVd1NndQSnJzWm44aWRjaEkxeHpuTU5OTDJQRDRXNzB1NThtODBkWHJ4RGJj?=
 =?utf-8?B?VStGU0FENTdOQVpHbU5WTlJzVFhaem0vbnpsZDZoZ282YmtEeXV5bnhHTUlh?=
 =?utf-8?B?SjdGMml6aStpbUpWejIyVzVnaVFoRHEwc1ZOdnI2dzc5RzR4QlZERGYxTWNr?=
 =?utf-8?B?SzlUTzZkSGtna0tXRkU0VzRjbjdIYllxRGo4TG0vWHF0aFJHSFF0QWIvODdQ?=
 =?utf-8?B?eFBqRnJqL0JrZTZzOEJVbk9sMVJvaWJhMTJtZlNIRjBuUVV6cjBjWmtIc1lC?=
 =?utf-8?B?Ukk4emxBb3gxcXhPMjJUYURXdlYzWVFJQWZuWnBhLzJHYmdDVGFQbFpaVWJj?=
 =?utf-8?B?V1BuaGMvSUFaK0lJd3F0TEhEbGZaUGhkdTEyVHVFTkZJcGFYOTlsT0xxWHZN?=
 =?utf-8?B?YkJhNThlZHlpQ3BxakxwSTdlbk5LQk1sekk4ODN5bnBjbjA1bWxKNmdpRzAy?=
 =?utf-8?B?clA5RVh0VEc2Mm1NcTg5cnRCL25Pd1Y2b2FGOTNWUFNpblh3ZWt2S3FBdE1i?=
 =?utf-8?B?RU1zQWpGSVZLMGxDbVdXYXgwMXdDR1JPcnlqL25JWkVLTkVkbHl2Q3JxTjNB?=
 =?utf-8?B?ZXN5YVFzbGh3TE5oWjVhc1ZNREFZNGpVeVBTOWdFaERVWEw0cmViQXFURlhB?=
 =?utf-8?B?R1U3clJicFJNRlNFZmgyK1ZRZC9mc0RaYlRtUmxaTkhXY0F1RWFQRHppWlR4?=
 =?utf-8?B?MGlFSTcyRWt3RFRjZ1BINTFTdHZkc3ZVYW53SVkrVklFa0hTaUdQUFg0YzB1?=
 =?utf-8?B?cm9STWFjQ1lRWHdsQWpoQXNiZldQbktNZEQ5ZGxQRjVhZm8zUGovdmJvcWFs?=
 =?utf-8?Q?irtotKbQta4Gs5HIwp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2882cfd5-5009-41f4-8f3a-08df5b5eea22
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:25:32.5201 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /zigxLj/vb3zSHjJde3R9+50bKJCoc/wMPXHzsZpysVvCh6ios2/f67nAaNAruzw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7021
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 23:37, Rob Clark wrote:
> In some cases, such as drivers utilizing drm/sched, we'd like to move
> all potential failure points ahead of drm_sched_job_arm(), which is
> supposed to be beyond the last point of failure.
> 
> Enable this by exposing the existing sync_file_alloc(), which can fail,
> and adding sync_file_init() which cannot fail.

Yeah that is one of the reasons why pretty much nobody is using sync_files any more, that was not well designed from the beginning.

You need a rather complicated dance in your driver of get_unused_fd_flags(), sync_file_alloc(), submission, sync_file_init(), fd_install() plus all the necessary cleanup if anything goes wrong.

I strongly suggest to use a drm_syncobj for the command submission and the later calling DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD with DRM_SYNCOBJ_HANDLE_TO_FD_FLAGS_EXPORT_SYNC_FILE instead.

If you need to get this working cleanly because of some legacy userspace driver stack then I'm ok with it, but I would rather like to avoid the additional complexity.

Regards,
Christian.

> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
>  drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
>  include/linux/sync_file.h   |  2 ++
>  2 files changed, 30 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> index 2166bbdf7e4a..18244bb68914 100644
> --- a/drivers/dma-buf/sync_file.c
> +++ b/drivers/dma-buf/sync_file.c
> @@ -20,7 +20,17 @@
>  
>  static const struct file_operations sync_file_fops;
>  
> -static struct sync_file *sync_file_alloc(void)
> +/**
> + * sync_file_alloc() - create an uninitialized sync_file
> + *
> + * Creates an uninitialized sync_file.  The sync_file must be initialized
> + * with sync_file_init() before it is exposed to userspace.
> + *
> + * This is useful for drivers that need to move potential failure points
> + * to prior to arming a fence, as the allocation step can fail, but
> + * sync_file_init() will not.
> + */
> +struct sync_file *sync_file_alloc(void)
>  {
>  	struct sync_file *sync_file;
>  
> @@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
>  	kfree(sync_file);
>  	return NULL;
>  }
> +EXPORT_SYMBOL(sync_file_alloc);
> +
> +/**
> + * sync_file_init() - initialize a previous allocated sync_file
> + * @sync_file:	previously allocated, but unintialized sync_file
> + * @fence:	fence to add to the sync_fence
> + *
> + * An unitialized sync_file created with sync_file_alloc() must be initialized
> + * with sync_file_init().
> + */
> +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence)
> +{
> +	WARN_ON(sync_file->fence);
> +	sync_file->fence = dma_fence_get(fence);
> +}
> +EXPORT_SYMBOL(sync_file_init);
>  
>  static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_cb *cb)
>  {
> @@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *fence)
>  	if (!sync_file)
>  		return NULL;
>  
> -	sync_file->fence = dma_fence_get(fence);
> +	sync_file_init(sync_file, fence);
>  
>  	return sync_file;
>  }
> diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
> index 790ca021203a..da0ab3dc1d1b 100644
> --- a/include/linux/sync_file.h
> +++ b/include/linux/sync_file.h
> @@ -55,6 +55,8 @@ struct sync_file {
>  
>  #define POLL_ENABLED 0
>  
> +struct sync_file *sync_file_alloc(void);
> +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence);
>  struct sync_file *sync_file_create(struct dma_fence *fence);
>  struct dma_fence *sync_file_get_fence(int fd);
>  char *sync_file_get_name(struct sync_file *sync_file, char *buf, int len);

