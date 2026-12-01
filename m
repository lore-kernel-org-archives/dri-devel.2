Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D8E606A6B6
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=drzpjm6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A91FA10F086;
	Tue,  1 Dec 2026 07:08:08 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010036.outbound.protection.outlook.com
 [40.93.198.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D84910E009;
 Tue,  1 Dec 2026 07:08:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AvTrLGZVsYNe5BdPKONVGXrnPx6E3/B3PkewlKp+nOrrhFbRPR6lF7AG+RlRVU6oILYNtV7S30+1QfLBowSeql6Vw9F2N/RrmpPC9czHw0gAQ0OheRHcO+ksEvUfPAd+baVRbY/UI2XGI3dQbkJ0abAeTodUa5KQReIXUqs6IRFdytkVE3L9KwYHw3ALYbcMxFvuC7FH3hLdD3m8aOpCZbdjsAbmGtezW7XBuwsXoZsyufwaG/qTAYHQ1fFG0jFff/Zcd/TDjk8e5qqpiafo/MSrerDu+iUKwWI07nkY5w7J4z70yXa9D4KBO9xlf88zEdZ0I9Kpj9y7E1UWZPmRIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QJd6+XaToNLQ7N/BxbEqEIom1sWo084NoWM1Y/PHJbU=;
 b=ugSWRol+SsAQ2a7r4QGmqbIL/30Oz7g2tNrGb6kj2FSw7x41MwhPdbV1KvEpcfyp9EUFeDk3WDtLbFUW8e5OZvgDFHND3bpijz+L6DByuyXTQhB2N9DSQVoSVRpyLJ/UBg9L/Cgv0jnVpXUJMtLabJvow9SV3DYcGu1mhRvFF4AC8ub0ioxVysP5XZsdjHugTIdOJGglk6qPu6AVXTVn1sv3IYjpVbukwinF2+c2pdCLJydsuGTBOIJeyS+cDY9sBaW4wlxjsglsS6yvUuyva/+ozFGGnaJDz1tqj3vMxWnWrfgxv3yAHWABOXx+82UYS0wJBvCTUJEW3n19g8FmVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QJd6+XaToNLQ7N/BxbEqEIom1sWo084NoWM1Y/PHJbU=;
 b=drzpjm6yFQhE026nTfAbuk9rI7wDA9+R80bAx7FUXkdstjujNGH2+AnutBTPxDo/ek3y00JhEQrlL/Nyvi8aVS3DBTdox6h+tYFqoDNp9t9MxNcYyYqTjamTxzsINlGAogIjPB41LRRtle5c2yOTaGccM5QTkBqrWDU6pNA8U45OQI+qnnZfr16NV/GxKjA1b8dVegQk7otf/quWSf50aUGspWWlWB8BQwZ6G9FBwjUixHqqNA4zNYRefF5RQoHsJpt47q6zVeU9aybrFbdxWqiqdqLuUQQobPVlnChSgkOc7tLd+CznsamxxPs+HLtbaj8f4x49xehKjMeJ4wD66Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:53 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:53 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:26 +1100
Subject: [PATCH RFC 10/16] vfio/pci: Export a dma_shared_buf instead of
 mapping the buffer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-10-b672717c7fc9@nvidia.com>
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
 Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=3713;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=6l9P+or4dcbVx1rp6VLAqFBR6QhT9XWv7mhAr7AlvbQ=;
 b=1q6Q9HM1Ij4eJ1qHX9HycRw9vhijnXHlWPMwLauyAYY7glZu8D9IYI255P4DL1MzMVGMPtual
 r0bQdW0D6wiC+8ca3W1KsTPl9bka71TTBplrd2YABrVs0m1rS16XtI4
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY8P282CA0002.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:29b::9) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d7830e8-b64b-49cf-10c2-08df4f79d1bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|921020|261026135527099003|10067099003|261028144727099003|56012099006|261026121527099003|261022113327099003|261026140227099003|261026130827099003|261022075727099003|261021133027099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261022115727099003|261021135927099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: vlISVeTtPbie5twVoDSmHRyJOPK0OeFdzXCtZwih6TBvVerxFV8TxoN4yIulC+Yg3ExansF2TT2g2R/B1JUNMckVBxQGEmUdbNxB6dxigvk0QiP3sFTGsazQm3SabIgzRC3DGqrV+btfKSeKhBqyWL7YuNQeEjXK6PZfxwzA7O2wBi4Kb9nMNG1Mw4Bmu1q56dAtbc8xaCpTfneh6NNZ+wq6GPqFpyJyRIpMfXIPRCkM6224yxIc2Ycrd7mloxqJj0pSTEPpDHaUQ2mxxobW1EBo3IJWiBf8bXKjc63XyQR00er/Q7MLz+ir7qEkM+f9ejQf2Qekvjem2OrKe3hbrD+1eoZcyiNhsoot2XEIbZKl33j/lETCtKcABjjrW9cPgknMPa5nt+X867cnZKOmokRZSYSvdlktXe1xKZo8od3iWA2pqsbtox1w0mxtVYORKfBjEUOqJp+5zlxOjDByG9mXd0ArdfZdqqGm5VqXj0S0K9PAvbLItuZpC6lVkq/yruRnBk+iMEhDnbvgM0WHCJ9uNSVPbLEbHNHp/AhmwyT02XEXCYNhG6zvSrWe+vx+KOcLlTC7sPE3xpYkJZ92zriiGRTsycQac6DFInU2dw77qlj9sGemS+p8e7q2Za0hPPYIVBT5hjxNAcA3KRriklnQm6hb6VT0P8OG04vQMd5CLmYk/om6gXVuEsSZcg7a/Pu12N3NV+R6tRjxye2KHA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(261026135527099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261022113327099003)(261026140227099003)(261026130827099003)(261022075727099003)(261021133027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022115727099003)(261021135927099003)(261021130227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUhUSmRTZ05udWdTOTU0cUgzOWg5ZUU0MTVBQ1hqYWlUR0N1S21Fbjc4Sm1l?=
 =?utf-8?B?OS9hRVE4TkpVU3phYlliencrdVJoN3U4dXJLZW9nMVZ1eERQVU5LWXBNVVFQ?=
 =?utf-8?B?aTl4emdHSGllOTNlTzRmbUI5dUp5czRYUEZBVkpsV3dxZWRsZmljbTlnT2FH?=
 =?utf-8?B?SmdGUXFuR0xHaHloZkVlY3hyVWx6dGEzT2owSGF1VGdrS1Y0cTNSNWU4TWxZ?=
 =?utf-8?B?Slp6NlRPaGJNZllvYkwwdXhlSW9mdnRNREpra3pBUHZEcCtKb0dkMUN4SW82?=
 =?utf-8?B?a1ovN2x2T2M0bE5malRrY1o4c1lBVjlqZVBNMVVzRTQ3bXRDWXkwZ1NzcExz?=
 =?utf-8?B?aFpPZE9MdzBEQ21uWjY1UmdzaWdtb0lxL0FhTTQ1cUlqaWl5N0Y2Mjd2TjVF?=
 =?utf-8?B?RnhUQWgwRjVQTm9KemZ6eUtEbnQ5dnVKaURVZU4yNkZnbko2dDBlS2dDZ040?=
 =?utf-8?B?NytaWE5WY2J4VlprWEVnWDUwQ0Y3N3B6MTVtTFZNakd0M0dNSUp4eGlZVmJr?=
 =?utf-8?B?b21LWVFrVGF4cTU1b2pkYktRVGxVN2R2SGhnZTJrNUFUU0ExUFllU1ZKUFVM?=
 =?utf-8?B?NlF0YzNTMWJnYm1abTgwMFZSRmhycTlTUklOaHNlUUxVb2VxTE10VkZJazds?=
 =?utf-8?B?ZFJVQ2F1ekYzb2hyeGlxMlI5QS9VT3pEVWJIRUlpWHRpeTRvMnphM21xUG9s?=
 =?utf-8?B?SmdHWEs0TjJhcDBZMmxvQ3NxS0JIbmI0NktMWC9tK2hyVjBicHNWaW5KY1Nr?=
 =?utf-8?B?VWNheXAvSDIxVGp4WXY2S0tkcU4xejRpNnQ2WVNwcWhYWkNjVlNVMnpRTFh6?=
 =?utf-8?B?c3g1eEJrV2xZTUdKTDlZM3dtellKZWVxRm5yZlFELzA5ajZnY0J0Mm5kQmRx?=
 =?utf-8?B?b3pvNkJ2UmlnWmtIWWFwaittcktBZWUzNnBZbGpvZnpTdHE2UVMvYW9XdUkv?=
 =?utf-8?B?SWVodFVpa0pNUG9OL1d0b2tUM2czMkpwb2l3SStwSWJ2Y1Z3ZzhiQWJmNDVw?=
 =?utf-8?B?RGROelpPTEwvMXllRVYyVWZWdVFsbDZwOEEwcWpHWkdRWElmWlRDeWxVdEdV?=
 =?utf-8?B?MTQwYmpFY083MUZBR0EwSmFuSmdqc3lMb1BVdFJ6cUVyYzh5Nmd5VmVVcXE2?=
 =?utf-8?B?a3pSdHRSQXFLZmVVamxScTBoSXVSMy8vcS8yL2tLUGt1bGNBK2NKQkR0K1Zz?=
 =?utf-8?B?QmppVHUreWV4Zm1LYnlUVzNLb0ZhNnJmMTJZcSt1eGNVWjc3dGl5QmJjU2hD?=
 =?utf-8?B?TTdSNllqemorSU9VZkVYT1h1V2UxdFpQRzRTWlpmd1lRZ25rbCtBV0lJcmY5?=
 =?utf-8?B?NTBBb3czVm1OWmVIWDRQNzkwcmd2SHY5MFc1cFUzRDlwM1BwTjlWNUVMQ2Ur?=
 =?utf-8?B?UVl1SnJKdXFYeTdLaFJodGtWRnFMRERJeHJzdklpWjlURVloSHBqV0xFRWl4?=
 =?utf-8?B?eUJIRWJ4UDNlSEFRUE5KN3hZbkEvdnU3bEtTakRXaDYxdU40MThIVGdER3Nh?=
 =?utf-8?B?ZGI3d08yM3lMb1E1Vy9YZ1VTRHRDUEpDSnMweDl0Ly83eFUvVWg5TlZFdGJw?=
 =?utf-8?B?NDdkL2ZmWTFxNWNjaFNQeEZpcnc1MnV1aFAvSkFoY1FzT0c3M00wbkE3Q1Ny?=
 =?utf-8?B?STYzL2ZPMVdrQ1RFaVhZYk92QkVINHl3b0hPK1VaenZ2UEtveXFnYlJGZzFv?=
 =?utf-8?B?ZWU4eEFRaW1hRURTZzFVVURYZkwxSmIzRXJNQld1dm0xNDVVTEVUTXJ5c0Nl?=
 =?utf-8?B?b040VVJrMkpaK212VTZVa1JBZnNTWlloNUM5azNvNis2dHlhdER0Wm5CREhD?=
 =?utf-8?B?MERya1k2Y2xwY3Q0SkxFWnRSeHZzZC8yNXExbmJRaDArTkxURHh2NVlhTVBL?=
 =?utf-8?B?aXJHL3RHdEdFTkg2bXFJdXY1aCtVdCs0eUc1RzdTbTMyclJHN1FpazdXakFo?=
 =?utf-8?B?MzJVVFZ1Q2RhZ25URFdEMmx0QlZTcGU0SlFiMHY3WG1TMkZaU000dEIzSGFn?=
 =?utf-8?B?L0F4QmdGOXVFOU9aQkRpVVZPc0pkdTJ3NWdIWUZXMGg1QkwvRTlKOHVwd3lR?=
 =?utf-8?B?eU9RUm5iS05zeWxqcjZTck4wQ3lqRDRNMjBab0VBUGN5elNWeUt3U2xhaWp1?=
 =?utf-8?B?QzYyamo4ZGh3cFhBVVVDL2tYNGZaaUVOUlRuVjlQYlBiUnZseWV3aXU3Y0xR?=
 =?utf-8?B?UkJtTVlyZ2Y2eUlmamdma1lQNVV6akFRTmtUdktrSFlwSjRUUyt1aXluTmx1?=
 =?utf-8?B?WDdIQktmUmdLb3l1dzdqNWVDbmovaEJyc2N3OVZNVTE5SFZpTkpETlphWWts?=
 =?utf-8?B?N1NxclNKbDVoTmJpdmpsZ1hqblpFNmRMVlo5YUZ3cC9iN1hlTXR0dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d7830e8-b64b-49cf-10c2-08df4f79d1bb
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:53.8914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O+wnKVZ482dWHPV6mYInZtt7DDtJMJShsXcyK9yNGtn4T3Bn8cR8s9YRms+AL6MRRjKWAdwR9A/DAB+g2sKILw==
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

Hand out the BAR's ranges through map_dma_shared_buf() and
unmap_dma_shared_buf() and leave the DMA mapping to the core. The SGT
importers of this buffer get their sg_table from the core, which maps
the same provider and ranges this driver passed to
dma_buf_phys_vec_to_sgt(), and are refused while revoked because
map_dma_shared_buf() is; map_dma_shared_buf() holds the kref for the
life of the dma_shared_buf as the SGT map did for the life of the table.
Nothing changes for RDMA, nvme or the network importers. Attach keeps
refusing importers without allow_peer2peer: this memory is always MMIO,
and failing at attach beats failing at map.

The private iommufd interface stays until iommufd is switched over to
dma_buf_iommu_map().

Co-developed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_dmabuf.c | 39 +++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index c16f460c01d6..667a31efa922 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (c) 2025, NVIDIA CORPORATION & AFFILIATES.
  */
-#include <linux/dma-buf-mapping.h>
+#include <linux/dma-buf.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/dma-resv.h>
 
@@ -47,37 +47,42 @@ static void vfio_pci_dma_buf_done(struct kref *kref)
 	complete(&priv->comp);
 }
 
-static struct sg_table *
-vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment,
-		     enum dma_data_direction dir)
+static struct dma_shared_buf *
+vfio_pci_dma_buf_map_dma_shared_buf(struct dma_buf_attachment *attachment)
 {
 	struct vfio_pci_dma_buf *priv = attachment->dmabuf->priv;
-	struct sg_table *ret;
+	struct dma_shared_buf *shared_buf;
 
 	dma_resv_assert_held(priv->dmabuf->resv);
 
 	if (priv->revoked)
 		return ERR_PTR(-ENODEV);
 
-	ret = dma_buf_phys_vec_to_sgt(attachment, priv->provider,
-				      priv->phys_vec, priv->nr_ranges,
-				      priv->size, dir);
-	if (IS_ERR(ret))
-		return ret;
+	shared_buf = kvmalloc(struct_size(shared_buf, ranges, priv->nr_ranges),
+			      GFP_KERNEL);
+	if (!shared_buf)
+		return ERR_PTR(-ENOMEM);
+
+	shared_buf->provider = priv->provider;
+	shared_buf->attrs = 0;
+	shared_buf->size = priv->size;
+	shared_buf->nr_ranges = priv->nr_ranges;
+	memcpy(shared_buf->ranges, priv->phys_vec,
+	       sizeof(shared_buf->ranges[0]) * priv->nr_ranges);
 
 	kref_get(&priv->kref);
-	return ret;
+	return shared_buf;
 }
 
-static void vfio_pci_dma_buf_unmap(struct dma_buf_attachment *attachment,
-				   struct sg_table *sgt,
-				   enum dma_data_direction dir)
+static void
+vfio_pci_dma_buf_unmap_dma_shared_buf(struct dma_buf_attachment *attachment,
+				      struct dma_shared_buf *shared_buf)
 {
 	struct vfio_pci_dma_buf *priv = attachment->dmabuf->priv;
 
 	dma_resv_assert_held(priv->dmabuf->resv);
 
-	dma_buf_free_sgt(attachment, sgt, dir);
+	kvfree(shared_buf);
 	kref_put(&priv->kref, vfio_pci_dma_buf_done);
 }
 
@@ -101,8 +106,8 @@ static void vfio_pci_dma_buf_release(struct dma_buf *dmabuf)
 
 static const struct dma_buf_ops vfio_pci_dmabuf_ops = {
 	.attach = vfio_pci_dma_buf_attach,
-	.map_dma_buf = vfio_pci_dma_buf_map,
-	.unmap_dma_buf = vfio_pci_dma_buf_unmap,
+	.map_dma_shared_buf = vfio_pci_dma_buf_map_dma_shared_buf,
+	.unmap_dma_shared_buf = vfio_pci_dma_buf_unmap_dma_shared_buf,
 	.release = vfio_pci_dma_buf_release,
 };
 

-- 
2.54.0

