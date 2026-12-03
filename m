Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DDA606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MpIGZsAx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88E8E11279C;
	Thu,  3 Dec 2026 10:40:47 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012049.outbound.protection.outlook.com [52.101.43.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03F0911279F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:40:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=StQc5FsVj8N12JfW98t76uBnQE26d+n9nKjuJaM2+AYYCNnT+mY65GaeMSoU9OCgx//a+I9ln9V7FZ9duOybQ6gj5KXj0LdWVxRhSWS+bHK8rqS3YzoNXW8xkokqi9iyV8kLnyuaZct66U0HptxzhJ5fq5fq3zyPdxHtIjQuv9kohkGBbbUjf2YyxzDzQZIYWHGdjeIefFajOeGy0QkIWWff2PDKWjQGwIcfAhdASMf22rAKS07U3qGE9rwFOUWipb9lHVuULIjdmfRhCghbeTW2kqt5Vc0gS0/eaIxcotjR98Rbb/U0kX9r7Ry2UfSvB1vP3pwndtPkCMJIZ+CqSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uLUmx7IUaP0fIHMOUdBwxP71D+SeaJrdHBpJhyfq628=;
 b=xlkihrnZ0puIHchfBMMcj9GbZuZBGifhoNrEyTq2vdIKXP7SzkDrXhs7DCX1Uv8LTIL/YJgBSirq6h1CzsPc1paRNsspylfpC6yUfiUsb0vp6J0u+Rel2Mi0DtTSOAtHjq7yEmaBH9LmWAo7efjkpaqOFbdkVWplUjnJS76MoHt3rhN2rYazbntd2s3NqEcArKf3VK2K6X43SXmeAkv7Xvjaoq9i+BXN4PzZeOvQXe+7wiUaJuqX1XhxSKh1oBOKBc0VumyJ1beZruXPYp6LquU/yvhMTEWf0C6MorJryXhN8nDuyhoBlUV9leangr66LzwMV8KsumDICpdtnKoJVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uLUmx7IUaP0fIHMOUdBwxP71D+SeaJrdHBpJhyfq628=;
 b=MpIGZsAxw7hTCW5Ab+M/Ozt4noUjbrDlCsZzjzqB18rWMHU/6g3keYPKyycdwxEPoHa8BrvdRgGnKbrfw21EtOLcj1v6T2WXYprUMGgKjCed7TPjYiaLJrjddWwc/kYO0hp4hwwuiqDg19aBNynMpqwKuN56bfD/Ehqg/3j61MSJzf7eDPqzl7yNz747toeFT5DG0oANfuON3f2GesSXRMtCOQTO2N2ypxca36E02CXN2HiBdL4jO5MuD3MQ88D+OfABjRVuL76C8KuxW56W8NcI73n8zUZqmg/c+e2LC2L+KMXsJ9n5lVFh0M3FhhIDNbmiTVJbzc3x4gN17wBnNw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by PH8PR12MB6748.namprd12.prod.outlook.com (2603:10b6:510:1c4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:40:25 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:40:25 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 19:40:22 +0900
Message-Id: <DNB189L6ZNPY.23ATW1K70PKZO@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 7/7] gpu: nova-core: gsp: add the load-and-execute
 event dispatcher
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
 <20261202-falcon-v2-7-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-7-33ed73a20796@nvidia.com>
X-ClientProxiedBy: TY6PR01CA0040.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::16) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|PH8PR12MB6748:EE_
X-MS-Office365-Filtering-Correlation-Id: b47d5032-3f27-49ae-32d0-08df5129d6c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|10070799003|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: Uba2klx6r74GE+WVPAC9QBJubXIbCcfUUiygIzzLX0F7WDt/hcPzaCCJBWxnKm20el3liOAaThvwrdsDZWoS2AnG6Kr3fjQXROJ1M6Pv8Yz40LCoIXVfhKQ8dbrBwAeVPgVKpnOqbIgowXqoAsDui5RPu/FXImfRRaWtswx+MPrToo3rDLiqJoVKue9g+jM3AUCtE1PZ5TAkPf/+3u+7zxgbhXlBT8w6609sg95N9wt08vi4P2rVWVUo4fNGwJad7Z4jfxB0kufKVU3Lpseu+afTuLUyzfXlSbwKR32Fegpsaat8I+M2irC9JxVi39DapGdJoHi/ITW+MdFg8/e9BwCklSYN413zQdwlBPIsV+OMoW8M0fLztBEox8c9Eh2WtUeaOF9t8Sr5J05gMtlSqFCKGjR/tzh6d37rdp04UzwuSApFSyHCU68wsVJnYbhKtaJjzBMuvaoI2n76bxjTE+lBRIiuzuZiNEsZsxd+m5ecf62Sn3URjphJnyLlK/3s7tyKmExTlCpuxXvq2n/U6tREru+cCj6I6YkmE0QzYyJdwYAYqpRXl3RCCMSNIVElRSmhyyJ0dEx4XhPmzQd6KxnuKlH6njmlHgLWCuWFvP3vDvstOztnD1ywZBo+i9Q2BkUvst+VFdSlqfJy1Qf/9XQwY/4whCrDe4Kc16t3C10=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QS9FWXlZM0lFL2Vxb3planU1OGhQMnEyNU9KU25jUmo4WmhCSjV2dS9KTnQ1?=
 =?utf-8?B?cjZubDE1Y05HMVlyNCtObTUxN3dxU29ZWkRUaTNsL3FFNmkwbktJSXd0Zkg3?=
 =?utf-8?B?RjdmUzlqSFN0VEkzQUV2Y0FpOExReHVOSmhVNWFOYWZmdzZpS2RuWEd6Vjhh?=
 =?utf-8?B?empadXh0ZHhLKzUwRmR5dGttdDRHZUdWNk5vUE9QTjNlNzk0b2RqeERDeGJ5?=
 =?utf-8?B?WXJwbCtLUkZRelBoZ254dDlrcWM1cHM1T09FQTlHcngrVkluZGdVNWRuSlBP?=
 =?utf-8?B?ZEQ1Q21JTDJlanJ6eEVTVm4xd3E0ZzFuZm5rV3FCNTJ2UGdNcEVvRjVLWnYv?=
 =?utf-8?B?dXVQaWZybnJ2a3g1RVFiUVJSYzNOdlNXbjlnQk9FU3IycFQ0WVpSZ3RqV0Uv?=
 =?utf-8?B?Wk52YUsvZVBsZ1BkSEdCWDlwZTlWRDVXQUdVaWQ2aTlwc3JPdWNqSDVRZGI1?=
 =?utf-8?B?ZVpVMTRwSk5xMW1XMG00RFJYK09XOHIyeUU4NEJFT0xHUGRzeHdrNlRuTUlq?=
 =?utf-8?B?UGoyaW4wL2tCWkllRTZmcUZnZ3RyQkp2d0dGU1NucHlmd1dRai95NXROSW16?=
 =?utf-8?B?VXZoZm1OdzdGVXNnbWxac2NKN1lTdGZXdUlLVGxWeUNpdW9QUEVSay94ZkNU?=
 =?utf-8?B?Z3hTKzgrT0FmSHJEMm11SkpZVzZ6Z0dhSmxSNmZXN2RoQ01lenZIdFJjM2dW?=
 =?utf-8?B?NW00MHA1a3Y4UTZsUjNXcExkWk14V2podUlnZzJncStpdUJLc0dyQW4vSlJy?=
 =?utf-8?B?RFh5Y05tL2Q3dEh6cFptaGhwOTFvM3hlQmhCbHVBMTV3Vnl3YjJaYXBIcHpl?=
 =?utf-8?B?aVM0bzBHSm1ORTgvVUpBWkErVnVMd1Y1dWVhN0tCNEVUbURCRlpCWWk4UHpn?=
 =?utf-8?B?VEZOZWRZWDdYcjJqVm1qaCtpVnFNVGgzWDZNaUd6cEVBb3NqK1VDazVLbitP?=
 =?utf-8?B?aExXMDF0Z2ZRd0JFcjZBbngvK3FEcFVOa0JTek9kSHpNT3BVSlR6VmZCekh2?=
 =?utf-8?B?b2t4WFU3Ry9nNXB2VVBBRU51cCs1Q2N3Q3RwUnk2WUpseTk0K3lNMldleEFI?=
 =?utf-8?B?a2FabDhuOW9wbE5DZTNQUllCQWYxQ1hQcm5VZEVzNDRrMkJLUWxnaWdZdnA4?=
 =?utf-8?B?VkNJMHIweEN2Y2IrTFFieFhnMTI3aVhZeGt5Nkxnc004SlhSTmFQeWVHWTNV?=
 =?utf-8?B?SyszZ0oydnovaWc3VW9NQmtEYjhyOHU3WTY2cm1ZWkQyekY3L1NtaVZwVjU0?=
 =?utf-8?B?bjJJRHBxcFROai9mTVp6NXI1aUV5NTJ2MjRZeU1NZjI5ZE0wZTY0NWxSWk5F?=
 =?utf-8?B?WHpDeEZLVzhrZmtNN0t3czNnclN5RUwrNlhVRnh3TCtmcjhzNnk5U3R4UDgw?=
 =?utf-8?B?bndGVjJRTThCZHZmSUZUOTRIbFpUbUFTWDNrSFI0YnBIckRPc1FQWUluUFA5?=
 =?utf-8?B?K0ExMFJGZmsxajg0QUtseW85VkthS1BKQ2k5TWRwUmttRlBBV2h1RW9hTUhZ?=
 =?utf-8?B?TVJIQnpBS25DUjk1bGhLd3Q1TG5vMzhPNkdnekFnVC82S1ZvQmMrK1BYTUcx?=
 =?utf-8?B?eXllVno5Q2ExNmw2cXNXbXBrS1czcUR0Z1VOY3F4RlNEQ0hIWWNoTUpBVWtL?=
 =?utf-8?B?eXNmRnl1TEJnRTNYeW4zUUcrV0xjMHdWYXp6YUYvc3lTQ2NKRCswMTJPYzdP?=
 =?utf-8?B?aTluSTlhRS9xckNtSS8wSkU0Qit5cHM2ZXFPOHI1QmpSODY5SzZmZWJPdjM0?=
 =?utf-8?B?R3lIQUdQWjhmL3NIL1oveFhxN1ZZaEkrS0FldUt6V1p2RWg1amlGNlExNERy?=
 =?utf-8?B?T21LNFpsVFVaekI0VlNxRTR5cTVyZkFHZk5SVElOYWwvWE0rL3BScWtzQ05q?=
 =?utf-8?B?cXhDR3gxVWw5TldTSXd3Tmc1T3pndVJZN2ozaG1sUlBBVy84cVo4RXc3V2JN?=
 =?utf-8?B?eS9GZlhXZVhOWllIMGZRUXZySUxVSW1CTlFXOTN0enJyekVvYjlXV1ErQS9C?=
 =?utf-8?B?ZkZkOXArL3ZsLy9IVUxhRlE3eldmTnl5RVFUVmNKOXB5N3NFcVZBWFJBRUJx?=
 =?utf-8?B?Q1NNNkFZaWxTQU82d013OHBrc1gwOC84SGtQSXhwb2VzeVUwZmFQMEdnVytH?=
 =?utf-8?B?ZkhKSmFWeVhYaHJnWFRXbVVPb1JsV1hOSUJjOEp5eWJ1R2RoWVhKWEprb3l5?=
 =?utf-8?B?N0psZVFBOE1oaGRXUUt2Z0N3LzRhS01renEvTGMzUHA2SEoveWxJV3VnSGU2?=
 =?utf-8?B?RlNqeG0wVUtsbzF5K2hJUW9aNEV3a3RPZG4xYnozcGpHbDR1d1FjekNnbS84?=
 =?utf-8?B?YVBoUENNNHdlV2ZIVTgrRVFNeEtWbWxaTExPb0NxSEZ3U3k3U3AyRnNkUVFx?=
 =?utf-8?Q?aELezu+7r9lPBe/5gPL5Hu6iRmfUsfwJUixdGW4WM4sn/?=
X-MS-Exchange-AntiSpam-MessageData-1: 8k9Wf9yPZF3Y1w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b47d5032-3f27-49ae-32d0-08df5129d6c2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:40:25.0228 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JCI++k0p7zm1UjKywFpFYNukEAnceoISZlXm/ep5H+4jJ7KyWuK6wsOP5VaY7Uhv8qOO1FGuKIOpvdxoOPmQeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6748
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

On Wed Dec 2, 2026 at 9:06 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The two load-and-execute events of the r000 boot protocol arrive as GMC
> events, and the command ID of a GMC event names its kind. Nova-core has
> a handler for each of the two events, and no code that selects the
> handler from the command ID.
>
> Add a dispatcher that selects the handler from the command ID of a GMC
> event, decodes the payload of the event into the parameters of that
> handler, and rejects an event with any other command ID.
>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: check MAILBOX0 and call `resume_gsp_rm()` here, for both even=
ts]
> [ecourtney: return EIO without resuming if MAILBOX0 !=3D FLCN_OK]
> [ecourtney: move to `GspBootContext::handle_load_exec_event()`]
> [ecourtney: drop `bootloader` param, loaded in handler]
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

(dropping my Co-developed-by as I'm not sure I actually contributed much
to this one)
