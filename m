Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2647E606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=At3BJiQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EF1A10F96D;
	Tue,  1 Dec 2026 14:41:16 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013062.outbound.protection.outlook.com
 [40.93.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F12310F97D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:41:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mHaLBMXeX2OufWhhI6ns7R2QogUzkZ8SoE/7yEIiDRvvYz5qu3DmXTIhNJ5k2zYBS8gurUVNlu2zMnkRCpR0tDHcmFtWKEFAec999VXm0lIasQeCT8DmzXV91czNn8hqhWhNYmyr1zdThBD5nGY5T0p3IpYwWg197jBNao5UpKhFURD9jZbuhtznRmQOMjfKjbqNB3V2Sf7yw5n+QzgOPOOQsHMmxovlWzpU+Eur+PtjGD78pIBkFTEtf9t8t3Dq7iKRZEgnJUakOI/s57+Zdlr/Kv4y+/VTu+FP3R0RiifyF2q+vG9d+kacqrhfzdWI6UgdcQ5d04IB94yR2h+KgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IKywLij772KJ5iyyQwROnLQB9pV04/Ww1LG60tEsNlo=;
 b=uWM9Xh6PaSXWZvKOBt6Zj2FXdqg9ZjACQu+SljGjzSN9oyiY/baASWUBGOXp+lbqThol2we8n/sdyAweoCRd2NCXF4UBspZHbhQBA9YOEOMz2MZLCX+M/tMD8NBHqnf+zZq0vKTTGwOSW0D4jlzAAa7zdoJK70eaJJGb8uFlOK/zU7J2y4tQ0cju8zMtJV0HziBzOPyh1/qUvjiPdG/7MSQaZcNDL+B9fOnzvnt6FhueE2bIEOyER32g6TNLTRGDE1dFbeEsAPkQJ2tdokkzpa0qsohu4voEucN88MJzcxVsfQsrzDUUecbdfqlBKQ1fOtQ5nbwmsOlSliiMdsNN5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IKywLij772KJ5iyyQwROnLQB9pV04/Ww1LG60tEsNlo=;
 b=At3BJiQtUm2Pfxw/FL6gQSrQiN3wrA+s+76DhjVSRBEujQwGtEQpAXSK0FBnO/5kPn3olr2KTLnlSXTKhXfMkt1dpQUslqiRDHjMzpPGe/YpvuV9OD+A4q28dJsQOS1BiVdktBHLAM90THCZY/lskiwXBdahBSMJLQg7QnrL696p941VMadFE1ygf0vEgTJaT5gNDGrbFsNZZh7XDsU3mnfy55xnCIuoAeNiM57CQS8xLi94P362tQiTR2KQvJ7GumAK141lW8VuO6XoK7eHcLvbclOorjgwtAxiQih7dF5ekhGKdGLMRPlfD6azyzZG6cHpo2y4fm74unrYgshfOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB9246.namprd12.prod.outlook.com (2603:10b6:806:3ac::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:41:04 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 14:41:04 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 23:41:01 +0900
Message-Id: <DN9H3FHM1Z1R.2X7EMOEL0GP3H@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 12/14] gpu: nova-core: gsp: add the r000
 load-and-execute HS binary handler
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-12-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-12-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TY6P286CA0037.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB9246:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b949144-83b9-4edc-0b11-08df4fb92073
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|1800799024|366016|376014|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: TGgmSD3F/b7OfvLh2fJ8HQ5F4wEFyvN3PhOfttwXq+5gm5wKDqWcCW4t1aExJpWboR9Ybx+Vvnp6iC5OVPVWwCGfKgHLpMsdGYCdiHn91HXm2KYZrNjuWU0LwkBuntGfNJx7X+YCs90Irw+QE13ytlBIHFjYvqBYFn9vHw0Hp2688rhvt7diUkooIihDHeRZQPFTb6MR7eP7IofYQaf332cJHs0/AzbfkQ4LJBidhWs6339ONDSPVOAUTRKU+f93UwE3rhm+BMmzVpARdQq1M/dyqtGrLYGRdjpb/n76gJr/CklL+Wwe+e0vnDCZAtpjU3qrbuW0Dnff8c4C9jk2VoAjYfa2o7TFmxPG5vRA6OrxosaErViojWkp2k8eV7IrjFuwBGM7yqGZJ26vVV8ljZADnlOC0814WpOQSbLN0hVsr+hAF7Fdrow1cSexyGQ1BR1Vr/qDSzFhGyUVdUkIPkcr4MUOLzcxajFHX50+Deml29wot+hexqCLy/EtsDw0igKot6juCzMaqOGzbYwRGKzfgkyR50P4IbXUzMUcaEDrjOv5N0ZsLobLH0gj7c7U5nXK8DbUZEQavP0TEC64U0yek5nZdXKWB6fJ+e32EX8qKAlmbOiLwYPCjDP0vfr7dgg7xxsesSu6PpIXZekL17yilGtRJkHG245IENV+wFo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cEo0V1habmZyak52SG5wTFA0WW1qeTZrM2pFTVdVOGxUcmQ4Q3FTOUIyVWFw?=
 =?utf-8?B?V0daTzJnanlhZElvRDBPcXVLendad0NlNDQwRitpY2JqMXMxYy81L0RBZFA1?=
 =?utf-8?B?TzVnN1lTTE1LVHhSRFlRVk1LbVhLRGNJdmdZaFNwSVJBbHA0WDJSK2hPQTZJ?=
 =?utf-8?B?em5MQ2xtbnp1TTdGUU5NY3g2b0pDbmN3dTZWMTdRY01LUEdCenc3aUFQdkVQ?=
 =?utf-8?B?b1BrazZvS25TVkVqajdSSG5ZWm12NjYybHNTNER6UmNPSHl3YmlpamJndDZY?=
 =?utf-8?B?RmRJT0VuYVJnK1VFclM1THZyKzZ5Nk5XQkRJNVFlaDRvWm13WFBVVVJla0dj?=
 =?utf-8?B?eTZwVWNiRTVqTkJ3Q2RXMnREcStCK252N2ZLYUdZMFdBNjBvZmdhMCtwTStm?=
 =?utf-8?B?bWR4dnl5MWxyYnBUOU5RTUtac01SajF1VVkyYzlMNE00OStOQlpNdU1sdkg1?=
 =?utf-8?B?L25wWUlIUzE2dnE3RGp4dGZnMnJna3RicytIUW1sNkVIdmhOTno2c2NuUG5J?=
 =?utf-8?B?U0NjQUp1MUtoRk10MnRxRGl6NWQyaU5WMWpPb1JIdjBsL3AreitGd0U5RFN4?=
 =?utf-8?B?dEs2S1lxUGJHVno2b2dmZ29SWEpMRlljd0laZC9PVzdMVTVXZER6UW9lZkpD?=
 =?utf-8?B?VXlRa01YSjJzQVU2TGEwVzZGeHFjZWpWWU00azllek9oei9SSFVsaUg3d056?=
 =?utf-8?B?QUJ1WUtXa2hxSEZrVnl4K01MeTE5S3hyQkNlUUkzcm50ZWlaL3N5Q083UHov?=
 =?utf-8?B?ZHVjREhsZUVlbndvSzduaXdkc00xU2RONktQREpjWGRMSWpRc3g3SlVVWi8z?=
 =?utf-8?B?em5YMVRDaVhlQkJ3WGdyOGtHVDhKY3R4MHVzM0doK21GcWx3STRzanF4N3A0?=
 =?utf-8?B?VGZyQTNqaEVQWkpXSWlFa3FaZGYyc0hUVDEybFNTUGhIaGJuMGQyaUZSZDIy?=
 =?utf-8?B?SjlkYzltQnQ1bDZORzJtbGdhOEpuS3JuZFlqYjM1ZllPcWhvNmtiRkFhVVNn?=
 =?utf-8?B?cjQrVm1NNVdVaGg2R0c3VkVjMkxZaHZ6RkRPeDc3YjZLd2NlMFNQSGExTVdJ?=
 =?utf-8?B?cmY5NTU2NVpyRW9DbWdVMDU1YlU5SVZVbFBFYnkxRHVaNXZqYkk1emI0d1U1?=
 =?utf-8?B?MHdnWHkyMWRjTnArU2dOaitMdVVILzJhOSsrZEQreEhNV2NNSlYwQ3Flekxk?=
 =?utf-8?B?TmFyUXN0UjAwQTRtWlk4ZWl2YStHSTF6OVFOZkxveFh0T0hOS2xqRWxkRGVN?=
 =?utf-8?B?YVZOVWhvYXVwNkRwaDJVanVIdnFHRHRkUnp1ZnFJOXhQeVRFdVFVN2RaRExt?=
 =?utf-8?B?THlVb0VQTTB5STdCejNuczl1SEtuS1JRaFYzS1g5UnMrelZid1B4S05HeFpn?=
 =?utf-8?B?TVZLTC8vaXlUUENKOW9BZzAzS3lvZjBjaWhDbXA1MFdUYmorWUlnZG8wRklw?=
 =?utf-8?B?eEZXcEpFYlQ2UWxmZUdqelZTeStqZ2xHT1BSYnhBYkZLdW9aSjVZdk1xVzJx?=
 =?utf-8?B?OGxOd0RoSW8rZjBJd0ZuVUZzcXZYaEovRWJnaURiN0tDcStCVWV2cjhHUmh6?=
 =?utf-8?B?Ullmdm11ZHlCSVNtZUprRFhUb2NIUm5JYUtUNWluTXV2VEszVzBCMEREVUdY?=
 =?utf-8?B?NDVDbU01U09hVmk2Y3dLWlZ0T3FTeUNjcmhraU1PZFRRbUZaQ0VXODBhK3RC?=
 =?utf-8?B?VXZjYktEWmd0QUgzK0JrbGNjN0ZvVE8yUkhtRTJZU0FnUCtJRDdXelZYaTlO?=
 =?utf-8?B?OW8zVmRaTzVkODY3Y2U4YW1HcDhXeFp1dlltOFVPNWlHVk5EWHVBTVI2MnFv?=
 =?utf-8?B?YXcrenQ1d0ZYclk4ZFFDVEFEbTcrUnkrcnFRYTZab0x6N09Pd2JsNHFPanFv?=
 =?utf-8?B?ZGloV3JmcUl1aDllMyt3b2FIR2Z2SEtQSzFOc1Qzc0JsaEVHKzRxWGFtSkxa?=
 =?utf-8?B?QWN1c2JZN3prSW82bGFGcmMxdTUrb1A1VzVPUXp4bkZvWk83Zy9JNFZ2dlNv?=
 =?utf-8?B?bVUrTk51SWpneHBDN1h3SzlYcjlESGpWUVlCTllMemxyaldKV2lGK3ErR2dh?=
 =?utf-8?B?V2RFQm5QUWYzaUhvcTM4d0dKWlhPVThZWW9JSVU4YithU2orVE9DNE95WW5x?=
 =?utf-8?B?ZFE0OU5JSjFyWUdCdEI5d2RtOFJZcTI4czJUa1ppWnNpdFJSRTRMZmJEaTI0?=
 =?utf-8?B?aHQvMWhlUUNlOEVWQ01COE1IbVpBQUdzVDgyMk5ZWlptajh1M3FMVXRtNkVB?=
 =?utf-8?B?UXVhQnVZS3hIOWJONUxRMEVYUGNuOTdGNWhvNDJUT1FVUC80eVpEUzMzODJn?=
 =?utf-8?B?L2YvcVRiRHBTR3duRFkvL2dKVWcwZUROZ0liYlBJZ1JyU1ExMlZoZ3Y0ZE1G?=
 =?utf-8?Q?0ARS/OrXcMVvQqNjmvay5KXFvHgyIhX9VBRrKOLU2qEMk?=
X-MS-Exchange-AntiSpam-MessageData-1: e5NiNnXOE60VFQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b949144-83b9-4edc-0b11-08df4fb92073
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:41:04.3486 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uBam+/ue/rVWxSGJ/PfyFhKUrEFdyZvqUz1Srlqphcx40mrfJpm26OmbyBBmuxLlVU7xjMAgPDGjSR6OACLBYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9246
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The GSP falcon is a microcontroller with two cores, a falcon core and a
> RISC-V core, and only one of the two is active at a time. GSP-RM runs on
> the RISC-V core.
>
> On GA102 and later, the r000 GSP-RM requires a Heavy-Secured (HS) binary
> to run on the falcon core during boot. GSP-RM is suspended while the
> binary runs.
>
> The driver runs the binary on behalf of GSP-RM, in the following steps:
>
> 1. GSP-RM places the binary in the framebuffer.
> 2. GSP-RM raises a load-and-execute event.
> 3. GSP-RM suspends the RISC-V core.
> 4. The driver waits until the RISC-V core is suspended.
> 5. The driver resets the GSP falcon, which selects the falcon core.
> 6. The driver loads the binary from the framebuffer into the GSP falcon.
> 7. The driver starts the binary and waits for the falcon core to halt.
> 8. The driver resumes GSP-RM on the RISC-V core.
>
> Nova-core has no handler for the load-and-execute event.
>
> Add the handler, which performs steps 4 through 8.
>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: boot HS binary with `Falcon::boot()`, keeping `dma_wr()` priv=
ate]
> [ecourtney: zerocopy derives for `HsBinaryParams`, no `unsafe impl`]
> [ecourtney: move MAILBOX0 check and resume to `handle_load_exec_event()`]
> [ecourtney: module doc's FBIF sentence moved here from the bootloader pat=
ch]
> [ecourtney: move some methods to be impls of `GspBootContext`]
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Neat, especially the fact this now implements `FalconFirmware`!

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
