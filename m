Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695E1606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IR8ql4wr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C398610E1B4;
	Mon,  7 Dec 2026 03:49:11 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012022.outbound.protection.outlook.com [52.101.53.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D3E710E066;
 Mon,  7 Dec 2026 03:49:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G8gkivjExtWJifCdmxf3zXLkPSqlsJGDbiD1EFkGuPjR4Arlh8ijmqw4pG7+MTkVIYcNapAt/KYh2ZElchauRmuSvZo9k+Bm5er9pQCkXbkSvfmxq3TSdDH4cuFB0bHwICnQgVN7YF7LGXxWPjDVC74agRm6tH/pH62n0F38Bk5U2xTaB5HViy7PmPaTfDDPY8VZZEaYwTAhjLlBkb7BzGFDKhcqKpkNSaPwDMgMpwiOSHD7AMrxcxJq1PT2llpK0FL0tEvpo8lIIXZcXeBKZl6aFSI1hSyqsP8PtUSszOP/ANnCMSM+DweC4VoIAAmrHpgdqXueQmptVsGM7HJUig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zye43gTuReS4lfax8gXDtwDNk+g/wdY6uMrd9vNnTW8=;
 b=VdWoIqwhBJrHxrzsuB26hiMRGumR23dP8MUU72VUANqKNPwKc1BFNTjTW79+/zxBP5Zg2yoh+Z4DTQpuCyN84Nc1ngDiqzZfhN8X9Ic2FIhQWVCtVcmZ0ZgKz0Hy4YP8i+yEtrhVwpc7UrxqeROtfXZnmpDkTUt0HMtEOGx0ra4dZbTzWFETkvni5q+qRnycPG45+UoeBhxNi2Aj20mcKlhlFQ/Guv6ILjclWYp9NCSeF903U4iC7lNopkabAzi0gtw+oEOaDC+I8hL7fp64oQALo37sjTvFw4gJP3sLOf6GO4zKyFn0PNbPF8mlyc6SILt7z98863OHENW6V4tCKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zye43gTuReS4lfax8gXDtwDNk+g/wdY6uMrd9vNnTW8=;
 b=IR8ql4wrHaqsIIEQSVeWVdYdTxgWUKio/sk8kUCG/TjvyiIziWyZ7cJwqFrQ1Krdo3dV/l5YTUg6BMwxdGGj2QUVl8icxdOr3q086BljtXgCGvQfe7buvo/b1I1KgqX7z/l96G4//bIksmNbdoFkwuWTl6OXyQBd+iWOfjW4smq+PAk/OKmVHGV5UkJYRBJ8q+EcJm0tODKQn3F4PH3IlpPzOkHjXzBB++k2C5kJSSaRTk0IBk6fvX7ocdvGvgTDai6TBHVTFPM2Q6kE9vU5+AItYtpLn4mfw4Ux5b0BOsrpXg8W5UvxXtN0Ve4+aDzdakJKml7OU+BA3doGO8WKVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SJ0PR12MB6925.namprd12.prod.outlook.com (2603:10b6:a03:483::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 03:49:00 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 03:49:00 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 12:48:57 +0900
Message-Id: <DNE6ZFPD1RCV.KVRUUKLAZQ42@nvidia.com>
To: "John Hubbard" <jhubbard@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno
 Lossin" <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Zhi Wang" <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 2/5] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-2-17164ae87e31@nvidia.com>
 <DNE4IQT3YXN0.2HU1ZXRIH9JLP@nvidia.com>
 <1d74109c-cf3f-4d42-af3c-7d2cdcf10f2e@nvidia.com>
In-Reply-To: <1d74109c-cf3f-4d42-af3c-7d2cdcf10f2e@nvidia.com>
X-ClientProxiedBy: TYCP286CA0267.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455::10) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SJ0PR12MB6925:EE_
X-MS-Office365-Filtering-Correlation-Id: e90d7393-8223-4457-189d-08df54150732
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|10070799003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: vrIfOQW+rnRl2FHqEBqt6QRkyzT2dBrHlVphHir9DZBltXUljC4nWTUdmD4Ycm9JJYstADvZNz6f1iNYKy7MyjBUqs500yA1WRIkJk6FnqsrRjhFbBxxUc871ngVf2Kyxpc45ohAhMR14th7AbdUkjCur0iCuTUBmrT0SNriB5JFdxM801ZHyBgYyVPgM8eGT53gnOxUpSFPhdA8xmVkBt9KObkzvvDJd/d2z/cC09hBj7ox7cdQCGdAtfqUfe6gZAGdP0PwQ2bf7CSH105MhaG2S29uyOvUzYXwsXatk0R6E8mTFt134dgoEuHWmYisiVH1ozPl3jaaffgkRDl4323PqZ5q8cP80uV4/St5Xj4yLWQCENPndsW9HXfHYiP2pavkeijwEzvq3xKbd6EVlHzS2SYP/IAiimUp0xAj1kk/RFPiTxiRnpHddritz2bpqpE2xLpDkXDjKq/RU21wzsBjLUAMErY//EYFEJOYOJB/isC6hIAJ12nqGozzakhH98CBd+RK1OmudFcZjKTNHuJ7uN/NXcw3pu6nc1a16xwAZWFusnmcb7zFEcuGTVuUHiBsk4GziwaIqM/7/lAq3l8Wt+3CYzlED0l+78YeC4AjpmaxR38U1BpB4CKgkMywy7D2Xtdb5anZXlMLS/f9/MBUUZz9ZsspKFbnEb6C5p4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkRSVjFrZkI2QjBDNGtWaHBHWk9PTEFTUjg4dHR5TldlbXpjR1M5b2NQenRB?=
 =?utf-8?B?blF3Z3g0N2gvVit0MVl2Q1V6emFVbEEyS1B6enhOM2xnS2pZa2UxRzJVU1Yz?=
 =?utf-8?B?bVh5emxrbGE3VVhhS3VaeFc1eS9tSmpMWWZMc09RMWtTU0VkR0ZxTzBCU2lC?=
 =?utf-8?B?WE1KOXpUZHdBYmFIeTVKRGo4RWNIaTVJSGtkSFJCeWRaMXpJdkl1T0dzbDRu?=
 =?utf-8?B?V094eFh0bFpoZXo4enVzaHdVZjdIYkRNT0VUelZSdTZtTmNJMTdJazZuSm9k?=
 =?utf-8?B?ZllVVWN0citzK2NyZnozM0lUSzdKRmkvWDBxQWQrbmdhbkpjVHNnZysrdkcr?=
 =?utf-8?B?UEI3RXhBNjZYUWRpcS94Um1LVmJnaWlOZXl3VnpTejNwdFRNbGtzd3JadVlu?=
 =?utf-8?B?QnZHbmYvYjRjLzNKMWxrT2k3M0dCWDhScmJlLzV5WU4yaS9LdHV1cU8va3NR?=
 =?utf-8?B?Q0VkcUVBbzE4bG84RUlOZVpTRm1qckhIRGM3aENwaE9FdVY0b2VxS3BUcCtv?=
 =?utf-8?B?VEtzOUFaYXVEVWo1ZGlGc21GSzNDOHpubE1oKzd5QitqVUVGMnJTcHZDOEVr?=
 =?utf-8?B?ZTl0T2xVUncxUFNQUVRaL0ZoYUQ3cFpSN3FGcG00Yk1KNWNlQzRkRFpPd0p5?=
 =?utf-8?B?b3VjNTdxcmZxQjdQZlpTMnViN0gxWXg5bEJUVSs5R0p5TDlvbVAwWWh1MXYy?=
 =?utf-8?B?cG9QbWFkNFZGM20zMmN0OE1KdWJyTFFKMVYrejB5T256TUFXaHRpOXF4Vmpz?=
 =?utf-8?B?dlB4bmZXRTd5dytSaTlCTlc4c0JtTzd5Zy9KWWs4V0E1ZTNGL2NlRGRoTUUv?=
 =?utf-8?B?WXRCeGo2eG1CUDhpTURZM3gxeHZlTG1TUUxOcWZUZ0RNK1IrTmVnaEN0OSt3?=
 =?utf-8?B?NitRckZCZlRnNVZKM2liR3Y0dzF2ejl4WmRXVjc0SDZ4L3Y4ZzZ2YWFHRzht?=
 =?utf-8?B?RUFJS3ZHbFF4YkFjVDI5MFJ1cS9JR1FkVTZCenhoSXN5VkZrTnBoa1BzQzBE?=
 =?utf-8?B?Y0g1OElVOEJLOGtOY0sxQm04UXloRi9oSXlyQ2p0aE85S2lxV0VzakQ4YW9q?=
 =?utf-8?B?a0pWNlZKQmZuMWUvcUJKbzBpNzZ0SUJvNTh3L0ZJVXhEUy9WR0NMVUlRYU04?=
 =?utf-8?B?aVQ1NEhkbU01ZFNwZTNVekZQQmpoTU5yVjA4TlowZVBOTGlTbUdCbXRLR2FB?=
 =?utf-8?B?dGtneDdFd1dua2l2YjBwUHZZaWxHSjFCWTZseFRjYUhmZFhqZ2pZaEphTU4r?=
 =?utf-8?B?T2l5VW9oWTV3OW00VUhjREx4QjFkWkZ4cjBMZldPT2cwSjEvZ1ZzaHdtQWdi?=
 =?utf-8?B?V1JGbE1yM3MxU1hteERyS1Bod1NnNlNUK1orRHhRbVBDT29yTWVYN1B0Yi9P?=
 =?utf-8?B?VGRzak1nWEtjK0hUTTY4ZzdEalJBMUc4dnR2L2FCMzMwdnF3K21nVWtGTUtK?=
 =?utf-8?B?cDlETEhUSkk1TjJBM2pDMDZxaDF1ODdmRW1VdXB3cnhNbHBaQndBeitvS1J2?=
 =?utf-8?B?c2trT3BEc2NqeXJoVmdLaEk3c3Q1Sk5yYlg5MTdIS0wxcUxRTWdFRTJLQlB2?=
 =?utf-8?B?VWVXRkVVZ3pDLzRjU2FGcU9HWVZ0M2hNbTZha2EwdVJnMDIxeGNvWHRuMTds?=
 =?utf-8?B?SGxZWlJndDgzMDNkdlFjTFFGOFJ2dnh3d3hzTWpTL3ZIQWNWbTl5S0Z1YzBJ?=
 =?utf-8?B?anRhUWg1Q2hwZGRYckZ6RWhtWXlvcmZJWDBCMVg4dUhaNm0wZmdGcmtFbzB0?=
 =?utf-8?B?QzlNTzJZSXRlN25xUWtkSVN6V2RiTXdtSysrSmlDa0pXNmZNTUJJUzdZNFhK?=
 =?utf-8?B?b0lmbnZnWm1mVFoydUNXbzM2dTh3c3ZyOTdMbVF3YmtobHZRZmRzTFNVbmw3?=
 =?utf-8?B?bGM1di9obWQ5eE04Q3FNNEdYZ1RkSy9BN01tdDNYaGpXa3p5UkYrMnVDWnVH?=
 =?utf-8?B?am1TcWZSTnhKdDU1UmlydXFDam1wci9UQkphdFRYTjVqZDc1VnA3aU5pdFBW?=
 =?utf-8?B?SzF0UjFCeFIwT3ViSWx6blBSbWVpNXNNWDFBMi9BeGdObHBqR2RwQjhvREFp?=
 =?utf-8?B?MlRuMjFCb2d0VkQrbFpkSldqcXlYb2xtNFEvZkk5L3RUa1NvdDBIaWRMVkRo?=
 =?utf-8?B?WWR4dTRncnIvOGtua3N1VnpEaVVkUzVJQUdWV2JiU1dkTnFsL3BGRjdHQ1JY?=
 =?utf-8?B?ZkJIZkd5eGlPOHMvaUwwSnMrZVNheG55TjNTUC9NTUdpNTkxc0x3TjQ2dmNt?=
 =?utf-8?B?bG9RMlBqdTd4UHZ2ZjArMnNuMFYvOStCenhYb1lmZ0ZIdEZsTmVqS05DZUcv?=
 =?utf-8?B?YXZ0dnFrS1N2Vm1PcWVLaC9Od2kwVm81WktsYVEwZUZrOFNHVzlpSDNJZkF1?=
 =?utf-8?Q?YZMqtThv8omwiTMmzW8el+0iAjiKOALiPw+DDKWI11UTd?=
X-MS-Exchange-AntiSpam-MessageData-1: k4sSaJTbmAn/fA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e90d7393-8223-4457-189d-08df54150732
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 03:49:00.3293 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kxwvGE4pDLz6phL+eR1CLoWLbYkrObtdqvI4588QCB0u1orMiNPQsoXsmCZI5qTdkvjRczW+oNqwoBR03C4eGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6925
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 11:39 AM JST, John Hubbard wrote:
> On 12/6/26 5:53 PM, Eliot Courtney wrote:
>> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
>>> From: John Hubbard <jhubbard@nvidia.com>
> ...
>>> -The RPC sequence number takes no part in the match.
>>> +A command's reply must carry the RPC sequence number that nova-core wr=
ote into
>>> +the command, as well as its function code to be considered a reply to =
that
>>> +command. An unsolicited event answers no command, so a caller awaiting=
 one
>>> +matches on the function code alone.
>>=20
>> "An unsolicited event answers no command"
>
> This is a typically horrible Claude-style phrase, that's for sure.
> Sorry again for that.

It does have that claudish stink to it hey lol

Your suggestions read well to me, so lgtm
