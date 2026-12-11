Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C48606A688
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RTmRvmFV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83C391131F4;
	Fri, 11 Dec 2026 08:33:32 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012046.outbound.protection.outlook.com [52.101.53.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFF7C1131EA;
 Fri, 11 Dec 2026 08:33:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eJTzbR9rnIxL/GgF2yRGE4LpKi7c+vhdj7L+IVS0lMqgZB8eXDKHPpkZKzuKeFG/WATfC0V5e2uucbXQGeQy/BQ0O0LzK24e6Kay50R072O5lRc/eEiOddyFxvSNV/77vBu5X8RKBQivHXbQ/NRHXq/EYjsIZpO0RhhGTnQg6AqtMeDbYGalROmTRRCBgB06q7cTVKWAncAAikdTP1r5fYcUyIEfc+y4otIz8wgMlJ7KECRZbMVyVc9DI8wIOcQ4TAdUe8spq5Ymm/U0l7hHych/OKGtBDvlN9dYUdFqceMkWFXD6fLLG9sotSVGfUaoUvv4bmL1UCl6fz12Llujbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dcYN/4k8VUDjbmdHrfQ5086nuOWlRoz9+tI9OqA0vwA=;
 b=y90vnHTpNc3xIKfcjt3MKRgw8YiILdn2pPkBj1Yt9up0HMPhYYQuClNlJTGrRmw7CmZrZJdAhFHbjaJa6ICuJs7varQluhzmZuvurlJjq0xUUboalRF1RiP1hmMeDs8VLHiEONPKePwUTAIoSr8JJoVGq0fmsFh6LEc6+IDGVaN13+UagZVfHNYCdeM0raUDCWm1M+UILsIcN+IfUlvBcgS7ktjfwHOS0sXjsWdhOSSvSOIu/V6IBx0q5nEu04Rw1oXqtctVPKHVPFDxsjnpSMir6k8WLdM6mEpY561muRFjSW0/1Z1v5SAcDRP+QJvZJJaoGo+njdaavozOwOd4Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dcYN/4k8VUDjbmdHrfQ5086nuOWlRoz9+tI9OqA0vwA=;
 b=RTmRvmFVA5kZ1FLZ1SPdMj7+/iEPnfn4cMnK6zle+zWInD25vWwE2gYi+X1hNgCciUNfKww69aaQOpp42KNqf9qIroFxm8i2lxPOTvV8UBFKFr6w8tUF/ggPKD6cpMkwU+nA8iIO/4JdYMz3oZyEyOcL3pVogyUSzOGvLGLUU1+DxHRUcc+3oAAzZoRJwjHOGwjtYDL+fUBRJb12Gl2rRk4xyrrV7KHvsbaBXdO3jmTSOtgbPAsGES9GQEJ/TXx9GO9skMnAzUHEeKLrqNISe2DXCndcaQraKSLnEvlaTVknYJFP96efO6J+2JbIZGVb5E02zm04gOsUedc9QATSkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:33:12 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:12 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:03 +1100
Subject: [PATCH 07/17] dma-shared-buf: Add dma_shared_buf_map()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-7-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
In-Reply-To: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
To: Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alex Williamson <alex@shazbot.org>, Kevin Tian <kevin.tian@intel.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, kvm@vger.kernel.org, iommu@lists.linux.dev, 
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
 Dongwon Kim <dongwon.kim@intel.com>, 
 Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com, 
 Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, 
 Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=4265;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=+GhzXFHTpXkikgGlpd0u1iePdY7sQ47S4U4B+SLNiU8=;
 b=TVvkWaBSOQL+76V8dq+Df1cVhf7i1SDHEhtHYxL+e4+MDPx1lk9vJEy4NDsTCQUyjF1PJ6ID0
 O8XjP5ip7k0AJSA/UAsGtmJwYdOQ+cqqQyKxtu+27OPEpFyrgmjMJ9x
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0066.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:203::11) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS7PR12MB6357:EE_
X-MS-Office365-Filtering-Correlation-Id: 449744d6-18d5-4e74-7eb5-08df576164b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: nWnAlSO26ejMhkiAC3cWvK1QlsT5yk6+DHdncd/4HEYkcLHjUpm0Lwq6RJtr+6jdilqkMJHNWmO/iSAmw6wP6W0SC6NaLMCTM2s2CdIG0fFKblzy/MQLu7a8MP3Kg7F4TlGGBFFoVlU18B/qmXOkDLUPsg/co7m87GWCXiu9K7ijAtahHVPUJtZyfnnjB4n5cxW3sJx9mmT8FDM1gWBoqiN0BcPqZOP0o0dITyhvrFRo/iDJ3KFma84F4+0ufUy9U5LrXYjvO6nn4ul6vLU+q56QxGLAcUBrG5r4R5/xeEzyLCLvlgvTT89wp1VAlPsgI0aC3EqaHAmZLyQuF/pO7EoNtVEEfeaZxyWRLPIEMa/frIkbMrAXpKQqa0L7DLAn5h7/9jkor5v+mFTDng/xCwyNDVNviMedm9352S8v004IYnZsXjjiSrqdceWAGQ3hZPpeCoBu+2o4JsmvB/MRQTB9bNd19a5+uny0NAmB2za8cDA4O12muqbETnetP34yJOOkbIED7kZf2IVy6jqlX8Cy+TulX3yd8uP0n/nZaNl4AhNLrlCNYANYqU9/5UgyqlyZ5GqeqzeACnogpUJCT7f8qd0EdW5jSPN/xgbfNSn50pgLoCGbyHs5WWy+/WjW805IAlW93RGjsepVEp30eleMVPbn95EtChN6Q32FvYquYX1HvVf/5pENPLDN4XpdyR7mZq1cNv6xjCo2UzI1iw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MWxrVmMwdVRwM05LTUVydnhUVlFUbzF6aVBpWjgwVU9NQlNPSDdTQUVPWkxq?=
 =?utf-8?B?N05qUjZpNG1LNGtYVmFSUUpJTEN4dEsvRkNvRnNTV0pPZzZvSHBoaC9URHc5?=
 =?utf-8?B?NjVFOWQzNjl3bFBZTnNib3ZIZDc5T21oaW9qZTlLSW1RRmtrbjNtcDFuNldU?=
 =?utf-8?B?Mmt3VW92Z0JNblNKbVgwcFdyRnZ2ZlRwb3VEbVVKcFM1VWd6bUQ5UjJKd01w?=
 =?utf-8?B?N21EZFIvOERyZ1lQZmdGRms4T2pKKzBucWFFOTlzL1NjREdvMjR4NURjUDll?=
 =?utf-8?B?U1hzQ0IwZUQ5bHRESW95bllOKzdmV0VIZktseWUvY3F3bzB5eVM2VFlETkcy?=
 =?utf-8?B?R1Zid2sxVjloL1EvTWZjdEdzTUlucjVvS1NhNU1uOG5TTWNIdklscjdVUEZD?=
 =?utf-8?B?VG5pR0tHaHV3ME9DS2xLTHRublRPdW1KaXdlYytDb29tbDQyQ0hYcW85WSsw?=
 =?utf-8?B?bWxxaExENUlZYWZ2bzlzd1hXdStSdk5sdWdUZEg2QkZ6OU1XNGFCOVFWamQ2?=
 =?utf-8?B?aDJad2s2SGYvb0hEdUhjS3Z2WXlFaW1QWHFhaU9xZnZKeWg5WUFLaXg0a250?=
 =?utf-8?B?STlMb2FBYUVnUmM1b1hpV2ZyRUkvZHArZ1kyYzBidjRWRWhFYXV1SzY4VEo4?=
 =?utf-8?B?U1hndjhnU3BaeE5wT0p3ZzRVdElFd3JpSDFxRENNQm81ektrNEVENXV1QnY3?=
 =?utf-8?B?RldXT3pqb05YY0IrQlVaL1dEVUNLYWJmZGo3RnJubEIzZ1F2QVQ5STNTQkU2?=
 =?utf-8?B?dU1sUVB2K2NyRGNWN2JQY2Y4UmNra2JHbWJWS1laa1JpejNBTCtBakpTT2ZN?=
 =?utf-8?B?K3RSdlZLL2YxUWdLL2dYZHZGSGQ4ZVp6OVN2bXNMVjVJVTRTMTJFc2t0Sk5a?=
 =?utf-8?B?NHYvTnRLUjB3aitMbG4xbnVvL01QQkV6MTRkSk9uekpDL2pJZXZMNmtnRjc2?=
 =?utf-8?B?V0Y2UmFpNGhKMld4MVM2d0JFc3UxRm5zZy9pRk1NeDh2VXc0MlYrTm9VL3Zs?=
 =?utf-8?B?VmY3TXBuZFdleWR4a25UQlZoczFnUm5JTmFabUZERldoWmNnMnRQRlppZmpY?=
 =?utf-8?B?OEdTSzk3ZXRWR2paek1hZ2U5Tlo5Z3FyejdEQTlTbkdsSDRxaUpzS1JPa1Ju?=
 =?utf-8?B?WTZGWStLOXBnYlBlZm1pMjNYQVN6TG1RMUs0ZVZ5NVUwK01ES0FST0lXU2cz?=
 =?utf-8?B?ekxLamo2bWdkZktEVnBQUnhpY0VweHlqdzFSM2pJTFZ5amREMW9LMnhtc2Qx?=
 =?utf-8?B?dWMwVVo0cXV2NVBUUVdlY1NKQzI0ei9jdSs0YlM1NDdFL0dxbGZGUkpyKzhx?=
 =?utf-8?B?Y2cwU1BUcVFpKzZmK09FMHE5S09VQkJXMGFXYlBzOC8rZVZtd2s2YXhJT3J1?=
 =?utf-8?B?bU5qYkhQRDdSQ1kyTTg0S2JJZ2xZajJMNTFvdDZFbDJqLzc2YjJPKzRxajc2?=
 =?utf-8?B?QW8xK2hJNGozc1htbURCWlh4Sm80S2RaVVl3V2dZUGwwNi9BbzV6QlJxKzNm?=
 =?utf-8?B?OTdzaGdTTUNXYkNkZGI1dFhOQStYaXN4NVlNU1FRU1ZRRlltM0tlYkUxY0wz?=
 =?utf-8?B?Sm54UHpwZ2doL015eldkTFJXV1h1aWJHc2VxYSsvMHJUZlUwWDhMa01SWmMr?=
 =?utf-8?B?TytqNGtaaUE4ZUgxOGpjRVNUbnVsNVhmZU5abnN6TnVxd2pNQjJidHdSdmp0?=
 =?utf-8?B?Z1lvTDQ2aWgxQTBpdW1VM2dPVnlIdERUYjBxbm9DaTVscUtYR2VlM1FNVzEw?=
 =?utf-8?B?UkRaMkcxL2ZoL2V5aWxSY2Q4Um5OSDJNSnlPQ2JlS0ZmdWlqUm5ybzNpQzgx?=
 =?utf-8?B?QVBGUzFyUHlKSi91N1N5TVpmMWo3bzJmWnd3RTVLcjhhak9PcVBsUC93TlBj?=
 =?utf-8?B?Z0hzTGNsY0NTS0N2RFZidGZUQ0lzOExSeFVWejV0a0J0WjhwSU12TURtQjVj?=
 =?utf-8?B?UXFiakUzdC9Odi9YaUhhc25HYkd6SHV0cGNab3VCeVhCNXZra2QrUTM1bWU1?=
 =?utf-8?B?aUJzVWtxZE1UQllKVU94aHBlWVJ6NVc4ODNKUEZjTHp3UnpqY1hnVzRScjEr?=
 =?utf-8?B?N0xsTkZWTWNhRWYrcFV5V2dVV05OZ1NHc214bWJuckkxS0pZUEFpZ3pjK2tm?=
 =?utf-8?B?VkdlN1cyMEEwWnY1WWU1YWJsQXE3YWMrT3U1cmttT052ZUlNSXNrQUF4aU1q?=
 =?utf-8?B?OWxsVWVMcjN2QUVGOTVMazQ5YjErTERPUFhsTGRIOGJCN3YyWkl2R1lFNEd6?=
 =?utf-8?B?dVArdmlwRHZzZ3Q5cnRjL2sxb0ZIc0JTRUZzdlhhelJPMU1VUlNldnlzY1N1?=
 =?utf-8?B?aWswODRHTzNpSGlXVDc3bmgvVGxoeXRqcG0yalkyRno0QXlVMHhWdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 449744d6-18d5-4e74-7eb5-08df576164b5
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:12.4121 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rqDM4ZhgarNAye+CFh6mRXgLqqXtuVG/WeXqyKMAeQgip5yw+u8YRVeYKdKyVkRDljWvJoAkmRW0AX1TJaEdhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An exporter picks the type to map from the types the importer accepts
and its own preferences. However most exporters have the same preference
order, preferring P2P types where possible and falling back to system
memory types.

So add a helper which exporters can use to create mappings in this
preference order skipping types the exporter doesn't support for a
particular mapping.

An exporter with different preferences can still call the helper for a
type directly.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf.c | 57 ++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  5 ++++
 2 files changed, 62 insertions(+)

diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index 969703f1c47a..4c74f1b0bde3 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -522,6 +522,63 @@ dma_shared_buf_map_iommufd(struct p2pdma_provider *provider,
 }
 EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_iommufd, "DMA_BUF");
 
+/**
+ * dma_shared_buf_map - Helper for an exporter to call to map a buffer
+ *                      according to mutually accepted types
+ * @dev: The importing device
+ * @dir: Direction of the DMA transfer
+ * @types: Mask of enum dma_shared_buf_type describing which types the
+ *         exporter accepts.
+ * @provider: The p2pdma provider of all of @ranges when they are PCI MMIO,
+ *            NULL for system memory
+ * @ranges: The physical ranges of the buffer, in order
+ * @nr_ranges: Number of entries in @ranges
+ * @attrs: DMA attributes to map system memory with, as for
+ *         dma_shared_buf_map_dma_list()
+ *
+ * Convenience function for exporters that can map more than one type. P2P
+ * types are chosen in preference to system memory types when permitted.
+ * Exporters with a different preference order can call the map helpers
+ * directly.
+ *
+ * The P2P types are for MMIO only and require @provider so are skipped if none
+ * is provided.
+ *
+ * Returns: the mapping to return to an importer, -EOPNOTSUPP if none of
+ * @types can map the buffer or another ERR_PTR on error.
+ */
+struct dma_shared_buf *
+dma_shared_buf_map(struct device *dev, enum dma_data_direction dir,
+		   unsigned int types, struct p2pdma_provider *provider,
+		   const struct phys_vec *ranges, size_t nr_ranges,
+		   unsigned long attrs)
+{
+	if (types & DMA_SHARED_BUF_IOMMUFD)
+		return dma_shared_buf_map_iommufd(provider, ranges, nr_ranges);
+
+	if (provider) {
+		if (types & DMA_SHARED_BUF_P2P_DMA_LIST)
+			return dma_shared_buf_map_p2p_dma_list(dev, dir,
+							       provider, ranges,
+							       nr_ranges);
+		if (types & DMA_SHARED_BUF_P2P_SGT)
+			return dma_shared_buf_map_p2p_sgt(dev, dir, provider,
+							  ranges, nr_ranges);
+
+		/* MMIO is never mapped as a system memory type */
+		return ERR_PTR(-EOPNOTSUPP);
+	}
+
+	if (types & DMA_SHARED_BUF_DMA_LIST)
+		return dma_shared_buf_map_dma_list(dev, dir, ranges, nr_ranges,
+						   attrs);
+	if (types & DMA_SHARED_BUF_SGT)
+		return dma_shared_buf_map_sgt(dev, dir, ranges, nr_ranges,
+					      attrs);
+	return ERR_PTR(-EOPNOTSUPP);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map, "DMA_BUF");
+
 /**
  * dma_shared_buf_unmap - Unmap and free a mapping
  * @shared_buf: The mapping to unmap
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index de8e5646efbb..8583467a0825 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -117,6 +117,11 @@ dma_shared_buf_map_p2p_sgt(struct device *dev, enum dma_data_direction dir,
 struct dma_shared_buf *
 dma_shared_buf_map_iommufd(struct p2pdma_provider *provider,
 			   const struct phys_vec *ranges, size_t nr_ranges);
+struct dma_shared_buf *
+dma_shared_buf_map(struct device *dev, enum dma_data_direction dir,
+		   unsigned int types, struct p2pdma_provider *provider,
+		   const struct phys_vec *ranges, size_t nr_ranges,
+		   unsigned long attrs);
 void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf,
 			  bool skip_cpu_sync);
 struct phys_vec *dma_shared_buf_ranges_from_pages(struct page **pages,

-- 
2.54.0

