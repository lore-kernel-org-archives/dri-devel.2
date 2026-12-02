Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9E9606A33C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=myJ4SMgI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2A2810E220;
	Wed,  2 Dec 2026 05:43:06 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011070.outbound.protection.outlook.com
 [40.93.194.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09FD010E220
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 05:43:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xiZABP10mL22LCF1XlApOHgoSoAYjy2ir11BJmaKm5Q1TIuhpjYIi/42v4NEB1jHZHMmf3qzWITJ5AejzSlYoC764CFs3SvvTgSTSXnFNY/6fCnzLqYQSVvum+m/uZd6p8v1MO+O1yjsqjf4PgZv4OYcJLqhZL05D8cqw0AivDOJahGOFADyLcFERnt0eKEQ2bzRcrFcVFq6IU2DhCnuszqsGFH7utu10Ua6D0dv3YPZFSXb7NOL2EvdjXl0wOL1siDGarNnkOwTwrbqq88KmAd4afK7+7Ir2T/RDSZgUlBKFFZhQP+5aG4OvW+p2x7nBs4g7TeVB+kmqrfyFQoFNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L8WkIWMH/ek7tOZAHEepAX65vLCucHiyfBLQwTgf6hU=;
 b=tVKWMzIe4ph6XJtocoPu1H3TgHa9nAiIagdSRGWy73gSsEO7/XbWqNYtOj5ZQ2XYM6WCaSUf2chL5QbGB6/nZFCsnZzDo9b3NkuHiEXkvj15Kn3C1EvARFPc8ON8KqGrVbbOmZVkyOonvv6Dw/b9FsWAej1WObDwspCNFJqAue/xA1PRXqVKEfw68d1/zmv1ddedAzJCJ2HALyvSKY8u22TWdalLOhtO92WSXkKManLur2y36QSgIstK/LuNDbTm/ZcOXSWYEo5EeJP1VKYKJxXDIwPsF2NOoSpYwSSh5uQnfDRwg5K16pZB2netorR/ScGxr2Ld4xA48kWoDBOX1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L8WkIWMH/ek7tOZAHEepAX65vLCucHiyfBLQwTgf6hU=;
 b=myJ4SMgImx3NFmW4TjbG1uJ28OlbSxhBXT5KllxHvcbrCCGL6m8jTb9JH174DycmKhQjg3qbYbZqnCEUYMPU8c9YO/NTda9yoyav+hmX3t6Vh0FZma1RkTU1mKDB5qHCkiUQnWmfXXbGgbvBSsl9NCIeffI9qmiWZ6Rz4cObO+Tz9LlkIQgprYvnIiJUpigjXS2y1ummWDdYgOu40DMrpeHyc0/B/z2Mi96lu0vWiiw9ohsatlQyoZ3e56zDsIpWKIhYAvlkcNZdypVtGvhdXjsj7chjBMcQC08CwXQQI6e4lGasObvIWxv6qDuu661ZqxqxkhoLaAkueon2nXBRxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22)
 by CY8PR12MB7339.namprd12.prod.outlook.com (2603:10b6:930:51::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 05:42:56 +0000
Received: from SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11]) by SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 05:42:56 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 14:42:47 +0900
Message-Id: <DNA09VB693QI.3P9XBN1XA5SJM@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: =?utf-8?q?Agust=C3=ADn_Pereira?= <agustin.pereira.ro@gmail.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH] gpu: nova-core: gsp: add RM alloc/control/free RPCs
 and client/device API
References: <20261202015357.153058-1-agustin.pereira.ro@gmail.com>
In-Reply-To: <20261202015357.153058-1-agustin.pereira.ro@gmail.com>
X-ClientProxiedBy: TY4P286CA0103.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:380::13) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB6862:EE_|CY8PR12MB7339:EE_
X-MS-Office365-Filtering-Correlation-Id: d8157198-6487-46d4-7c97-08df50371d67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|10070799003|23010399003|261026121527099003|56012099006|10067099003|5023799004|261021121427099003|261022105027099003|261026140227099003|261022113327099003|261028144727099003|261102123227099003|11063799006|261009223027099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: WY4jHgXVfELQM7slO29W2adu/5xGWcSKOaE26aQ0sTis/tioDP5bMIEraRIICggpDEggKHvdrFCfSCtCid3HTJ08ByHg/c2AwASnkk/x9969QLIWZDedQXHfvCxuq7jLuCnmwmddL1jg/O98jTPeBHWuQ6kMbiFf6Dx1b+Tlgmfi3SC+LY29q6uFfeD8sfx/P2QwOlDJrgwk6csi5gwHOaqKVApkyaOhq/9Q5w2x5+E7noH1TXd3Eci7rGu9DQxc1K6PJsyF/W2jYYf1UyR4MzFtD1pZRmfsbETHBC7FOePrLBvmrdHJuFkw6JrMKRyFyOBEx82I7KHMILQGutVqeQNMKGXJuFkCFAy8OozshyRwiZoru7ADeEbsn+47I9dH3iITyUdTIJo+fhW2x9JYKwUTeJfssBYnxTPMQ5h4MdHNwg7k8deW6pmvw/o7YPx10oW8J6wmNP4NkTH5/Ikrj86d6WC9fm+qOQh6oXsJ/0TGXIIChOtQx44WFE/M2+/zXPXgtBqXcZubN4wFm4IJRzNdFk6Ucra9OpoxOE03kMBpNey2zRKwR9DqpzYcZm651MCpPK9HsgHDo610gV1AZ8hAR4/TS81jS2Se9dl7owWr22TwkCp8as5bJxa2gEx+WAtppTn3yqQOszloyJVC0VQNXmH2hzOlhVRpYRHtcBU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB6862.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(261026121527099003)(56012099006)(10067099003)(5023799004)(261021121427099003)(261022105027099003)(261026140227099003)(261022113327099003)(261028144727099003)(261102123227099003)(11063799006)(261009223027099003)(18002099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWJOSklXUGN0NE5UbW0rWTN2VkFVNUZieFhNWVF0bXdHMHkzZkpINEdxY3pp?=
 =?utf-8?B?bXJ3aDMycWFHSnlqMGtEMDNkMmFqdVlSY1JLQjMvTUFCYVBqU0VIaTRXV2RB?=
 =?utf-8?B?bUE3dmFocitwRGcxRXVKejhPbFVBSlp5SFdvYUlWWHRQakwvaXkvY0FLRDEr?=
 =?utf-8?B?d1RtQlE1ak9hSUhHaTlCbTIxZGNTM3psdjN3bEtnSmoxa1FSdGMyd2l4Nlh4?=
 =?utf-8?B?N090UmpZR2dGRDVoOS91R0cwMmE1K0JrbXBTbUdaQWNIV2FlbHU4eTkrZnMr?=
 =?utf-8?B?NjIwOEZxSTk5Qk8rdEl0YTNZMmUyS3hWaldpdk9OejBtdDh3UmtTL040d2Jo?=
 =?utf-8?B?aGwzRlFaUW41VUR0cWUzZ0daQTVxbE9yT2JLa05KUWVuMGs2RG56dVlvbjFz?=
 =?utf-8?B?elVJdy8zamlob2tOWk9WTUhFRlFjTkxBcG9iRlJNa3VsV2Q4bmNNUlBsQUJn?=
 =?utf-8?B?UHo2bmZuSGo3WDI2aGYxUU5LVEd0NzdidkJRZnB2ellBNUFUTzF6U0pVU1RK?=
 =?utf-8?B?WGF6UkllMUMwRGMrM1lYSmxtVkk5L25CdUtCczdzanpoVHk0MEplL2FVaDZp?=
 =?utf-8?B?aENFb1ZyYWF1ZFkvQzFHdnA1OEl6K2lxUVNNcjBxVDNTYUs2STQ4cFJWeUh1?=
 =?utf-8?B?RXhyVUNwbk5zY0tUK1AzRkV4VFJKb1RHb0w0Nk9OcmhZeW1lcEdQcVRjVkND?=
 =?utf-8?B?MXNMWG1IMDUrQWUxNnlrWkpTS1RLZXVjMXkra2F2Ri9CTm9uU0lXdWViMVVF?=
 =?utf-8?B?RFRjeWppWWV2czlDdXNQdTJRc0cxVC9CdTNpZkE0Q2NlamRqMVc3OURqSS9Y?=
 =?utf-8?B?eit2Nk9uMWhPYXByZ0p3TWVGMGgvRlFsOFZnQ2c5bzg4aWNkb0M5VHJGQmkx?=
 =?utf-8?B?TTFCT0cvSnB6QUxHbXJFSnlzb0R3V3pURFhDUHN4Qi9hNHByVkpic1BQeWNp?=
 =?utf-8?B?aGR3U0h1T2xyYmNDTUlFdklNRzNHdEp3UFNTVWJIQ0RlbDhsNmwzMldYaS9n?=
 =?utf-8?B?MEwvQVNnTTJaZmxtb09LamsxUU00ZDdaMlZwVGp6LzUzU0plemRTUXdNdTMy?=
 =?utf-8?B?VG1CSm9UQi9DbHU5NGxrRm10Q3R0S2hhSWkzN1pUOEN0aFpGVWFPYWtCbFFw?=
 =?utf-8?B?aFM1cHowWnlEV1l1Q0IwZ2pydGVDT29JNmQ3eUxoUUFpZk44VWNMb0ZGOEhh?=
 =?utf-8?B?UklQcEJiZ3E4L2JZV0xnYlhGMHM1SzdlOUIzbGVMa3NKV2c3Z1VzVndFU1Jy?=
 =?utf-8?B?SjB1WmljeVJ4RWdnUHZISkJ5b1M4dk1qSXlIbDBkejkxaFdUL0RmTGV5LzIw?=
 =?utf-8?B?L2t1cG1NQm5FNHFFK3MzelBKallEekhnaG5MOWFiZS9LeXRVbDg3VnhKR2pa?=
 =?utf-8?B?RDRyWVZRVDRzbll0K1l3U3FwS0xZeGRyWmhuakMyUnRSQUMySVk3WDF0Y2dI?=
 =?utf-8?B?VXQwcmtySkYyc1lWWUhFR3NlaWswSURRTlNRdkoxV3RFRnl2cTc1NFkrakFD?=
 =?utf-8?B?b3hXVHRSbWhkdUMvUTMvNmk4ekRMU1B0MXVOMVR3YVRiNmdTaENMS2ZmMmRp?=
 =?utf-8?B?ZGE4dHZiSGxzems5MTVld2ExOVlMT1B1QlFrbE9iNnVBRlRTVk5NTDJ0bm9O?=
 =?utf-8?B?cjRvTEQ3QXpoNXpSY096UVRFSktkZXlSZCtHVkJpcmN2K0VDUXVTcTlQTUtW?=
 =?utf-8?B?T2h4ak01N3g1TkdmclZlU2xZTEExVUNmUkRzcWpyS1RUdW5MZnArNjlwOTV1?=
 =?utf-8?B?S1NzZmJCM1J2YTlDV21ZdVBNaTNKUjBHT2V6anRQdGlGekcwQVlDL3h4QllJ?=
 =?utf-8?B?VTRHZDgrMTNIaTh5YmJwOEh5L0pNNzI4b0I5MGxUdDBVRmgvb2ovdEhqWldy?=
 =?utf-8?B?Z1JySW5UT25mSllnWDBNRlVXck1JcUt4bTRaSzBmWmRZZGIwVGFBYjFEUThv?=
 =?utf-8?B?VHNlc0JKODNNT0Mxekc5d2FFVnpoUVZRTmVLSWdCMTRkYUNlc2JQcTl2NmNz?=
 =?utf-8?B?clRmSXBOKzU2QVlXVkRnRzl4V1hWT01oaFYzYVNqNDRicDBhSFRHR0krbkVq?=
 =?utf-8?B?eHNQZGxaUktEamd5eEhLUlAwZ1BsMEZIL2VEM240Wnl4RzZRNGVjYjd0SWdo?=
 =?utf-8?B?c0RhWWp4aTJ4ckNFVEJlUS9QZStwVVA3MHV2Sm9GYjJLOEx1TjFMZHI5Vk45?=
 =?utf-8?B?cUROQUtJUWJVZ21qdlhxL004bmVIZmIya3oyOW1Ud1BJR2F4Y2lwUEczZjI4?=
 =?utf-8?B?THNManFqV3RwMUlFWGkzQ0hhOUxDaUo5cFRKTXhMUkZwSno5TVZwaERBcWlt?=
 =?utf-8?B?b2lOaytpMXlOdmQ2aEgrVDJGZVRCOUJ0UFh1VC94U296aGFDbHUrNG94SjR2?=
 =?utf-8?Q?oWyVSrUOWg26rt79Oz9GSLX1P0Asv5lTgGfuvIYk0DA25?=
X-MS-Exchange-AntiSpam-MessageData-1: SwT+FMv4raRJtA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8157198-6487-46d4-7c97-08df50371d67
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:42:56.4566 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2f+3V8Beg0jkBUf6lGBYZLse3g337lMja/BmxzUaDNRh57x01T4XPp+w6fK6COq364YtUyFvkeBO6c5VLcJUgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7339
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 10:53 AM JST, Agust=C3=ADn Pereira wrote:
> Nova-core currently supports only fixed boot and teardown GSP RPCs
> (`SetSystemInfo`, `SetRegistry`, `GetGspStaticInfo`, and
> `UnloadingGuestDriver`). Higher-level GPU subsystems such as FIFO, GR,
> and CE engines require allocating, controlling, and freeing GSP-RM
> objects arranged in a client -> device -> subdevice hierarchy.
>
> Implement the GSP-RM object RPC layer and RAII handle abstractions:

The RPC API is deprecated as we are switching to GMC.

>
> - Add the r570.144 firmware definitions (`rpc_gsp_rm_alloc_v03_00`,
>   `rpc_gsp_rm_control_v03_00`, `rpc_free_v03_00`,
>   `NV0000_ALLOC_PARAMETERS`, `NV0080_ALLOC_PARAMETERS`, and
>   `NV2080_ALLOC_PARAMETERS`) and wrap them in firmware-independent
>   types in `gsp::fw::commands` with compile-time layout assertions and
>   `RmStatus` (`NV_STATUS` to kernel `Error`) conversion.
> - Expose `MsgFunction::GspRmAlloc` and implement typed `CommandToGsp` /
>   `MessageFromGsp` commands (`RmAlloc`, `RmControl`, and `RmFree`) in
>   `gsp::commands`, draining echoed reply payload bytes so the command
>   queue does not warn on unprocessed data.
> - Add `gsp::rm` providing `RmHandle`, an `IdPool`-backed
>   `RmClientIdAllocator` for handle allocation and recycling, and RAII
>   handles (`RmClient`, `RmDevice`, `RmSubdevice`, and `RmObject`) whose
>   Rust lifetime hierarchy enforces child-before-parent `FREE` teardown.
> - Wire `Gsp::alloc_client()` into a `CONFIG_NOVA_CORE_SELFTESTS` probe
>   self-test and add KUnit unit tests (`nova_core_gsp_rm`) covering
>   handle encoding, allocator growth/recycling, `RmStatus` mapping, and
>   RPC wire serialization/reply decoding.
>
> Testing:
> - Compiled `drivers/gpu/nova-core.o` and `drivers/gpu/nova-drm.o` with
>   `LLVM=3D1 W=3D1 CLIPPY=3D1` (`CONFIG_RUST=3Dy`, `CONFIG_NOVA_CORE=3Dm`,
>   `CONFIG_DRM_NOVA=3Dm`) under both (`CONFIG_NOVA_CORE_SELFTESTS=3Dy`,
>   `CONFIG_KUNIT=3Dy`) and (`CONFIG_NOVA_CORE_SELFTESTS=3Dn`,
>   `CONFIG_KUNIT=3Dn`) with zero warnings.
> - Verified formatting with `rustfmt --check` and patch style with
>   `scripts/checkpatch.pl`.
> - Not tested on NVIDIA GPU hardware (live GSP `GSP_RM_ALLOC` / `FREE`
>   self-test execution remains to be verified on hardware); KUnit tests
>   were compile-tested only.
>
> This change was drafted with the assistance of an AI coding assistant
> and must be reviewed and signed off by the human submitter.

Are you even reading what you send, let alone understand it? I'd be
thankful if you could stop sending patches.
