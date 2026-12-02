Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F11606A336
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=yFcUNvs4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7FDC11220A;
	Wed,  2 Dec 2026 14:01:23 +0000 (UTC)
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazon11020102.outbound.protection.outlook.com [52.101.195.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAF7310E5A2
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 14:01:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cIRo3IcoHSqUfDjDdIRJRPeEOe5eRgDOVO+qrzJB/F08mbRyvXOuiPpy/Gih248En9V6HmILEowJtUxihJerO+9IUyTr3D6XKIgEUbkQetH7/DmlnFi/5Hf8l2rngVCI0sLAermFpbrzBxdIQwMWJGFn+TdfSgigi69P2J+t8Sk1jL9JJgqjgXVjyxvuMXel9vCWRGjAuYx8dEnfISfRM2JlRJYWybWD6WT3lLmU3VyY4EHAbzWA5sFE0qPuutPe2BWWr3Hz9pV5We18QkzIK1GYiORsmbxThD2akVmE8N6P8Pp1XPwbGScmk0hM/mH66ryNaGzhr/ccdNsmWQA3Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h/J8eShfi8eGrzfuQnqlbJiIBLSHGF6FVgE6A8dkENM=;
 b=GZ/AZk6MX92exaNk8FTgxJHQtkSND3rL5vEaSTmLCL/WbMVNi/6nAQ1OiJSr7maK2mZLEZuKSaHPYUFpBjt+A2EDc/UJnbtXGvDyLYx/d4KtTzuSViVTdIrILbkryNuS8r878GCEx6JwpdgLNCSRk3UGXr7mPwXjCY0O5FbgZAY//IkXcZMojgWj/NfHql63wuFwM6U6ds2HC+os5oVEt9JEKvQzw8Napk6B+vAcskLrFevL8Id5TugdI4G0spSCpcJLM2g145FsW8cjQWnYQdfmUx6PkogKDalw1VRKCQqD+83BNM+moewIsCkeA6YCLeOhmQIUI0B+eIivT0Smuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h/J8eShfi8eGrzfuQnqlbJiIBLSHGF6FVgE6A8dkENM=;
 b=yFcUNvs4nFywG7QdcV2JluTtYFOcLANGNxDKZ/UhISUHNGVgtv82OUVJlSsVfpr/yd7Ltl4lzdPVbJcf6mzokOfOymcCApXkh47jwG3hvv6ze+iGsO3O98+CRYsKUQCT1U/PFLklspw8UaJaaUWnDx/CJQj0zhDx+Sm/KKPzGSE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO4P265MB6154.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:27a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:01:09 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:01:09 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 14:01:07 +0000
Message-Id: <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
Subject: Re: [PATCH v4 0/5] Rust VFIO PCI support and NVIDIA vGPU driver
From: "Gary Guo" <gary@garyguo.net>
To: "Simon Song" <xinmengs@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
In-Reply-To: <20261127224928.1511382-1-xinmengs@nvidia.com>
X-ClientProxiedBy: LO6P123CA0049.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:310::9) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO4P265MB6154:EE_
X-MS-Office365-Filtering-Correlation-Id: e1c55ecf-a1f7-457b-6916-08df507cb71a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|7416014|1800799024|366016|23010399003|5023799004|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021130227099003|261021135927099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261022115727099003|261028144727099003|261102123227099003|261026140227099003|261026130827099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: FrbClaKBd4OwEeQIijkKlEeL4y69B588OJ+pn439KlfLVCj+sZ+eTkFrJ0wSTf7zAwRYUmXd0AgVhXlQ9KbiZqJ4nIOxB173fQzenqgtrjfiSYkeSzj1nRpKb0qrN+VxB2oadx6rm2lrV1vfR5wYQmMLaZKiX+dR+fyVRQxOMuCGl9l77h4ipnOHFOdc2X8GBgEhF8OFyvR/7orn4Bb5SQSzoLLkKduR4z5rhNRwkj5bmxOUxX6ruSMgD0c25a4b/9EBBIBLcxkhstzt7qmkQdG2fJaovqjiguI98zlsfe+yVyoGMfkXcMQLMBQ+Q63l691VQD2vidGfoWWfhS4rxD8dKHRszBcknIRrPXmEqN1E3QYUzJvmrhJx/9e0LH08GDSSm3sgmDgCS+r5YO43lOON46R0zPGYHFYQJI45VetIjjGcfpLgEUNltZNQnxhp95nqGYylCfAlVKdOhuISsMFw9ttcchqVmn8A9hg0R/yO52u1FVhQZqAiCzqYixOfDYbz+21AvJ+tU0RTFmTy/fsHjnY3XN229RiO93q1VlZkfvFcKO+6Qpwy9XlUbkBCaG8cROtLqjCtaMmU7DIGSvcNcXo0unbq05Dnx9s5Ke0FUR8Vcn3tYPKMLNFTq9M6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021130227099003)(261021135927099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261022115727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026130827099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjVzUGd3RE1ya2dNTVJ2aFFmSmlSTDJmOWRoTmowNnNzcFduMG1MN1lKQVQz?=
 =?utf-8?B?SG42dDZXU0lZTHZSMlArOS9iS04xdXlQcmE5bHpmMXB4VmJURUttZTNPU1Bu?=
 =?utf-8?B?cERNZUVPTG12M1RXT2NpKy9GaE42WU5xamVTaVRUL2dEUXhXYjQ4dzRsT0Fx?=
 =?utf-8?B?NVJxZys3amdWaFBWQytXalIvSy9XTnpJT0JDdiswRmJGbmRONXNNY2N4R29h?=
 =?utf-8?B?S3RodTFMQlI4UE1YK0tqT1BjYkdxcUdRUXpHc0tZVWs4ZVEyem1LTDY4Mmx0?=
 =?utf-8?B?NUFUSU42KzZTYjNxN0QxWk52Nk5uc3U2cnNBcVp0a2pUNDJva3hxaFQzTGJK?=
 =?utf-8?B?Wkp0LzU5ZXBxYWJ2WmJzYk5sQmtQRmJaMVlVdFdTbjBoS1lHeDFyeThyNDFE?=
 =?utf-8?B?NVNjZE1HUFR1VjZQOFp5eWplYzJpMWNkUHRzcGJWRjl3UWM0M0VDbk9QSmxj?=
 =?utf-8?B?U2tNcEUwcjlDVmUzMHlBcDg3Y3RlWkNIY0JtdnpxVXFpL1JNMm0vUUpwUUVJ?=
 =?utf-8?B?MytoS3JFeXNTcVVUSXlPM3ZPUXVTKy9YTkkycDV5L3kyZ09SMkx4d21GOGxI?=
 =?utf-8?B?M1ZKQzBWWFpaRkgxNFYvb1F4SldqNzNkU0RLN0RNU3lESnlUbEE3QjVYeG1p?=
 =?utf-8?B?L09qTzdEa0RxU09CanNYUU5TbzlGeTVLTUQ0ZnNINXpzcHJxUngxMm5kK0ZZ?=
 =?utf-8?B?Q0hJRUx0Tm9aanEzYUpPRVlYVFd2RERGWmw0REpZTmVodytYaGwvQlhNT2tm?=
 =?utf-8?B?QVNFbWw3ZmRuMUQ5ZmoxL3pvYTVPK3dLZVBEUHFGNElZUXRQRDBhNGZENHZG?=
 =?utf-8?B?bFprMHJnc3o5cE5xNG8wcG1ueGREdWs3R0x4Zm0vekRibXR2UGIvMWRCNTZZ?=
 =?utf-8?B?d05NYzR2eFNhSWpsZXBmcngxWlVCLzVsRnFLcDhKaDBIcCtMWElPNndBUkFB?=
 =?utf-8?B?Q2xkd3VZdHkyL1RRV0ZOZWNPcmp5SUNDTWdQZWRVeGdrVWFqNW1HMXRCZ0s1?=
 =?utf-8?B?U3lDa0RqcERFV2Eyd1BTVExzV2I1VFgxQkhreDhDRFRoV0JwYzNEb2dNTEVv?=
 =?utf-8?B?RUw4bnNMc3RsU3hqL09sdVA4M090M09hcmt3M1dIRWNhYWlzMkxLZHdGV0pV?=
 =?utf-8?B?QXc3UXhxUUFpNGVpUndjYnFaek8vV1FaTWhPRkdJTGZNMldSTCtLZzJTNDJN?=
 =?utf-8?B?cHRmbEgrK3o5Z3hCazZZMXI3UCt3TTBXT2c3TUNIYzZWQVdJNTE4ZXJlSVhN?=
 =?utf-8?B?UDd6bDhISHQyLzlMeHZHeXZMSmVtYzRkLzdUeEx1R1c5OS9VWjRhcmkzVVo4?=
 =?utf-8?B?VGtvOE40Nnc2bVJ1Z1UrcDBRVFNsODZqL2FwSWxabGhBek5ZdGxzenpMT0dn?=
 =?utf-8?B?dW1SM2dNK05FOE42b0UzQXViNHZNKzFSS1I1RkJhUERwM1E1TmFNelBKRWFa?=
 =?utf-8?B?L3U1b2lCZFdWSXR5Y1lGK2pKa2NLOURoVXExWXpBV1gzZ2hHY2h0SzJQMzU2?=
 =?utf-8?B?Mm5WQTFSTmlyWmx1RjJoM0dleEtUUHdVc3VYdXN0WXVLc1ZHVTQvVXZKUHVS?=
 =?utf-8?B?NFdOR2VVMHczVWM1UUtYS3JVM01JSVVZSUVPeWEvbHFtRWVLa0trRittOE9B?=
 =?utf-8?B?UGd1UEdBUll4Qk0vbHJPdWpFT0lnaFFqOE5WckNiQi9PSWk1WVhZQnlubytO?=
 =?utf-8?B?VGRWVHZ4eXBSMGU1L0dMWmtFaGNIUDVBYWlxTmozSDFMa3hucmRsdUpOZjdy?=
 =?utf-8?B?eXN2Wmh3QUJMUEkwM3RpZERwNVA2Z1ZPeFVZRm1XdmFDc1ExdzBLYmNYK2E4?=
 =?utf-8?B?Ymw2a2FvbHFNNVo0UUt5NTVWdlF6dFF0NDNoWDRPZkFBMkJWeTkyS3N2UGNX?=
 =?utf-8?B?SWNJWGN2SWtkeGk2UXBDVUNyU1ZoQXllNzFHV2xPSExYWUM5WWxVSDNvZUkx?=
 =?utf-8?B?NlZNbU03NEJSdmgwdzZQR004WGxXeDRZcUxCNG1lVzNoSUJmbHIyM0dNOEwz?=
 =?utf-8?B?QmdjZTJmM09yVU9tODQ0RE9QZC9MVUZlbGVGM0k5elFsQXpJZ0RRcFNHRUdv?=
 =?utf-8?B?UU4vWWdwL2pybmNsWnhqNk1IRUtsOWxEKzdJTWo2VStpSkt1MUpaMjZXdDQ4?=
 =?utf-8?B?WHZFS0x6Rm9rWnNCbEFSejcxdWsrUmVYajYxU1pRZFFPaTZ2R2kvcW55OExh?=
 =?utf-8?B?SzdVS1dhMXRlREMyU3VjbWxDL042TCtMMFkwQTdsL3FtOTBOdWtWc1pjeTRW?=
 =?utf-8?B?di9qRkN3MnVOM1JhSjlIeHhURy9RTzVKUHh2VWxnUDF0VWRoem9EVDVZdVR5?=
 =?utf-8?B?VlkxajBXUU54UTFobzVJMEc0VlRMZ2piSW5qTkRkVWZMTWgzTytBZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: e1c55ecf-a1f7-457b-6916-08df507cb71a
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:01:08.9437 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7R0iOELQdBRn22BpkOQ4DpYmxxZdab681pyEIXG/0tuIc1d/CHWc0pawfL54vzCrZjX18c9G4i98TfI1BgxibQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO4P265MB6154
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 27, 2026 at 10:49 PM GMT, Simon Song wrote:
> This is v4 of the Rust VFIO PCI abstractions and the NVIDIA VFIO variant
> driver [1]. The driver uses nova-core's typed SR-IOV PF interface to
> create, reset and release vGPU instances while VFIO provides userspace
> access to the PCI device.
>
> Patches 1-5 of v3 were applied to driver-core-next, so this version
> carries the remaining patches. Patch 1 adds the VFIO device handling
> common to all buses. Patch 2 adds two VmaRef accessors for patch 3, the
> VFIO PCI abstractions. Patch 4 publishes the typed Nova PF interface,
> and patch 5 adds the NVIDIA VFIO variant driver.
>
> This series is based on driver-core-next. Patches 1-3 need nothing else.
> Patches 4 and 5 also depend on v5 of Alok's vGPU manager series [2] and
> can follow once it has landed.
>
> Runtime PM is still not part of this series. It will follow once the
> generic Rust runtime PM support [3] and the PCI bus handling for it are
> available. Until then, vfio::pci::Registration keeps the device runtime
> active while it is registered.
>
> Link: https://lore.kernel.org/nova-gpu/20261119215046.2892839-1-xinmengs@=
nvidia.com/ [1]
> Link: https://lore.kernel.org/nova-gpu/20261124135937.18583-1-alkumar@nvi=
dia.com/ [2]
> Link: https://lore.kernel.org/all/20261124113555.2480381-1-beata.michalsk=
a@arm.com/ [3]
>
> Danilo Krummrich (2):
>   rust: vfio: add PCI variant driver abstractions
>   vfio/nova-vgpu: add the Rust VFIO variant driver
>
> Simon Song (1):
>   rust: mm: add VmaRef::size() and VmaRef::pgoff()
>
> Zhi Wang (2):
>   rust: vfio: add common VFIO device handling
>   gpu: nova-core: publish typed SR-IOV PF APIs
>
>  drivers/gpu/Makefile                    |  15 +-
>  drivers/gpu/nova-core/driver.rs         |  34 +-
>  drivers/gpu/nova-core/nova_core.rs      |   3 +-
>  drivers/gpu/nova-core/vgpu.rs           |   1 -
>  drivers/gpu/nova-core/vgpu/vgpu_api.rs  | 171 +++--
>  drivers/vfio/pci/Kconfig                |   2 +
>  drivers/vfio/pci/Makefile               |   2 +
>  drivers/vfio/pci/nova-vgpu/Kconfig      |  20 +
>  drivers/vfio/pci/nova-vgpu/Makefile     |   3 +
>  drivers/vfio/pci/nova-vgpu/nova_vgpu.rs | 418 ++++++++++++
>  rust/bindings/bindings_helper.h         |   4 +
>  rust/kernel/lib.rs                      |   2 +
>  rust/kernel/mm/virt.rs                  |  14 +
>  rust/kernel/pci.rs                      |  12 +
>  rust/kernel/vfio.rs                     | 462 ++++++++++++++
>  rust/kernel/vfio/pci.rs                 | 812 ++++++++++++++++++++++++
>  16 files changed, 1930 insertions(+), 45 deletions(-)
>  create mode 100644 drivers/vfio/pci/nova-vgpu/Kconfig
>  create mode 100644 drivers/vfio/pci/nova-vgpu/Makefile
>  create mode 100644 drivers/vfio/pci/nova-vgpu/nova_vgpu.rs
>  create mode 100644 rust/kernel/vfio.rs
>  create mode 100644 rust/kernel/vfio/pci.rs

Which tree is this created against? This doesn't apply against rust-next,
linux-next nor drm-rust-next.

I checked that the status of all 4 versions of the series is "Failed to App=
ly"
on Sashiko so this series never went through Sashiko review.

Best,
Gary
