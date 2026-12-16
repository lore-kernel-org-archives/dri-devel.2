Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35076606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nHY77E95
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 584F210FF44;
	Wed, 16 Dec 2026 02:29:58 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCD1410F7EB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j66GdfU9zlxjl2sl6/Vq51V7HHzAf1XOHA4uyAZTzhLA9Ri35yh8UGVKAhODEd6rupw9IxwTni1cWzvTU9fXrFT2O/EBKo7CRw591fDD8TT+1k24uFvynFTgVx6SczB6ywtSnCOTCRr+pBpLkYHObBXorYpwlJe1n8uN3vZFOmgnWznWzk5SkNFJT+6HVStdrMEw7++ElbdBcV1E61Z5H2M5wSWO/AIvlosRrgUjwKCu3RQo/vr3xt0QykkF+vYoxNTkkvKY6gsV+vqKY9Lj9MOPC0XW5s20arineWN4Md1/CRC5QXhPzftnvu1JyQb+s2jIO7xVtaVr1vDiWRYmVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jWQZ1QAZfvNRoQwOwvM8MJ4/lPgFfco0giXPvSPNx0A=;
 b=FbOxfp9weUeT9hhC8Qkh1Qc73yzme1UwjGgW2MCAxk1y5sjG4r5mBYmwjxcAkL+4OEL0BzD4XvIgFiXPJ7f5f6vprlUducWmnNDZRy02RTqld1igMArXg+C4RU+ZK3OAue66U5hyP6lfr6bTAh4ASRPiJz6KDEEyGvx6NWGVCcZnR92j950fdleaqku5hYkQvZFnNP2m/PpSVlSgLJ8Xko3bXxcc988MVgDIaV4IQerADZOTSSCY69YVZQnFlFsfXNqaGwFVqlhh3mSRHnQMQHF7x1MSvzv7AMHb52/XiJ91Br4Gt/h2gPc5tgK0HMMCa/k55OFhTBKYVVQPkslufQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jWQZ1QAZfvNRoQwOwvM8MJ4/lPgFfco0giXPvSPNx0A=;
 b=nHY77E95fhG892aptofqmhrIaV7ujYQRGEmThawrBf560BmCOxzTXEw/SxkJRvdupiVYIIh0gs1SuX0gCHaMiAoyx6pE/4X0sF2U/a9PBTAKXyVOrNpIHHjX4KIPUE9FzoeEB11jYFpLl1ZXDeC5884UN3ptE8A80AheFgFAIqr5cAfMpLbav7wvwMjIbsMTtc9/jNgMc+1DnHkqMJLKr+9YAdnqs34F8ZFES5ID0+XxOuJcVqMQE0cpFJhEfOp09tSXqxO2xTyCJqTSxJCxthaGOF9iLlx18CPjF1RHEnhFAbQvoX6wfzTmgSPs5C+qJem7WS3L4cmyBXGYRJ6KPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:25 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:25 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:49 +0900
Subject: [PATCH v3 14/18] gpu: nova-core: firmware: add r000 GSP bindings
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-14-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY6P286CA0008.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f6c3071-11a9-41ca-7241-08df5b1c66e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|5023799004|11063799006|6133799003|3023799007|921020|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261022115727099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7kGnvT9KQUYKUFlhDjibz+FM7JYxWBzI6eL0nDeAwRcAqgEJOL4BLnDFmAtdbJ1ljFShduOxAr1Gy9TZGY8T4FKfSfv81h53uQhVIxrtqwJZosTF9eIWjtqL6geJUkJlMD8uJsvNnMotIFnyV0uQo+t671JqrtKa7iezvUKJFWVMD//J/5NtwXvH3Ep5XtLgQNrsIDg2twXmtV6gkYleNLZMeQaC5h72vL1+JHPO5mWeNYx/UNX+zfnpMt9K6HVpPbKwb5X4kSeNFpag6BOPjz6RA0hJBswAACk7zkZ5fTqBCkdu8Z+ar2xo2HLxurU+s7Ql9jnqr82K+A/yNOQvrRyFngg97Z6W1I9iDmFVj0J7gc19jXQ1V1xHDxSjRszkNSUAL8Cz8REA+Q64f2mOkn34hiwTMkLtQbs37Gz+ngLKnLGQzQvh4GbeM7mAjj1rRLu/LGCbq8GXyACD4AzYqPnoPu5gHGVKyZc56ilirDQJh1BGIZZE/NKBVO+0kOq//N/pha1AunW54pjLNSuBQ3nyDZd2eA4b8z18kXk6jaUKVnOYsyp6sMmdVaV2xSrt1UhDsrS65eNIYmwVhT2ij2mcq3pltnk8S01f3cy/YspKzOjO3f6hRYiV6gvu/5gVSlxK76urL+RxV1cDGIev1IRaBgYGnphVIEXATUoJk1fBvoFa1as1jcQYWEbWPOL7Vv8f5O0a6u4ZEs7IQsIS+w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(5023799004)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022115727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzFRVitwUk5Zb3FhMHg2eG5vT2Q2VklyTnlDZzVNam9NN2JIR0ppSFE2SFZF?=
 =?utf-8?B?eFNlcm4zUm9BZGRuQTN6VDJHNEttM3cxNzBVRDhKWlVpVTBOVUxNR0s2a0tw?=
 =?utf-8?B?bkgremNMelpadnMyU0NzWG1Xb2pOY2lPZ0ZWNVprUDEvVGNoMW1aUUt4dmFt?=
 =?utf-8?B?ZXpORkFDbXlVU09YQ0NTeGRpL3duUTJzZ1BMNjF1K1pYRG55WUpwSnR3K3JL?=
 =?utf-8?B?MlcySmloa01oZ3ZjOHdXR1dIWUtwTk5SRmlKbDhIMENBbUw4eUlaVUdVRjhl?=
 =?utf-8?B?c3JWbStFcXB5VTREWGFOem81OE9LcDJCbDRPOHgwYnJ2Wmppa2IwVFFzUzZm?=
 =?utf-8?B?WVA0NEloYTIvYXF4SmlxY0FWRitSdzhGemVCaC9QajF4SzE1YXR2SjlOK2cz?=
 =?utf-8?B?cTh0RUNHcDdwbHlMSFAxNlgzaGY5RXFpZVZUMGRaNHJnaHo3MXV5bllieFZR?=
 =?utf-8?B?eTdFUnFZc1JwM3k3YzlDMTU2cjU4aWxqdVZvR05TZ1VjVStLUXpGZ1hEZVpN?=
 =?utf-8?B?RWxSSFJRejVxRXRKQ2loRThmaTBUSkpEbG8ranJoYVFHTlRFcHlDeXg4VUxh?=
 =?utf-8?B?WWlweW45WEQ2NVB6bWgyU08wR1dadE5yRlJROFhmWFBEVUNLZlgwMWl0WlFp?=
 =?utf-8?B?MkdtdzJ4RVlXMXc3WnhRRU5DNHJFdkJ3SFpMNU8wMFdTQVdPWlZobXFUa1Y5?=
 =?utf-8?B?eWNXZEI3QzVuMkV3ckVBSzBVVXhqb0EzdXo2WXNWYmFsY3ZRSi9hV0JhZTg2?=
 =?utf-8?B?VlExZ3BZeGkyd244WWZ2WUt5dTQ2b0hPZDdBVVorYnZIQjNiRVlVZHEzZ1lO?=
 =?utf-8?B?UVNzZ0t4elpObnBmdzJGWWRlZ2xFa0Y0UG9HQXltYUpzYlZub1c2TjlIVGxQ?=
 =?utf-8?B?cjdmd1I4d2dFOThObnMrTURFMU9RbkNXTFV5TzF1aTNodjF2SWh6Y2FOTzQz?=
 =?utf-8?B?R29Hc3NhSkZ6TDg1WmRYNDBVb0JyaFZZb091Q1NRWnNtY3dtUXA0dUNvUnl2?=
 =?utf-8?B?eEVRc05YV01CV0ZsNWxSNGU3R0pKTFU4K0RBdUlua21IWXI4RTBja1p0WC9P?=
 =?utf-8?B?RC9EeExrM1FEdFpzR2dmS1JZSkdSWWNCUkR1dGYxZkNsTm9XWk5YdFF5SVR5?=
 =?utf-8?B?eTBTUUdIK2NkK2hEQStVZUN2bjlLODh0TGV3Rkt2Y1dSZllhUVBaY2hKeitN?=
 =?utf-8?B?UFhUUEtndkJLZnA4SHYybk5Hd2V2WTl4WmsxVGd1SXFjekNkOFZtT2wxRDdU?=
 =?utf-8?B?b3p2VFFxTkNnSTJ3dkNMMGdZaS9QZmhJMTF5NktpUDZiVHZEbmkyb24zWU1W?=
 =?utf-8?B?WEFGanJ2TFdKYUg5U1FXcW50RVF3UFBpSVkxL1ZpYWZndWNXdC9DQnRXMzhR?=
 =?utf-8?B?UmtoMy93ZjlrdERRU3B0N1lmT0JpeVVNZE5IKzF1QzBsdjhkcnJtcklOSlFs?=
 =?utf-8?B?OWtHYVdSeWYxRFpIclpNNDd0UjNyQjVzNG42U3dSUyt1d3ZDWXo5anZROUxJ?=
 =?utf-8?B?ckNwZndxRmprTTllL09GWC9ZaEtFR0g3L1hkVHMrQXczWnd4NkFBRkcrOHpu?=
 =?utf-8?B?S3I5dDQyQWR4Z3NnQ3RtTDdFSzNrMXU5T2NyWjBYUnRzRXVwTHN1NVd5TlNx?=
 =?utf-8?B?dnpSbjNqOFlRTklNckRUTHdMS2lDRjEzTEpmSVNVcitXUWk3bm15aEFHeHhx?=
 =?utf-8?B?Slg1dk80ckYzV3pVTEFhNjlHVUU0OC96dVpVOHE0QzgyRjJRSlNaUEI2WVFX?=
 =?utf-8?B?S056TDRDWjBMVWt3U1lRaWNzMFVBRWpZNmRkdFgyQTZ0YWhSbjY4UkhyelYw?=
 =?utf-8?B?UXI0Q2JodHl4bCsvZ1VPTXBxbTlXMjE5K29SS2VmZnFtclVieDIxdmgvVXFm?=
 =?utf-8?B?Z3Q1dXJuMGVqZjRxUTlHNmhrcnJabXZESGJOaHlCVFVTSFJkNE53cUNvTng1?=
 =?utf-8?B?SzA1NVNWY3dtTUgvNXZEN0FCRHltYng0ZkNaUVRPQVBSWHV6bEtteWFBcmNt?=
 =?utf-8?B?dktHbnpIRFdVM1czbG0xT0twOUxFcjN1TjZoWGE3VFlvY1ZaVUFGblZ4Qm9i?=
 =?utf-8?B?SGg1cy9oOTNqRGpkTjJPcEZ6RzNOa2RYcC9zSi9oaGl5U2xpQ1U0MjZITzg2?=
 =?utf-8?B?eUxMU01RbDdMRjBlSlV2a0dpQnU0N0tSbHNOWnZ5a2hnU1g3SkJESzRnbHZT?=
 =?utf-8?B?cWJBaEJoZmdXcWE1UENaNUhQUEpMcVlyY0VkdnlZREs5STdaMTdqSFgzcHlD?=
 =?utf-8?B?bWlVM0FtVlFoM0VmcFptYlJZV2t1OS9NTllLdGo3eUc1N2IwWnRLdFdQY0M5?=
 =?utf-8?B?Y3NXaHRCM1J6RzdIZDUrNXkwdnhFZ2FqTGEva1RyeXIwT1ZsdHhHVmFCdjZm?=
 =?utf-8?Q?Zx0PZhKMnxuGW55c44HEaaJyb/O6NsDuNuIqh8M8b+wAF?=
X-MS-Exchange-AntiSpam-MessageData-1: hZ65trGKqK4VPg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f6c3071-11a9-41ca-7241-08df5b1c66e6
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:25.5460 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ctQZron7lKN8RQfLXnnP2fHwC0fYDRwlAl18jCGL9xboYzc4KPtaux0CYTVak//4+/V/bBXspXpwLi7tR0VYQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

Add the generated r000 GSP firmware bindings required to switch the
driver from r570 to r000: heap parameters, RPC header and function/event
codes, WPR metadata, LibOS memory region arguments, msgq TX header, GSP
startup arguments and FMC boot parameters.

Nothing uses these definitions until the switch to r000.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 385 +++++++++++++++++++++++
 1 file changed, 385 insertions(+)

diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 959e397c26aa..2d25cc39b323 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -73,6 +73,23 @@ fn eq(&self, _other: &__BindgenUnionField<T>) -> bool {
     }
 }
 impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
+pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_0: u32 = 0;
+pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_3: u32 = 3;
+pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_7: u32 = 7;
+pub const NV_VGPU_MSG_SIGNATURE_VALID: u32 = 1129337430;
+pub const GSP_FW_HEAP_PARAM_OS_SIZE_LIBOS2: u32 = 0;
+pub const GSP_FW_HEAP_PARAM_OS_SIZE_LIBOS3_BAREMETAL: u32 = 23068672;
+pub const GSP_FW_HEAP_PARAM_BASE_RM_SIZE_TU10X: u32 = 8388608;
+pub const GSP_FW_HEAP_PARAM_BASE_RM_SIZE_GH100: u32 = 18874368;
+pub const GSP_FW_HEAP_PARAM_SIZE_PER_GB: u32 = 98304;
+pub const GSP_FW_HEAP_PARAM_CLIENT_ALLOC_SIZE: u32 = 100663296;
+pub const GSP_FW_HEAP_SIZE_VGPU_DEFAULT: u32 = 609222656;
+pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS2_MIN_MB: u32 = 64;
+pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS2_MAX_MB: u32 = 256;
+pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS3_BAREMETAL_MIN_MB: u32 = 88;
+pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS3_BAREMETAL_MAX_MB: u32 = 280;
+pub const GSP_FW_WPR_META_REVISION: u32 = 1;
+pub const GSP_FW_WPR_META_MAGIC: i64 = -2577556379034558285;
 pub type __u8 = ffi::c_uchar;
 pub type __u16 = ffi::c_ushort;
 pub type __u32 = ffi::c_uint;
@@ -81,6 +98,277 @@ impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub type u16_ = __u16;
 pub type u32_ = __u32;
 pub type u64_ = __u64;
+pub const NV_VGPU_MSG_FUNCTION_NOP: _bindgen_ty_2 = 0;
+pub const NV_VGPU_MSG_FUNCTION_SET_GUEST_SYSTEM_INFO: _bindgen_ty_2 = 1;
+pub const NV_VGPU_MSG_FUNCTION_ALLOC_ROOT: _bindgen_ty_2 = 2;
+pub const NV_VGPU_MSG_FUNCTION_ALLOC_DEVICE: _bindgen_ty_2 = 3;
+pub const NV_VGPU_MSG_FUNCTION_ALLOC_MEMORY: _bindgen_ty_2 = 4;
+pub const NV_VGPU_MSG_FUNCTION_ALLOC_CTX_DMA: _bindgen_ty_2 = 5;
+pub const NV_VGPU_MSG_FUNCTION_ALLOC_CHANNEL_DMA: _bindgen_ty_2 = 6;
+pub const NV_VGPU_MSG_FUNCTION_MAP_MEMORY: _bindgen_ty_2 = 7;
+pub const NV_VGPU_MSG_FUNCTION_BIND_CTX_DMA: _bindgen_ty_2 = 8;
+pub const NV_VGPU_MSG_FUNCTION_ALLOC_OBJECT: _bindgen_ty_2 = 9;
+pub const NV_VGPU_MSG_FUNCTION_FREE: _bindgen_ty_2 = 10;
+pub const NV_VGPU_MSG_FUNCTION_LOG: _bindgen_ty_2 = 11;
+pub const NV_VGPU_MSG_FUNCTION_UNLOADING_GUEST_DRIVER: _bindgen_ty_2 = 47;
+pub const NV_VGPU_MSG_FUNCTION_GET_STATIC_INFO: _bindgen_ty_2 = 51;
+pub const NV_VGPU_MSG_FUNCTION_GET_GSP_STATIC_INFO: _bindgen_ty_2 = 65;
+pub const NV_VGPU_MSG_FUNCTION_CONTINUATION_RECORD: _bindgen_ty_2 = 71;
+pub const NV_VGPU_MSG_FUNCTION_GSP_SET_SYSTEM_INFO: _bindgen_ty_2 = 72;
+pub const NV_VGPU_MSG_FUNCTION_SET_REGISTRY: _bindgen_ty_2 = 73;
+pub const NV_VGPU_MSG_FUNCTION_GSP_INIT_POST_OBJGPU: _bindgen_ty_2 = 74;
+pub const NV_VGPU_MSG_FUNCTION_GSP_RM_CONTROL: _bindgen_ty_2 = 76;
+pub type _bindgen_ty_2 = ffi::c_uint;
+pub const NV_VGPU_MSG_EVENT_GSP_INIT_DONE: _bindgen_ty_3 = 4097;
+pub const NV_VGPU_MSG_EVENT_POST_EVENT: _bindgen_ty_3 = 4099;
+pub const NV_VGPU_MSG_EVENT_RC_TRIGGERED: _bindgen_ty_3 = 4100;
+pub const NV_VGPU_MSG_EVENT_MMU_FAULT_QUEUED: _bindgen_ty_3 = 4101;
+pub const NV_VGPU_MSG_EVENT_OS_ERROR_LOG: _bindgen_ty_3 = 4102;
+pub const NV_VGPU_MSG_EVENT_UCODE_LIBOS_PRINT: _bindgen_ty_3 = 4108;
+pub const NV_VGPU_MSG_EVENT_GSP_LOCKDOWN_NOTICE: _bindgen_ty_3 = 4124;
+pub const NV_VGPU_MSG_EVENT_GSP_POST_NOCAT_RECORD: _bindgen_ty_3 = 4128;
+pub type _bindgen_ty_3 = ffi::c_uint;
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct MESSAGE_QUEUE_INIT_ARGUMENTS {
+    pub flags: u64_,
+    pub sharedMemPhysAddr: u64_,
+    pub cmdQueueOffset: u64_,
+    pub statQueueOffset: u64_,
+    pub queueElementHdrSize: u32_,
+    pub queueElementSizeMin: u32_,
+    pub queueElementSizeMax: u32_,
+    pub queueHeaderAlign: u32_,
+    pub queueElementAlign: u32_,
+    pub pageTableEntryCount: u32_,
+    pub reserved: [u8_; 8usize],
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_SR_INIT_ARGUMENTS {
+    pub oldLevel: u32_,
+    pub flags: u32_,
+    pub reserved: [u8_; 8usize],
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED {
+    pub magic: u32_,
+    pub size: u16_,
+    pub reserved: [u8_; 2usize],
+    pub flags: u64_,
+    pub messageQueueInitArguments: MESSAGE_QUEUE_INIT_ARGUMENTS,
+    pub srInitArguments: GSP_SR_INIT_ARGUMENTS,
+    pub reserved2: [u8_; 4usize],
+    pub gpuInstance: u32_,
+    pub profilerArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_1,
+    pub sysmemHeapArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_2,
+    pub rmStateMonitorBufferArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_3,
+    pub bindataArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_4,
+    pub vbiosOverrideArgs: GSP_ARGUMENTS_CACHED__bindgen_ty_5,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_1 {
+    pub pa: u64_,
+    pub size: u64_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_2 {
+    pub pa: u64_,
+    pub size: u64_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_3 {
+    pub pa: u64_,
+    pub size: u64_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_4 {
+    pub radix3: u64_,
+    pub size: u64_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ARGUMENTS_CACHED__bindgen_ty_5 {
+    pub pa: u64_,
+    pub size: u64_,
+}
+#[repr(C)]
+#[derive(Copy, Clone, MaybeZeroable)]
+pub union rpc_message_rpc_union_field_v03_00 {
+    pub spare: u32_,
+    pub cpuRmGfid: u32_,
+}
+impl Default for rpc_message_rpc_union_field_v03_00 {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+pub type rpc_message_rpc_union_field_v = rpc_message_rpc_union_field_v03_00;
+#[repr(C)]
+#[derive(MaybeZeroable)]
+pub struct rpc_message_header_v03_00 {
+    pub header_version: u32_,
+    pub signature: u32_,
+    pub length: u32_,
+    pub function: u32_,
+    pub rpc_result: u32_,
+    pub rpc_result_private: u32_,
+    pub sequence: u32_,
+    pub u: rpc_message_rpc_union_field_v,
+    pub rpc_message_data: __IncompleteArrayField<u8_>,
+}
+impl Default for rpc_message_header_v03_00 {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+pub type rpc_message_header_v = rpc_message_header_v03_00;
+#[repr(C)]
+#[derive(Copy, Clone, MaybeZeroable)]
+pub struct GspFwWprMeta {
+    pub magic: u64_,
+    pub revision: u64_,
+    pub sysmemAddrOfRadix3Elf: u64_,
+    pub sizeOfRadix3Elf: u64_,
+    pub sysmemAddrOfBootloader: u64_,
+    pub sizeOfBootloader: u64_,
+    pub bootloaderCodeOffset: u64_,
+    pub bootloaderDataOffset: u64_,
+    pub bootloaderManifestOffset: u64_,
+    pub __bindgen_anon_1: GspFwWprMeta__bindgen_ty_1,
+    pub gspFwRsvdStart: u64_,
+    pub nonWprHeapOffset: u64_,
+    pub nonWprHeapSize: u64_,
+    pub gspFwWprStart: u64_,
+    pub gspFwHeapOffset: u64_,
+    pub gspFwHeapSize: u64_,
+    pub gspFwOffset: u64_,
+    pub bootBinOffset: u64_,
+    pub frtsOffset: u64_,
+    pub frtsSize: u64_,
+    pub gspFwWprEnd: u64_,
+    pub fbSize: u64_,
+    pub vgaWorkspaceOffset: u64_,
+    pub vgaWorkspaceSize: u64_,
+    pub bootCount: u64_,
+    pub __bindgen_anon_2: GspFwWprMeta__bindgen_ty_2,
+    pub gspFwHeapVfPartitionCount: u8_,
+    pub flags: u8_,
+    pub pagingConfig: u16_,
+    pub pmuReservedSize: u32_,
+    pub verified: u64_,
+}
+#[repr(C)]
+#[derive(Copy, Clone, MaybeZeroable)]
+pub union GspFwWprMeta__bindgen_ty_1 {
+    pub __bindgen_anon_1: GspFwWprMeta__bindgen_ty_1__bindgen_ty_1,
+    pub __bindgen_anon_2: GspFwWprMeta__bindgen_ty_1__bindgen_ty_2,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GspFwWprMeta__bindgen_ty_1__bindgen_ty_1 {
+    pub sysmemAddrOfSignature: u64_,
+    pub sizeOfSignature: u64_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GspFwWprMeta__bindgen_ty_1__bindgen_ty_2 {
+    pub gspFwHeapFreeListWprOffset: u32_,
+    pub unused0: u32_,
+    pub unused1: u64_,
+}
+impl Default for GspFwWprMeta__bindgen_ty_1 {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+#[repr(C)]
+#[derive(Copy, Clone, MaybeZeroable)]
+pub union GspFwWprMeta__bindgen_ty_2 {
+    pub __bindgen_anon_1: GspFwWprMeta__bindgen_ty_2__bindgen_ty_1,
+    pub __bindgen_anon_2: GspFwWprMeta__bindgen_ty_2__bindgen_ty_2,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GspFwWprMeta__bindgen_ty_2__bindgen_ty_1 {
+    pub partitionRpcAddr: u64_,
+    pub partitionRpcRequestOffset: u16_,
+    pub partitionRpcReplyOffset: u16_,
+    pub elfCodeOffset: u32_,
+    pub elfDataOffset: u32_,
+    pub elfCodeSize: u32_,
+    pub elfDataSize: u32_,
+    pub lsUcodeVersion: u32_,
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GspFwWprMeta__bindgen_ty_2__bindgen_ty_2 {
+    pub partitionRpcPadding: [u32_; 4usize],
+    pub sysmemAddrOfCrashReportQueue: u64_,
+    pub sizeOfCrashReportQueue: u32_,
+    pub lsUcodeVersionPadding: [u32_; 1usize],
+}
+impl Default for GspFwWprMeta__bindgen_ty_2 {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+impl Default for GspFwWprMeta {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+pub type LibosAddress = u64_;
+pub const LibosMemoryRegionKind_LIBOS_MEMORY_REGION_CONTIGUOUS: LibosMemoryRegionKind = 1;
+pub type LibosMemoryRegionKind = ffi::c_uint;
+pub const LibosMemoryRegionLoc_LIBOS_MEMORY_REGION_LOC_SYSMEM: LibosMemoryRegionLoc = 1;
+pub type LibosMemoryRegionLoc = ffi::c_uint;
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct LibosMemoryRegionInitArgument {
+    pub id8: LibosAddress,
+    pub pa: LibosAddress,
+    pub size: LibosAddress,
+    pub kind: u8_,
+    pub loc: u8_,
+    pub __bindgen_padding_0: [u8; 6usize],
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct msgqTxHeader {
+    pub versionMajor: u16_,
+    pub versionMinor: u16_,
+    pub size: u32_,
+    pub msgSize: u32_,
+    pub msgCount: u32_,
+    pub entryOff: u32_,
+    pub reserved: [u32_; 3usize],
+}
 #[repr(C)]
 #[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
 pub struct GSP_MSG_QUEUE_ENCRYPTION_TAG {
@@ -205,3 +493,100 @@ fn default() -> Self {
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_MMU_FAULT_QUEUED: GMCAPI_COMMANDS = 262145;
 pub const GMCAPI_COMMANDS_GMCAPI_CMD_INVALID: GMCAPI_COMMANDS = 4294967295;
 pub type GMCAPI_COMMANDS = ffi::c_uint;
+pub const GSP_DMA_TARGET_GSP_DMA_TARGET_LOCAL_FB: GSP_DMA_TARGET = 0;
+pub const GSP_DMA_TARGET_GSP_DMA_TARGET_COHERENT_SYSTEM: GSP_DMA_TARGET = 1;
+pub const GSP_DMA_TARGET_GSP_DMA_TARGET_NONCOHERENT_SYSTEM: GSP_DMA_TARGET = 2;
+pub type GSP_DMA_TARGET = ffi::c_uint;
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_FMC_INIT_PARAMS {
+    pub regkeys: u32_,
+    pub reserved: u32_,
+}
+#[repr(C)]
+#[derive(Debug, Copy, Clone, MaybeZeroable)]
+pub struct GSP_ACR_BOOT_GSP_RM_PARAMS {
+    pub target: GSP_DMA_TARGET,
+    pub gspRmDescSize: u32_,
+    pub gspRmDescOffset: u64_,
+    pub wprCarveoutOffset: u64_,
+    pub wprCarveoutSize: u32_,
+    pub bIsGspRmBoot: u8_,
+    pub bInstInSysMode: u8_,
+    pub bIcuEnabled: u8_,
+    pub bScrubCbcSr: u8_,
+}
+impl Default for GSP_ACR_BOOT_GSP_RM_PARAMS {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+#[repr(C)]
+#[derive(Debug, Copy, Clone, MaybeZeroable)]
+pub struct GSP_RM_PARAMS {
+    pub target: GSP_DMA_TARGET,
+    pub reserved: u32_,
+    pub bootArgsOffset: u64_,
+}
+impl Default for GSP_RM_PARAMS {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+#[repr(C)]
+#[derive(Debug, Copy, Clone, MaybeZeroable)]
+pub struct GSP_SPDM_PARAMS {
+    pub target: GSP_DMA_TARGET,
+    pub payloadBufferSize: u32_,
+    pub payloadBufferOffset: u64_,
+}
+impl Default for GSP_SPDM_PARAMS {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}
+#[repr(C)]
+#[derive(Debug, Default, Copy, Clone, MaybeZeroable)]
+pub struct GSP_RM_MEM_PARAMS {
+    pub flushSysmemAddrValLo: u32_,
+    pub flushSysmemAddrValHi: u32_,
+}
+#[repr(C)]
+#[derive(Debug, Copy, Clone, MaybeZeroable)]
+pub struct GSP_FMC_BOOT_PARAMS {
+    pub magic: u32_,
+    pub size: u16_,
+    pub reserved0: u16_,
+    pub reserved1: [u64_; 3usize],
+    pub initParams: GSP_FMC_INIT_PARAMS,
+    pub reserved2: [u64_; 3usize],
+    pub bootGspRmParams: GSP_ACR_BOOT_GSP_RM_PARAMS,
+    pub reserved3: [u64_; 4usize],
+    pub gspRmParams: GSP_RM_PARAMS,
+    pub reserved4: [u64_; 2usize],
+    pub gspSpdmParams: GSP_SPDM_PARAMS,
+    pub reserved5: [u64_; 2usize],
+    pub gspRmMemParams: GSP_RM_MEM_PARAMS,
+    pub reserved6: [u64_; 7usize],
+}
+impl Default for GSP_FMC_BOOT_PARAMS {
+    fn default() -> Self {
+        let mut s = ::core::mem::MaybeUninit::<Self>::uninit();
+        unsafe {
+            ::core::ptr::write_bytes(s.as_mut_ptr(), 0, 1);
+            s.assume_init()
+        }
+    }
+}

-- 
2.56.1

