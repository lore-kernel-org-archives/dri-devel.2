Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D2B606A6A5
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lNxUsBqg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B4B710E361;
	Fri, 11 Dec 2026 06:09:53 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02F7610E361
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:09:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oLCAHXJikCq+WFiLzKBvA7PkmDx5Qx+stmcRKFpXls4dBf3Tqkc0t973/YI7/hXu0JYprT74e7bGvnWE4Xa+sc3Tq/8+NRZu9R096OyYqV12+OfZftMiTFg57DpXs3YKAfcgmme4S3OVKLIIHDAlpfPyAztES+R8nlnXC36cMiIpQvBltCkLgOs//CFfvcWLd7+s9mZWdHAvv03yXPIbKiRxTj85CPthxhUfUYBqZxqPNexxPWd67qdPLl1mMo9C49/dMlRuDQjissCf/2bBv8NzXMzG5lCfnbI0M7Ng3kuZxSw+cRmnZt9rgbMUmHjhciJouMFs6fITfcT1J4MbOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ec7NfqNZbq088V3xIAfxSG/Wrwel46UYEew6/v+yfuQ=;
 b=gZ/EigoKi2tYXyu4QOwZtJve7BHUpDpEVblg751vOnEchZCpY0Z97s9MUBY6swHN9S74j3kPCFZ82krscUfF12KMNRoG4rUDDKjDzVzsuEN/xeVa2jdWx89ROhXCEXv02Sl4YTNqTVIT4p0V9ADw1VfJo5fpYC+W1mpTQ5VCPAXMJs3VjOXldQEPoPyrBLKIspKuBqRbWEyKBiWDRhAQUxNZxnMHvYXwOHlMSGgz3yGEaZdpY2YqUVgoaI6hHbsFL9M/B0vStP7wtAr6i3fdFjL9GKD1BmTjSA24v92r5TRgb3G1sJUarnCJApgUFmgHqEGBadbnO+hhx4EWEbHRTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ec7NfqNZbq088V3xIAfxSG/Wrwel46UYEew6/v+yfuQ=;
 b=lNxUsBqgMUshxO3OhwJNuFLn0FQXc9Oogu25t5pOnjP1hXzgl7Wt1dwZBGcOKIJz7lrHZBncDAGt1ux2RYobpJ+OhngGAxFHR5+g9XK6dSfW1kGuWmHMfUQY47GTekWXzILMXdKWCtYnaHzSPRdkzGuVV1FXan3Lp9hHRAqsgiDGcoPgfBUs4EO/5NLtQGJn4tXWREw4YDivOEbkYwazb4ToSNHa8hxMI3EnPrvXyMVaac/siyZbFQg7piCcRabVripzMxmtLp6Oe6nWAfbSHvJOZUSimNwNqtvA1mWRrXZaq+hSP9kFFsKnQp0F3pJsYoIX9ZuW797OG/btvTqBog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:09:40 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:09:40 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v2 00/17] gpu: nova-core: switch to the r000 GSP firmware
Date: Fri, 11 Dec 2026 15:09:29 +0900
Message-Id: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NwQrCMBBEf6Xs2ZUkrcF68j+kh2az2hVsJalRK
 f1304oXLwMPZt5MEDkIRzgUEwROEmXoM5hNAdS1/YVRfGYwylidA12FQSmF8SkjdUg1leTtfud
 UDXl0D3yW1yo8NV+OD3dlGhfL0ugkjkN4r49JL72fvPyXJ40Kna5syWR9y+bYJ/HSbmm4QTPP8
 wfI55jvvwAAAA==
X-Change-ID: 20261202-b4-r000-switch-c9c3cd685b09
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
X-ClientProxiedBy: TYCPR01CA0127.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::12) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: 9253738c-c376-485b-14b3-08df574d5729
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|10067099003|921020|56012099006|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102130727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: x6Dpnlp+DHXmZ1JIkEP/e7/jlwCkRz6UfenEZo0ta1dtc2haqr82XSUicBg7JB2jcgyg8y1NpsSSgzasqP6UU4YgCAvYURfT5mZInNMhgMq42nPsGyLKo6u5lwUySlunL0zPf6XeR0QOzRWP0V3MC3NxMwmSKm/XlVNuZxo1olW3U3873Dwbf46Sk4VWBU43JW8+ZxqWzG1dByC7/pgQq3kI0PGA0eIFLCNbQVO3ty/e8hQL7aEKwsWWUdsMmUaYr8RRcqcxQiWCAtzGt8LNBBhqcskyGGjsdsEFZ4H/xOzeFl0vpVKTSKuw4DEwjiO6xb7Pe1hyIc+dVuPQ/pHLVO6CfsUAMtSknIkF5F6BybtrOBTU7jBot+ko6IvRzA9BipvGuwAszt01gBwkkBGi8hPXO9J1C8KUAKTuVnA8wrBA/6yygmSECR0/PjklIfMT1Q0wmk/b3LKM2Bs08/6fAIM+WE/U3/pjuTutWFEfdFKTVzWwMwdSKdnbCCM8/2WhCuC1RXIbgHJ0R6ob/ul+PUil03opXikvIOWMMK7RhMWS4EBiQIg/t7MFxWMpoNgGWb93DrJwuaYTDBGPfbI0oNqn/oAhLTH9HLFboDAARPHulftwgSOQZFy0uJk/+Eu/HhutfCS5+N24Na1rfQKfoD4tjEsBENZhd9P9Eu57hd6f5cPxXkMMw3hN41cWNRc/UTKkGf/Hiq51ptgs5DhsKg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(10067099003)(921020)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2NNVGowY2s5NHI5MTl2WHZaQnNrMnRyNEYzWURQWCtPRG1lU0pkcGFBWHp1?=
 =?utf-8?B?ZmZoY3NBVkxVV0JrRmZ0TjliZnYwcTd1V0VTbDE0Z3NEODg0eG1vM3FGL05S?=
 =?utf-8?B?Y3JqTGVGMUUvK1ZXSk9wdmRsc2d5Rmh1Mm9iZ2VSVXBZYXhMUXhZWkJucWVy?=
 =?utf-8?B?OVZZTzVldjd5MTZvVEM4c1VjcXMvNno3MDVuODBCRnNnQ1VrejdFZURpZXFE?=
 =?utf-8?B?dkpSYzI5emhyejRNM0cvM3RwdlFMek9ONUxvMEMwdXZaRUlzR1ovSnpsNXRp?=
 =?utf-8?B?M3hMSVQ0Z0NBNmxydG11aGVWSzlEQUMzMXIvMExsMG9LeTZNeDRJd2JEVGp0?=
 =?utf-8?B?VVhNcGdYbUppcUZQdmZoelhCbkhXanAzaG1USEdZeXBEQW5XUFpDTkxxUzJs?=
 =?utf-8?B?ZzFOMHNMQ0c4MHNpZmJzK3J5NUVhSWZJdVJyclhQRVBLeUNuYW9jWHBROHFH?=
 =?utf-8?B?TGprU1N0MVljVDJGbFVaTnFzUGxmc0U0RFBud3l1ekdkV24rcVZLTUZ1UVpq?=
 =?utf-8?B?ZzNjSjErRkJLTFdhL2YrMWRCUExPVDZSOG16THBwRXJ6ekF2QUEvdWFxaEV3?=
 =?utf-8?B?YWk5S21WbVA5TEY5bGs2eUxRT0ZpalFLdlFOT3BWMk5EYmQzL3NjZUpHcGU2?=
 =?utf-8?B?OUJIYlRJK2I5aWhqdzVHSEE5OVNxb2VkSnNVWHRYVXpEYXZZS1NPZndQM1lT?=
 =?utf-8?B?NVVEcWwzYWgzNE54U0lTbDZST20zakp6bTY3Q1BaUzNpTksxcEM1YkVSUWVn?=
 =?utf-8?B?MW9iSERsQ1NqakhNb1BrU1hjQjRjTUpZeWV1djN2NzRLTFNyenYrbWdkK1Yz?=
 =?utf-8?B?Qmg5WUxaZkIwWStabVU1SzlwOURuSkZZY0tzeGVkTlNjbWF1ZGJPbHExMzNK?=
 =?utf-8?B?UTY3M3ZldUV0NUM0SUU5R3hTNEZGVzQ3WWpMclZtNWk3NGFxK1RxWVMvL2dO?=
 =?utf-8?B?T0M1WFhBNlVrN0t6dHNhQk5uU0xQSnl0ODQ1dWk0b0dqMWpJaEJXMkVYTjVt?=
 =?utf-8?B?R242MzhSamZBTW5oeTVJNWRsc2oxZWdIdU4wODU2OG5NYVlIV3FtUld0NSt3?=
 =?utf-8?B?WGozWmk3d2g4Tlg1NzJlbkJrVHZJeFQ0dVpKUC9xdEZGbTBzQXJIZFR5Z0Nu?=
 =?utf-8?B?VnRhUCtua0MrWGFXellCUElwRmlZQ0ZVTUEwVldlSElraVUydWp2WU82bFRT?=
 =?utf-8?B?MmlyV2p3N09VK0dySHRkckNXbWsvOGJtYk5JSHlnU0YyZStUeHE1Q2lDdnFt?=
 =?utf-8?B?SStrQXVsbzlPU2llMUpoVVV1czlWWG8zM3BYYy9Ha2NCWTNIR1FOazlxQmxE?=
 =?utf-8?B?dXM1UFBONTQ1Q1BkNHYzdk1wdFZLZG9ubkZNU2QzMHFkL2dKQ21Qc3dTUmhn?=
 =?utf-8?B?a2R4ODdoV1lkVk5zakxZUkZkMWkzakc1SDdzWlE1aitlODRMYlAxYlBGUFoy?=
 =?utf-8?B?RkpPRnhaSG5pSWxyTE10ZGxvVUtKY1F4U05EbEQyWGRqbmE1ZUYzVlY0elAz?=
 =?utf-8?B?S3c1bDQyQ2N0c1FvSWE5S0VhOXd3QjMrL3BKN2Rpc3lxY1VidWViSjdZVlhS?=
 =?utf-8?B?VEJmaE9QK1l2eUxjQklCR3BjRFM5UW45cGdSLzN1SmJxL3g3cTRkNHEvcXRZ?=
 =?utf-8?B?S0RpRXFpS3BSSG9JMERMbG5pcDIwcC92NHE0TXR3VmRtVzM0Q3hEalZ5RG9G?=
 =?utf-8?B?bE5uVnJid2tOVHl4N1BGL0NHSkRxc3djaEJGc2t3UDFVTEp3Ny91S0puUDhr?=
 =?utf-8?B?SG53bzQ2Z1krYldKd3BYTWxmNmc4cUhBM0ZpK2FuRFl2TGpPZ2ZuUFErMjk4?=
 =?utf-8?B?M3R2a0RwNG5uZEg3QklrUjY3dG9tQU5CZmgxUm1VUkFHRGc5Zk1JMkZRNnd3?=
 =?utf-8?B?RWlaaE5aZWpWSC9GaVpseFBwMFpndnVOSFpQY1JWU21YakxMdk0zYWQyV0Nk?=
 =?utf-8?B?aDhXbjlhNDUwbTk0dDRGNHRJaFF2VzZnb0VUVS9NNmQvSjdnUjdoN0w1Qk1U?=
 =?utf-8?B?WmxTN0lTdGdhTUVUdFByTzE3ZnZHK0JJbFhGUGhMVTZkYzVkM3NET0NweXhr?=
 =?utf-8?B?am90WCt0S0Y5dEFGU3FPd0lPZ0JadVJiU0JuZ0NHR3F3RFo1dHE4YnpLdHo3?=
 =?utf-8?B?ZzY5MGxOalIzM0lXZHMyYU5RTVZrOWdHRUI1WmdxMnRJNW1NaEd1UXJnTEFw?=
 =?utf-8?B?ayt0SU9uTU1OckZ1SHJBdHA5cncvTVo1N0pWMXZ2Tk5RbnZmT2JnbFJpQ2ha?=
 =?utf-8?B?VnI4L2ZUNWFOUmtmc0liSUI3TEQrMUdOaDArQ1J0ZVN0NmE5Nk0zY1ZKUXRI?=
 =?utf-8?B?T21oODVES2lxZmpEVEZnUkwyczJyczkxVHVxWHFqblBhYnA4ajFqQTJyQXlQ?=
 =?utf-8?Q?qlHyT1XozqmS0LmGugOOVZlt/IRhKTGkpMMUgEhYNr4zM?=
X-MS-Exchange-AntiSpam-MessageData-1: khpqKWCc3bQXiQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9253738c-c376-485b-14b3-08df574d5729
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:09:39.9146 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NLTytQ+7KzDLGZjMYMrvZ93RVVK8FenUZYe5IQgqcbRuLrJFKglT/ZozcQR/sjlcZdvfV5jATN1fRdLAwcnsRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4427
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

This series completes the work started in John's r000 series [1] and
switches nova-core from the r570 GSP firmware to the ABI-stable r000
firmware interface (used by OpenRM 6xx and later).

Because the driver boots a single firmware format, the incompatible
parts of the protocol (queue pointers in BAR0 registers, MCTP/NVDM
element headers, GSP_INIT/GSP_SUSPEND GMC commands, load-and-execute
events, ucodes and state monitor buffers) must switch together. To keep
that switch commit as small and reviewable as possible, everything that
can either run on r570 or be compiled ahead of time is landed first, and
the removal of r570-only code is performed in follow-up patches:

- Patches 1-8 add the remaining r000 building blocks (GSP_INIT with
  SR-IOV VF info, GSP_SUSPEND, and the ucodes loader).
- Patches 9-13 prepare existing code and bindings for the switch while
  remaining compatible with r570.
- Patch 14 performs the atomic switch to the r000 GSP firmware.
- Patches 15-17 delete the now-unused r570 code (GSP sequencer, r570 RPC
  commands, and r570 bindings).

The tree right before patch 14 has been tested to boot on r570, and
patch 14 onwards has been tested to boot on r615 across Turing, Ampere,
and Blackwell.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v2:
- Also use Self::new in Default implementation of Key. (Eliot)
- Use zerocopy::IntoBytes for GspInit payload. (Eliot)
- Use GMC_MAX_PAYLOAD_SIZE for GspInit::MAX_REPLY_SIZE. (Eliot)
- Use bitfield for PCI device and subdevice IDs. (Eliot)
- Send GPU BAR physical addresses and max user VA in GspInitRequest. (Eliot)
- Send host OS type, page size, and sys timer offset in GspInitRequest. (Eliot)
- Add SBufferIter::len and flush_into_kvvec, and use it in GspStaticInfo::read. (Eliot)
- Include patch setting GPU timeout defaults in GSP_INIT. (Eliot)
- Import GspSuspendFlags directly. (Eliot)
- Move the FSP alignment comment update to the r000 switch patch.
- Update obsolete comment. (Eliot)
- Make resume_gsp_rm private after deleting sequencer. (Eliot)
- Keep waiting for GSP suspend even if cmdq drain fails. (Sashiko)
- Use mb(Full) instead of dma_mb(Full) for BAR0 MMIO ordering. (Sashiko)
- Link to v1: https://patch.msgid.link/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com

---
Alexandre Courbot (4):
      gpu: nova-core: gsp: nvkv: add const constructor for Key
      gpu: nova-core: sbuffer: add len and flush_into_kvvec
      gpu: nova-core: gsp: re-export PowerStateLevel from gsp::commands
      gpu: nova-core: gsp: zero-initialize FMC boot parameter structs

Alok Kumar (1):
      gpu: nova-core: send GPU timeout defaults in GSP_INIT

John Hubbard (11):
      gpu: nova-core: gsp: add the GSP_INIT command and its reply
      gpu: nova-core: gsp: add the GSP_SUSPEND request
      gpu: nova-core: firmware: add the ucodes firmware loader
      gpu: nova-core: gsp: define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
      gpu: nova-core: fb: increase Blackwell reserved memory sizes for r000
      gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend
      gpu: nova-core: firmware: add r000 GSP bindings
      gpu: nova-core: switch to the r000 GSP firmware
      gpu: nova-core: gsp: delete the GSP sequencer
      gpu: nova-core: gsp: delete the r570 RPC commands
      gpu: nova-core: firmware: delete the r570 bindings

Zhi Wang (1):
      gpu: nova-core: gsp: populate VF information in GSP_INIT

 Documentation/gpu/nova/core/falcon.rst             |    2 +-
 Documentation/gpu/nova/core/interrupts.rst         |   30 +-
 drivers/gpu/nova-core/fb/hal/gb100.rs              |   23 +-
 drivers/gpu/nova-core/fb/hal/gb202.rs              |    4 +-
 drivers/gpu/nova-core/firmware.rs                  |    7 +-
 drivers/gpu/nova-core/firmware/ucodes.rs           |   65 ++
 drivers/gpu/nova-core/fsp.rs                       |    3 +-
 drivers/gpu/nova-core/gpu.rs                       |    2 +
 drivers/gpu/nova-core/gsp.rs                       |   11 +-
 drivers/gpu/nova-core/gsp/boot.rs                  |   88 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                  |  371 ++++---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              |   26 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              |   42 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs |   10 +-
 drivers/gpu/nova-core/gsp/commands.rs              |    7 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs          |  169 ++++
 drivers/gpu/nova-core/gsp/commands/rpc.rs          |  284 ------
 drivers/gpu/nova-core/gsp/fw.rs                    |  530 ++--------
 drivers/gpu/nova-core/gsp/fw/commands.rs           |  537 +++++-----
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs   |  385 +++++++
 drivers/gpu/nova-core/gsp/fw/r570_144.rs           |   31 -
 drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs  | 1060 --------------------
 drivers/gpu/nova-core/gsp/hal.rs                   |   13 -
 drivers/gpu/nova-core/gsp/hal/tu102.rs             |   12 -
 drivers/gpu/nova-core/gsp/load_exec.rs             |    3 +-
 drivers/gpu/nova-core/gsp/nvkv.rs                  |   11 +-
 drivers/gpu/nova-core/gsp/sequencer.rs             |  353 -------
 drivers/gpu/nova-core/sbuffer.rs                   |   35 +-
 drivers/gpu/nova-core/timer.rs                     |    1 -
 29 files changed, 1376 insertions(+), 2739 deletions(-)
---
base-commit: b398a942e2c825c9e2e0053278ba9a98c8bb4779
change-id: 20261202-b4-r000-switch-c9c3cd685b09

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

