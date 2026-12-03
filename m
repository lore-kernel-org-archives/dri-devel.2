Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273EA606A330
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pN9KqE1J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8619310E6FF;
	Thu,  3 Dec 2026 02:24:21 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010040.outbound.protection.outlook.com [52.101.56.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41DF310EB39;
 Thu,  3 Dec 2026 02:24:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZYj6PKqZy5kohpUh1Oy0gOGRkmznPGV0zD2Kkqs7Bjtd040pOIG5crz+fjLqBVpLh9MkLjfzC6NyNOE5BRkvnW3fBpWSZRbb/64dmAt51LWxZyMEdWvpqtSRM4etpDjKC0IpG3GDk5VaUOnCHfU7QvZSHR+xNNBliVohWZ0OkxJl0hKyseQBzZe55MNVi5UnaxPEnCyS3E1cIPEfFVmqHJ1I78B8rXVjECd3PsHuzRo+1/4waxG45Xo4TEXWBZ15isi2bv1jKtVSZfjQyATB31sUmdp+0/ntOwLJ65QAM7rJ2TOBJl5wAyU8Sd0sFY4qaSd+LH7838hKuz6JHc7tug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QpVqh6IzwDbKV5nAjDDMqTXSOpJRZYfvnhphFmj4LA0=;
 b=dXZM30J5y/WG2e4TdVdZKmZbg8iXqc4umtwo7KXzsDXh97sCUmYC9dYkI5HgVISpF/MPhJrlRb21JIi5eOQlaltvrzGxt8Doby3iwy8HNXKWw1wVFmZSXAOdF8VCivGW0XNfhM8JCOlaYhJxF6sroq2Tm27dAlFpOVNYqi6+DHxwl+R90TTKhVYMEX/XhoBs+R+BXKI6H/0TbqdU/Iz7YBLJDcEFhOKG88CduCloichKc4iWjiwyKX7H+goqwXtcIn0uygA8hQENLkXGXXvyul2eS029OGfu7y+BKogI8duAhh2RcaRVE4m+xGyEvDcbrSvX73Fo1xJZol4ntWHkig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QpVqh6IzwDbKV5nAjDDMqTXSOpJRZYfvnhphFmj4LA0=;
 b=pN9KqE1JaZAsI/60pC06E9XY0L+H8je/CQtKSpyFbHzVrZdvu6l72GBdY8m1VZjNrh6JCRjXj91decXEv0jtNW4IJY35JLVUc+25+6ZXotITgoKPG/eBfOAVx/N4/3D0rSuYdWi3hcDea8Vxl5PmQ/TwYPiXHkiflvuxTDkU7Kw7VrXZOxdd55JtR8uTdCbp0K6rzRorvnzjXpouyBcMvDPt+Kg4qkgzNAbOWQsIMjVY8ngJIKzeiN0JRGL3tF6r6Bk5TdOoMMUJTwMY+J1bjqtI/zcG5VDIuJMz2HPgqV15QLIYHXpfLdUk76LZKZagBz1UYwHgYK4HPp4G61WJ9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 LY0PR12MB943461.namprd12.prod.outlook.com (2603:10b6:404:231::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:24:11 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:24:11 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 11:24:07 +0900
Message-Id: <DNAQOB034YOD.1XYCZZQSTLD5Y@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
 <xinmengs@nvidia.com>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v6 02/34] gpu: nova-core: gsp: pass boot context through
 setup helpers
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <cover.1796191007.git.alkumar@nvidia.com>
 <b9c20b62563939f7d66ea6b81218e34e744d88b6.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <b9c20b62563939f7d66ea6b81218e34e744d88b6.1796191007.git.alkumar@nvidia.com>
X-ClientProxiedBy: TYCP286CA0054.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b5::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|LY0PR12MB943461:EE_
X-MS-Office365-Filtering-Correlation-Id: cf3b24d5-bbf6-4a8b-fb6c-08df50e4841f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: SQv7yivYipzZ1hyPA+T4dhkF8wTLVUD42AzzZPqrlhSBhtU3Pak74jfnKPqXLXyv27aCewEzWw2n0nZp3BOKcZTa2fSOKHsDpoDHmQq882FPMxlHI87AG79cOyjs6KWDXdSnx6cToDY41J/+GS6X8hnjqLj4Kc1xRoHCSiLF9Sd67I2TF/QjIAzWT4maQt82gda3dMK+doYS0RpXPO6CqOtvTK6jgEjykOmZtGKJOJQdlIHhnzfg1c2EiwUWGoBptsHiUrdqywJBl3Qso9l9Cj+bEUtsvT567fVram3XK5dPrncDT17PgXXSHB0BusS9la8x00DUOcnwBIlbVO6oaUy4RW/Jpj9Pd8t/FQCTVgcU5jILBRNa4ly7OHKG6QKHCKPSMsHDvayHUUc29Vw65Irxtxtu8V0mzwTMy5WBYLXYh5QjWaj6M09F87UXX89/Vg66usb6ge4xS1R+Y3CvkQWdKnKcEYAc7krawIssFE2qzRgZzrcZoG4ZNXD19qQTVHpDnJl4pUl4z78YE+gg/3EvDHZxoc71Mt0cjxlhByjbWI4x+YzQAOBW/ZrfDhBX82nvNRn0W25sxvHFi2pIhfIcL5kawjTYaYHYox+Dkrh1MvKvDc5Ryg+rDTAlUU9EfmO7gQe6X0ZSVH6iweRVthoHMLpRRY0UkSf2IPoz95c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OTIvbFJGNjhkeC9xcU1mUE4wQUZLcmM0ZUYrSzBOTHQ2VE1VR2VONmx0dUpk?=
 =?utf-8?B?elhKVnhxM0NSU24xbEVLcm0wMXVYUjZaT0pNVmJrYUZ2bUY3QnFUZVYrUnZQ?=
 =?utf-8?B?WkpWR1d2NlZzUGVTR2x1VnJ4TDQwKy8xQjU1dlFBRUdOeXRiS3MrYUNkaTBt?=
 =?utf-8?B?OHRGV3VEL2JUb1NsTkcxQWdiRE5QaEZPSFBNTGN1NThLQWtNTW1Zb0h4WXFt?=
 =?utf-8?B?K3pCVnd5dDlINHVlamxCVEZFREhDZFZyK2lKWE1hQUZPY25yakZ2dWRTTWZE?=
 =?utf-8?B?amtFbGp3cUxMYW13SEVnUmVuZ3NpZERZdjBLY0Y4N2xLN3FyZ3RwU0NOVzMy?=
 =?utf-8?B?WlpXRzhWczk4TElHdDhNdmcrZUF5ZDN4S1R4YXFqOGdOdCtPN1IzTmp4Wmt4?=
 =?utf-8?B?c1l4NStVSzZ1RkMzcjRxN2YrN0U2L0NuUXVjbXUrUjV0Qk5aMTJ1MmZrdWJF?=
 =?utf-8?B?aVBMMEtIUFhQb3J3ODFCZGZlWlZWZ2NzckMwSEhwWWhzdmdMUmJQcnEwUG84?=
 =?utf-8?B?UWxYd1p0bG9ScThydnBtRy95RWNNMENPTjhmZnh3U0V5UWRUdEkvaVNacEMz?=
 =?utf-8?B?cWVkK3ZPY3VScjVyc1J2TVM2cWF0NHZ3cTNmMXlmZEtBSFp2REloYTRkcStq?=
 =?utf-8?B?czdzdEtVQTZnbUtJWnU4Tmtqak91M1lTMFZtZW1qV2ltRUJReHYrSEViektz?=
 =?utf-8?B?cnBzL3h0R2I3ZGFhM3lCZERWMGpjVTFRR1FGaDNaRTJMVGZic0pvYUEwRzFQ?=
 =?utf-8?B?ZkdiOEV3eVEzYmM2L1RFVzYwUVFNNUh0NUpwdWFTNGhlelRCWnA5SDFwTnox?=
 =?utf-8?B?WG9IV1hWYVRBUVhlcFF2VnBwd045YVNtNHY3djlhM1pLNlNBWjRUeUI2M2h5?=
 =?utf-8?B?S0c5aGlkdGo3WWZhZUx2RUU4VzB5MlBZVlJ0NElPMTRUdmZ4MDFWVGh3b210?=
 =?utf-8?B?eUFMaFJ4djY2QytzOTRSRVY4NXkrUTcyYmdEdHhpQUZqdVNlYkVmVUw1ZEF3?=
 =?utf-8?B?YUtqb3FpNWpVdGpwWDkwSFBqVEJnM1NtTVJJUmt6eUhKYUo1UERObjVQTExq?=
 =?utf-8?B?SnJTSXArZ1NJa2I0a3dZd2FZN21rOVFOTHR5aTFIdysyRno4bnVaYkxUWGFy?=
 =?utf-8?B?eGlDQW5SZjEzck1TUzFGMnIyMGgyNmd4NW11d3NuVWxhVmh6Wk80bUxZcmll?=
 =?utf-8?B?OVdnNFR2VW1DemNmc0JlaGx1RVZUVzd4eVg5QkFjYVBraVFjOFNHdWtqWmtI?=
 =?utf-8?B?ZFdUTHFiT2gzb1lkVTVwbEVqVlF6eTBaQmNSRXhMNmdRaEY4U1VNT1RyTDBj?=
 =?utf-8?B?WXlXTEVFc3daT1UySVhCVmM2UFNOamFHSU1aOWZzNHZSOGc4S0xXYkNuanFG?=
 =?utf-8?B?ZHJqN1pHaXNlWTNsejVDempGaW41cHdLMVZFTGlTcXRrY21OeUN6S2h5OXRs?=
 =?utf-8?B?Rkt5QzJoTWJpV2R2N1V0V1dEWUdKczZma2dNVFhUb0c1WDhMeVREZXJxRTQx?=
 =?utf-8?B?NlRvQStOdUUxcU5KUlZBQ0taMEVqVDBBeUNZb2hwdUp5clNVWDI3MFc3cFJH?=
 =?utf-8?B?UWgxOVVmU1Q2aDlDOXMydzdoSlpVdUloVVRNbWpyY2RBOHZCbXB4TW8yVEl5?=
 =?utf-8?B?dlFBcFVEMmNDeGRhaWZ4dVBka0FINWtYWlp0MURFNUQvMDdMZmdaUTArcUV4?=
 =?utf-8?B?WjcyL3IzVnYrTXNXbXQyekVZUjhJVmRFcFB0UTNhb2Vla3FMVlBTem1XV3Vj?=
 =?utf-8?B?NWtjbkxuWEtJWVo5U2EwZENnbXh4Mi9aZFRTRlh1SkhJMkRqWHI1NGJVWERh?=
 =?utf-8?B?R1NUSDZQS0NzaCtwTDVENnRrdVMwOS8yTy80b09zRVNvQW1EVFNLMldybDV5?=
 =?utf-8?B?TkFZTmZGbE44RHJEUGdINGgxV2VxMjk3SlBvQzFCRTV0S2duNGxLRUs1bnVx?=
 =?utf-8?B?M2pyaXlFYVNaUjVEbk5OTXF5aEw0NnZuSlBNWXBZWDdVbjkwT3dObjFrWEtR?=
 =?utf-8?B?bDdVSjVTU0hUL0o0RWd5L2c2WjdxOHhLVVVTb1hBYlBpR1ZRZkhjeHVqRWNO?=
 =?utf-8?B?OXFWSG10Qmg2Yk1iUXRiMGNMZGFOM2pmY1RHMHo5UTFCbDZ5ZldhVU5LUUY0?=
 =?utf-8?B?Z3lrVk1abTZqcUhPMWVpdkQvajVVWkNEVDdtL3dGWkxBRkhJdWszNnhsdXpO?=
 =?utf-8?B?M3FSVDU0NzdQNjdqOHlwL0pxeHV1di9neDlYRkVUZ2d6ODhyMEhzakxuRVNI?=
 =?utf-8?B?SS81RXFSWXFDN29lNitzWDhVaEJzbzMxenVhRVJPc3Z4V1lFRndmUndkMHFC?=
 =?utf-8?B?NUtyRk5qOUlPMFNMOGNMdWRuUWtlamtBRWJtcWRnYm96V0NsSjB1TERsa2FN?=
 =?utf-8?Q?Ded+OyCdZKTNNU23NcQf/RTHsNMylbWs3n8LOwBl3z9TA?=
X-MS-Exchange-AntiSpam-MessageData-1: Bwnb7PlDrmLU5w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf3b24d5-bbf6-4a8b-fb6c-08df50e4841f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:24:11.2777 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +pnTQ1BB0l53PYOXfzqLYxGJWzAvSxGzfBykZvU2aPji1EZiy3GHys+B+KtCdrTFlJgQjEU+ci5yYEyHQdqESw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB943461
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

On Wed Dec 2, 2026 at 5:28 PM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> The GSP boot paths pass the device, chipset, BAR and vGPU state to the
> VRAM layout and GSP_INIT helpers as separate arguments. These values
> are already available in GspBootContext, and some are forwarded again
> to the WPR2 heap and VF topology helpers.
>
> Pass the boot context through these helpers so each can read the fields
> it needs. This simplifies the helper signatures and their call sites.
>
> No functional change is intended.
>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
