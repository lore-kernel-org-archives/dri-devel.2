Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC0E606A332
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jvkj6iK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF3FA10E200;
	Mon, 30 Nov 2026 09:47:40 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 633AD10E200
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:47:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oL1kYLYginOGGAQN98MBZxDHBcJr5oV2oTPKji1xy7Gmd6rS5vx0X30wYfHoflUoVYWddS+4fi02mBlHuh5JqjTO8urvJ1Wx3VZyJXsVstWmASZW9ZdPdwKFrONn5MavzgQF4ZHaDvMfr8KeTaiK9AdgtITji3qq4Mkz2d4Wj9Ii/CXf8oGFvDuePWUKu8fs3Hquemu4H+liFYVKmx/egr961cQWCpHjw0Of8ZiibWYjBhMb9c37zPMvQbAkzq+8JEwGiJvIqSq0DnT9eTTzHlQ4Ed+zCN4YsYqUYGfZ0afqQWDArIBHmUBCwpKafXzo4VdhY8/tD0UygYrdxuyvHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zu5N6R4Yi5cCVgmKPM0Srs7vKAJovUJ3d6FtkUgc98Q=;
 b=eW0rxdT0wy0OeGi7f36YtPuaFRaxOcaqrJLiqc6SEa8t1C0g//CQczXP30WL8VxhsfNpgvl/W/K+O6dQaPtKN9X7hQMO5n7V+IVTjyKa6KeC3HfGBN41EKMVyy3k+mHz0JA2/Afx8faGDXrYFjfDVTh0+3Ncpq5xrSRmuswi5qwaNs2b1bco30BQNJvz87b9X+16HVix8HO1bSEPjY6WiDe5el0XRkc1tdBSHOT1FMaILzEx0L1CTxUfcz1TZL8zQwH6gPWgbJerGhbM6SsCbH2sy8RjihAyJ4iVGXV3KpNuQnVgBtPEpCHLBQXC2CTrv23Ne5MXnY8pLUJqU9LKsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zu5N6R4Yi5cCVgmKPM0Srs7vKAJovUJ3d6FtkUgc98Q=;
 b=jvkj6iK5zfxA3gckYjMmY0VzxVto7C6h0aqeNZ7yoBq8zFK80//b5jmxiD+gU7eSvxhWt1Q3onlTt07JnE18kU4Sx0z3UTpWI9lJLIMqcJ4ESmN7IbiQZEKT1acwZE75XQrJ+gg0e1gRvyBtbtjIvxiQA+ZHiWisiovGOyLNlJ0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN0PR12MB6175.namprd12.prod.outlook.com (2603:10b6:208:3c4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:47:32 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:47:32 +0000
Message-ID: <582d3fe6-f55f-4fc4-9874-f7a32f1d81d1@amd.com>
Date: Mon, 30 Nov 2026 17:47:24 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v10 1/4] drm/virtio: add VIRTIO_GPU_CAPSET_ROCM
 capability
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, Ray Huang <Ray.Huang@amd.com>,
 dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 linux-kernel@vger.kernel.org, Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>
References: <20261106082625.812860-1-honghuan@amd.com>
 <20261106082625.812860-2-honghuan@amd.com>
 <f90f752c-d9f8-4280-bed1-1059c075e42d@collabora.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <f90f752c-d9f8-4280-bed1-1059c075e42d@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0038.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::15) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN0PR12MB6175:EE_
X-MS-Office365-Filtering-Correlation-Id: d2fcb048-55fc-417b-3a6e-08df4ec6f42c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: mF6D5tswSnRvu+m5V8B7N2Cgcq9Y6ng+T69/Ma5euJGrudvNnT+f2VmeDC7SlwYG3vcZkl+S2ewk2zfKcoH1qUVvlToV0yWCsChEFgqRxiLGXMsvKgTve90GEbdZlxGMOxLnJb1yBY4KJL4nt3tKqhHptx6rTCRTGoowNHXIR3t58Wkr0ZCH89T13aC1oyOUX/F4aoQJ9eLAokQ+JxGSf49AUdQ8otlPcO2Gqc9lAYNMJ+8B8RDeQMqXohu/SyipmJHFQtdhMLWq7VR/O2nyuH6qrBXGqnWN7luJ4+QL3hOCb/ArJcpR81WWLIKBFvnmhTBDIYTgBNGZCULEpXhbfcuHVAFx1gFvgZ2ZCJNapPWCN7mr6su49Czrhmd6M+XkMuTfT+ys2G21GCvhL8KSi4MrOx6ZJefF7xyT+305bDCdLbf1Hxsz4yLA6gbzs/IB2KQgor4TTsJBirq/PyLmws9o8wsHNiXeZQtfgoRfMTRVwY8TX1iV0XzJpP6yIcR5WWiX6m4OTzW+DSaCSq8hlb1wOy9r77mnlvTSx/qPU9XYllXURgn2FhneRzsU4m+JKBb+4AQbCCFX+OHX/INhoEregZrYUmcj7YjgicnqqtpgPYennJAiOBzAMcd5F7XMuVscvRib2KFyeTATRwPQ3iyUAcWheIrIB6xG4/kxHYg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V0o4KzZ2U0JjUUF6U2JoUGZOelJnMS9QS2psbEVjSmo2cWlwdVcwK3U5d3k2?=
 =?utf-8?B?WEJwVS9lQ1RLSzZJN2lUb1dmRWU2bmxzSWgzSGFUcFJ5c3B2elQ2MWZORWZ1?=
 =?utf-8?B?SDFQRlFwVmg0cFI2OXJQY3BpdDJkdENRWU4waWhJQ0t6UzVqWXZMQWFHL280?=
 =?utf-8?B?bVR4bVF6RWdSdGxSUVZlSmtoOEZlWGZZVGxZdWZ2MmJIczFJSVQ0V0ZmMmk2?=
 =?utf-8?B?aWlPSE8xb0NJNE1aWG15NVk5K3ExQTR5YXZCcVNBWDhtYURzcGFsZGFRREtk?=
 =?utf-8?B?SWtaRTVrdGdmVlRSTUpRRG9Hdk1BNlJGR3RLRlE4T2llcGwycWJIME9MSFA2?=
 =?utf-8?B?YmFSV0tQZkRPTGI5UWovRC9USEk3RDNKR3F2a2paVENDM0NzUkMySmFQOHNq?=
 =?utf-8?B?ZHFZTjVjTGJtdlcybXRwVDZremFOU2V5ZlM1MFU2L3JIeENOQU9ydjZsb21o?=
 =?utf-8?B?bitpZlFTd2FCaE5vaTd3eHUxSnNMUGhycTduZVc4S3dmbkxoY1Brb2F1Q0dw?=
 =?utf-8?B?dmhzdzM0SURLTElCZ3QvSEdFeXNJd2VkUWFQRmdLVjkxbGFjb3orNGhTQjk5?=
 =?utf-8?B?ZHAyRUdhV3Y3bm1EbDVhVklYM3JXVXUySHRIaTlDSjVHbDYwTnREM3RrdXZO?=
 =?utf-8?B?MUxnajNULytTNzU1UnlMRlM3Z2lPZkRJTlQ5bTFHWEptcmVyb1JNNDJjaHRx?=
 =?utf-8?B?Rkg0TS9VaVZ5Q0Y4Z3pKRGpYK2c3SkJ4OExTUzhac1lYc3BNNXJxdFhNS1h6?=
 =?utf-8?B?VkVyOHdYT3Z1Zk84eDR6R0JLQWR2VlNQZ1U4UitMUUFvSU5EWGk3dFdra292?=
 =?utf-8?B?M1IwWnZaNjNqdzY1Vml1c3YwM3V1OFBtS1FpUGk0Z0oxU2krTC9oKy9IdFh1?=
 =?utf-8?B?YXI0WWNMakNVbjVmbUk3SjJoR1NMSFpGSjFTMFBWVzhnUHNITjY2UGs3eUw4?=
 =?utf-8?B?cVpKRUlRallwN0hTaHd0dUcwK1YwM1pDNmdrdllNQlBlVDFDaG9yRzFkVEIy?=
 =?utf-8?B?SW96ZHRYbWdwTmVlS2FCdDQyd1RoK2NsV3VSWVlzODB4dlFvMmcrb3JvSnIx?=
 =?utf-8?B?T1Y0Zkg4YzY2MnIzdURSdWNnbkpsb0RJVkI0Wnlaa3FBLzNoaTNSdVkxSFcv?=
 =?utf-8?B?K1BkS0o5cGFidEhiZEN2ampNTDBpcDk3VWRISzNQYjltZFFXblRHT2dKWEZi?=
 =?utf-8?B?M0h6OUlVRVpqVjhhbFdlTU5OQlNUdlhnRnZONmR3Q1RhOVYxaTJZaXM1bnpv?=
 =?utf-8?B?N1U0NFVYTlk2aEhtK3FFdUhhV3hJTy9YcUlLN3B1a1V0NWV1NVBYcGYyQmdG?=
 =?utf-8?B?cW5ua3JCSzQ2NDJpTDBoMmIweml0NEZrUXlOUHVENStLM0dpK1ZQR1dhd2t2?=
 =?utf-8?B?ODVxNExoekJXamVoVi9md040ZmYwUFhiV3VOZld1c1dVWmIyRjNhR1FDdUdG?=
 =?utf-8?B?bkdoSlB0RUIvU2FYQUdwVndCa2RrWjUvMUtHc2Q4T0xFQjVxRTEybEUyMUVG?=
 =?utf-8?B?Z3dkaFNwekZCLzVGbW00T2V1a0JWV04yM1JNakhsOWVNVUUxUkNsb0JDOWtq?=
 =?utf-8?B?TCtDL2tLM3BLSDF4SHRBR1cvdk1MMFpJTitCVVAvSjlnYmFid29LbUwwd0pG?=
 =?utf-8?B?Qy85NmFnU3RwV3NNaXZJdEFNWnlyOFZiOTQ2NnUzY1hoYjRkQlUxSHdzQmNq?=
 =?utf-8?B?UFRRSkwvSEFLWjY5cWN0cyszWnRadkRnWWMrOHVUY3NnZ0ozdTI4OFF5ckN3?=
 =?utf-8?B?S0QralFsNk0vaS9KWHVjNXhBOGFNS25WNkwrbEVaaHVtTkw5b3dXa2JjbFJi?=
 =?utf-8?B?Q2FkWXFGZkxFK2M2UkdjY0hNVDZQVi9BTzllY1MvR0d6UmUzYi9zOTR3OGFj?=
 =?utf-8?B?NEw5UDhpVFUvKzdONUZoalA5d1k0MzkxVnJKbEJrTHBSd0hDNVQyeFU1VE1S?=
 =?utf-8?B?UlloNUhkempKamlyTEZZOEFuSVV5MzZMU1hGblRaNlJtV2VWdEVoTGN3Sit3?=
 =?utf-8?B?aHhjMWlFRS9QODFrM0R5N3BxOWJlRmEwTDJFUFROTUxFUlI3akJIbFI2UGNo?=
 =?utf-8?B?cU80MkEvd3l3RTJlNkIvNG9OWmtXekR3bUNuMGtPcHRBcGo0VlJreFBwd3Y2?=
 =?utf-8?B?S2xZN1E0V2J1dm10TWpXMkZvb1k4ZzI4Yy9SS2g3M1JYNVpybmZhQ043WjdJ?=
 =?utf-8?B?M3RBNUJxNGE2bVU3MWpvb0pYVEppcm1xSXRWdHYwckxuU2RqZHlUZCt5QmQ0?=
 =?utf-8?B?WDZRdy9BMDNxSDhTQWlUeVYvcE8rZ2ZOa0ZDcThwZ0NDbkpzczFDTDdwRTB4?=
 =?utf-8?B?NnVYZDVRbWNyMk9reEF5M21XT2RQRUwvMXV0NnV4UHlqcGNFMVpGUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2fcb048-55fc-417b-3a6e-08df4ec6f42c
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:47:31.9729 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nGSq/ykcZGUhVmaIBU34G3XFN0MA1lF2v0phzlhGPU4Zy6PadoY24RodqfMKcRS6qgSEF0KiwHuY+1W49KyFGQ==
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 9:19 PM, Dmitry Osipenko wrote:
> On 11/6/26 11:26, Honglei Huang wrote:
>> Add a new GPU capability set VIRTIO_GPU_CAPSET_ROCM to support ROCm
>> compute workloads in virtualized environments.
>>
>> ROCm (Radeon Open Compute) is AMD's open-source software platform for
>> GPU compute and HPC workloads.
>>
>> ID 7 is already used by the OpenCL capset (VIRCL), and gfxstream's
>> rutabaga_gfx has already claimed IDs 7-9 ahead of any spec or kernel
>> header update, so ROCm uses ID 10 to avoid a further collision. A
>> matching virtio-gpu specification change is in progress to register this
>> assignment.
>>
>> Also add the matching VIRTGPU_DRM_CAPSET_ROCM alias in virtgpu_drm.h for
>> consistency with the other capability sets exposed through
>> DRM_IOCTL_VIRTGPU_GET_CAPS.
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   include/uapi/drm/virtgpu_drm.h  | 1 +
>>   include/uapi/linux/virtio_gpu.h | 1 +
>>   2 files changed, 2 insertions(+)
>>
>> diff --git a/include/uapi/drm/virtgpu_drm.h b/include/uapi/drm/ 
>> virtgpu_drm.h
>> index 95587e12ae..9b886e9772 100644
>> --- a/include/uapi/drm/virtgpu_drm.h
>> +++ b/include/uapi/drm/virtgpu_drm.h
>> @@ -170,6 +170,7 @@ struct drm_virtgpu_3d_wait {
>>   #define VIRTGPU_DRM_CAPSET_VENUS 4
>>   #define VIRTGPU_DRM_CAPSET_CROSS_DOMAIN 5
>>   #define VIRTGPU_DRM_CAPSET_DRM 6
>> +#define VIRTGPU_DRM_CAPSET_ROCM 10
>>   struct drm_virtgpu_get_caps {
>>       __u32 cap_set_id;
>>       __u32 cap_set_ver;
>> diff --git a/include/uapi/linux/virtio_gpu.h b/include/uapi/linux/ 
>> virtio_gpu.h
>> index 4f530d9005..e22049835e 100644
>> --- a/include/uapi/linux/virtio_gpu.h
>> +++ b/include/uapi/linux/virtio_gpu.h
>> @@ -321,6 +321,7 @@ struct virtio_gpu_cmd_submit {
>>   #define VIRTIO_GPU_CAPSET_VENUS 4
>>   #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
>>   #define VIRTIO_GPU_CAPSET_DRM 6
>> +#define VIRTIO_GPU_CAPSET_ROCM 10
>>   /* VIRTIO_GPU_CMD_GET_CAPSET_INFO */
>>   struct virtio_gpu_get_capset_info {
> 
> Could you please give a link to the spec change discussion? Please send 
> it to virtio-comment ML if haven't been done yet.

Will send the spec change and return to here.

Regards,
Honglei


> 

