Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C11606A6AA
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nisbPVHd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40E1C10FC9C;
	Tue, 15 Dec 2026 08:55:25 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012012.outbound.protection.outlook.com [52.101.53.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D298A10E243;
 Tue, 15 Dec 2026 08:55:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GFFS5Q5zySNLn5adhBbBqYzyE7gKxOue3V6RTQwbNex2EpJaHcBTmHdQqL4FEuEE+Eco2zuS63RrK89lkgpERccz20E9zBYMt4BN/JicsQ0HpeS5e32IPFr2YK7v6r3jJXRjdXFXC/9NVL2SOt71tiL3FgV7+UsWHwNR2wdvTAPKYAoSf4yCC/dgMykr9B9kNmloER5wGetLeH7qWb6AVl1oRaSYPcp12e9zWRqdMYFrJvM6dtFaTtj99B6akHR8ruKBRwYspF0rbGKh7yztqnP363b1hkhdWGKi/fZ+DQURI/2/4RzKJSn6v9JMB9OF1IE2RpQFk7Oy02utLe6N7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xTPEoOMb+5443JO1Kxlo+8YSxzBDDiF7VIhxxSZ9DbY=;
 b=mm2jNgaF2L0EOfnzFz6Az0yhbZw0Co1jsJdvhMQmd1OQM3kRaadd5wlHA6gXj/2E9NIhnRWG/rX6izGKz+lRa2b6ou5uEK1ubXTcNvxfJti6Oj3pNG4BR2V7h7j5ZJuNE3pZ4ZNI3UwiUXQLmM28PRuYapx2oGLtHInLoKMxPdsVTcKf/OQwqd18+PSIWKv/rf05xH/pxS2iHqJCuN32YdqtLts2fQKpQ9J+UMKIF5Npam6eSYwOpEzFAscyKFlx8MrwFfYMyLB7585T+mrNG0vUmpAAcFiKDoZM+RVNHY75+1ypmVjn1yqpmK3mQRJ6W3WyaA75yGLcCFJwjwm1uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xTPEoOMb+5443JO1Kxlo+8YSxzBDDiF7VIhxxSZ9DbY=;
 b=nisbPVHdiARWhK/5I9JTJtWpufuzk6Yu57StJP6N1jRnIlFQIGriMVNIJx9043kK7clGgarIFNJEqEy1zaFnoaS5+Q/XAznD6+UwyT/nxceYJMujMouMr/sTDhRpx3QCgcC7QkMTP33uWKtjhVUQWHKSMvVi8Mf05tymTG0fqTM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by IA1PR12MB6482.namprd12.prod.outlook.com (2603:10b6:208:3a9::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 08:55:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 08:55:14 +0000
Message-ID: <b43f9a26-ab81-4d03-b660-2f1ae5dcd6f2@amd.com>
Date: Tue, 15 Dec 2026 09:55:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linaro-mm-sig@lists.linaro.org>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-7-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261214201546.1569466-7-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0399.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cf::8) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|IA1PR12MB6482:EE_
X-MS-Office365-Filtering-Correlation-Id: b30417a1-47cf-45c8-f860-08df5a892264
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|22082099003|18002099003|261021123027099003|261102123227099003|261028144727099003|261102130727099003|261009223027099003|261022105027099003|261009221227099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2e5241a6k0vWbt33MU3XWg9sbu7Gsi+ODs3qIJJKiNTas+r5cIXtxfVzNL5CFmOH6kC2YkJgA0tEEJpcKvlNTnP3pkwYYcfzddkpuSUUpZE8HsPpdPb58VyxyqxU8Gie34MB/FAY7oBcCAhIBOpDd8t9rPuG4vxqthH/Ue5UScF2N3ohXxYKxHmemJpkvQ/OCashQhi9lf4FCEy/c2LE12rjeDX2D5uQQDjFmaVgUN/2NWrmKzYj2qHqI5gkDpij5aQwI3Arr/sd5KXisPds0VnTGamjtwxhHSnDYzWP1BeLYz6oxQuHcznCejDOzJCy4qfsYcTn+s8ZKJ04AV0BnPYXzHB+l/rg8lT9jTR4dKdMmTAHCwNjgM05KJh17koxPpgiJPxer7+woWv6H/XRjQa+Y161arPUu6sZxpWy4ozeZtU4a28a0fLZyRpssvoImJio3GcVSDqKk0PWAeEwJoMDmjqBsPsNq4us63Y0qiIvJjD0FPiRKSDAD5C+xBGmrF/g8l4NOJlYB7EuE/VC34iFWG1Bbc6IoyCBdW0hNnOXDenY1gEMYzE5PNAHa9f7gsAMDOAYfIGEzOP379jXnr11XCTv74PEEI20YIT4FYPKJJd11gQ95aLCTqrwRIL9y2Kc+YtHQRMxjXfnSfM9nsm0yoMZkCRtDRFK6ytuP0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261028144727099003)(261102130727099003)(261009223027099003)(261022105027099003)(261009221227099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWt2Qks0WUpQZU9SalR4YnZsTlZua1k1bGxTVGtKdHRUak9QdlBpMzJBK01r?=
 =?utf-8?B?MmdIV1l4c21QMDFXN0NJTng5ekNra0w0czc0TnhOaE14QUYvUXYzT1NMaG9G?=
 =?utf-8?B?MmhGYnBqc01UQVl4TVMzZUp3L0tpVU4zZXVPQVRHaE4wOFBaODc5c1EyV1lR?=
 =?utf-8?B?TXdYS3FJZFFvbWVobm1jTXcvSEdvQmJEeEI4MGwzdnAzeDdhSUNHRmFwcmJK?=
 =?utf-8?B?blp4M3VWcXdZM1VGeWJtQmZKam5nRUE1QmpwczhrUFZWeUxLYVpJL1BBdmtU?=
 =?utf-8?B?MzVSdjNsbXlRcXdabkNOem5rYkpldFBFNjFRUW1FM1IyWjFUL0RtUGRoRUJx?=
 =?utf-8?B?ekxaQVMyUFFuUXp2dUxHclVOQzAveVAwSk03cEZuZWFzZmhGbXh0VDBLdDdG?=
 =?utf-8?B?dFAzWHVtNXEwU01nRmhtTFZnZmlTZ1lQZzRlUzl5Ykl5eEo1eEJjc20wNnFM?=
 =?utf-8?B?bjZ0bktMSlh6T2tsVk9kL1A1QkU2eUh5S1RCSjZMYVRCM0oyQm1kVE14K1lq?=
 =?utf-8?B?cVhZaFRmQjlCT1lXVEdaMTl4RjhkRUlDd2ZCUGJySXdJaDZHWlIyNmE3cFlR?=
 =?utf-8?B?cW1LOXNCcHliN2ZTK2F1b1ZWV3NIVEdQalJ2bFplK3JveHZRbDNsU2pLcmtt?=
 =?utf-8?B?VlF1cUhYR2p4TC8xVHg0Zyt6WDREcEFWa1lvRG1nYkNqWHBqSCtyK0ZGSlBm?=
 =?utf-8?B?TS83ZS9obzBFY01HejlBVWRZRFlTRTRueis0ZytlUm56aHJ4WTNqN3NJdGR4?=
 =?utf-8?B?bHlOeTBmWjBEQmRHQkdoWG5HcWo4NldkS3hEN21xUXM0RlVhRjZDMkZYWHU3?=
 =?utf-8?B?eUdia1lqeHpVUW5hUUdCQTVSbzMyUklPNVhlZkFTZmg5dFZCUUZCYUNWR0U3?=
 =?utf-8?B?L2NURWxidHZWTFkzTDJ6QU9RYkg2cVBXem1qVWM1T2JGaVVESVlFTXozNE4v?=
 =?utf-8?B?bnlTWXZlNExpb0JLNDk0NmQxblFXS0xqeWhWTWlkNVFyMjFCd042Zk85Y2Zt?=
 =?utf-8?B?bnpuWTFmRHNPSFZuR0NRYmFjb3pZZTFFS05ncUx6ZUJ2MjIzZXhRK1RhWXB6?=
 =?utf-8?B?TTNxYmdwY0k2cG91eGV3dnkxS25jUkw4V1NwZkNqTzRhdnhmaVdXVmY5TzdE?=
 =?utf-8?B?cWJoZzdBQndaMFlJd0EvR3ozK1lqdk5OS2JpQ0t6ZzdIejBjaEFVYURvSkpt?=
 =?utf-8?B?aHdnMTJ2eTRoMXFIYVl3NUx4SGVhZFZ2cXh1MUU2YTVHUHcveEd0bldFaldH?=
 =?utf-8?B?aU9pY3ExNUhYeTZWeEI5amRoU0libEpjbzNnZmhHUmNTNDFVMndUVzR1cHZS?=
 =?utf-8?B?K1BVZm5EWjZSWmQyS2JKV2N3YlN1cUk2eHJ0U1g5NGJ0UnpzSVh2ZFJ1Y2xn?=
 =?utf-8?B?dE0vdjRkcGxYWm9Wem1NWU1UVGRUVkVqU3ZMSnJGekpJaDR5eWVXNVBRRWZN?=
 =?utf-8?B?d3NIV3UyYlJobUxIbUVqQjJLc3U4b0RaT2xLdkU2WXp1bWxOZzdyTVkzTm5m?=
 =?utf-8?B?bmw1cm1qTWZkWFAwZktNc2ZOTVdqKzJJamxIV3NSYnhXZit2ZUJHamtydXpl?=
 =?utf-8?B?VlNxckJWbW1PNTViREViN1RNWDZncGNiSDhnV0trc2lxZVdSUXFkb1R4SFhy?=
 =?utf-8?B?VENxNnFpbFZ4NVdJaDZFb1ArWDZOMUFyRkIyUVp2V3N5QXNJMHp2Y0pPVGl2?=
 =?utf-8?B?YU9DOUhpTklIbWl4WFZ0bGc1WE42bHB2NnVvOHdycjFrUnU5T1Y1Q3p5RjRq?=
 =?utf-8?B?TUdIVUp6T0w0Y1VIcHZDUUZuSnNpN01Vb1ZmMGJBZDBaUFNoQWUwYzRYek96?=
 =?utf-8?B?WEF1bDAxQVd6ZHBSelpLY1JBT2Fjd0c5SHJva2NHYWE1U2tKSkhkcFMwTGpH?=
 =?utf-8?B?enk4YXZDeVdwa1hXS0drY3RhSEZUR2JQdDFTN3orOXR6S09kcWROUFFld1py?=
 =?utf-8?B?SXlOMWFSNUF4Z2ZDbjZxNzB1Rys1b0dIWkpKNVZZYkxjSHg0S0dOZVZ5K2g1?=
 =?utf-8?B?dVN2WitKeFQwaWF4YllOWEZWREhMNkxpdHNjeVB1anFxTjZ2a0ExSGplUm05?=
 =?utf-8?B?MlJ4VSthcWRkcEtyM29rZ0dIN0NXTUhsY2dCNDVSWnRlWC9pVTViaEI0eC9j?=
 =?utf-8?B?dTZoSVhobytlRkNvbmpISmgvVFE1ZlViN1pPNy83VXk5MUZpRjRZZFRhOXZr?=
 =?utf-8?B?TVlzdHZnS0h0ZFg0cmRQK0ZWdkJFNEhMOUFFbXNDRTNCYngra0cxQ3dzVzlC?=
 =?utf-8?B?NWZ2WUxWZlRPYXZoWGgvOU9FZS9OT2NPZzA4MWFGUGtCZlJmNU9OTzUzZEpo?=
 =?utf-8?Q?zjI6uaYWSbLv9gNyP0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b30417a1-47cf-45c8-f860-08df5a892264
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:55:14.5840 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fqcsfmlrGGQcjOj0LTqjw+9iV6F6BIXViRW8F4qj96RGRU0lXfl+w3mk4tir/Td2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6482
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 21:15, Rob Clark wrote:
> Use cleanup helpers to simplify error paths.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
> ---
>  drivers/gpu/drm/drm_prime.c | 56 +++++++++++++------------------------
>  1 file changed, 20 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index c1b7b0621807..aee587c78ce2 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
>  			       struct drm_file *file_priv, uint32_t handle,
>  			       uint32_t flags)
>  {
> -	struct drm_gem_object *obj;
>  	int ret = 0;

While at it I think setting ret to zero is now unnecessary as well and we have automated checkers who complain about that.

Apart from that it looks good to me,
Christian.

> -	struct dma_buf *dmabuf;
>  
> -	mutex_lock(&file_priv->prime.lock);
> -	obj = drm_gem_object_lookup(file_priv, handle);
> -	if (!obj)  {
> -		dmabuf = ERR_PTR(-ENOENT);
> -		goto out_unlock;
> -	}
> +	guard(mutex)(&file_priv->prime.lock);
> +
> +	struct drm_gem_object *obj __free(drm_gem_put) =
> +		 drm_gem_object_lookup(file_priv, handle);
> +	if (!obj)
> +		return ERR_PTR(-ENOENT);
>  
> -	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
> +	struct dma_buf *dmabuf __free(dma_buf) =
> +		drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
>  	if (dmabuf) {
>  		get_dma_buf(dmabuf);
> -		goto out;
> +		return no_free_ptr(dmabuf);
>  	}
>  
> -	mutex_lock(&dev->object_name_lock);
> +	guard(mutex)(&dev->object_name_lock);
> +
>  	/* re-export the original imported object */
>  	if (obj->import_attach) {
>  		dmabuf = obj->import_attach->dmabuf;
>  		get_dma_buf(dmabuf);
> -		goto out_have_obj;
> -	}
> -
> -	if (obj->dma_buf) {
> +	} else if (obj->dma_buf) {
>  		get_dma_buf(obj->dma_buf);
>  		dmabuf = obj->dma_buf;
> -		goto out_have_obj;
> -	}
> -
> -	dmabuf = export_and_register_object(dev, obj, flags);
> -	if (IS_ERR(dmabuf)) {
> -		/* normally the created dma-buf takes ownership of the ref,
> -		 * but if that fails then drop the ref
> -		 */
> -		mutex_unlock(&dev->object_name_lock);
> -		goto out;
> +	} else {
> +		dmabuf = export_and_register_object(dev, obj, flags);
> +		if (IS_ERR(dmabuf))
> +			return dmabuf;
>  	}
>  
> -out_have_obj:
>  	/*
>  	 * If we've exported this buffer then cheat and add it to the import list
>  	 * so we get the correct handle back. We must do this under the
> @@ -481,16 +471,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
>  	 */
>  	ret = drm_prime_add_buf_handle(&file_priv->prime,
>  				       dmabuf, handle);
> -	mutex_unlock(&dev->object_name_lock);
> -	if (ret) {
> -		dma_buf_put(dmabuf);
> -		dmabuf = ERR_PTR(ret);
> -	}
> -out:
> -	drm_gem_object_put(obj);
> -out_unlock:
> -	mutex_unlock(&file_priv->prime.lock);
> -	return dmabuf;
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	return no_free_ptr(dmabuf);
>  }
>  EXPORT_SYMBOL(drm_gem_prime_handle_to_dmabuf);
>  

