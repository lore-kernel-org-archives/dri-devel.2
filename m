Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E85606A339
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GNiMrKgH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D958E10E09E;
	Wed, 16 Dec 2026 10:31:51 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012012.outbound.protection.outlook.com [40.107.209.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D720112716
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:31:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ytq7iXHyWShu/RcDXPfPs1nYO3PHHbt8mBM4Li8gK8F8MeIkPHEZjxMIhLMXyNqTfIfWGPZkJxjDnaEeaEjRwI3wgvoUxDl3fKxbgZb67hlIlnRuhNIX/qr65k/bj7oBB5G5VXJqJXHZJbpX0tHEBO3XzW5Hzy0a/DoPY2hdrJawiJYfFZUOAOeuaktO6lRYhdlV+RyuSQM/GHsts4NAGpyOXRZU+EAt+leI4zAtvQgGpIKLGzKt68olaHFZBHCYqb7pBPADgr+peBhJ8hFl1Ts7rKHyQxg9D/KCMJMKe+Q6j29k03bMSpbFGfjUOpI8RuozPWwbrnT4yA09UngSGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LfwHjphj33P5g9mguS13ZST0HT3tufsJ+bCLhgHej6k=;
 b=LNFCrOl3vXEEJsaNaMy1EGeLKKS4pJl+Y8EJhavygZv/Yftj4Ypl50J7X5p0hWZCaI+CELMbip9/4OM2clPLMO/gU7jY+1F/5ZCZznVz9WI+2vHaXmTXztCk3dcbQU0zc9C9+YUZ8XGL0f4NnHcsgvlers4Ra4P7OJqQgp3Y6OXchhZZTSYLQqQnCKz5q6xn4syz/n/I34qjo0dIVPjuLiZeTLoqKgKALEOaGwE2yQ+QGKzh6suKCSvLc1l6V0eHBhuhIeyfPwWgyc5N5M5vPXBlfnpr32d16MoxK53KbK9sf5bU55Is3o6aUQyR0OBJ3b/IPf86SjLRYrQEJOzRIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LfwHjphj33P5g9mguS13ZST0HT3tufsJ+bCLhgHej6k=;
 b=GNiMrKgHxKjnpwDjmJk/MT3iFN3LKI/7d0PumciDpVeHLCG/OnEQoW5w05fZdzYtOiQJrnDtx8HaGYxcKIdVJn8ARO8k/Vcis+qD1yXhJw4PdtvmKU/3a5p6Fy4oq3PHJPQp8HdOoaO2t1HOWsUi2LQ2OU4/EihGSaNWCfaLq9g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8453.namprd12.prod.outlook.com (2603:10b6:8:157::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 10:31:42 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 10:31:41 +0000
Message-ID: <4cfe37a9-cee1-4644-9c2b-fd8e1e20e983@amd.com>
Date: Wed, 16 Dec 2026 11:31:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm: Release the previous file owner from an RCU
 callback
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
References: <20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0060.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cc::20) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8453:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e7555a1-bbe3-4c0f-d0a6-08df5b5fc618
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|23010399003|366016|56012099006|11063799006|22082099003|18002099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261102130727099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ekOjb+bHCjJyo63feMuLYp11zmdwYDmUOJhIBf8LMJl4C8AVMgjXkbr6yhYjlh56lw8H9VlCv+fWd2TdGV3tifpjNTYF62c6tNPrZq6dOFtun4v7t8GaCqHBupMpnav7N5ciFNNLVZwvfWXtvuET1H2pFzk/C5eaRhctfWzr/jQ4NQprKmVzrkjW8nUdL5uxjGAdcVRqtucN2T1pu3j4MzexTEVzW1izQRnTfsNybgvIm5ATqenpk+9U9I0M3PU9CUHZUslKRxmvmIAquYyHMpBM4wCcJSy7UKu52BXUot4pHI6qm8gUlnbfHU7BgHjDhZc/Zxs9Sttir4A+zgcrRfmzPItJ7Af2J5ar64jbBkk//o9b9f2xgSPeWaTfHxPlD47Mn/X1GiMqQamUYRTFw0cp/255uG+NcnccLPPPvgIpn/Piss8AXUGm/q7IC6QQwNBXoBxf/Hgzuzm52otv9PghDU70JwvBAymBpuYrvB5d4hRbeT8M3Oley4R9jf/7VLrG2DhwAzM4ZnNfoEVNAH16oMIW9uAcUQ1aJPa8IrO1m6wq0CDpF6FSc+CtxTR+Op4de5pK7vcfNRNg7AVbTzU4LlIrBExJ/ny+DXJRtpftlskVwlis3lkQE6Os+W2m
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102130727099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEQwWEtMblFvL1ViUHZYVmZ5cjB6R0hXbGlzVG8yV1FuNUczUC9JRGh3OUo3?=
 =?utf-8?B?bmZLR1hDK0UwdG51R3AzZG03dHMxYTNDZjVNZjRRdVlUUUtWTStDNzk5L2J5?=
 =?utf-8?B?bzdSMmY0QWhHd3pPUnl1TjFKYzFKTnVYNlhFM2FCUHZSbnp3Znh2SVl1L2Zq?=
 =?utf-8?B?QndUMXo3N25odXVqUmUvWWZDZ2Y4MmNnclRGcXVDc2VOMG9zTXhDR3NPTjJz?=
 =?utf-8?B?MmdrNUJWSVZVd3Y2K3J3dGMyYlU4eWhiMEtlOE43UXlIOEIvelQvOTVQU3Aw?=
 =?utf-8?B?dnd5c2NmdEo3M1labkh6Y2lrTWNIOGhNNDcwKzlYV3VGTUppazRnKzFlbjQ1?=
 =?utf-8?B?OHFvQjVvNTZlT2xnUUNZVTNwdHVXOEJTTnZ0RUhHRlc5anU0cFoxUEZHU28x?=
 =?utf-8?B?UXFEb3VQdnZxOGNCazNMYWxMVzRNYm8vRFVoalZaeDVzVUw5ckJPK3J6T0d3?=
 =?utf-8?B?Zk5uTTNyc3NvVkl2K2lkeStyc2JnalJjYUdPZGZmb2U4RGg5dEFiTWVpUnRE?=
 =?utf-8?B?QlEycnAvM0UyYVdBUW1BLzU0SWFtTk1SQ1NTdHdTL2hTL3lPWHREWkp0STAz?=
 =?utf-8?B?YUtLSTlHaWZPL0VKWms3UnNwQmtrcURUUnY0M21TS2ZjM3IvRmV1YUpORFZS?=
 =?utf-8?B?SjN6Y1NhbHVXUXlUQnNDemMzbnk2ckxqL0RxaE9QRStGdU5DdGdBY1BBSEVH?=
 =?utf-8?B?YnQzNlFoUTZwMDVDSnRrV01uWlUzRXg4RXIxcmRMTGdlUm9BQUNPcEZKbFBa?=
 =?utf-8?B?dzdFYnM4N0pNT1U0YjdIZFQ4RE1hMVB3K0dvTXlSU2htZFFGamdvMHFvZ3g4?=
 =?utf-8?B?OTBYVlc4WjB1dG54eW5HcFJNc3RzV0IxeFZyRjJrem5pMzcyZS9UTDVTV0lM?=
 =?utf-8?B?YnpXRVh5YS90WEJBZW0ydmtjTW9meHAwY2RFNDRoR281aW50RHNaamhIS3JR?=
 =?utf-8?B?bGZYZ2c4Nm9NazdlL0Zjd1pXbmdaKzdHS05DYmhQOW5RdzF6M2NqaEdrMGhH?=
 =?utf-8?B?REJLRTRTNUdhSm5rU3FlMjhKMjVKekxpNEJmcjBCVEpZU3NSbUZTMjArMVZs?=
 =?utf-8?B?NzBPQm00ZmdTeHVZZ2x3K2RvaDFUUXNhb09CVmVSRktVSStncU9BWVB0ZEQz?=
 =?utf-8?B?UGVPcGdDQnhMcHpHYnVQSTQ0TXc0RG9SRW5LSGF6bURaYTNISlBJK29HNkRH?=
 =?utf-8?B?SkJiUFpnaWhIUWsrT0N0a0tSaFRyNW1yVUszKzY2cDZ2NGp5cDA3NThFNUZJ?=
 =?utf-8?B?N0V1OE1vT1hxazhwVVNUdDI5NUdvc0p5cHgrZFVZVHdCd1ZOdHdwakw0TmJy?=
 =?utf-8?B?NXp6L2lGcGwvVnNQWE5EaWpHQ1ZTVXIwa0E2QUxyWU1pdTdRblFiQlo3eE1H?=
 =?utf-8?B?aFhZWUVDeFBvUmIwL2V3M0RpaVp6R0dzenBzV2laUG16c1RrYjE0RXEzdGk1?=
 =?utf-8?B?OGtEdVpIVGg4WFA1QlcyVGJHbFN1aHAwZ2pHOTAwTExWdHlxZm5rT2ZiYXBn?=
 =?utf-8?B?c2Y0YkpWZjVkQ0dSaW01dmZjOE1jbFNmQm1GQUlPSmc2eFhMSytDMGx3SDl3?=
 =?utf-8?B?RTltQnFkdExFby82Ykt3ZjRBNFIyTGZZRTBKNXFDUzBpS0IxdUttTHRQWUxo?=
 =?utf-8?B?RkZyOTRCU1loNTNhUlZkb1QrcTlWUkIvZ3lqS1ZqOGV1SVpOWHpNQ3ZmcDho?=
 =?utf-8?B?TnpMMnliTTc1UnVjTG0ydTI2bVVLbWNOMExjV3BrSGhoZC9BdFhGWkVwbi81?=
 =?utf-8?B?OFdvUnk3S1lDVUpDVWNQTjZLUDd4QWx4RVRLcktlY25DWnlzQVJldFFiK1Zr?=
 =?utf-8?B?NUo4eFZVYlBjc1Y5cVVYNUlNTUw2b25sMHhGd2xHTnNhc2JUbS9NNXRMOWt5?=
 =?utf-8?B?RlNNbW1STTRpelhjZHlRNVJGVnZSN3hKOWVCZklxTE1WS2tqNy9iSmJEYlZv?=
 =?utf-8?B?V3htVXQvYXlzNXZ2SFhPVktaNll5a0ZKLzZDVTVpLzJrZ2taWUU5dUxpRU9Q?=
 =?utf-8?B?ODNJMWZYREIyMGZuZG9uZDRKTXMrT3ZWdHFzbnBvcHpseTYxOTV4dTlHS2Zj?=
 =?utf-8?B?OERIeGhOMTA3QW11SVN2S25WeWhCc25XUmN0ZGh3OUVEcHZTbjE3R3E0aXhI?=
 =?utf-8?B?ZVdqWDloUDBuK3VlMHJxdjAxVE92K2RCMUFJRDFQVjVLaW5oRmF0Y0dNajF4?=
 =?utf-8?B?TjRlMzM4RmticUxMUUwyb01qWWUwU04rZkdNa3luSFpYdU5oWHZaV0V6LzU5?=
 =?utf-8?B?a2ZjblZjV3NFMGtDamtFZWU3MkZkRm1WT2VlNU5GSkhLU1RSWE1hYWdUZC8v?=
 =?utf-8?Q?d6gooobDhpfCbPymyZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e7555a1-bbe3-4c0f-d0a6-08df5b5fc618
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:31:41.6335 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wnUKNUtCogD4jtgcvOStKc8EZ1CQ9dlJT+2B+kRZZudfU+OCmhlbXoTwDfz8bwCI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8453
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 03:03, Qiliang Yuan wrote:
> drm_file_update_pid() makes the process issuing an ioctl the owner of a
> DRM file when another process used it last, which happens with fds
> handed over by a display server or inherited across fork(). Lockless
> readers dereference the owner under RCU, so the previous pid may only
> be dropped after a grace period.
> 
> The update waits for that grace period with synchronize_rcu() inside
> the ioctl. When processes take turns on a shared fd, every ioctl that
> changes the owner blocks for milliseconds instead of taking about a
> microsecond.

Sharing an FD by multiple process is not an use case we actively support.

So I don't think that complexity is necessary in any way possible.

Regards,
Christian.

> 
> Drop the previous owner from an RCU callback instead. The owner also
> decides who may set and drop master without CAP_SYS_ADMIN, so keep
> updating it and wait for the grace period as before if the callback
> cannot be allocated. Wait for the pending callbacks when the drm module
> is unloaded.
> 
> A parent and a forked child taking turns issuing DRM_IOCTL_GET_CAP on a
> shared virtio-gpu render node on a 32 vCPU VM, 100 round trips per run,
> median of the per-boot medians of 10 runs over 3 boots of each module,
> range of the per-boot medians in parentheses:
> 
>   operation             before (us)             after (us)      change
>   parent + child ioctl  7911.0 (7888.6-7913.9)  3.9 (3.1-3.9)  -99.95%
> 
> Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> V1 -> V2:
> - Fall back to synchronize_rcu() when the callback cannot be allocated,
>   since the owner also gates master permissions (Sashiko review)
> - Charge the callback allocation to the memcg (Sashiko review)
> - Re-check the owner under filelist_mutex to skip redundant callbacks
>   (Sashiko review)
> 
> v1: https://lore.kernel.org/r/20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev
> ---
>  drivers/gpu/drm/drm_drv.c  |  2 ++
>  drivers/gpu/drm/drm_file.c | 37 ++++++++++++++++++++++++++++++++-----
>  2 files changed, 34 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> index 0cdc606af8d18..2e2fc088c8261 100644
> --- a/drivers/gpu/drm/drm_drv.c
> +++ b/drivers/gpu/drm/drm_drv.c
> @@ -1261,6 +1261,8 @@ static void drm_core_exit(void)
>  	drm_sysfs_destroy();
>  	WARN_ON(!xa_empty(&drm_minors_xa));
>  	drm_connector_ida_destroy();
> +	/* Wait for the old file owners queued by drm_file_update_pid() */
> +	rcu_barrier();
>  }
>  
>  static int __init drm_core_init(void)
> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> index ec820686b3021..556504528f45a 100644
> --- a/drivers/gpu/drm/drm_file.c
> +++ b/drivers/gpu/drm/drm_file.c
> @@ -449,10 +449,24 @@ int drm_release(struct inode *inode, struct file *filp)
>  }
>  EXPORT_SYMBOL(drm_release);
>  
> +struct drm_file_old_pid {
> +	struct rcu_head rcu;
> +	struct pid *pid;
> +};
> +
> +static void drm_file_put_old_pid(struct rcu_head *rcu)
> +{
> +	struct drm_file_old_pid *old = container_of(rcu, struct drm_file_old_pid, rcu);
> +
> +	put_pid(old->pid);
> +	kfree(old);
> +}
> +
>  void drm_file_update_pid(struct drm_file *filp)
>  {
> +	struct drm_file_old_pid *old;
> +	struct pid *pid, *prev;
>  	struct drm_device *dev;
> -	struct pid *pid, *old;
>  
>  	/*
>  	 * Master nodes need to keep the original ownership in order for
> @@ -471,14 +485,27 @@ void drm_file_update_pid(struct drm_file *filp)
>  	if (pid == rcu_access_pointer(filp->pid))
>  		return;
>  
> +	old = kmalloc_obj(*old, GFP_KERNEL_ACCOUNT);
> +
>  	dev = filp->minor->dev;
>  	mutex_lock(&dev->filelist_mutex);
> -	get_pid(pid);
> -	old = rcu_replace_pointer(filp->pid, pid, 1);
> +	prev = rcu_dereference_protected(filp->pid,
> +					 lockdep_is_held(&dev->filelist_mutex));
> +	if (prev == pid) {
> +		mutex_unlock(&dev->filelist_mutex);
> +		kfree(old);
> +		return;
> +	}
> +	rcu_assign_pointer(filp->pid, get_pid(pid));
>  	mutex_unlock(&dev->filelist_mutex);
>  
> -	synchronize_rcu();
> -	put_pid(old);
> +	if (old) {
> +		old->pid = prev;
> +		call_rcu(&old->rcu, drm_file_put_old_pid);
> +	} else {
> +		synchronize_rcu();
> +		put_pid(prev);
> +	}
>  }
>  
>  /**
> 
> ---
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> change-id: 20261215-feat-drm-file-pid-rcu-5595faf0aee1
> 
> Best regards,

