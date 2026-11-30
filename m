Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D978606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gSRhgxy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84AFD10E5A6;
	Mon, 30 Nov 2026 08:23:50 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010024.outbound.protection.outlook.com [52.101.56.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 869AC10E5A6
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:23:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jv/bgvBxSMflic6aH1EVQjSdTbJyfwzvKyZ1GpVIALvrzFT+TV3XUU0Kw4TgukFu8UZgFIEYnXFO4l+7Idcmw0xL8KTZZl55ZJZichTIMSVD7RuU64sbO+eW9QrQfI7+VhWvKk/YFLni5wIxnmn1CVJyUFTYgoq+OzuLU3J741PsDf4P/t6Fn4+zR0iykOjZjV9+MHFT+X/7rDzhqIlFFNPD7ZF93GUvAVIy8fz5f0fSGfslC9SVQtoJDYsrdR4DDc+sO/7hwNjgXUQsM6Rps4tXZfADPIogaYkdDXu5bi32vW1GX5S3cY2iJChT0lxRbsIb4pPY/7UTgVDjXMCqdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=veNViahuffY13pDmfXeVG8IsDbwEHHeJ9RknwF8mQ3g=;
 b=JvogNSgcQHo3dLxau5ltQloiH/OJeEhKzql0jKhI+0Bz/5dgkuL93TUED//MA2NTZPxx+uzj045RBOv2hBfjnIXDVZlj3ZsqwF/iLfGw36jnwhcdGkQGuCQwhXDzp0DQVnB38Tbz1gfFvt4hJMeN/nNlxM0LPO65qfRuwD2pfW+LnN1SzJ/qP/4ilQ740nNdUJ32DqVh6D5CJpNNoWvuLnZlkrd9Zy1DVDdYr5lPAiOQgUmIYgpegXLjC8PTzhjO1iPNTmEErI2RqfyWVS6LKzt3l5Fg4woAhwPyiWVZsxrJTy0HB/rT9dgJ7wufJdTCSkGVDJzFLx0xVd+n+1Q8lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=veNViahuffY13pDmfXeVG8IsDbwEHHeJ9RknwF8mQ3g=;
 b=gSRhgxy8jRfqlo1XfdmV0f4nShat1HcThCWrbleXZ/sG+lOWcfwZYjkQfnpxKKh5QKyg3RI8qGAiAkrj3ROmzNWAdqQx+atfSd4AZIa2/Z0m+CIExmn3B/3FkbUs6nfA0SLFlMWpf2SSSLk/Evbmm09mTc/6xOSX0OwUiJ8Rauo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by CH3PR12MB8727.namprd12.prod.outlook.com (2603:10b6:610:173::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:23:37 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:23:37 +0000
Message-ID: <03235eea-974e-45fa-b2d0-317eb4453b6f@amd.com>
Date: Mon, 30 Nov 2026 16:23:29 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v10 0/4] drm/virtio: userptr blobs for native-context
 compute
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, Ray Huang <Ray.Huang@amd.com>,
 dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, David Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>
References: <20261106082625.812860-1-honghuan@amd.com>
 <baa471a6-502d-41ac-9ef3-cbac35a103e0@amd.com>
 <ef65b7ae-3d02-46ee-ad2f-b260156ef96e@collabora.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <ef65b7ae-3d02-46ee-ad2f-b260156ef96e@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0033.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::14) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|CH3PR12MB8727:EE_
X-MS-Office365-Filtering-Correlation-Id: 32abf1c4-88cd-4342-bb7d-08df4ebb3b35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261028144727099003|261026135527099003|261026121527099003|261102123227099003|261026140227099003|261026130827099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: sXIWhVDC8BquTUpm5hT3Ce9wY00g9OO3H2JjI59ol/d0NQApWdfkHkaPt/AbrMM6grphn1kAZgEnpPV8CsO1q82YRpVp9fIZVoRD9Yh2mbR3/8jtJjPe9I+8pVR2/Y0WzLMojGRyauaxbDbDBnhjedSpAqbsIMVXRvsObvSxJwG0G0MEnQHCHAnUNDOi/o7eAUYSzxC2EsIvgifu6CnQJ+HwL2McI34zB5Bhpo4ul/6ykM7LktU+jqEbutXUmapRSAR5IcV6vRHUvH4YdTFUm56T3pnwYJjn90pZlS0SRCyFn57N+ZK9kK3ub4Ajsml/AUoY1Y7OPNjum8PChMuux0njUrRUXPf4144WH7zEqcwGDVev0tjzEw2PoyHyonY7dL4eYfIUbNssGoFJitgVMeaev2f8yVe1kiWTnDj9jyJkfeWQHTKGJjnWmqwnGIMI/PzotaNZnzsrtW5hQ5N7JuBBwFb7UfnAtwK7QLFZByehnMCEIkjww5JcTyNfl7ExB+zjVcywjBu5xWfF5Nz8R8E9tXCRxEJRRdM2Alcy6dNFjMngMsCyLz1Mcagrte9u5Rs18WVN/hEVoqR7UtnAs5O1UPf+vgNzuM6X3t9JUazWXKzme5TdTeXf94pQzMeeGnc3d3k2gD30lULQd+HXMxy1x6uFBLJx7jk4alN0LD4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026121527099003)(261102123227099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnZaSk1RTVZnWEUyVW1Ta1hzMEJGb0w3M1JaZVB0OTVldEtXOUNtSlY4c05z?=
 =?utf-8?B?ZGRZRy9FZ3NvZzNBVzhyTUp5NWZoTFV1RDJuKzlMb3VYTlIxTTFNV2szSFdS?=
 =?utf-8?B?dEVHeFhKY01lRFFXWVZ5UDYxM3VCeWtoZXVHb1h1MDNFUzdzb0MyMkRsR3p5?=
 =?utf-8?B?dWt3SS8yRUx3TFdMQm1ENU4rZVIrQnBvUkV6S1QzZDVFNFYxOVpnYTVYa3Ns?=
 =?utf-8?B?bXdpMTRQMlhXQjhPRVBGNllkWThtWGc1UnJvMGgvaHlzVGRlV3BVa3JxdkFi?=
 =?utf-8?B?YnJXdGhJcUEycFlLWFA5UzNrdzNjeEpqYWZlcmZMb1JhRnpzZ0l3ejd4SmZE?=
 =?utf-8?B?eThwRXQ3YnFLQWtKOS9JQlprQWNNWUg3dTloSytjdnZJd1JrTWM1RzNjakJO?=
 =?utf-8?B?OVJWUThSK3MraWJmOEFocC92VlZlOG1qckpRRi8vWndUWGd5c0F2ZUswRHZm?=
 =?utf-8?B?NzFaYTd3NjRUL2lrdlZycVR6WUh2T0pxcURRV1hFVWFlT2dIUGY0aVB6R1lL?=
 =?utf-8?B?bm4reTZ6YzJWcDg2UzBhbjBwM1RkOFBuRGVqRlhGSVdxY1k0dDBaa3lLZmo1?=
 =?utf-8?B?cmI0YWxxcDBqY2NlYWxBMHlnK1pQWW9oTDFEM2xDY0FyV3o0TGlOaE1ZUVR5?=
 =?utf-8?B?czljd0xGWVB3TnFqTTdHVVZpWmZ6a3N6cnlvejNQUjM3RmJXRERCQzZpNUdW?=
 =?utf-8?B?YjlXRkdBenlzRTEzOWJ3WndYdE95MnZya2pibm4rMk5mbWYwNmpWbG9ESlYy?=
 =?utf-8?B?YnYwTXJTNFlGMmRpc2RtQUt0TDZTWUZMNWV6ZUt2N1ZRcFNzUExPbVZBNVhs?=
 =?utf-8?B?b3RObm1seVF6Q3gvOHc1cWhIRDMvODBVU1Q5SURTdWhPUlREY1hTSWlVMmZk?=
 =?utf-8?B?NG9hQ0IwMmF4NzRGUVA1N3lQRkxsQytWQXpxbktTTnQ5VVlWdnY2WTlpcHZM?=
 =?utf-8?B?QmlSZVRzdFJBSWJaUG0rNEt6M2VTRmFQWlMzUThsbFYxWUZzWVArMTdYUmRG?=
 =?utf-8?B?MWhGZTZuRXZxQmtaU2s3dTB2bUY5VHNBVFk4OWVFbEVuY0dvQWVQY1FuM0Vm?=
 =?utf-8?B?MlhIak53MWJqNE1BNFY4T29kamIvV05MbGhETDZDaERXZnJYcDJnTmQzak5n?=
 =?utf-8?B?MVdrZHVoU1NJa1NtckhhN1dVMW50bEg3Q2pEVFUvemJkV3hjT2N0NnlTRDV5?=
 =?utf-8?B?aXdhaUY5YXZjNnJMVlQ4QW1yYmt5SDRsa2hKNUNvelBwamRaRGhFV2R0Y2lX?=
 =?utf-8?B?UUhmdEIwV1daT3liWnJseHNTSUdqWXk1aGFDT1JrYVFEVmF6ZUxNcUlwKzRS?=
 =?utf-8?B?TENxQjlseUNXMDVkcG11SW4rYklsK3BhVVpiQUxPK0dMZlE3cU5qQ2xvc2Vq?=
 =?utf-8?B?R2ZMZDJraGVxUHpzN2R0MW43TzltQXJ1T2xWVGxNM2tIUW9WM252SWlwT25t?=
 =?utf-8?B?bzF3Q3orWlVVQTRXbCs1ak5Lc05UdjRSNXRJMnJtVUt5aVdQMm54QzUvUUY2?=
 =?utf-8?B?MUNKdCtVOFN1N2hIZzN2SE5zS2RuMExNcHhLNmRjajk4Q1hmRnY5cVRnSVlZ?=
 =?utf-8?B?WkI3ait5eGE0dGJBWjBKK3ZiaVQ0enYyKzF3WUlFN096NDBCMDVEUFQ2VFFr?=
 =?utf-8?B?NmNhbzVIWVF6cGRQdGdFVEdZUGRKWlFKMWpXVkRXSzIzeksrM1dGK3hZU1d1?=
 =?utf-8?B?R3ltZnIzVlZnd3p1S2IxT0d4SXlPMEpPOExxelR2bTVsSkVqYmlRd3AwbGxW?=
 =?utf-8?B?UTY3KyszZy9tUGkyWHNiallIeFFkSVJDMEJQd3F4QUJvUkwrbS8yYnFKQnVl?=
 =?utf-8?B?U1FFZDRXa3EzbUo0ZzFIWW5wRFg1M0grVlhoMFNGcWdSdkt3T2ViU2RhMDdp?=
 =?utf-8?B?dS9KZmVxWnZnNmFxZVprUXYrVVZTMVdzTFUzT3liQmFlU0txeVJiTWgrc0Iz?=
 =?utf-8?B?Z0N4Q0pRTnYzTWdGYzRsTGR1NThCYTlxQUhqS0YwK0VkNFVKZk5LVk96aEY1?=
 =?utf-8?B?VC82SnBNbjAzQVFkQ3g3RjQ2b09aZXZlOGM5NG5mY0thQVdyZGFPMWlqdkF4?=
 =?utf-8?B?OVhGZ00yKzZZenFCQms2ZEFpbEIwcVJvNjZ5ZmdHTkpnK2pxeUFhVHY3amN6?=
 =?utf-8?B?b1BOOTJ6eHNFMDBBeVVoVDUxSU03Q2ZmOXUyYmtLSGlyS2w4Vyt3d0JrOFpK?=
 =?utf-8?B?RnV2RUFYVnJnUGRvNk9sUWRDMXJjYlhzNTN3dGNxOGE5NFM2YXpJa29UQm1F?=
 =?utf-8?B?eWFnVWgvOVlYUTRFbGJyS0ovaFJmYjFlcUxTZDFyUjdlc29YaWtib3FYeEdK?=
 =?utf-8?Q?da75B4VlIrBtDAwGct?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32abf1c4-88cd-4342-bb7d-08df4ebb3b35
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:23:37.2006 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XxuUTKyV7rcWkjGR6PMBzOECFUE44T7jax1i29AmoAhBfWRtIfWfEOiF5Sgajl0l4XMa5Jl0zqthrKOsePKbtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8727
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 10:32 PM, Dmitry Osipenko wrote:
> Hi,
> 
> On 11/25/26 09:41, Huang, Honglei wrote:
>>
>>
>> On 11/6/2026 4:26 PM, Honglei Huang wrote:
>>> This series adds virtio-gpu userptr support for ROCm native compute
>>> contexts. The guest kernel pins an existing userspace mapping with
>>> FOLL_LONGTERM and exposes it to the host as ordinary CREATE_BLOB
>>> backing entries, avoiding a second shmem allocation and memcpy.
>>>
>>> A non-zero userptr field selects that path. Probe
>>> VIRTGPU_PARAM_USERPTR before using the field so an older guest kernel
>>> rejects the request instead of silently creating a shmem blob.
>>>
>>> See overall detail in virglrenderer pr [1]
>>
>> Hi all，
>>
>> Any review comments on this series? includes code for the kernel, QEMU,
>> and other components.
>>
>> Open to any review.
> 
> I want to see ack on VIRTIO_GPU_FLAG_BLOB_READONLY_ENABLED and userptr 
> patches from Akihiko before merging since he requested the RO 
> enforcement feature and reviewed userpatch patch.
> 

Hi Dmitry,
Yes, totally agreed.

Hi Akihiko,
Your feedback has helped the readonly contract, DMA coherence 
requirements and resource lifetime handling across the virtio GPU stack. 
Really appreciate your contribution.
I think your continued review will be important for future virtio-gpu
userptr changes, and I'd welcome your help in guiding its longer term
development.

Regards,
Honglei




> BTW, you may drop RFC, this is already v10. RFC usually comes before v1.
> 

