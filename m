Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314D6606A322
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Rr3rV4yc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91B2C10E821;
	Thu, 24 Dec 2026 19:58:07 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011071.outbound.protection.outlook.com [40.107.208.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E172710E879;
 Thu, 24 Dec 2026 19:58:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ez1DAJvxUd6Wv/RmiIxLHQcFsGFE/PkT2CBLrRNwDYqpxhDcqLBIj7hypPeEZcg9QjMQ1hfB7hhcS5/amCVbbwYB5EaWMpgJHogQrUp4hnr6wDns4yqTgbTmAF/IgH166j1WI4FBVT0s0zSIFbsDW8Gv6mWs6iWaKg3Jkbfx5Ne3wSQ2bwLn2yeZt70u/o39ZEYcNSXOrETfUFMWPuvlpmEJ3tseqw4jkUAaPnr2tWYovBriuoNbkr+mXMu7FEIrVKchS9/F9XEPVqvaWB+Qau17j/PhsgIa95F4Z/qKzbXhlUS+BiVMdIVOrcBIm5oxjnnZJmfUmmv+CwQlQgmQcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4dr+H8671DFGO7Wq0WbLzPCLO6p+KiuuTj13MR+Cuwg=;
 b=STOxkkh9ASs7n3TEZmFvJW/CoRMVEuhtDRzGlPyqQS46mTf6Z1AOk+zgKGZYgmNMQ8ZSIDrJUdafrbTUWURm6CnZbjO7C+rcfgruHch3XnWmOvRcUTrJJlT+HgfWEG98z4HPeIrfXSXkegD2qTV75o0v/bE900E5VK9tw1u1K1GdrkhLM9hs3b4B6lG8weh7LljToKQwj+RpNdFo+uAI5pUIPgJ/JckXX0jBt4Wne39/3CTGMfsMCfy9t4mfa6kRoS/gOgCZKnpwTT/eYX5H1Fo0jm2GLoOvDcFE2LLVvx+DsuxDT4uuo0i0sNd72SKHEN388Nzk6McPvwHCtruB7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4dr+H8671DFGO7Wq0WbLzPCLO6p+KiuuTj13MR+Cuwg=;
 b=Rr3rV4ycVJUC2L8/lCYsizv6DeSJh9a8CON69Fra6zk+Sjv9o+tue6oqoEpOqyBfOZU2G6Q+xvTtTFR5yeEXcFNaSItrjXJEXc3IyupWJ8TZsjlgN4ohwTIj1CFFqDSrefDg1LpVR6qQSjhrpv+lVk8rpMhidebroEwt2lwkMdzlrQ/TUuHLhmKOlvD3nUSyfOwkhigVbdrb48V1kkiG0BX/xdQIs1l27PTtE+SVnuUE7kaz5xte40BJI5p6qE/rIx97ql0D13Mii4AALEo3llKW6rGHSNRfOJC2PyuALt3bcCBDY2yctzeqcx2MoBKOpcJBQZFYCbRAKWXH4UvVGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by SA1PR12MB6749.namprd12.prod.outlook.com (2603:10b6:806:255::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 19:57:55 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 19:57:55 +0000
Message-ID: <1c8f3bb7-d04e-429c-8f46-6588f7d75ee6@nvidia.com>
Date: Thu, 24 Dec 2026 11:57:52 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
To: Arthur Rasmusson <arthur@vgpu.io>, Alexandre Courbot <acourbot@nvidia.com>
Cc: =?UTF-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>,
 Danilo Krummrich <dakr@kernel.org>, "alex@shazbot.org" <alex@shazbot.org>,
 "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "zhiw@nvidia.com" <zhiw@nvidia.com>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
 <1725902202.211188.1798014227305@webmail.strato.de>
 <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
 <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com>
 <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0185.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::10) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|SA1PR12MB6749:EE_
X-MS-Office365-Filtering-Correlation-Id: bc59aac6-8001-4de9-27dc-08df61f83354
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|376014|261223233116899003|23010399003|366016|261021130227099003|22082099003|18002099003|261022115727099003|10067099003|261026130827099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|261021135927099003|261022113327099003|261102123227099003|261022075727099003|261028144727099003|261026121527099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: S1oF4O6Wk02m1sK5hagBGAa9lEQT/xsWlb91DzBpzohTOm2vLjcYy5St2Jf8AIcsW72z0+lFNyCgCH9dAvihPjMOYXUeBWuTyrZHBoDQQyaS4EofADSgRYaGTOzLGTGF4c+lEXeb5NOA4dB2aY21YVPFCqAqJc+zb8PhcjwiPwAA1ubPFnkWBMPI8XrsH9nifDhlYnJ0vlbV104IkiMaOLDsdcN2I4lPmWGlIwkj4HYE6c1tG3S0/oB8u65bTtLIyP/vtfqINyup9a/aAm7ypr0egn+W7lrOjIYkaVRVP06U5WjDxtnfX0QLOQrlH0TBC2mf5Zg1PQ5SSqwBrrbgY3D1VUkT8jhH/Nj0CSBrpyQ2Sp1FRL6MgScuJp4iC8cvJrytNy+nOr3zIUh9p0UPwdchYOPPUzFEPkeovuWyrv2kbtkOwFYt+DvEMTGFH3Ebb6HDgAg3VbAPAp3xCy+DkU+c1oXJlL4NC+m2aAorser4r0M6ZtMozeR/zxHAuvr+G2o3jWrWK2hgh5KVSMlQG5Cb81lDc8+6lWe3Qw1QmTe7iQk0s45XCAdhXFVwxPICpdMNCZQCdlAast4UiVGAFLM1kU8Z4cDXTLnCzJSNgVCVc7tBHDZ9UvFWbpAG2c25ufB7F6fxIOdyKo1th+1/WdX4IFvUB4ZRq8J8+hL30NA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(376014)(261223233116899003)(23010399003)(366016)(261021130227099003)(22082099003)(18002099003)(261022115727099003)(10067099003)(261026130827099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021135927099003)(261022113327099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnEwUjEvZTJOUlpnbFk1c29MR2xvQlNmWlNhc0JBQlJPUFJONlVBVXNoa2pD?=
 =?utf-8?B?SGw4Mk1nNmhjblJiQVdxUnlpQ2RweVNrbDlLRnNBVGg5Ukp4Qy9xckxNMmJV?=
 =?utf-8?B?djRKNllOWC9wRGFWbjJKNDF2MFg4UENGQ2RNY1REaGJKVXF6dlJPMWh1Y2t1?=
 =?utf-8?B?dnNtMm5WcUJSUDBscXNhS0pNY2I2bG9HdUJkWWFYQUgrT0hybG1Id0Q0NHVx?=
 =?utf-8?B?bkxMSXIrbENuYnU2UWdEUlRNY0FMWHlnMUdkY0lxZEcwS0EraCtmcmxvUmJa?=
 =?utf-8?B?Y0pxSWF3Yk5SY1JmZkhYZkM4blYyNGJQMHlJVmc5amF4MElOMjE1RWNCNzMw?=
 =?utf-8?B?L0FFS3dWeEpvRHBnOTVMallJcHdXOEtJbHhvSVlWS01tWVdVMGpZSy9leklD?=
 =?utf-8?B?SXpQU2JYQktBdFludzNiU1ZXZ3l5b3NGN3ZMcXFkRXc4ZktXSmZESnN0THpl?=
 =?utf-8?B?ejkxdmpER2UxbkFQWWRaM3RTUkdMc2JnUmFFVW5FTjd1Ni9kSE1ZTnZOcEJ5?=
 =?utf-8?B?L1ZuOEYyOUdhUUM2bzR5K0hWME9XdFVDRVNqRVRtZE9mam83NUlxTWtXNDIr?=
 =?utf-8?B?eXJlYVFxdnluTzZCNWhnTmJ2K0Q5TU5hYWY2TEx4NThBR1lFcjFvVS8xWlB2?=
 =?utf-8?B?bCtlalhWMytzTGdENEJTclkrYjRJVnRNV2hUQmc5T3NSd1gvaHhLVlNGRG1Z?=
 =?utf-8?B?SXVqbDZJWlFjTnVBeWhrOEFzUTJ3cDdGWC93dXl0ZjY2RE5BcEoyRlZiVDZL?=
 =?utf-8?B?OHVEejBSd3pyRnRqdFkyL3dQaGc1VDhjRDN6QStiYSs5a3QrbSt5VDU4dDh5?=
 =?utf-8?B?cDlYNEo3LytuK1RFVGlTSFVTWWFpTGpMUWJIWnZmZUVkTzdrOTVRbFlEbjNs?=
 =?utf-8?B?bTNGSjZSRXpzdk5YQWdHT3QxQXBGZDdCQ2ZvbTRKZVBuV3Q1R1VBbDRZY0dF?=
 =?utf-8?B?eTVVdXFKays3U2FKZ3d1QVhRanAreWhJdzlvK3R3MkkzUHBmYzV6cVFwVVZH?=
 =?utf-8?B?Nk9ob0FhVzVHbkVvU0tOcnExeXZnOXU3ZzdNT2ZxaWdoc3pjdHlKTUg3bXhJ?=
 =?utf-8?B?Nk9PYitQYVBONFlXRVlheC9CYjl2N0FlVHAyNS9EeHpyZ2JDKytuQnAyMmxh?=
 =?utf-8?B?VkJYdWlXdm1yN0MxdXAzeVlIb3dnWUQvWmFHQnJEZGgxeXowSDFYSkVxVzV3?=
 =?utf-8?B?WlNjcDVFa0RpQXRER29jaFZHd2JmYS9vQWtMQlIvVG9QRjdvYnhQTlVjZlZi?=
 =?utf-8?B?V212b1BTM3g1Wi9UbFlYUm5UeCtWckhMVmU2Zis1SkluSzUyWTBucHRya0lV?=
 =?utf-8?B?MHFiTWJRVExCWW1jVDJ5RDRyZlBjUE13L3hwemJNeFZtSDlwbHYxWWNVVUR6?=
 =?utf-8?B?N3lJK2d4d2Q0V3lsVkNlSnlKNldEa1JrbjVKbEIxQWloS0FnSDRZMUxtbHlT?=
 =?utf-8?B?L0xmSXNNcGhvaVA2SXExV2krRVpYem1ySlMvVUoxSVRseHVxSy9Pb0c1VFZN?=
 =?utf-8?B?VGhOU0NJODdPYzM3MXhSc0YxQlI3cTMwblJiV25DeDBWSHUyampFTENNc2Q1?=
 =?utf-8?B?VVVaeHZHbDZwem52MWVHYmlTbFRBVUFRZThveDRSYUN6Y01CUkZBU3dWQkMv?=
 =?utf-8?B?SDNkYXdpSFEwRVZqSy9iMy92S2RSWU01RGVEYVR0aDBDUHFBVWdmb2FFa0hW?=
 =?utf-8?B?U2JFN09oQ1VWdFpmWm5IQUhna3hDNHNQL0tHVUF2ZkZqSTlyZVRBSFZja0Nw?=
 =?utf-8?B?K3B4SWhwYnRHblhHbVFENWlLNFQxMWwzT0t6ekljYlhna2VsdHh3bVdqcEpX?=
 =?utf-8?B?bHJnMjNUblBzUG1vQXFiZnF6cWFrNlFkWUFqdEVvZEkwaGd3NVpNVmovRzFZ?=
 =?utf-8?B?T1JjRHlORmFhVVRCNHJzWU5jbjFPaFpndkdCOThNQ1lHd1JyelFKMFhGeVQ0?=
 =?utf-8?B?OGh2M3VuTlAvZjNNTkFIbUFqYmh0UFdpMVplN0sxSkVPUEtXeVNzOURBbml2?=
 =?utf-8?B?OE4zejNrQUtkV0hGQ01Vc1h0c2s3Y3BabUZPSHFGYzNNWkt4d3VDTXRTUDdt?=
 =?utf-8?B?RklCM3dqY3hOWGk1S1VUMDFEQlJRWlJKUmhHdWgzUkI2ZGd5UHQ5VUpzeWJW?=
 =?utf-8?B?V3Vmd0I2dzJ5UVhkdXRCczF0R1crbGoyNHprR0d5eGZUdjNjaGNodTNOZSs2?=
 =?utf-8?B?ZEE4YldkK1pidDhnTlRsMSs2UlMvTnN2VjZQMDl0VlA1N0dUd0MzZmxRT2t4?=
 =?utf-8?B?YzB4QUo5SlVEbnAvcHpYYlZMMzFDcnljMFZQNXIvelJWSmpSM2pMM2xITTk2?=
 =?utf-8?B?ZTVMRy80Y3hQUTRhWTUwUGhWL0svUlJ0NG1zZG9PRW9hZ2xncUR3Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc59aac6-8001-4de9-27dc-08df61f83354
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:57:55.2458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xL4EBmmL4j5dHCs6a/uqulzgw9ogzDLQYYrm/ASKt91tIpQ06TTBz7d9gRouTJF83vz3Y+VG9PPpPCf9J8F3cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6749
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 10:09 PM, Arthur Rasmusson wrote:
> On Thu, 24 Dec 2026 10:06:05 +0900, Alexandre Courbot wrote:
>> No thanks. I won't entertain any more of that nonsensical LLM word
>> salad.
>>
>> And to be completely clear: firm and final NACK. We won't support an
>> in-kernel GSP emulator that targets moving and undocumented firmware
>> ABIs for a forever-growing list of proprietary guest drivers. If someone
>> wants to do that, that belongs in user-space, as Silas has clearly
>> demonstrated is doable.
>>
>> Please stop wasting maintainer bandwidth with this.
> 
> Hi Alexandre, Danilo, and all,
> 
> Let's keep this civil and focused on technical merit
> (Documentation/process/code-of-conduct.rst).

The maintainer responses have been perfectly civil. Your response here,
however, is already heading toward aggression. You have received 2 NACKs
already and yet you persist--this time adding threats about Code of Conduct
and "conflicts of interest".

It's time for you to stop harassing this project.

You are free to continue with your AI-powered hobby, but the Nova project
is under no obligation to merge the resulting dumpster fire into the
Linux kernel.


thanks,
-- 
John Hubbard

> 
> This is not LLM-generated noise. Open-IOV's effort to liberate GPU
> virtualization goes back to 2021 (from OpenMdev / LibVF.IO to vgsp.ko
> today, with public monthly community calls [1]) and runs live across
> Turing, Ampere, Ada, and Blackwell silicon.
> 
> I do take responsibility for packing dense GPU shorthand into my last
> note without definitions, at a time when maintainers are rightly tired
> of low-effort AI traffic. Every term comes directly from NVIDIA's
> public open-gpu-kernel-modules headers [2] and standard kernel APIs
> (plain-English definitions are on our Glossary [3]):
> 
> - PTE kind / comptag sanitization: stripping guest compression bits
>    when no host CBC backing exists to prevent cross-tenant corruption.
> - Teardown zero-scrub: Copy Engine (CE) wipe of a tenant's VRAM slice
>    before reuse (zero residual leakage).
> - TSG preempt / fault containment: preempting and resetting only a
>    faulting tenant's Time-Slice Group so peer VMs stay up.
> - BAR1 translation & VFN IRQ: confining guest BAR1 access to its own
>    VRAM slice and delivering non-stall completion IRQs via irqfd.
> 
> On the technical points in your NACK:
> 
> 1) The interface is neither "undocumented" nor "proprietary-only".
>     GSP-RM RPC structs, RM classes, and GMMU VER2/VER3 PTE formats are
>     published by NVIDIA under dual MIT/GPLv2 [2] and already used
>     in-tree by Nouveau and nova-core (firmware in linux-firmware.git).
>     Our guests include open-source Linux drivers (open-gpu-kernel-
>     modules, Nouveau, and nova-drm once guest-ready) and open-source
>     Windows drivers (nvdriver-windows). Empirically, one 570.144
>     physical GSP image mediates R570-R621 guests via small framing
>     shims.
> 
> 2) Userspace mediation is neither simpler for the kernel nor neutral
>     for users. As Silas noted, a userspace mediator still requires a
>     new, permanent kernel uAPI for GPU page-table validation, VRAM and
>     time-slice quotas, per-channel faults, and direct VM interrupts
>     (Documentation/process/stable-api-nonsense.rst,
>     Documentation/gpu/drm-uapi.rst). An in-kernel 2nd-level nova-core
>     driver exposes only standard VFIO/mdev while keeping GPU internals
>     refactorable alongside nova-drm. Historically, the userspace split
>     (nvidia-vgpud / nvidia-vgpu-mgr) is also the exact tool used to
>     enforce license servers and lock GeForce, workstation, and embedded
>     GPUs out of hardware virtualization.
> 
> Candidly, this also raises a structural conflict of interest.
> vfio/nova-vgpu serves enterprise SR-IOV SKUs, while mediated vGPU
> unlocks hardware virtualization on consumer and embedded GPUs that
> NVIDIA restricts commercially via paid vGPU licensing. Kernel
> governance calls for judging architecture on technical merit and
> community benefit (Documentation/process/code-of-conduct.rst,
> Documentation/process/3.Early-stage.rst), not vendor SKU boundaries.
> A blanket refusal from an employee of the vendor enforcing that
> restriction warrants open technical review by the broader DRM, VFIO,
> and Nova maintainership.
> 
> Nor is this wasted effort: personal Linux users want isolated desktop
> and gaming VMs on RTX cards they already own, and industry/research
> teams need hardware-isolated microVM AI agents and multi-tenant
> workloads on workstations and embedded SoCs (such as DGX Spark).
> 
> Like any long-term Unix/Linux community project, we are here for the
> multi-year haul: pro-open, pro-Linux, and committed to earning trust
> through working code, clear documentation, and 5-GPU hardware testing.
> I welcome constructive technical discussion with Danilo, Dave, Simona,
> Alex, Kevin, Silas, and the broader list - and my door remains open to
> you as well, Alexandre.
> 
> [1] https://open-iov.org/index.php/Community_and_Events
>      (recordings: https://youtube.com/@open-iov-dn9db)
> [2] https://github.com/NVIDIA/open-gpu-kernel-modules
> [3] https://open-iov.org/index.php/Glossary
> 
> Best regards,
> Arthur

