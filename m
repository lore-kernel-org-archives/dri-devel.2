Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9712D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=izlC2xh5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFF7A10FC99;
	Tue, 15 Dec 2026 08:51:05 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013068.outbound.protection.outlook.com
 [40.93.201.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8DAD10FC7E;
 Tue, 15 Dec 2026 08:50:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FcQUZxunITFECOTOwY1ZsUSM7F3796hS/P/dB0rmYhpfQxejW3zbnh1djGtcwM89areV/7CP8H1o5Yv4V8Y3+UDy3tquOwl0ysR/2YJTUGpNxK3kCo/ITONkQ3txxZXeMQZqvnRiNGSAjwS52LVNNjf961LjkEtUn5NBPL8cW9nFhQhbyGxJxo8HrdrK4QWS6lnCI+JxetypRDyMmS+221L2VrZtvYVSbV3CGpB9SIkC5Dp8qSnbgO042xRxXtC19/Li7PFQnl+4nasHBQz5q6Zl43qi/AS1aCHKlBVRnr6AhgNogzDclN/P3BDhfYcPeJ4nnsf6HgAx1wcIqrF2hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9SNcJxfAX7VTEKpHkT0WFYROIhYYCDQ5KNYIv+kM2N0=;
 b=g/RD9VIbhPV1n5LZxJhK6KeJNVheh/E/Vow16MYnyOuhFhQo5KLoLd5AUdWUNyFX6JA4MxHT/1FT9YVS7wPM6/xn+17KR1hlAGFRt8TV1zZh84HkawlH5ONezSSRHCTYDOdjh//vgrdhOG8UNNwxN21PmrYhr9Nk2P9fAkuEi0HdEBMYs1dej22AeLhD41hilLSwSrvwm5t2uFhUF5x5cVgagHiMome7kEaclNGGc4JijNY3HNY8L8FgBQnIa1wzJqw4A9Hn5JekbKI0GjMe1ICH5qqnD6e1FCsE9rusjNdXGt6JPmcv3nqupZZKREkvkgXBzxEY4gMH93ruupEhpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9SNcJxfAX7VTEKpHkT0WFYROIhYYCDQ5KNYIv+kM2N0=;
 b=izlC2xh59manuLLJE11/0Aq0xoEPuuEq+nSJ1RUDyIPWhFKqZxJ9BtBcCx6KRfZD5QZd52oWuAhVtZVmp1MwXae9jVLnQETXjb2Fxiq2Y4KoPPO7OazsS3W++6/ohkEq+Bpjf1Li8X8d1U+GAUg9u9UBYu/wvHfTnpezQRftjMs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB8988.namprd12.prod.outlook.com (2603:10b6:806:38e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 08:50:55 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 08:50:55 +0000
Message-ID: <c664939b-64b5-402a-801e-efba3e77126a@amd.com>
Date: Tue, 15 Dec 2026 09:50:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] dma-buf: Add some cleanup
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK" <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK"
 <linaro-mm-sig@lists.linaro.org>, open list <linux-kernel@vger.kernel.org>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-3-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261214201546.1569466-3-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR0P281CA0116.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a8::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB8988:EE_
X-MS-Office365-Filtering-Correlation-Id: a6bfd58a-eee9-4124-6589-08df5a8887e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 9u5qxaMevw5nV5snyZsRNepX/3w4TG1DOfuUcyl5GiqTwwOMITsmVy+bYgzdaZS4qfjsn0+XUmOqaHuy8Gg4fszoO0XTgsOPWTth82tqeZZG5OGoD4tHYHqBOMrcrlkUtJFi0EbBRe+9dYnTxlAUHkzSv5OCYNBGcQOMluoAfrmtQuG5TQaD0SZAzSSg/SVog2d/UdmMImKJ6inT6JT1TYzNO9ZqqIW1NtcNjd6+f77hebu8g7KVUEk1jMXBXDhs7FChoGnjnpU5dbACeZkeN9PyAhManuREHFUYwPX0PqL6eJ9U9vp00+vO5Pbj6Y5xv86mWlufw8uRjtPY9AtGXqXcQnTHCohOcZTd+myfJ81YBRLoQxXXd+YPHD3Yz/0TwJITuC4XyRRqWXfvbhFcMRuFKwCsLzNbYoj9kBt7I8LCcWX8Ctf0PAYKmAxCg7pkFX18KhNObTw+u2YT+cBPRRnRqzg6oafuXjNkLb51dysLccoBm4cLfS5+kHAAMkqodsEJT3EzJV9JSIvD+qVbHRbRyoCTPHQiq3BpPRfnWcMbrdpEC/ivdBk1T8Im3TcjOFHfDxvzlTXCQF3ugOayFWhKB7XIIuAeax8FPfYL+TZxO7gs+6KhkABjPkOt25ffZUlUrIiiQ3ZxNjAw9GA18rcxo+CnSizXBpKh5thAU9s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VTF4TUdMTVVrMS85b0lGVXNLVmZRbjBJbHErQ08vSXUxQ0JGNXM1MGxVSmlY?=
 =?utf-8?B?WlN6Skw2TGY0Z1c5SmhGZzR0eWt3NjBuWDQ4K2pIdm5YcWQyWDF5TkxNV21r?=
 =?utf-8?B?NjJCd01DdnIyMkVLdjQ1Q2VuYjVsRXpPUzBwLzh6Z2hrR3VoS1FkWnEwRDRN?=
 =?utf-8?B?cU5KWWFhckVsM3pjRzlsdk1hb25MWTExNlhoQ1krMmMxNHJtZEhMOVV2Vk1p?=
 =?utf-8?B?ZVU5TEJ1SnZIUEo5a2Vad1piZzZJb2tqVVNSVmN3QW9WekRUZHlmSFhJZWZp?=
 =?utf-8?B?TzNzdi9OeldQUDg0U1hTSDF4aGtDT0RjWWRhdE5XVmlzTUc1TFlLK2NnajdQ?=
 =?utf-8?B?aVluOWFPdFVoVGc3N2VqTlVjSVBIOGtrbDI0TEpDdktBSk9zcFhnYitwRnk4?=
 =?utf-8?B?bGwxV0hBM3NGQXkzZjFnRmowNE9SbEUrWGl5MmIzaXhUUC96cTV2VUFiZ0hx?=
 =?utf-8?B?aS9STXEybW42ZlBtVTNjQkJCQ0FwK1RINkxLR2kxc2N6TzZraHdTYTdZRGdw?=
 =?utf-8?B?VnJvdk1aUS9oZkpRcGlVRW5uR3hjamN3VTM1MytPTnB5VUliTmduR25hK1JH?=
 =?utf-8?B?b1p6eERWU0ROd08vSDRPQWZoMGN3aDdqZWZkMnRrOWxWdEJXSTNIQStXYWlq?=
 =?utf-8?B?T2dqeXRBK0Z6VmEzQWQ3THZHcHdDVUJUUWt4WkhlOXhtRy9jNzBBU1VmT28v?=
 =?utf-8?B?RkFjRXlUTDVmYzRUOEVMK3kyVWd3OUVwaVh5T0YyT1IrRFZ1Tk9JSlZqNEhT?=
 =?utf-8?B?S01ObTRySGxvVUJ3andSUTJoSVRjTHVSRXRhMGF2cnM3Y3hvckJKbkpQQ2sx?=
 =?utf-8?B?b2ZxaU9paUlSNFl3SEIxWnlwUU0wUWx2S0hDZzlaVys0bUFQS05CRzBVUW8w?=
 =?utf-8?B?aG05TEFzT3VnQVROanpOMHEyZmR0cVllVmF5VmRReEFVVmtUYXVaUnZoVEhB?=
 =?utf-8?B?VW9mM3pVWElxNDFYcEtTL2VnWldkd20wenhPU1R4Mko0cTVWK3Y5a05rTk82?=
 =?utf-8?B?Z0Qrb0JDWlByNDF1WGt0Skp0Wm9JMjZSSlcveE5jSlhCOHJEMjlZN0NvRVhM?=
 =?utf-8?B?NmFXeHBiajYxVjNudzg2QVN1NHMvdlI5R2liVmZZRmRucGpDNDZXaTNUSXhB?=
 =?utf-8?B?MkwwcGJ2Y0dnRHdFNU12ZE52dkk4NHhMRGlONVRRN09lWXQ0ZElSMElWZ1lR?=
 =?utf-8?B?cTNRbnJwSHMxQ0pKVXJlMm1GWDVXOHM1Unl6MVIwQWU3TkcrbnZjZlBZQUlW?=
 =?utf-8?B?emxpOWh6Y240ZWFKWTNKRFBydFZ6RFFLcFgvTk9ZSDVqMThtcnR2SU4vMEdO?=
 =?utf-8?B?U1BYUU9pa0NYaGh5VVpDRkcvQ3FlUlJIZi95anArTHJ1VUMvTUVCdDI3dXNS?=
 =?utf-8?B?bFpUWm9FbmtURnF6RVFrZlByYjA1aG5GVWV3Mnp3cG8vRitNMWFoRHI1SThw?=
 =?utf-8?B?ZWxxejQ3ZVUybSs5SlR0NlZHa1hMNU1tU2NDeHZhU2ZXeXZ5V1RTOE5LNDA1?=
 =?utf-8?B?Qjl1QkZhUDJ0dFNwZmtRc3dXcGhGQjNlVlZtMGFWNzdrVWhqM3lQZTByVFBZ?=
 =?utf-8?B?TDVXUFZOYWN5U2RtUjUydkdQWFpFS1pDTC9rVlNac1BuQWgzY2JaU1RtdXhs?=
 =?utf-8?B?cldYaFJvbHdIRjhYUVFQT3RsZ2N0OVk3VS9NRmxoWUhWYVRnU3VNb0Y3MEcv?=
 =?utf-8?B?M09tKzBnQU41bHZxejRSUjNuMC9pOURUZGVhYTU2dXVtTGhOM1dEZ3JneTVF?=
 =?utf-8?B?R29JdmdvSEVYbzRnOHFLL05uQVd2d0xyQUZnaVkxNGVQdlZsRkZBZmtCTWIz?=
 =?utf-8?B?TUhDb0JKTUV1ZjRyNklsQjBsLzEwMnhIcWI2WVkrU0JKNXpiU0tCcStWUWRx?=
 =?utf-8?B?U28xd3lEc3JNV1l6YjBIZjdtSldKNmVIVGt2WTVZSGFVYWUvNVErUVA2ZkJx?=
 =?utf-8?B?akt1TzVHTGFhbC9TRjA2eFpoMWpaVDJ6M3B3My9heDIxUFlOazB6N3lqZDhW?=
 =?utf-8?B?VVNnMG9EWGdhaVIraGsrYW55WlpyTi9kaEtGcGZyZWdZSnJQUnovRk9xRm94?=
 =?utf-8?B?SUdoVWNFYzhubHRIaEJONTZqbUpnRVYrMjljb1RwZnlrcFlpZjFpOHdmV0xT?=
 =?utf-8?B?YWRzaFQ3MGU1clFrVDN3L3cwU21UMGxvbHVsSlJUL2VGdmNoUVBGU0FFUjlP?=
 =?utf-8?B?YUMzanJQUUxEelNreHZscWJKSkdRRjVYVkRRQ0c5NHdiT0lscGxLb1dHOGtk?=
 =?utf-8?B?QjFmSFlQaHNRSm5GREYybHhaM3JNUFMxdkRHYSsvZy9JWkhldXc5UWtRbGZt?=
 =?utf-8?Q?yxFWtvQcw5uDS+0zyP?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6bfd58a-eee9-4124-6589-08df5a8887e9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:50:55.4261 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P7wOQBEVOZyXb2k3cRZOjzC7q8Z42FpYn+MjoDiPYY6m4pIaevTSONa6NDI3vOkB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8988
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
> So we can use __free(dma_buf) for automatically dropping a dmabuf
> reference when it goes out of scope.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  include/linux/dma-buf.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
> index d15b2b31d3c9..16c026524578 100644
> --- a/include/linux/dma-buf.h
> +++ b/include/linux/dma-buf.h
> @@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
>  struct dma_buf *dma_buf_get(int fd);
>  void dma_buf_put(struct dma_buf *dmabuf);
>  
> +DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
> +
>  struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
>  					enum dma_data_direction);
>  void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,

