Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94099606A338
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N08L9uAi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0666311269E;
	Wed, 16 Dec 2026 09:57:27 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013027.outbound.protection.outlook.com
 [40.93.196.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5D1D10E124;
 Wed, 16 Dec 2026 09:57:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tGLRLXpF0mD1l5N+h55IqgB0Y3ypNlGKrQlJCEOtrX3RCM/4AWZraDiO8G8j1b2oIxKTh8+nne7Y553dd4E/M8XPMlq0Yto0NcFWHx82kDjTvEWaQz4ynFkQ6jqs3aYgVXjjaJwgwUlCkfqmrAEzpIwkp2bzwgsGSyZfJD2AtfLDOFONEk5j+NfJaA2/b8bWgYY5Js986cQAzl1CU9nsV4zfpIbUQRbicgyeKfjrY6xLHLTi2VF1QAWXiSs0AWneIPF9IoJnXI24/QdoD7oRr6XRaRLMfgmpMvrJAuJtlmG+vEOfpU+CjN1WhInItLOgDxND9mb8jYsCgcOLelpjxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UMoKKBe6gGZPHN/TJl6pDVEBDKjvs1ugWfZQyQ/qVkc=;
 b=bpjbMah1zAd+qYQnocg5HvAry3EsynZBruRdpLK9M99U+wRilAGxgpm/lDDSWmdREF9VtRfB54Y0R5ReBeaRboTGQcx5j7LTi1WY1S0kKut20Rs3inks3Ifl6gRyD/fC3LelXr7N1C4YVHO8j06+ohBHl/kkldecn6/2Yf37hhvZJIMWRonLQKLU2nA1EAhiWRTGObdux/lN2dfNFYYTmbnsY1qAUwK9p5S9o1nC38v9ByMnpe/b3p4JjYEMawU9R9iClG/GQJZVPISO3VJBhBIJJvOpz/18sDV+hJqm7LyPafjwj6ab1+wNY/88uYgR6EW39RsxdoD6dXocIy2fJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UMoKKBe6gGZPHN/TJl6pDVEBDKjvs1ugWfZQyQ/qVkc=;
 b=N08L9uAiQAcRhepbj0H3dVpzIkyuuaSPI8pKz7kD32lDjSNDBppOwHJK9iyHWbVUVOKvcXpHGdKpLH6NsenK3lGpyxUbniBaE493Pp4EVMEyhlt5sSzv71/qiWxYAaZKyMlksOmJIgGwLOym+hyWbNgxrSAjhI90hetAH8BrUlA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS7PR12MB5934.namprd12.prod.outlook.com (2603:10b6:8:7d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:57:14 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:57:14 +0000
Message-ID: <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
Date: Wed, 16 Dec 2026 10:57:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK" <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK"
 <linaro-mm-sig@lists.linaro.org>, open list <linux-kernel@vger.kernel.org>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0135.namprd13.prod.outlook.com
 (2603:10b6:208:2bb::20) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS7PR12MB5934:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a9d4076-8061-443e-83f0-08df5b5af5e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: yi6Gk/JMUMmJCRayZUW+xgDBqhxfmFW0R0Hr+pjk6I11g6Lqnzne1ZSjA8Bp2BloYcA+TARF3U9FlAG5M+Dyv4RlQLaaiOdIRF+fzU5OTuoDa7N96eeMe4X6tFyt0KfRGp7MRdHJh2pT7GQfxX9/z+DIZ3QvF3JBfgagwQQuK51b/YgocIcVZ6AwhbSlHs4U4RRI3Umjn81H0ue4LhzHPK0y1n4Jgoalj0+9MUNOY5V4cDdNsUsbYupoNZp6WFI0LgpmPrHYdJQw6r7PTPvnQ5OIatjWVBOqH0qN7fb8nGnOnWxYlVbGFdXuKzSzshk3uOrfBq73acWgEQFmXQCvGsQQeeaYXJWZ9VqjYK4t2eBlygOVOh78SBVGJRyEaew8NXPzeVaKdvYDWrhIIat5SyCxGgzDJgG8wkqxp1jTSzSxvlllMsiV10FM+CpE2z3IbT7Et0OVsM14pPJZOfQghEsJ9iwv0sGCqidzFKwJypo+Y87Kuq75ff30aie+qTE3uoOCrHXvRP9pXxBvB8Hj7kGagh1hvODLDgTgOQ1DIg+cgPmTyNtVvHHVk+8r7odLbXcDoto3VBLQ1sny3PHauYeRZ75fdRCXjmuI/Vg3YRVAeHfIwkx3N1iuctTXhYTkLjG5ZU6BxFSOU/JdsXjzClNY8Hqcu4jnH6v5eXPZlu4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXovS1JEdFlaejJRYkJrMUFYWVQ3MmpXNXYvNXp4bHJxTUdIQTg1VkE2NkVP?=
 =?utf-8?B?Yk1DTTJ6U0ovQUdjNFN3VngrUjI4VVY4OUxEV09GeGFtdEhKQWRBRWxIaEVJ?=
 =?utf-8?B?My9FL0ovWFdoVTJwYjk3ZDlPSkZnY0RmUlpEWlpLU0Y5SDNLeTVqYWJwZ08y?=
 =?utf-8?B?d2ozZnFpM0NqVzFSdDVpL0kvaFk2Y2dzSHorbklLdzdJdWFkUTZYbmRiOFdi?=
 =?utf-8?B?REZvNUJnSXluYTF1MTUvcXlkNXRtR01aVUdDc1Ewa1hJSUEwS3gwV3BZTU8x?=
 =?utf-8?B?ZFFyK2xtOGtzcE5DUDdIRG1tMGQ1aFg5SlNPbVQ5dmRHYkVKdnVjQkxMTENn?=
 =?utf-8?B?aTYwMnB0QStRWkM0blhMMXNKeGdxdXN5WkdyUUc4bWtaSHllWEJWY2d6NE5s?=
 =?utf-8?B?Rkt3OWNYRFkrNmFFcnd3aTA2NXpwcmhYbWR2cjBTd2Roa0liMktrek9NdFhj?=
 =?utf-8?B?UWRvT28rM1hQMXhlL3Q0U21FY21ZMUtHaUJPNXNRK1JPcXJ6TnAyeW1TOXFt?=
 =?utf-8?B?QlZPTmRiWVpGWmlDaHArT01hbjgzaDNwYmtUZ2MvbjU5TWxwMkJnamNUUFh4?=
 =?utf-8?B?UHExcXBhOGZIVUdSTTVWdmNIL0NMWTY0Z25iZW11QmczdUlCK0JLQjBqcjVD?=
 =?utf-8?B?dGd5TDNST3RyTllDY21KY2NlRzF4R1FjYkQ5SjBHUFFkUDZwekJVMng5SU1O?=
 =?utf-8?B?dGJXSnFBdFl0UVlIZi90R21BeDRvdGlqYm5nakpKR2dJbW1TQlRKU2podWo5?=
 =?utf-8?B?NkR6TS9tY1VXYys0MTc4QUVndmRDVGI5VnVBTUd6cGk0Qy84T05uMGoxN2Jj?=
 =?utf-8?B?dGZxQnFtSU5INUJJMy96OVRCUWRVYkt6WXp6dWZkRkhGOTdWUFBVQXRQTkM1?=
 =?utf-8?B?cWNmSVpBZFF4clVYQlNpWk15TnpKSjBnVndLODNUTWRyRkkzWW92YnY2RXJO?=
 =?utf-8?B?b0tndGk3QWNZNGJuZTI3Y2ZaS3EreEJmV2ltRkdUVCsyZUNxbEsydjMwSGkz?=
 =?utf-8?B?Y2FobzZxbkdMWS9kRTU2WXdzSGRDTDViNytvYW1FU2preHlRb1oxbmZEVlMr?=
 =?utf-8?B?L3AyVi93d0c2TFlUQUVMekR4SUkrWEtKd09TWHZzMVNaY2IzSTZ3bXNjcURR?=
 =?utf-8?B?TWh4TmtvbmlEWnRlYXJIcmhjODlWYUJjaG1DMzRBdENSa014YVhKNFdzVTlP?=
 =?utf-8?B?WGNsRjdsOGExUlFrT0xEaVltblN5czdGemFGZmo3cDdiSGIvWUkvTTc2WEdy?=
 =?utf-8?B?SElXdFRiRDZHdXh5L0RUOVE4cTlsb2w4NzB1TEIxWkVPM2V5dGtOc2hOVG5j?=
 =?utf-8?B?RzNMZEVnN1lsYTJPWVJJTG5EMWhMbmVCWWJkK043ZnRSSkY0SFFOODFrK1dW?=
 =?utf-8?B?bEpMMkl0OW55UE4rVkxzcElqWEdJbzE2SjJrRHBlQkREZG9DMnpQRjBTQzg4?=
 =?utf-8?B?aDdCQUNYOE9SSTlIR3hoZERxa21iY3NKNCtvbFpFaWR4RUwySW0xNHlYakl2?=
 =?utf-8?B?SVhXZVM3VGpzM2pqbXJrMXBsbEVzTC9BZWNmTXZjNnU5TTA5SjJlamtPd1pj?=
 =?utf-8?B?eVdoakQvUHlRZFdIU240bUpDcVlTMmI5QkdqQW5vOFkzQ3RWc2o5UUFTbnBQ?=
 =?utf-8?B?WmpWSldQTjlkQ3FiK0RkNWpqNTNtaWJkMWtqU24ySkxoNmluZldyWVBQbGh5?=
 =?utf-8?B?YVFNU2tORUxnZFhQZnN1RStFRloyVDJ4Y2NHdzVua3RWZGZFZlI0cWxJUUFF?=
 =?utf-8?B?eHFZSEVEaWNOakJ3OUhaY0xtTVB4ZXFUQ2RiVzM1QWR0djFXQWZYVVVrWWN2?=
 =?utf-8?B?ckUwYnpsRG1IL2ZpSUswQm9Gb1pEUUhITXlRY0pPdUova2oxeUJOZ1d1MWFG?=
 =?utf-8?B?RWk5R0NCdk1SQ3NXUWg2L2JpWGpsVXZoZHhtVnBSeitzNjVkWmJFbDV6YXdr?=
 =?utf-8?B?ZFlCK213djZXNVl4c1JsenFwQnVQaWkxM3E1dWZFMkpuWjlMa2dMa25WNXpi?=
 =?utf-8?B?YWx0ZTVINmNjOXJDcnc1TmxJVEM1UTdnSk91dEhRb0JoNFlrZW1YTTVMdzlv?=
 =?utf-8?B?SC8wV3ppakVaaDMybTYxQzlqdGVlT0R3d0VYQkoxZHBkc2FwZnJrenR4M1J2?=
 =?utf-8?B?VEs2Z3FSbkEyaCtWZ3RZOGFucmtWZ2EzaHlRNlcrSXdEVjF0VVFub2tTek9X?=
 =?utf-8?B?NVd1dzJ3YThwOHEvMTJ4ZmdmTGZTR1BjS0hOV0dSVXlqRVpNSnpBSmJDdkMx?=
 =?utf-8?B?OFVXNlpWbm5qN3RUSUQvdHVBekNEdWJvUTNJUjAxcnZoMmpEbEQ3NTVuOFhn?=
 =?utf-8?Q?XpHGavUb9lkC2qUht8?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a9d4076-8061-443e-83f0-08df5b5af5e8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:57:14.4636 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T3azJtFKvq2i676ZbNeLTxt4HLn2nWzZfuysISIlKj8MW39/N+ibsHvl8rEkmJCb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5934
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
> Make error handling vs refcnting paths easier by allowing a dma_fence to
> be annotated with __free(dma_fence).
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

Feel free to merge through drm-misc-next.

Thanks,
Christian.

> ---
>  include/linux/dma-fence.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
> index dd07d128adc3..93c04555495c 100644
> --- a/include/linux/dma-fence.h
> +++ b/include/linux/dma-fence.h
> @@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *fence)
>  		kref_put(&fence->refcount, dma_fence_release);
>  }
>  
> +DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dma_fence_put(_T))
> +
>  /**
>   * dma_fence_get - increases refcount of the fence
>   * @fence: fence to increase refcount of

