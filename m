Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA653606A685
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CT+rm4ax
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 406F110E392;
	Thu, 24 Dec 2026 01:06:21 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011061.outbound.protection.outlook.com [52.101.62.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE12E10E392;
 Thu, 24 Dec 2026 01:06:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cnvLKESdsJKAGm3BHff4csZrOQxX0LkCnc6pZyJudtIhiTnnI/JFCTErp/94WkA+ykUM6hMKtLzn1WosXdAwL3HIUPnbeO1HsRIPiTPkDcIzKpsWnrUTSgyJpHGgG3Y9AxPbaTUdicdPuyavMjkdPB+7DBbrDO65F5wKA5EIBE1NSgegHD2NDM5nhnp/sZUUDXaCnxcWhG8uJfovvKdYIIlcsATXfkQq4nQa3WDiuBCa6ZjOgoHEDZImZ68/+BUXGCjfajYnDTEGRxMAtXsR7EFJzQs0ZeTEJzqA5gI6krOy6wxzeF1LNTGJCqSw6haKurzoZFoRqlC7UCOoZP9XNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jcYs4gXhDMjyyxoXqLKRiBdcKaXob6sBY6GkTeqjPRI=;
 b=cORDavTVZYN+2IPqZcD/86vJhQGVEdRRFOU+UWnHT5viAvTC1PGUhsC2jT9MykGDu+12sKwQIrCIx4zA5SITzZp72EHNmcvVt2ezuAJzOHVSiGhdtdovTJNKF38GE9M67dvHHiI51tvzUUV7RdQknPEU9Vcai9Bp6/KqeAHRsg2mYmDOBeUaZOXzmqaOFAO0wpei9NCWCS09O32yGVI3TwJX487FJkWj+9wBaJ654N/Pzx84+XHJNDixofu8MoFhZSnmN6Bw7EVHSH+RgrkMTQyheuQVqJ7s2NRwFMNvzG4qcaENpXOW2trT7qISbhvrLYBZPxlI2peR8+uV1XoKnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jcYs4gXhDMjyyxoXqLKRiBdcKaXob6sBY6GkTeqjPRI=;
 b=CT+rm4axywBu/FIFze04w0MGNqX7KWIaTH+3JJ9i7LZS2lhHxpVBfLUpHgyOA1MUc+fBB/qEu/bKRPC0uYgOMpGNIgFUYYEAJ2gdkVQlO5twhMFvRwTkMjOijr288gy4j/5Va+TL9J6uim+RUZ53dkjqJlBiqOvW962KYfk8axJz4Dy6UEN9FOcM0kqsO7SxXOWhbv2MEuVMe0mfp+gHP52gCF+Nu4FFATAHPF99iuhLnHZmHT1QcRIrk1Fb+kggNKA/u7oFPrvAKlYbkfUP9poVjaWA++5gxDzhI0xtobvgofo0DHgaz/do7PmgoAIU5I/3bbsAeDvo448uXRqdjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SJ2PR12MB8846.namprd12.prod.outlook.com (2603:10b6:a03:549::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 01:06:08 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 01:06:08 +0000
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 10:06:05 +0900
Message-Id: <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com>
To: "Arthur Rasmusson" <arthur@vgpu.io>
Cc: =?utf-8?q?Silas_M=C3=BCller?= <github@silasmueller.de>, "Danilo
 Krummrich" <dakr@kernel.org>, "alex@shazbot.org" <alex@shazbot.org>,
 "jgg@nvidia.com" <jgg@nvidia.com>, "kevin.tian@intel.com"
 <kevin.tian@intel.com>, "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>, "simona.vetter@ffwll.ch"
 <simona.vetter@ffwll.ch>, "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev"
 <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org"
 <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "zhiw@nvidia.com" <zhiw@nvidia.com>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
From: "Alexandre Courbot" <acourbot@nvidia.com>
Content-Transfer-Encoding: quoted-printable
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
 <1725902202.211188.1798014227305@webmail.strato.de>
 <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
In-Reply-To: <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
X-ClientProxiedBy: TYCP301CA0006.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::15) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SJ2PR12MB8846:EE_
X-MS-Office365-Filtering-Correlation-Id: 30a630a7-98a0-4ffc-bad5-08df615a179e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|7416014|23010399003|366016|1800799024|4143699003|56012099006|11063799006|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ntFPDVeU4NZ5VopJK2yJXdrJ9ZAHBp5XObW5GT/kbbcW5a1LKKWIx2bn5d7NBihfUzwoJtCxkfMyk+hImuV9O8NM+f6rcN8kajKUcnDcfDMjqvTc0AQwm7qP1SvyeJtVWRcpB8yg2if7hoYDm/7nqQyZa9UGQkCvu7WZTy180Q/kLyR31zTOH49pERNqE1UTvugN8mHoeiO603kwAgUMqfDWkRPMmmB5ZJph7IjDUkClMINFJMyZZFkPe3meJta48GmEL+lohxancAdLcABwFpYUzbddbPToGrc/y90QjgfTjWIrbH9x65gQVvOPeT86wxl/rC2tksAVuNmjfjJXacms3k+0CZX4Vyo9fHTBUi7weyAxfhynZwbMAalBOoWeL/iupndapxWdPhDmdvgOs/6RR0oGDqDDOknqsHRFHjqismUuV2i35A/pWOs+DkJxc3hGGuBc8QHJwIAVLrYIFA4b7UbHHXGA1IhWjjFf3KQuj5zSnugCEqyF3b68bVR20FCq3KxJBjCUm+FIhzI/LtUj7DuKwWThDGx/d68aJRho2S9x59ZRfs8d7VumE7bd71W0pBXd/QnW13CLedwJyQQ+ftqAsdA7dCgGCdK75FMQiox416SK0NW+oGIrIAyE3N4kDq0ZjZpV7Y6gW837KYCmdj86LMtNxK4MEAwnxbo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RG0vc0xrT3MvWU9mUWJydjRKekdlZFdaUnlJbVJKMHRscjNMV2NIOG5Jdk9I?=
 =?utf-8?B?bXFDTWxpN2dFSFdkNTloYVpId005N2pGenpYZlRrNVRaOCtUUjBYUTgyck1z?=
 =?utf-8?B?VnNvcS9mK0w5bnM4d2FtRVQwODBua2VkRHJieGRPTnpSVDJ6bklqUWttV2ZO?=
 =?utf-8?B?VVVuU3dzaHUvWWxlUy9CbTFERWxudXdNMnE5UzRkYjlyd1VpQmlVU2ttNE9B?=
 =?utf-8?B?YTF0MWxZSVJCMEJzWVF3azVIMUF4amNjSEpxcHF4V3NtcDNNdmVBZzQ3NjQ3?=
 =?utf-8?B?UmpVTjVwTjNJUWJIai9kbHZYVW52R0dTVDdMV3NLVkthS014U3VnYUZ5K3V6?=
 =?utf-8?B?L3NsWVV4aXhxYy9BaHJyQ1Y2L1R3YjdXRlZiNU9neDFOMUltaUlDNW5VeXQv?=
 =?utf-8?B?aXBhc0dLUEVRazBDK0ZRK1U0VnFKNVFEQjUvNkZMK0paVXoxeWVkdGhhMlFO?=
 =?utf-8?B?bktDQ3crWFcrbEhtUHQwa0EyTGV6MU1ZMEM1eGJUZDMzR2dRWXNTOGlCdHJo?=
 =?utf-8?B?OWVGd3kvaE9XZ0NmMmZ0WHpGalNCSStnaHcxbklXWENrazBPM0pUSG5KTnA3?=
 =?utf-8?B?Z1BNRGRGbElSblJac2U4RCtER2tZc083dGdpMXBsU211U1FCZVpndTRRWjJS?=
 =?utf-8?B?ZUxkcXF3dW9VQjJUYXdEOTNwYmh5TzF1MXdxYmdsY01wL1lxbENxMysvb1pZ?=
 =?utf-8?B?YUlqT1o0eXQ4dFZELzJpblhvRGpqQ2pSS1FvNzFicTVuSjhhVll5amIveXlT?=
 =?utf-8?B?RjVKUEFEVEJnc0RHNUc4bExrZ28zckZlYVJnTzJVenZiall0Z2UyOWFyVFhI?=
 =?utf-8?B?akdyM0E2aFBYRUNXUDIrZXVMSWgyMnBaSWE2NExLaEwrMXFBMDV6anFKbC90?=
 =?utf-8?B?MmE0cnByNUhRMmIzM0FPME5ad21TRGhoMFNQZzdtTStGVnRwQnRCZGNvU1ds?=
 =?utf-8?B?SlpMV01OSmx3aFkrb04zRTJLUlNleXJYL2dXNmFTRU9qbnNlaXZwOG1pckl1?=
 =?utf-8?B?dWZhN1AwZ1h5NVVaRXRZUHVpYVRNUnZ0cHFHZHZqTGlKTGk1QjFEWXlyTmNM?=
 =?utf-8?B?QkpoeTcvTHZQR0NUaE42R1g0QnMyZnQ5Z1FrQ0NaWFJuRnRSZ0hzQ3p1aCtr?=
 =?utf-8?B?SUtEa3BRV2I4dmMyWmQwbVI4cTdoOWVBdWw2ZEo4K25qanhVbk55WEVpbUJt?=
 =?utf-8?B?TnplQjRzZFV5Q1daSnc2SlhuTUJ0WE1ISm9TQmMrTmpnUzhNd01rNXZFVTQ3?=
 =?utf-8?B?aEYrR3FRcm5sQ3NIKzd3TksxK3NYUlQ5am9TczVmZXlld0w0YW9SMjJCZFYv?=
 =?utf-8?B?aUxUK012V3dZNTVVbjZWVEtOU3RvWWFxRkRTd01HZWpNOTNaV0hHTFRLdVNB?=
 =?utf-8?B?aXRCRlFBazN3Z08rcFN5c3luTTVZUVZMaVViUVVHU0lrQzRBNUFRUEk2Q0Y1?=
 =?utf-8?B?ckdpNThYejg1WnczQTkyenVRQVFod3VCYUk2WHhlVm9ocUF0NUEra3VvaTBR?=
 =?utf-8?B?U0RraHJoRDIvcEduUzl0T1ZQaG8zeWxFczNoSXB3TEhrTnpHWGNNOWpmNlFp?=
 =?utf-8?B?bjdOM2l1RTAzK2M1WU96TzJ5bWpxaFl6QmtoVmltaTE5Tm9vUXQ3aU45dHU0?=
 =?utf-8?B?Zng3b2Z3djJRUXYzVmQ2NzUxWENxZTdGdGxDaklGMFdaRG10MURwOVd2Kzlh?=
 =?utf-8?B?elRjUmZkcnFjVnNBdXl6MHZBVzFJZFpSL3lwVnQzWGxwRlZ3bEJUd1ZDRHdP?=
 =?utf-8?B?WTc2TGxkMmxZeTkvYXJNd3U4dVJUM3BhR2ptT0RoeWpFS25vaGxlSktCR285?=
 =?utf-8?B?RDVvNVRkY2ZxZmMyRjZQWWdUR3ZjL3AvRjlVenJFTC90MzNQZk5TOXNuVzlh?=
 =?utf-8?B?dzRmV1N4ZzBEV1JNcXlzalYwZ1ZtWjRXMFpmbVE4Z3FJdUsrelRmK2xOVnBY?=
 =?utf-8?B?RStIZ2psTUNKcTNKWHd6WmE2NHNxT0crTFA0WFk1Wi9jMVdqblM3d0ZjUU04?=
 =?utf-8?B?NDEyaFlFLzJzeEZtblcyRDlUZ2dXVUJRcHQ0d2tLSmxVS0gyNVJVbVExeGpY?=
 =?utf-8?B?UlBzNVhuS3NOVUpLTXRMd0ZTQ3k4ZU1JUkNWVUNoKzExVThjdWtIVGJsSS9V?=
 =?utf-8?B?clRDd2xHSnlocE5SV25WenhYK01RTDBxNlhtbFRGbG1MSUE3RVg4REVNd1NZ?=
 =?utf-8?B?Q1JrQWptVEdHN3cwTXVPWHZ5SU41YXRJR1VESTlVdHdBV3E3ZWpuN2tYRWpl?=
 =?utf-8?B?dEh0UUlmRXdhUFY2b0Y0aVZVdGtleitDdHAwUFpGWDVlVHgwbzBnQ2hqb3RM?=
 =?utf-8?B?bjFENTZjUXFFS1BIVmtLeC9Vc1ZNNmpUeDNDK0VCWjhRRUxLNnkyYzY1NEhk?=
 =?utf-8?Q?2/zDZbXfTC4u/wNZCR7ZGSttOnj7JpNGjKBn6XdogakJF?=
X-MS-Exchange-AntiSpam-MessageData-1: UBQnRsz5PO7x2Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30a630a7-98a0-4ffc-bad5-08df615a179e
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 01:06:08.3339 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Az5ibkCWSKcfsVZEZsr2Wj/ZVoiVY8YghpPRP5RL+QNuWdj+ewhawRXg0KgDWvOvP3L2CFeIQsfZqSA2/QlOKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8846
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 7:55 AM JST, Arthur Rasmusson wrote:
<...>
> We would love to start contributing usefully right away. We have live
> test hardware across Turing (TU104), Ampere (GA102), Ada (AD102), and
> Blackwell (GB202, GB10) running multi-VM VFIO workloads, and we are
> happy to help with review, hardware testing, and multi-VM VFIO test
> coverage (aligned with the CI pipeline task in todo.rst) as nova-core
> brings up VRAM allocation, MMU/PT, FIFO/GR/CE, VFN IRQ, and the vGPU
> manager API.

No thanks. I won't entertain any more of that nonsensical LLM word
salad.

And to be completely clear: firm and final NACK. We won't support an
in-kernel GSP emulator that targets moving and undocumented firmware
ABIs for a forever-growing list of proprietary guest drivers. If someone
wants to do that, that belongs in user-space, as Silas has clearly
demonstrated is doable.

Please stop wasting maintainer bandwidth with this.
