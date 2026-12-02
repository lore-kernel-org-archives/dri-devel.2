Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E1B606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=J5jaK2jI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6BB610E5CF;
	Wed,  2 Dec 2026 14:15:08 +0000 (UTC)
Received: from CWXP265CU010.outbound.protection.outlook.com
 (mail-ukwestazon11022089.outbound.protection.outlook.com [52.101.101.89])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FAFF10E5CF
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 14:15:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dEbJpTJMt65nAaHHH3GdAaog1ZoXzbwkCwlUGhw1ypBmx3hQfxNyuNl6TLiQsgHURMwikGx1CQQG6dEeefGfuGKxuiOOEPmR4/I9POSroKrH3DEGy7EMLdtxFcNmvTbRzlNQ61n5e5Xfd5uB1r15wvrfD6veE70ExZZ1w4UzwkiujmFAZ6THaV56Pcex3hIqqNNQTDpZ2xH+pS7ZAlOdQjVgeMUw0ZZwi7EhaBdm6NREOS/aIB8mULeeW7RBbE51TxhD8AeutFkWvrHf01EVlgKaZM0MqdIJoBcTqpqTCU1Ml2om8KH0GXjSVobhCWSbgQhYyFBiYX309p1uog7bJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wCs7j08uF9YYBwz/xYFJYhlO1cvarGot3l4rViefqFk=;
 b=TnF5R7nvpa5Ho1xIoTKAu3H8wmF6npqElPHv7oPE3FfNjNm2BcZDE2n+CWS+mCYbN+/4hrw/ye8zHmOzVQiFGTSudPDa7GROP0IzeLzU9yT+nQQdonDD3+r98JIcd5bFYaV7+mRWHn/ttaKjUWU4RXSN7aieaUhPsgBOh1mSj9bdTEyir/zJ+lpgf+k9JOvaYXzgtlzWi4BW33UC4g9+VyND2ZoD4v5yvKdpPkp+76fbkg2OKW9ExdZKbzVI4FSWFUA/999l6swAEpEQ/t49z+1wkvGv4A0UVyqqWUlxgjhkvOI78jXEgu1J/QXVf8/1IOMbKHtD5eZ9S/RdZboEaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wCs7j08uF9YYBwz/xYFJYhlO1cvarGot3l4rViefqFk=;
 b=J5jaK2jIJTGvzplIvRhZCGaafLWRNUksBnP6PcA9jqD05oSYBjmwHEKaf+CcFXkCeVEeCc/oEkW5FXPRsUJRdJ/s2LdfzWl7F/cB+Qq4SOK7MkTOBBzSO0EIfkKauo0hRKBCG/S5EEH+r/C5Px6jpaxUk3eLO0d5+L2MsEaqQKQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB7847.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:214::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:14:55 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:14:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 14:14:54 +0000
Message-Id: <DNAB5Z4K0J7P.2DPSWHTLXOW6E@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Gary Guo" <gary@garyguo.net>, "Simon Song" <xinmengs@nvidia.com>,
 <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <cjia@nvidia.com>,
 <smitra@nvidia.com>, <kjaju@nvidia.com>, <alkumar@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
Subject: Re: [PATCH v4 0/5] Rust VFIO PCI support and NVIDIA vGPU driver
X-Mailer: aerc 0.22.0
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
In-Reply-To: <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
X-ClientProxiedBy: LO4P265CA0129.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c6::20) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB7847:EE_
X-MS-Office365-Filtering-Correlation-Id: f25ab1a7-2540-4219-53b6-08df507ea3a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|7416014|1800799024|366016|23010399003|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021130227099003|261021135927099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261022115727099003|261028144727099003|261102123227099003|261026140227099003|261026130827099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: ginIrv3a3irl+iuILfEvw8PkMqrTGVWNW/g/NYcluDm2FYnXcFcBBUQo8IDrkQ/cuQfQGKK3GxGVsDipB8ztMSlRyh3rMEKZd13eLlIuGcQ5LrW8dYX5Uyug/UYOIIoFmmpvtMzloa+zhs85gQY4RAEEPETcsdN2j0QUFdxY7HBf7hMU9jt59K1U6E1UdBM0H4SggJM/suXEVlY1Trjp8watWQkfUn2GNIZ5yrgg9XQS2jUobVChzILzaAIUlC2066mhb185P97Kkf+hQDiwyu4x/uBGMvpuNkVeV6bTFqrYp4/qHsKpEl1SYrIgA042UxB42ZpCSqwf46WMz0+iIisenTTLadG2iESs4piWLwQGKWDX+6BN17FezT5BvHwXhEhOFpS7HSvHxLUfUe3eM7MflQgyKd7n3FqXFcnh/4M9WoG70x92GNgjXdo9ICL3jjhYjK1qND/5Cq8zBnVp9dJK9Bz6srvbcRTO5C6SMI6fDnbIRN2RdUMtZ373iS+07Gyl09/2UwpaV3YsmiD9R0yYkyNVdB9ME66uwn46M47rWZaJgihePR6QTOgvhQPSJOOFMokQJxMe/TJuXKR+M94PkVoIT9LAfgHgwTqUc7IYJeLk00CLBQe8Jtha3DFB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021130227099003)(261021135927099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261022115727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026130827099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QndZVmU3N2FCSUREbDVtMTNxd0x5ZG9xQUwrOGFMQkhyYkpPQWJqSlR4ekFG?=
 =?utf-8?B?ODFLUVRmMDJ5TXJqLzN6QTZySXg3V0JoSUdIUVFGMkpXa0tEdmxNYTFUZVNK?=
 =?utf-8?B?em5MSU9id201QUxuMlBEOWxhQ2s5TnBreXovZFRMMVhPaVpHbklJV2FLRUc2?=
 =?utf-8?B?alpFUmQyL0NTRS9FdjdxNXZpbktqajRWcjJxVWQxRkx4aDRTOGFld3Z4VkRI?=
 =?utf-8?B?MEVyeFhMMmVBT1RrTzl1RTlPQmZmVGVMc0dxR25lQ3N0eWpnTlZYNFA0VmJa?=
 =?utf-8?B?dWRJc0RqK2xVM1JJWG5TMkZpUWlBdXZIalUvL2oyd2lqZmJSVFNGL3FkUFRr?=
 =?utf-8?B?Q2VPRCtPWDZZdHFKM2t6d3Z0N05heTBXNGtxUzhTSHkrd2NNekNlNFhRSlRi?=
 =?utf-8?B?bVpEOWFnZjhEdXR5TlA3NEVyUzNac1J2TjVsdEV6ZlEycnBJMnZqUTE1NWtF?=
 =?utf-8?B?SDJWdk5hc1BtWG56dTdRekRTSFlYVE9sQ3pQMG82REZEcE10N3ZTVHlPeUFW?=
 =?utf-8?B?QUVxamFjbjFVSGxvZU9LelFGTkNUUWMzN0txY24yQ2w0SDRYWVE1K2NoZ1Nt?=
 =?utf-8?B?VFg4Z1BaWHZ3a1VYQ2dOL3o1L1lGc0JjbTVyK0pJSkRWNnVQZk9XN1VGZWEr?=
 =?utf-8?B?SDZIbC9oOTZrMmdLeVNPOGQ1TzNMZFE3WHY0VXQrSGhYNCtDVFFHYmgzRkFE?=
 =?utf-8?B?UlpSa3prbjF6ZEZSNTJEMmw1SWwxUHVwWHNMNkFGTm5ZdUhzVmNLUG1YZ09F?=
 =?utf-8?B?UmVWbU9pTnZrK2hKVEVvSlB1VS9DLzFtN1RUeFYwcGN0ZEdoM3VLeE9QTHZS?=
 =?utf-8?B?a3lVSmNjTnluYTV5V1F2dUxqZFVwNXF4V2g0TmppY2VmNHJrQktiaFFhVzk1?=
 =?utf-8?B?YlA5aFRTNXl6ak9OdHdrcjkrTGlHbGJTWm03b2JyV1ZsYk1rV1UwTjY5WWhq?=
 =?utf-8?B?US9PTzFPNHh6UldDZm9mR1NZdDFQMkFtL2xWSUpoa0lySVZuQjdMQ3ViUjB1?=
 =?utf-8?B?WFdKbks3cGtYeHYzMnR1NTdhaXcxSGJBalFBOW9LREU3dHliL0xiS3pROCtR?=
 =?utf-8?B?Z1VCbjAwdWFGaVB2SzVHMHl2dFcxTDhFL2M0bHN0L0NnREIwdVZQQThTUkZG?=
 =?utf-8?B?U21GLy9qbWJqVmlHT2xwUit2LzljY1YzMVZ6OXJPSitSM0hGdFRFckl1b2xu?=
 =?utf-8?B?dG5VOC8raTFQejhyYnVvM1BDT3JNcnZVUERmVThsZ3JoNU1wL1lJSXlCT3kr?=
 =?utf-8?B?VzdXZ2Z5aitMVFVoWUc3blB4a3k5Z3JuT01JWHdvWEt0WmlQSXJYTEQxSHd2?=
 =?utf-8?B?eWdQbHlrYUNmdjhRRHk3NTc4RUN5Wk1DaTQzTHQ5dkd6RVpOc0IzNyt5Y1BI?=
 =?utf-8?B?R1VVRWZFcVBFOUk2anNmUTN0SWVJZDJYK2ZsaklsWmErSlB6SnptbjJIMDRp?=
 =?utf-8?B?bmhMbi9oQ0NrVW5NMmY0NVRJMzBBQzA4ZXk1OWVUc3pXVy9rWHZLcDFNajF0?=
 =?utf-8?B?bTVrWkdHbFdFVnI3NmY1OEVaK0FOWUVBbjQxNTMrV3dYd25oelRENUFBSzZw?=
 =?utf-8?B?VFkwTUt0UzFaWjJWQkF4dm5OYWE1MlNGNTRkWXlGWTFtSnIxZXMveVJCbDF4?=
 =?utf-8?B?T044V1VMRjhvVTVVdlh5aWUzTlVGU2dNbDhSUm5KU1A4ckRXZVJxaXp4QnM1?=
 =?utf-8?B?bHhoTktVVTJIRCt5U1FEUE1VdlpDeEI1NnFtY09GRGhROTdNOFZtcFFGRGgv?=
 =?utf-8?B?VkZtSXN4dHl6WEhLWlhlK2JaTnA4djl4QVdhV0RoV0F1cGJMVVdtSWc4Zkt6?=
 =?utf-8?B?MWZURndWWlhoL09KL1Y5U3VlOGZyNmdRazZyZ2U1TzdHTm4wV1NFUVdmYS9h?=
 =?utf-8?B?WDlESTlpZXJKU3B4OVVqTjA5aThFYjZETStWMmRMQzAyNzV2VHJqSXlPMWh4?=
 =?utf-8?B?czN4M2xiVWx0bzJONE9ZNUpEMjFtc1lnRm5Uc1M4WmRUNjFEaUJST1VjdUFo?=
 =?utf-8?B?ZjVaTC9HZk5rNHh4dmFRUnptRGZreTJpa3lvaVFHUUF6VU5VNHdnaHhIUitH?=
 =?utf-8?B?czgzeW5FSkV2SVB1MUVMZG1JRkdXdS8xMkJCb1ZsT3hHLzFzT1VUdDN0VFNQ?=
 =?utf-8?B?TW5HdEl3bk9zaitoQy84RUJpS3pMZWNnWGtDYUFTbE83Uis3MnY1aU5NYStS?=
 =?utf-8?B?VXFEN09uSzltVkt5UmhjWVltc2ZGb3V3dXJCOW5MVUs1TlYwN0ZQVUJqRzlj?=
 =?utf-8?B?OXVvVVlDNzF5cm1PVG81RGhJVG9WUnRyRmRtTm5PMkRWZVRQQ0NWc3cvWFdp?=
 =?utf-8?B?aGZUVHh6YXc4ZkxsdmJicUpQa2xBbVlMVzJuVG4wN2h3RXhEV1BlQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: f25ab1a7-2540-4219-53b6-08df507ea3a5
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:14:55.2856 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eQUZA0XNs3C3mjD0FHgl8/hbVuBgGfumcOZw5GfuZTPR2KlbM/xyoxIu/RCzCgGJJ8+gjmKr4fjEtLMBbT6aow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7847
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

On Wed Dec 2, 2026 at 2:01 PM GMT, Gary Guo wrote:
> On Fri Nov 27, 2026 at 10:49 PM GMT, Simon Song wrote:
>> This is v4 of the Rust VFIO PCI abstractions and the NVIDIA VFIO variant
>> driver [1]. The driver uses nova-core's typed SR-IOV PF interface to
>> create, reset and release vGPU instances while VFIO provides userspace
>> access to the PCI device.
>>
>> Patches 1-5 of v3 were applied to driver-core-next, so this version
>> carries the remaining patches. Patch 1 adds the VFIO device handling
>> common to all buses. Patch 2 adds two VmaRef accessors for patch 3, the
>> VFIO PCI abstractions. Patch 4 publishes the typed Nova PF interface,
>> and patch 5 adds the NVIDIA VFIO variant driver.
>>
>> This series is based on driver-core-next. Patches 1-3 need nothing else.
>> Patches 4 and 5 also depend on v5 of Alok's vGPU manager series [2] and
>> can follow once it has landed.
>>
>> Runtime PM is still not part of this series. It will follow once the
>> generic Rust runtime PM support [3] and the PCI bus handling for it are
>> available. Until then, vfio::pci::Registration keeps the device runtime
>> active while it is registered.
>>
>> Link: https://lore.kernel.org/nova-gpu/20261119215046.2892839-1-xinmengs=
@nvidia.com/ [1]
>> Link: https://lore.kernel.org/nova-gpu/20261124135937.18583-1-alkumar@nv=
idia.com/ [2]
>> Link: https://lore.kernel.org/all/20261124113555.2480381-1-beata.michals=
ka@arm.com/ [3]
>>
>> Danilo Krummrich (2):
>>   rust: vfio: add PCI variant driver abstractions
>>   vfio/nova-vgpu: add the Rust VFIO variant driver
>>
>> Simon Song (1):
>>   rust: mm: add VmaRef::size() and VmaRef::pgoff()
>>
>> Zhi Wang (2):
>>   rust: vfio: add common VFIO device handling
>>   gpu: nova-core: publish typed SR-IOV PF APIs
>>
>>  drivers/gpu/Makefile                    |  15 +-
>>  drivers/gpu/nova-core/driver.rs         |  34 +-
>>  drivers/gpu/nova-core/nova_core.rs      |   3 +-
>>  drivers/gpu/nova-core/vgpu.rs           |   1 -
>>  drivers/gpu/nova-core/vgpu/vgpu_api.rs  | 171 +++--
>>  drivers/vfio/pci/Kconfig                |   2 +
>>  drivers/vfio/pci/Makefile               |   2 +
>>  drivers/vfio/pci/nova-vgpu/Kconfig      |  20 +
>>  drivers/vfio/pci/nova-vgpu/Makefile     |   3 +
>>  drivers/vfio/pci/nova-vgpu/nova_vgpu.rs | 418 ++++++++++++
>>  rust/bindings/bindings_helper.h         |   4 +
>>  rust/kernel/lib.rs                      |   2 +
>>  rust/kernel/mm/virt.rs                  |  14 +
>>  rust/kernel/pci.rs                      |  12 +
>>  rust/kernel/vfio.rs                     | 462 ++++++++++++++
>>  rust/kernel/vfio/pci.rs                 | 812 ++++++++++++++++++++++++
>>  16 files changed, 1930 insertions(+), 45 deletions(-)
>>  create mode 100644 drivers/vfio/pci/nova-vgpu/Kconfig
>>  create mode 100644 drivers/vfio/pci/nova-vgpu/Makefile
>>  create mode 100644 drivers/vfio/pci/nova-vgpu/nova_vgpu.rs
>>  create mode 100644 rust/kernel/vfio.rs
>>  create mode 100644 rust/kernel/vfio/pci.rs
>
> Which tree is this created against? This doesn't apply against rust-next,
> linux-next nor drm-rust-next.
>
> I checked that the status of all 4 versions of the series is "Failed to A=
pply"
> on Sashiko so this series never went through Sashiko review.

Some additional (hopefully helpful) information then just complaints:

You should include base tree information in your series. See
https://git-scm.com/docs/git-format-patch. This means a base-commit tag and
prerequisite-patch-id tags for all dependencies. B4/Sashiko/Kernel test rob=
ot
can use these information to discover the proper base tree and required pat=
ches
so your changes can be tested and reviewed.

If you use b4 to manage your patches, it has dependency management tool so =
this
can all be automated: https://b4.docs.kernel.org/en/latest/contributor/prep=
.html

Best,
Gary
