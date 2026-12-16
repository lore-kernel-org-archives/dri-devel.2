Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152AB606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1koizonP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75A8D1125F9;
	Wed, 16 Dec 2026 09:20:58 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010064.outbound.protection.outlook.com [52.101.56.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2985A1125F9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:20:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Brw1bPZfl7aMN+sQHb+t+iBC24dZnqI2N2s/R9EG5+J96rPz1xE7B4odLOyLbsexFCZxcwm3vjiqB+uLckMISOXElzEtqM2lD9P3oUeLVsA4Aos1BP2D4hmN4hITpmEcRUdIzw0bj1WLQtWpsTjJQWri04vgVQggICV/KQAldUnBBdxMjevxuyfFIMpNuo1AejkN7wEJ5klfcQ8t7vkFkKRhOGF2LhaO+/m4DYAzofRVJSELshd2oy1luL7wLy+fKMPgcF+eb89RGgtDUvJY25A4Njv3XqO1wVUbTisDuj9H7mnqcxyxOeog6VFWFifAqHfArJlHHQpZPYyZR89HJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0iiXbriNgJsAbHKy4pPtCGRFtceO+TUq0k2QcQtu2Y=;
 b=lBP8zw0xeHk+w/lW7AoNUYkEJJTY6glo7KcrPZET06N+/u0PczS7ASqLHpNiRhXgxzNliFrZWyQP1yqzr2NKReHW889ZYAQJwOCTTskNAuibdVCVV8tfN4W71XNNe1VsBmVIXvIi6W4jNDe1aEqkYH+EgbzktA1f0jsA3KK0Ote6K2aSiYmV8Nniu/Rs8E2O6M4ET2CgnQz9cS1+ivy4rWNYgEBpN4ibdwDhPoejwFQiqihAoLqK59FkhtBGjko0IYxnK9yb3ytc59ZHzySnQuI9UNSZGTHYY5Pte6qwUC9ed6x5Sma6jjjdfuo/U2FWoThTr2DFFgQam0HW69s1PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z0iiXbriNgJsAbHKy4pPtCGRFtceO+TUq0k2QcQtu2Y=;
 b=1koizonP533smKN97aJ5DB42BvDCi9kzQtJdrdMq1xF5+tLsbEGKzLGwnYyVD611fOaA8EWEXAVYW1Z9sIvNbEPCSYSZdGYSwz/XOXk2UcXvf2dXIXPS/LQ0PXKOHG7af6+WAayQi3omnzss8VDzeteZ7h4s6DFCy7c8SZQcMSU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB7727.namprd12.prod.outlook.com (2603:10b6:8:135::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:20:49 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:20:49 +0000
Message-ID: <9cecb960-1cc5-4d1a-80e5-dc04be0bd41f@amd.com>
Date: Wed, 16 Dec 2026 10:20:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fix: dma-buf: unwrap_merge_complex: dma_fence_get_stub
 reference leaked on all paths
To: WenTao Liang <vulab@iscas.ac.cn>
Cc: sumit.semwal@linaro.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20260626122836.35856-1-vulab@iscas.ac.cn>
 <5180c887-c879-440f-a58b-1cad96b7abb1@amd.com>
 <36056DF1-643E-4AAA-B1C6-DBFAEA831DEB@iscas.ac.cn>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <36056DF1-643E-4AAA-B1C6-DBFAEA831DEB@iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BLAPR05CA0012.namprd05.prod.outlook.com
 (2603:10b6:208:36e::21) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB7727:EE_
X-MS-Office365-Filtering-Correlation-Id: d0223ff2-83c1-49dc-4023-08df5b55df7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|11063799006|4143699003|56012099006|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZASPIQnhKdBm2ZZUOkfAVepPMRc5eoTrEg6x+yS0ZPA+5HcfZtq6HAemrwC/YOf+4KMk3FM0XIZQ/nOTxMWAFREc0BPNfX83VJic4EENH72wKgZyEacsCNh9zyGJElfpSikGXwudE8X8rIbJvJR+Oa4jwJM9pAsypkpUcPD5tjbwhvmj1G3EwrNWrEemU11Pl8GQqomUdwGFp9MK2TN/XwpzeM+F30o6DOikAa1cvBGhGpuklbXQ5R9JpfWgcXcltTkP+Z4405e0scZr06Eu0md7Jy9b+pma6OSgv0qgTdHXC5mB2hXwTSnBOLgabTgj++H0lBzBywbzWQf2evzawvBHeatl/y0IDkRO/+PWJMy6DLxm7EWaHfyi9X+0rVPk5qvuB2P8C57ajoZ8LLHoAjeMSFKMm0pkmXKTx6d6Y7BFwWTlw5jveXDU8kwBk3ZD4vM+7gV4XSXKvxronE/u5E27xL5hRJnDXW2K/x8JLEYmCe/p8NDTop3AewmkO+g3wOjL5fLHfQhmv7JHm2cPAYzYZevZIIUAh4nxHnxrCnogyKdWs6YIKDhEwKshmI/c3nC2JNhhnEHxk/KRqoissE6Yo4sJC0DU6o8YkBtgY+0kmnsC/uNJrJOsMoi5BRdRl7dwHYlbk/RSjEm2KKekDIuDKbDNDQ2M6IoofWeBMRU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?alhpNXJEbVBFUjQ2dTg4a1ptLzU2ZnV6a0U1RmFaSzYyeC9pb3d2dHZLVEVw?=
 =?utf-8?B?dkZGOVNLY3JlK0dVRDVBcW9WOGQyZnRyS2REbUlqNFRkQXFxcUU0ODBhNzBO?=
 =?utf-8?B?bHZYd05LSHFLWVB5clVxRlJIeE1VSU5hcEJVeWpRWTRSb2ZFTEtvTC9EbHJE?=
 =?utf-8?B?OVV0YTJHZ1phN0FhY0Nwb3ltdHhaSjNDM1NPWk9mZEs5bmRmRm1FVW1qNVdR?=
 =?utf-8?B?TmxRaHQ3V2g5Wjl6dmlpUXE5cHN5YWppY3pJYUVLTnJ3SnViUnFlQ096TXlU?=
 =?utf-8?B?cXpOUmw0WnluVEc3TlQrZ3hkRFk3K0ZONjF0NjdrSGFFSlNESXpGK0VuMllG?=
 =?utf-8?B?ZXF6Rlo1QVVYTFNiQ3ZwUWJMYi9JTWFiM3pYYmJyNW5qZ1dTRHhuMHhDOWEz?=
 =?utf-8?B?M1BtT1NNRDhYK2NJV1BEZFd3eWdMdmJtT2t3Wjk0M3ZLQWRzWlRlNGdjcy9m?=
 =?utf-8?B?V3J1QzlvQmJxQUZrQ2dROS80UEJuN1JCQ2dkS2c0KzVBQkphOHlONDRQdVZH?=
 =?utf-8?B?eWoxSTBQQXFsYlF6WDBFejN6am5Udk1KMDhVUUZ1VmFwWkpTcW1ZY0RDWm1x?=
 =?utf-8?B?czVUS0U1dlBhcUdxUDVBN2tFdXFQQ0VOTHd5d2RheUFwa0FqMllVeFpoZmJC?=
 =?utf-8?B?UmhDVjhNd1gxK0pBWHlIbnJoTUFIMHIrV3U1aUM3WDhTNmN4RWpITHZaMHZQ?=
 =?utf-8?B?TldYRmR4LzV4cG5TYnhCeWtmdGZCaGx4Nlh4MXVlTVNoaDRVQXk5QVNSQW5q?=
 =?utf-8?B?aHZsekpxeExobHNIVnh1Z0xldVk4MFBnQk91R0UxQmdjQUR3UFNvVkk4ZHU4?=
 =?utf-8?B?SkRYNWVxUnpBM0ZwUnQ5dFNMRzkyNDQrVFp1OFBwak5OdUduZVY2U2VrTERW?=
 =?utf-8?B?RFBLTERtbWpsZDhZcmk5VmhMOXR0V21mY0crRjRJMFZmVUpuRW45NmEydS9R?=
 =?utf-8?B?eGhpVFQ4U2Q5UDJZMC9CU2RqWEZvNGZ2TFlGd1lZTW14cE1qaENIMDMvOXQv?=
 =?utf-8?B?M2ExTHpPa1d2U2xQUmtXdVF0SGVQM1JBZzVNTDFFSlByd1FMQlRLeEtNZXZh?=
 =?utf-8?B?MCtnUjdQUVJTTmVBTmhlM1pRK0dyRmhRZTJkWUJybjZRdDRBUVJYVStldnBT?=
 =?utf-8?B?dTkzOWVxeVpHaE1XVGphWG9na2hwalJuQVZlL25DRmJUNHl2UU1iK24vUDBF?=
 =?utf-8?B?b0k0c1gxN0Vrc00wK1lja0F5bTZwdTV4ZURUdDdHUzg5cDMrbmNJTmEyN1JC?=
 =?utf-8?B?NEV6dnBlRC9SM1BhNHRjU1RZUkVWcTJ3aWxPYmNObERJUFNiZXJEUE1aeXlE?=
 =?utf-8?B?U2ZQL0xWLzR2a2RlaE1pVklmOE4vM0VpMW9CbzI0ejJSR0JNbFJ0UnNWbG0r?=
 =?utf-8?B?dXgzanFNNVRzS1VoT0FsdG5ib2NCZklEK1gyZFZycHBkMDRwZVNaK1g0OXpS?=
 =?utf-8?B?YmJrd2ZPNDREdEROSFBkT1hJdHQ0RGRTcGV3bk9UTTVXb1hMYzlXaTNLVTZ6?=
 =?utf-8?B?aVlrYmpPSS90NzVSOWJQK0k3TlE0UVFsK0x4YlBhakltakhkUWFlSkIxT21M?=
 =?utf-8?B?aW1SZzRnWFBDNEkrR2QyYTNhRWZLbEVMNUlaVkpjQlBOcFljVjlkL1NPWjUw?=
 =?utf-8?B?ZmFBQlhpa2p0UEtEcHNkd0NTRXdyazRSenBBeG40K1hNTWdPenJrUGJmMldh?=
 =?utf-8?B?YUFLb3Q5NUhVeCtuK0tWNUR2a0J6ZlUxL01qWnZXVitJaFkyM3g4OENCa21o?=
 =?utf-8?B?QnRSVXo5WkRRQlFIekRZLzJaYjFGZVpnNlhmMmRMVlI1VVhDL1FrazNjTjBa?=
 =?utf-8?B?VVVuckdKaXdITVA5dXVycm54a2U1eFZpOXpwd2I1T3dCNjNVQjRLalFDeEEr?=
 =?utf-8?B?NHlDSnhqTUZZYnVtOVdJcWpuWm5TMno0UUk1WEpmUlZnVnM3MWpaSWIyNWFy?=
 =?utf-8?B?VGpIdVRhUXhnRzhldnl2aldrdXdpeEUxNjBtVENieXZsY3c3RnVJT25tNHZY?=
 =?utf-8?B?UElUZG9lMzdnOFkxN2x2cXhsblRhM3NqVi9wVzlzdmlFU1pTaTZpOEJCd2I5?=
 =?utf-8?B?OWR2UjRJdS9COXhESHZXT1B3QUhCTHY0aTNQSTIyUjFiVDBpRTUvZTlOTWw1?=
 =?utf-8?B?UjZIUUJqNGRPekJ5K2JmWm9JVy9QQUJzVU5NWEtDaHVDdmdwM3R1UE93bS9E?=
 =?utf-8?B?K1NLUFFrODhUWkg1RHI0SXova29IZFl4cW5jdjhqYUIxbFkzODE1enVZOFY0?=
 =?utf-8?B?L1BZRXdyZFo1SXhQSFBiQTdteTdkNVgxMmp2OXRqTDVMMnFDUjJ3cVFtWFF1?=
 =?utf-8?Q?i4syTFlO4yeqkkpxm4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0223ff2-83c1-49dc-4023-08df5b55df7a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:20:49.1997 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KxhxSPbLgsL9hlO1mBhdjnrGfKaG5w3FlJ9Em7aqymUbaPPGYPUuFJVDLyl8RROl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7727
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Going over the remaining issues before the end of the year.

On 6/27/26 14:34, WenTao Liang wrote:
>> 2026年6月26日 20:47，Christian König <christian.koenig@amd.com> 写道：
>>
>> Just drop that, the stub fence is a global dummy and leaking reference to it is harmless.
>>
>> But just in case somebody uses this code as blueprint for this own implementation we should probably clean it up.
> 
> 
> Thanks for the review. I understand that the leak is harmless in
> practice.
> 
> However, I think it's still worth cleaning up to avoid misleading
> other developers who might reference this code as an example. I'd
> prefer to keep this patch for the sake of code quality and
> maintainability.

Well that is exactly what I meant as well. This is a cleanup to improve code quality, but not a fix in the sense that we need to backport it.

Additional to that your patch had an issue that it double freed the stub fence. I fixed that, cleaned up the commit message a bit and pushed the result to drm-misc-next.

Thanks,
Christian.

> 
> Please let me know if you have any objections.
> 
> Best regards,
> WenTao Liang

