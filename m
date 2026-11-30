Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317FD606A684
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aMBhkFO1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9170710E411;
	Mon, 30 Nov 2026 09:48:46 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010037.outbound.protection.outlook.com [52.101.85.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6913B10EBA2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:48:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EOM18UFUpS+mdH18snN247TIaH2kJUnlLb/bK1ZrpLcD/6g35vVCZ4dDy1Yo7rXjfTIYyhe1GM1YypkSH2L7JRisJfWXE5iwfm+7aNuPS3+Ewih7ntVHELy2iOUG6uktawGv7nhEpcAqAXhJjmy113yqBLpz28zEb/emSAR3LbBRIaYOtx3s0NGtUMFUEqul0uDjY/dzn/bfYu1MzHNfrxfxBsWjgCVhdzX9jxgygMNHfUPW4/9opQjkb9g47edRm1VlsNTgLausdQeSySMwrCusOnV7FBCn3SiwbpzxUv/gzGzx9ZCvZUKWdbOhJizpnfcbitIsGIqkGLUaUUiChQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ExNxL4XX6mD04M0LyvuKmLhymWZH+Gp1MDR8UWcoyOM=;
 b=CDtzPmQYZvzCCaR6gQwkYoq6fo6dl81/hOxPUGe+UF/xAePSwTf5Z8n23NuDDdhLe5TKHUcOgLsJJGjVYQxP4kIC6pjsFMqkoyHB3GROmmHX+rMJ5AsI1uQl4FUKZwkpVa8AiMwjxuMoF7qlZ0Uqom8/2Qiheb2qAGlXYdZCiJliief/TT1r1bt84biovGoSGJl22IYLpwi3eK0Zp38F75NQdRdQJxkkFqcMeSKp/3sG0HVVb2wR9FEPL4YltSbyyftgJ7hp1eD7tryZKuA7Q0H7XdIxP6ExvTJYAhTD6Pp6cUbgYUw69rc8jO6Hp9gh1w/pO6mDQVupl3Onc2gmoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ExNxL4XX6mD04M0LyvuKmLhymWZH+Gp1MDR8UWcoyOM=;
 b=aMBhkFO1oFz7EbGjWI2/rCb3N0w1j4oBVRCaMKcIYKTLpcjHUcDaHyV3293db6CPsusoE7hnXSi45CAfOH0IdNqpb1V54+obn7g9tUwYYrvU+vXjjy0YZRSOYoXmZr18ty4LRHjw5XNKODN9QX/PnPD+CbgwIw2kzEP0fXp0VnE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN0PR12MB6175.namprd12.prod.outlook.com (2603:10b6:208:3c4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:48:37 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:48:37 +0000
Message-ID: <a5a39831-5177-419a-ac63-143a07296c74@amd.com>
Date: Mon, 30 Nov 2026 17:48:30 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v10 4/4] drm/virtio: wire blob ioctl creation to
 userptr objects
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, Ray Huang <Ray.Huang@amd.com>,
 dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Val Packett <val@invisiblethingslab.com>
References: <20261106082625.812860-1-honghuan@amd.com>
 <20261106082625.812860-5-honghuan@amd.com>
 <e658ea49-9307-4abc-a579-224e8342ff41@collabora.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <e658ea49-9307-4abc-a579-224e8342ff41@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0039.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::10) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN0PR12MB6175:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fd82760-cc3f-425e-049b-08df4ec71b63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info: 745gj8IQnNyZrBR4peo6zsBk4E3f5X3csmpCoJswRi1EguZY9IEM6gNnNhP0h698o9IygkgBbvF0bZvOwy466mledY0e3foUimRvhE6YI/IP9QfU2EykOE6ogRnIZhuphyP16V/wObqAxwimG/CBJXf1Fe2SgbG4VjwS6uM1P2nO2RdKDFxGUKTB8hB05m/iQDoqOzzkYcdTTVWn0/qC9roCKy0g0gxq2/y4Fo7A9M1wPIxFzvjS4osV13kX6Y/3Nu4TMw/fPan3pTFPbkVyPEy+lwK+L0YZkYnSMWgNSTBGoUs992syfS+bQUX+xxpcOEOj1naJYU4l0BfH5g8Vtyj7QMSdv118s3oXNuhqKZoHgGax9X3omLfaZwrQ1ZmdSaPt4MnFac/Ab1XYwrXrOuWEtwftOQRaYK2rOHaNy1bbsSsLt95wvM8XnKOyrkkhKQxz56a7h2Kszm0lHrf4IW+DRk5jqNY408NmmfeinokwUO+FR3O1gGKfp5dWT2KgoNRcmDU6kdmPcuFQMKBKj2l5J0E7BjvQMANVLLcDUljpgvAwnh7/O9IQ9c3ZFK6iE7g0HBCrACnrhKNn827Oj5juoZ8jPHSD94ac/nDFxlqAHatcbZvTjsYSbzSpQGRY
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cHN3WFV1ZFJrY1J1N0VENTZwdVc2TERqS3FabGJxVDNUdm8yVFBFUUF5VjFK?=
 =?utf-8?B?VWRGTFl4dlNtLzVrUEg1Z3F4TStndnRNUWFFdUZaMHRPRTNRb1JBd21NWEFO?=
 =?utf-8?B?VUlySDRoUnRGSzNma21ob25ZaGZQY3hMditmZ2RQcjYwb3k3aGZ2Z0ZZR0Vk?=
 =?utf-8?B?VERGTDB2RFMzVEQ1c0JpVXVBQ0gyNFZiVnB6aWg3NnRkMDJNTnNuc2hzZG1I?=
 =?utf-8?B?Y2FmeXlPWU1QUGsxcU5vY1FITms1dSs2YW01RjlObGNjVmpQM0hES1o3M2hS?=
 =?utf-8?B?Mm9hVmNnbGYrVDFmU0JhbTBmVXppQ0hhLzFkRXFtWGVhZmJtNUhVNmV5Rytr?=
 =?utf-8?B?Rzcrb1hwUEQyQTVYSFBqdmFaVENZKzJCa0ZoZDFUaHg1cmRrdkd5NFZGQWFM?=
 =?utf-8?B?VEowbWxYckpYNmpsb2Z3M05VN1BieE14bWFQYWd5K01jTGxFZmNJdmlmdXJD?=
 =?utf-8?B?Q2JqWVcwdE52QXoram9RcWhZejkyOXdhUm8rRlYyZXM1bXp5aXZ5VVFhRkFL?=
 =?utf-8?B?d0MrVVY2MkVYQ0VibGdNMlp5R0F1dWxaZTYwVkVlMG1CaG0veGllb1VvSnFX?=
 =?utf-8?B?dnRrNzlBMnkzLzdPcXNDY3NHYkQrTGZueUtqcThBV00wcWlybXZXSFZvQzN6?=
 =?utf-8?B?bE1ONVdTYmZjZkYvQXYwRUI5cFBjeWxXeVhFbEw5cUFtZ2xDYmRtTTRQYUlp?=
 =?utf-8?B?V1RyK1lYa2xzWEMrY1pZTUxVdm15NndoN1gydVBNSGg5NmdrbkRFVXJmL05l?=
 =?utf-8?B?WUZmWFo0a3pMbUg3UzhRNFcyTXlnSzd0RGNIUTc0d0Z0V0JrbXFPNENtYlha?=
 =?utf-8?B?ZW10ZnlKZGRLeGVCdHRYT3ZiRDY5anhxL25TeFN4QXJic1FlTEJPbDRiSzFH?=
 =?utf-8?B?aDNiVVNUOFdyNWNuZklMTm1Rb0JYRjBUcFBrVzVTemdkRFB5Wkl6VmJBc2sz?=
 =?utf-8?B?Sk5pMDJwMi9zSkx6aEljRHU0UzUvLzl0SXg5VmFHNU9kK3NjakVJeXhxNWI1?=
 =?utf-8?B?Tno2K3BaaURKUjZST2hMMHFZZktRdUQ0MzRhRWNjVWtYdU5iNENrTVlVNHJ2?=
 =?utf-8?B?Zlgxa2laMVZES3dUcWRiOUREdXVmVTl3amt6MzIvWXFqOEZIcExvcTdyUUF1?=
 =?utf-8?B?NEJ5MXFnM1lia1NhOU9aaUttaTJvdmttdHh1UFp0Qzl5Q25QTnFQNmtTWnlX?=
 =?utf-8?B?bFRucXg2cnBYa2s1UklNMUtlbUNncFlOeWY2S3BTcW56NkxFUnlyVno1Ulox?=
 =?utf-8?B?dTB4aS94VDNPUE81bWdKaXFTNk5xYW9vZjh5c1dKTmIyTVkrZkpqcFVnTjdD?=
 =?utf-8?B?VmlNc09BcHpVUUdMRlIydzFPTVdaRGU1RXhtNEpqZDZab1BsSmhQVzlmdjJh?=
 =?utf-8?B?UnR2aDkrU1AwNmdoUGFRTytISVNtVWF4ejA1SzFTMzVvUUFCcDdhSGwvOC8v?=
 =?utf-8?B?eVpoMFZFUUxyNjdidmx3OUxVWEtRSXpuNlRJcE8xUmtldkt0bDhkK2pZTGJH?=
 =?utf-8?B?TVZCTzVrSlhKV20zUFo1L1k2dWJmVTNTVUhnMVZEamlNM01Db0xuNU9mQXB4?=
 =?utf-8?B?djdOV3BEem5EKzBZSFFzcktqTy8zTUU5TUZRalRuMWhwWndmK0RJbEhLYklI?=
 =?utf-8?B?Slp4Wlc5KzE3M1kxcVlRWjRzelJPYmFOMW5mOG9zbDYrVHFVTU9wNk1QTFQ2?=
 =?utf-8?B?NTZSZ0JYWjIzNWhtdFVnM25wV1JEODZlRWFCLytDdklHcXozbU01bEYycUxz?=
 =?utf-8?B?MW5QMTdocnNOZmpwN0RoamltY0JHNmhWNyt5S2tRcnpkSWo4N0RETmZEQzMv?=
 =?utf-8?B?eUkzT3ZmUGNQWUd5VUZjelcxKzIrWERrbnNENjR2UjB1U3JkV0RWaW1GaXpH?=
 =?utf-8?B?MXE3cWJTdWp6TlIzd1NuK0VPSi9sK2UvWTE5cSt2d1JoVjlZaXhDbUVMUERr?=
 =?utf-8?B?eU01LzdhOXpuR0dKb3RKekJWekx3dHFrSENtbHNiTGYyNkxkOGFEVGJTUmJy?=
 =?utf-8?B?TWJGUk4ranVzTlJDWVVRdGcyQ1FxV25OYmJheFJZNEtlRXA3WXQ3Uk1RV3Nq?=
 =?utf-8?B?UVQ2dkNaYTQ5eXV0S2tHR29zSnQ4NWZVVGxEVUkyWUV3NnVBTktIWEJXNVJu?=
 =?utf-8?B?YkpKdFZxbnhOUjRkUEZmbjZIb3lLR0p3NlNvK3lzN1NpMXEyQi9kM0tnT3Jm?=
 =?utf-8?B?a3BxVVhTclQ5QlUreWJ4cXhMaktrUzNnb0hUWUJjWi9rSHdzcWtZRTE2MlRC?=
 =?utf-8?B?ajFoOVlNQklqd0RkY2dtdERUenBUT3ZNeWxFd3NTVjg2cWdOZkgyVlJIMmdm?=
 =?utf-8?Q?smaCqBEXH1PTbbw8rH?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fd82760-cc3f-425e-049b-08df4ec71b63
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:48:37.7097 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fFx2x9UYabMXIiKGWtwSlCdq3h6E9E9+pFRm9a+BLuZZS/mtftLgPWye2DYcQwYfQ3deQFHc/2pKxUweAcES3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6175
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 9:59 PM, Dmitry Osipenko wrote:
> On 11/6/26 11:26, Honglei Huang wrote:
>> @@ -495,10 +516,15 @@ static int verify_blob(struct virtio_gpu_device 
>> *vgdev,
>>       params->blob = true;
>>       params->blob_flags = rc_blob->blob_flags;
>>       params->blob_hints = rc_blob->blob_hints;
>> +    params->userptr = rc_blob->userptr;
>> -    if (vgdev->has_blob_alignment &&
>> -        !IS_ALIGNED(params->size, vgdev->blob_alignment))
>> -        return -EINVAL;
>> +    if (vgdev->has_blob_alignment) {
>> +        if (!IS_ALIGNED(params->size, vgdev->blob_alignment))
>> +            return -EINVAL;
>> +
>> +        if (!IS_ALIGNED(params->userptr, vgdev->blob_alignment))
>> +            return -EINVAL;
>> +    }
> 
> There was a bug reported RE the alignment check on [1], my proposal 
> there is to align allocated size to host page size.
> 
> [1] https://lore.kernel.org/dri-devel/20261006154913.2689067-2- 
> val@invisiblethingslab.com/
> 
> In virtio_gpu_userptr_create() I see it rejects size that is not aligned 
> to PAGE_SIZE, but for VRAM and shmem BOs the driver code implicitly 
> aligns size to PAGE_SIZE. Could we do the same for userptr for consistency?

Got it will change.

Regards,
Honglei

> 

