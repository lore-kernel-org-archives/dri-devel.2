Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9601B606A69B
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ThIzr/Dg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EFC010F048;
	Tue,  1 Dec 2026 07:07:33 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011001.outbound.protection.outlook.com [52.101.52.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE83310EF0A;
 Tue,  1 Dec 2026 07:07:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=njxkjoI62HeHi/YwMX9IvVYjgcwmN0mOewn99ydKrvbyU5pMtOuum43jcLtoSzYnYapvX14D/HuWyoiDfDSUxDzm+UM70/VcU00QUsuOkpSwrbJ+7wu5mxW3mLFwaisZdruAhspLRKXx410yFD/B1JQX7KMcPe91P4tqab8shjrVgW08nM0YRtpDJm3tQlSc46Cn9QUXxMij7FuQe6+XX2FBvlMJs85w2HIZsxhM0D7h2I3rhu4ArLggXTs2nb0wxD6vPfxIbm9Z4/k9NqJ8MLKRhhvMn3VUX99hSS4UoRbyJtNWOSXbX6HP2+Pxj5XUKfG0h8vpJxAPbRecdupz7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UGP4TeSwl7yjolncFTfVGCIsOqv6BNZGMH+VFwag1+A=;
 b=thwPRtGBe9aTvMhkV//AQna7uKeZf+Szzanx67hmErAGqSGLPCcxGFNp6AiAW+zNnssx336ecd8EvZ2mevuSVNFY4HbruwQjyTKkaGjo89/2ubUiIJe19/Vcz7/tYoLX5FnOdZCWOEHKPxsK+Y5gi516qyTSsyK4ocXVXPqppTn5oqxf/BtBsL/xh0PVG6j13oCA/O+yRdFeSysa8WIvXa//55e6HOECJ/I1sxTMvsTqrXsCuKd2wtqtWVdflbGPxx1hi02QJo3EpT/8jXRE3Yd3QRm8kB9g+Aqn6mMq2KochBsqKTitrhBvZeELLy4hYiPZ2+SIb+twhNKJbmi/TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UGP4TeSwl7yjolncFTfVGCIsOqv6BNZGMH+VFwag1+A=;
 b=ThIzr/DgF0bnGBCiOEAvaDOEc5BrHRafKR7LKLlFjYtTfMBvQVxdBzDIqWzrVPnbH2C7UNArzGvxW7CVfOPOABF8Kr7NudW4Sya+gepZsOy2lZBhpo1ViROJze/0xm2HdKchNfuhXtaspIjkMzPxmAKnte0aLruwTtojWIfjo4PAr4PDT7bGQyHHtl2f4Xew5q0ZZRFbREjZBElZjdzUtshXIrz1Z99qyfj+WtkfGZla0wj2L3RCJ9Cpc5vqWaEcd6DxcsuzqDuromiP+C9iMi6e/O6rsRROKr/QOXRxt8/ZZ0tQb02Gfp1rjilT2UlRLgko0QGECofKBFGwhCNgGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:20 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:20 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:20 +1100
Subject: [PATCH RFC 04/16] dma-shared-buf: Add dma_addr_list_to_sgt()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-4-b672717c7fc9@nvidia.com>
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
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
 Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=5063;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=+uOKyz/a+c5muayK3Sf6xVUCAFQ8MNNaIxJKO5qp8b8=;
 b=sXBgZLFs2deCMvzlU2LQQ5/D7pS3Yo1VdNh5bjC65f6EtgkJtfj7lRU4muiOjsg3eyu0CBU9w
 ONQn/pPkBrvAXIwRUAw0T1U3glkpCRSxT+RLB5Rv1KyGoBuOYR2WkvB
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0099.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:204::8) To DS4PR12MB634945.namprd12.prod.outlook.com
 (2603:10b6:8:514::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: 501e373c-f204-456a-bdf1-08df4f79bd66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: qd3ayKISkj0Bz1c+hW8oy4gQ9jPtZfzyZF9/VE53Jx235kFbByKxtz9O8USS8E5RjRVBF9VdIK5N+7aEGJeamIrAt863rvhPpEYKfq+Gx+TFXzD24Fcul0rSgi8bwaWaafqWoiAbc+0OivGlhtj9iiRK5o4icONKiwG0Ft4F4QoCXGTW+6vUOtc+y3wFDfp7UeaAqf3PgkslpUGbjWDIyDZkTRvAj1ENjRR6T16AzEtkwoPMa9FJiVdFjxrHZoCEUklBd+q9hJDjxH/cDKxf7IKPH8AMJXgG94o8i7zDe9MHOKyZocHjqzQW1bajm1v4L3k1paIZoGPmDTtqPYufVQSakMCJLRBRNocR1xVVahdqcMzneZZMj/85CE9auMfU4CPwgGSfBmjB9UE3bPFj6rkclzVhXor/keFJlzFLqazULpI0/zrCCysNxh3PSoSogNotjK1+OMLkrU7y7Ul6ZemdbI3eoom9fHVyzYZPNjX4D+KyrlLDtsisiHX/FDYsA7R7di16lJBaDH2bCJbVa2HbZ84/JYaVNeYKANSIUzTiNagcWpeXC917BTqV1R3/Ogt1F4NzWhDAGuv46kpZY6R4aIsv7mcuPwVkkLar7sqsObnwYNJ6kCxCp1YLUG/Gv0BSq9kw2X15psLd+O9d5Nwvbd8CO1i8CDDh54ri2KaHebxk5xLvx7XxgXkWwt1XbuJG2F84LMC4zxNy860DSQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmsvYUV5bWRJcldnY0c1SkN1eGl6QWZ5QXZHSHJyanhoT0wwMmV1R3owcVN0?=
 =?utf-8?B?TXJjMlljUGdOZTgyVGdhdFU1L2xtdzlySys2ZWZuUUp2QlNiU09XOGFpUVk3?=
 =?utf-8?B?NlpqYmY0SWZobDZodXlLdU9QN2g3aThsWStQbUFkMUJnZWVDVFZXWm13Y3FO?=
 =?utf-8?B?V2lYbXpLemhRb1hBU0hMTmYySndGZ0p6S254QWZGNEN1R3hOUk1kdXVvMXd0?=
 =?utf-8?B?NGZHb3BaM0hZOEJ1bkJsaWJuaVpNeEFrZ2wvdWNQeFVxQVQrRTNFT2FmWDUz?=
 =?utf-8?B?U0N4VlZzOEVkMTFOQWR4d1d0NEFRdzFQeUxFWE0wd1pOZW9qRWZmSzZYdFdF?=
 =?utf-8?B?NTdTbEE5MFdoR2piY3liVFpNQjNmVDB2a3lxOW9SOGJ3aWxNckpZZWlrNmpS?=
 =?utf-8?B?c01RRENZWHR6Qm0yQlNZb3BJei9CWG5sT1NOcXVSbXJDcUVzV2JjOEdwRlRL?=
 =?utf-8?B?eDE0TVA3RnVQRkFiY3JMYnpNMmRzT2tYdlFHaHl2UDNEcmE3WTdpNG1oRTA1?=
 =?utf-8?B?UGxXUkE5cGFhRnkxZHVWc0VzbEd1QkJua2lMUDFwR0xqamJaMlJuOExRbzZZ?=
 =?utf-8?B?Qzd3ZnVJakttRHE2c0lYN0M5QmRPMFhoQTB1aEpUVzduM0VPcDhFbC9mbHM2?=
 =?utf-8?B?Y0d0d3lpYllQai9CNzU1aUdGeGFaR2lLa1NpVUVOQy9SR0xoalJwcS9CazNk?=
 =?utf-8?B?QWVwR0lCTnRmTW95NnE1MzNvU2M2eTAvRXpWdmFuT2E0QWovRDFuQ1VHd3FL?=
 =?utf-8?B?a3BMSTgwL20xU1NkUVpZY2dUeENsaUt1UmZUa0R6dEtDNG5KMjBHZXd4YU5F?=
 =?utf-8?B?M3p5UnJjNzUxbGFvV2RaTkJUN2tSaGpTa1lGR1d3OHZBdnZNdEkzRzlrZjRt?=
 =?utf-8?B?M0x6QlQ2bzFxaHFnYjR4R0UyTkxBV0dBL0hjRWFmRzFYSUFyZDlnYytCNTAy?=
 =?utf-8?B?ZklERHVvTXE1UmJ0cnRQUkxKM2thTUtjSlBlS0lOaUdMZE12VURjMUlrck8r?=
 =?utf-8?B?eHIzdjhzeTBqd3QzaHJKdUJPYWY2U0dLZk9nN0RIL0NWY2xKTWF6blJnUlAw?=
 =?utf-8?B?NjRpSlZpeEdGZi9xMjExQ2JFcVM4MUkyL3hFT1MvUXlkbURpTUZMNEh5T2p5?=
 =?utf-8?B?Q3Z0S25nOW5aeE13SThmS25zYkI2bUVTZW80d0NJa0N0VTZZaG1oUnY0WGJq?=
 =?utf-8?B?bVJ4dHppUlp2RGNRWDVPa2F3dkNWb1BhOWVDMGNvbkNYaDZzVmdqazcweVY3?=
 =?utf-8?B?SXkvRmZ2T0ZSQUY0TTRaS3p3YnFxS01vRWRmelZhcThrd2FPcENBRHU2eEJJ?=
 =?utf-8?B?YzFsWnJ1WmZ3SVpvdElycG9DY1VtcFFzK3pDeGlMQnoxWlpyQ2Rod0NJS3d0?=
 =?utf-8?B?UjJQVk00ajU5YmlKa2VXOG1JcE5uankrTHdUQ2hXeGxuWFo4MzRWOG9tMkY5?=
 =?utf-8?B?UzNmakR2WXVJZGVTMnRQZmMwdDBPNEltQUFNUUgrY1lXV2VSRWtYV3VXejVV?=
 =?utf-8?B?WThMcThqVWszdGtvTG5MeGQrNTJIbFBNbU9FeXNqRnMzamVRaFFXWXhaSE52?=
 =?utf-8?B?VzVvYStDK3M5RVF6RlUrUG9yRWloRlB2NFZPMTFPdVZmRytycnoyODVDZ3Fq?=
 =?utf-8?B?bUduVXpPLzNqOWl5cWhWczZmZStRSEhJRlZkb3FUcWZTQ0hKTEVob09MTzNJ?=
 =?utf-8?B?a3MrNlhrQ3NDUkZNNDQvNElEVmdEOFRnR29WeEtOZ1g4SGlkMmF3Ti9xZFEx?=
 =?utf-8?B?NkhxaGdzcXBZMEcwejNwMlZ1NXlQRWE3STEwMFpqSzI2ZEhuNE9FQitBNDQv?=
 =?utf-8?B?blkyelF6OVkxL1FLUkVHZFAwamFrMmJCNVhhMit3KzJ4VVE1TkVoUVczcmtx?=
 =?utf-8?B?YktrSU1IVnJrd2ZJYllmVTZFdDVNclVnbUNxd2dXdmxHbTF2bjhHR0Yzb0JJ?=
 =?utf-8?B?MDh1QzhoQnhoSEMybEtzbjFVdFlXTUJCODNmMU8vaFZvbmVhaXBseGtaUEp3?=
 =?utf-8?B?Vy8wc09vYVNqaUgrUHpxejM0VURRWGRyVGwxa1E3WThrTVJBNjhoK2UxTU01?=
 =?utf-8?B?TDlSVGRObkZBNFIxTDV6OXh6MEM5RmJ3L3ZSOWdBOWFXMzZXVHdVQVVKMTZa?=
 =?utf-8?B?WFQ2Z2laMi9CbjZrMnNRVFVZTktKWHQxaDRGb092c1dSSmlMSk1ma3drcllV?=
 =?utf-8?B?T2NFaDFDV0toUVhvUDFXVlBrSDl5N1VSWC9kUHBDajlUOFo4THd5VThNVGlV?=
 =?utf-8?B?OG1BUmQ4cGRRZDAvWXJNWHFPUE1XaEZiYVg4VFR5dXdreUVzWVpsWVhNbHhz?=
 =?utf-8?B?VXlTNkFGVjV3MHhCZkZSd0VjaTVoN2pYTllPOEgrWkhhS3VOLzNNdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 501e373c-f204-456a-bdf1-08df4f79bd66
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB634945.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:20.2898 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VWzG4QeljZ6gMybK/u76MGjoexG7DS+iiUb/1IIJQ5+C2lq+jLxmWj9rufBVR3rDafD+VZpEC4B/KgSesMZ+TA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dma_shared_buf_map() returns the DMA addresses a dma_shared_buf was
mapped to as a struct dma_addr_list. However existing DMA-buf importers
expect an sg_table from dma_buf_map_sgt(), so the core has to be able to
present the addresses as one.

Add dma_addr_list_to_sgt() to build an sg_table over a struct
dma_addr_list and dma_addr_list_free_sgt() to free it. The table carries
DMA addresses only. It has no CPU side, so nothing handed the table can
reach a struct page, and orig_nents is zero so that this can be
detected, the same as the tables dma_buf_phys_vec_to_sgt() builds today.

The table is only a view of the mapping. The addresses stay mapped until
dma_shared_buf_unmap() is called, which must not happen while the
table is in use.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf.c | 86 ++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  4 ++
 2 files changed, 90 insertions(+)

diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index d5d179b771f2..c346d4c05de8 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -4,9 +4,11 @@
  * be mapped for whichever device needs to access it.
  */
 #include <linux/dma-shared-buf.h>
+#include <linux/align.h>
 #include <linux/iommu.h>
 #include <linux/overflow.h>
 #include <linux/pci-p2pdma.h>
+#include <linux/scatterlist.h>
 #include <linux/slab.h>
 
 /**
@@ -207,3 +209,87 @@ int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
 		iommu_unmap(domain, start_iova, iova - start_iova);
 	return ret;
 }
+
+#define MAX_SG_ENT_SZ ALIGN_DOWN(UINT_MAX, PAGE_SIZE)
+
+static struct scatterlist *fill_sg_entry(struct scatterlist *sgl, size_t length,
+					 dma_addr_t addr)
+{
+	size_t len;
+
+	while (length) {
+		len = min(length, MAX_SG_ENT_SZ);
+		length -= len;
+		/*
+		 * The scatterlist has no CPU list, only the DMA list. Always
+		 * set the page related values to NULL to ensure nothing
+		 * handed the table can use them. The phys_addr based DMA API
+		 * does not require the CPU list for mapping or unmapping.
+		 */
+		sg_set_page(sgl, NULL, 0, 0);
+		sg_dma_address(sgl) = addr;
+		sg_dma_len(sgl) = len;
+		addr += len;
+		/* Unconditionally advance. On last segment, this becomes NULL */
+		sgl = sg_next(sgl);
+	}
+
+	return sgl;
+}
+
+/**
+ * dma_addr_list_to_sgt - Build an sg_table over the DMA addresses of a mapped
+ *                        dma_shared_buf
+ * @sgt: The table to build
+ * @addrs: The DMA addresses dma_shared_buf_map() returned
+ *
+ * For a caller which has to present the mapping as an sg_table. The table
+ * carries the DMA side only. The CPU side is left empty so that nothing handed
+ * the table can reach a struct page. The table does not own the mapping:
+ * @addrs must stay mapped while the table is in use and is still released with
+ * dma_shared_buf_unmap().
+ *
+ * Returns: 0 on success, in which case the table is freed with
+ * dma_addr_list_free_sgt(), or a negative error value.
+ */
+int dma_addr_list_to_sgt(struct sg_table *sgt,
+			 const struct dma_addr_list *addrs)
+{
+	struct scatterlist *sgl;
+	unsigned int nents = 0;
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < addrs->nr_ranges; i++) {
+		unsigned int added = DIV_ROUND_UP(addrs->ranges[i].len,
+						  MAX_SG_ENT_SZ);
+
+		if (check_add_overflow(nents, added, &nents))
+			return -E2BIG;
+	}
+
+	ret = sg_alloc_table(sgt, nents, GFP_KERNEL | __GFP_ZERO);
+	if (ret)
+		return ret;
+
+	sgl = sgt->sgl;
+	for (i = 0; i < addrs->nr_ranges; i++)
+		sgl = fill_sg_entry(sgl, addrs->ranges[i].len,
+				    addrs->ranges[i].addr);
+	/* fill_sg_entry() hands back NULL once the last entry is filled */
+	WARN_ON_ONCE(sgl);
+
+	sgt->orig_nents = 0;
+	return 0;
+}
+
+/**
+ * dma_addr_list_free_sgt - Free a table built by dma_addr_list_to_sgt()
+ * @sgt: The table
+ */
+void dma_addr_list_free_sgt(struct sg_table *sgt)
+{
+	/* sg_free_table() frees nothing for orig_nents == 0, so restore it */
+	sgt->orig_nents = sgt->nents;
+	sg_free_table(sgt);
+}
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index 2a3f6297d23f..62e614b50771 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -11,6 +11,7 @@
 
 struct iommu_domain;
 struct p2pdma_provider;
+struct sg_table;
 
 /**
  * struct dma_shared_buf - Memory to be DMA mapped, as described by its owner
@@ -77,5 +78,8 @@ void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
 int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
 			     struct iommu_domain *domain, unsigned long iova,
 			     size_t offset, size_t size, int prot, gfp_t gfp);
+int dma_addr_list_to_sgt(struct sg_table *sgt,
+			 const struct dma_addr_list *addrs);
+void dma_addr_list_free_sgt(struct sg_table *sgt);
 
 #endif /* _LINUX_DMA_SHARED_BUF_H */

-- 
2.54.0

