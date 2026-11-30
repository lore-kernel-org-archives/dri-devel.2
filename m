Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E6606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dQoVNDFa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A12F10ED64;
	Mon, 30 Nov 2026 02:32:40 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010071.outbound.protection.outlook.com [52.101.201.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36FB410ED64;
 Mon, 30 Nov 2026 02:32:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z1+r40wtXZEyzINKMaL0mC7YYoY2WYyG1ReXOlKLB+XAseJOubJJnicadhkMJ0K1GcTzGE4HeD0JD/QPHCul046ihQT7IELBKcdKY112wKBUFzdI90uVA1C0sA0CjsEkecC0W0Km1zex8wW9Xfgtybsz+p0ghdrfseFS9+fnq4zF2TunD25QOrlnkJhiW/QZIKrLvd1KeWXeQN69El7NdDiGpZOZia2193uMpjht8kUhR4yQ2U1WlxOYBdj2I11Kghe62JWI2dbDmNnWoy5r4crFo46oXIGViiJmaQCUGfDF4mlMyR2xG+VXm4uETgqW+9rzh8jdq0wxLMICTH3wKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BDrMb0dauvDnW7v2GTcTPSwGN9g3qgrhsdC490ukDrk=;
 b=Y+aq4reXeK9J+h0HEHzzpDfJnSwBkMj8NlQWZcu9R4zs+9UBXFTeR4f5iytfwGJDFoZC6jBVCNBkejkM93s8BmDrfMPLblH3j66Wv4xje0K3/im0Ai4wS3jWuBWhpe5EsTtb4v8Xk9Ru8fJMCwtb4uNpkL+L61CkIesN5y5ywZq5RHBQ5L/N9+lpi4CQlQRMAljJZN+zujMu61YC02o0RTWtSTgOWkjl8la1F1oLntWcbzEGUXFNrcx02iIDPnIRDr+I0EGLbm0ALTA+HUXg2m6obPHDEsie910B/fwGyJxsIQrBHTwGVGDOAO4773+5uMSpZI7kH3XUoG75BDbNFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BDrMb0dauvDnW7v2GTcTPSwGN9g3qgrhsdC490ukDrk=;
 b=dQoVNDFaK5sMZ4pVLWaGUWL9F3/J5w/5eBu5dIzdC8cZJmgcQJqxXl4ii0aDV8YtnaZa9EfXUpeI1UVHNrk1RhWYBKRLSFgQy2TI7NzBZ9s777v3/FkpxUKA1RUrwDE0yDsKpKgTRoeYajl8ksfKM7+toT4rQ7zgq/5DOwFirN3u+sWhFV+xbglihE6kMOv34zEsrwaiyHYl5LQ74fndDXBlw3S9Zj0+RpuFdpmG2NVSMVMuOLg+7extJ3JtXf2a5lJdRWjVN/3+eZF7jsNa0QdZ/W3yACjTfRXkxehHSBZfEKqkQgUBVBLhAYJtwWS2DWAIHj26M0jmwTrp9WdFxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 EAYPR12MB999157.namprd12.prod.outlook.com (2603:10b6:303:2bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Mon, 30 Nov
 2026 02:32:31 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:32:31 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:32:28 +0900
Message-Id: <DN86Z2CDMWFE.3HG88C2EK49PH@nvidia.com>
Subject: Re: [PATCH v2 08/11] gpu: nova-core: gsp: cmdq: reduce visibility
 of gsp-level constants
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-8-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-8-afd079026a61@nvidia.com>
X-ClientProxiedBy: TY4P301CA0010.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:26f::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|EAYPR12MB999157:EE_
X-MS-Office365-Filtering-Correlation-Id: f51a76fd-80b4-4a65-4555-08df4e8a2f03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|376014|1800799024|261022075727099003|11063799006|10067099003|4143699003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: +h1k89MdBWLvcyDBvmkeSbJ8f3uhiVrmv0j/qBSKsIMmYNnzL+UBvP/lGsJUTtrB4HfmmuJ8qkONXlwHwZi0YgmC8sw73Plz62NPg/IOOT7Lz6fLQvcKHbiCKpQZWs2FYWFAbfjGBec495BBn5uYisYCvfOEIgwKnu8uYk/l2a9FETRJkJHJKxNrKX4GFw0tp9DVks0w7Xj0NHEpOHFd99CKfOEFV/Ni4EXQnB/IsLHPDEbZX8zojwf0cwf4nj/VAfnjycMDKdaWYJy1exz6ZJeLvtKhAhmyoe4jYL5WqUFzyGbUxcwXNFv9yc9b9rxZD/T9qG8+0bWRQuzoA6aGVj6JJfgr0FSf6ZKaQBDsh4KTZUDwF2UkneICbli1AWKjO08PoWuO5JvJ5lLTaC+ij9Szqy+shln3lnjSvm7VUpunPK4VO21HhjNp0BLWfw3ddZmwkdj8SUmFQFfo4mn6Nye4CCqa5DtJtNduiPD1rppaPj+BNVzfXghOTetQv+M5LiexKj0H8mS6ScEVBOMjxBSclisr8YGb3ny7fPVZp+GqkSq6Z6LdqQdzVApDxQf9GStQRutPYcsc6clAr9bR8HTB6OSKburrkHzUq74nzg1JmG1Dx9PMzID+RFAFRGv9v+oL7DISq0r5xpZeHQJo5ZTaaxOVA8rz0k6hz/M4w7E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(261022075727099003)(11063799006)(10067099003)(4143699003)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TW9iZXRObURxckpRMXFvMktUanpGVVFMTHNxWkJHM21HYkZFeGJXdzgzSEVR?=
 =?utf-8?B?WUF5bTU4am5WYUhCYndyRUxjSmpmby92elcrYkVhNmJJK241MktJczJZNzRl?=
 =?utf-8?B?cnhld1Z5R1hLODBMZWZUVTVmRTUzc3BkRTRlNzlxRkE2RjZ6RXlPcFNDRDFI?=
 =?utf-8?B?bWxVSDVxTU5SS013Zm5OMFEwM3pWZ0FqRldnenR3L1FJdlM2RU1Ra0dZcHVx?=
 =?utf-8?B?VlI2Vkt4eWcrMHg0ODJLclZ3ZStlQU10bnBpZ09XRllUVnFFOHRidGtacHlG?=
 =?utf-8?B?V3NRWTZ3SlZwU1llZ1F0MUJNSEZ6UWdud01jYnREUWRIcUl1T2EvY3J2Z0ov?=
 =?utf-8?B?eXo3cjc4akkxNTFaNnc3bHRYY2NaMmM0ZnQ4TDIxRnpYRkhWYkV1SnhUVFhs?=
 =?utf-8?B?ekdyenF6SnJpYzlEN3RkakhOWlJSY3FIKzQrdmc2WVVZODEwRVllZmlhLzRh?=
 =?utf-8?B?c0tva01zY29xK2VvZmNpb2hXL3AzaGs5YXRrWGIrOGpqWGVYeklEd1RLWGx1?=
 =?utf-8?B?M0VoTWJudVVkMXZvSGxiMjN2eDFtQW9iSjBFUk5lWGN5UjJEL29FNnJtWWlR?=
 =?utf-8?B?THk3SU1vZk9XUU8wN2JxNE9PQnRTMEduVE9sbExRa2V0T09WMlFXLy9qTzcw?=
 =?utf-8?B?OWdOSTRRdERhTkpRNVlKOGdLbkdBSGQ5UkZYTDA0OVRJMDZtTlRhNWVyelVQ?=
 =?utf-8?B?VE5nUGJhUDJZYlZDeDc3RGJYbmZENHU4LzZDQTczbFNLanJsMzhEblBYNkI1?=
 =?utf-8?B?d0pjYm53MURXc29YV2Y2cFBpT1pKbWowMWl2V3pIbWVRQjRKTHFYanl0dG5w?=
 =?utf-8?B?UTVkdjdlQ0xpR0FZZURUeTZscUlPNU5mUXdKaHE4dk1zTmE5K1I3S2RYSllp?=
 =?utf-8?B?bWpMcWgzMmR4ZUJaZ3RNTFRmYmExeC9RNVlkNGlRcmNlK1lWWU5QbC9EenlM?=
 =?utf-8?B?eExHZXJ1VkhnQ3FQK1BmLzEySEVnbTQ1aERJY21qbnFzN2M5OXJreHZGQkVt?=
 =?utf-8?B?TldyaXRwbDh2Um54cHdBZ0FyeXhpL1Qxa3RUMVdPRkpzOWtQdUZ5RmExUDdj?=
 =?utf-8?B?MHVKYzhFVFhRYXB2di9IRU5MNUE1UzdsODJybDB5aGlqaDJBMDQvdEtVYjBj?=
 =?utf-8?B?S095VWhCUGQrZUZwSmJidDVXSGZXR2hLNXFtN01ubytkRjlNN2doMzcvMHZP?=
 =?utf-8?B?ZnVIbEtoZXRmOW5pa3NqT3VUUUJLbjNkUmt4aWFmSy9GMXZYV0RkNG4xMHEv?=
 =?utf-8?B?TWtJTkhTc3FHZ0llSFpKTkpkMEtLcm5GN2tpR2E1cFJxd2RCRGc5L0RZZXVT?=
 =?utf-8?B?RUl4MkcwWm1nOXJkZmhISGpub3FkYkJQTHA5bDZwR0RzcDlmaTE5Q1FxM3Zj?=
 =?utf-8?B?Zmw0a2dlSVJOZmkyL1l0U0xRTnM0NEo2SURsMEdJb2ZPM3NvaGpmNXdCency?=
 =?utf-8?B?NTRwSXFUSmlLSExad3N5Z0NvSStjR0Jxb29HYVV6Nmw2UmszQUxXTDhHU3VW?=
 =?utf-8?B?NzF1MkxHa2g0N3o4bC9JQStlNDU4R2M0RXpnL0RDZTZ0S0g3TVdRRkFZeXBa?=
 =?utf-8?B?b3NsYWgvQS95elJibVk1ckE1NktIdEF4aFRjSW5PREE2alp2QWZ0eUtWUEZH?=
 =?utf-8?B?MFNpTXI0akV0aFZ6THEzUkhGalJhd2dPeUtBdGFheG0xYWxZazBWWDBRVDht?=
 =?utf-8?B?MGJLb0pQek13MHl6WEM0TU5EUzMxZnU2cGgrUnplNkRYT3ZBN1JGUjlNQjIz?=
 =?utf-8?B?NXhSK1JudGxIQ2VPWmFLVFkxdGNDL0RnYko3dWhiWlJCbWVqTWp2SE9nTTIy?=
 =?utf-8?B?RE9TYitSb2RRUnQyY29sS3Z1cE9BYjIwK1BiZnhjSzlmN2lXdi9OcWFJdy82?=
 =?utf-8?B?LzFwd25QcnR2N0VGalo3cVVuVWpDRmdabGkxRmRMTW1pQ2dqQzdKczVMMExa?=
 =?utf-8?B?NU1nMTlTVVBHcTZRT1VHb3I2WlpOS2hJUitPM0JRUk5rQ085UEF3TW5mb3p6?=
 =?utf-8?B?WnEyUXNSQmpoOFE3VTJiMC9IYnpJOHdQNjRVWE1MdysrZDNvS2lsN2ZhVE52?=
 =?utf-8?B?aUdndG9WYU0xdWJnUFljMDE4OHYrSW50RUJxV0FpRm1SVk1VSkJCNW9QN0ph?=
 =?utf-8?B?NHNZdURETCtvbnFZcXVER0prR3NWY3ZuVkxWUlUwckFMcE5iL09NbnhiU3Fr?=
 =?utf-8?B?c0RUMXhwUkNJV1lMckd4WDhCOXdBY3lFTTlNa05wSTdCNHZWMHpRZ0lYNk5E?=
 =?utf-8?B?dlRkU3E1WFl0QmdxdWlrVS80ZDcvRytJY2VJK3VNWFM3YjFSMUx0blNpZ21l?=
 =?utf-8?B?NVYwaG1wVEc5Y0s0cHVGRVJmY0NaaHFqRk5Wc1JUY1JWYmx0Z2FiSVd0WGsw?=
 =?utf-8?Q?Pd5eHWm7i+j3r8SByrPJUw9YVng2/ErrEoDDKEvt6O97P?=
X-MS-Exchange-AntiSpam-MessageData-1: 4kvXMkeO4DGPdw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f51a76fd-80b4-4a65-4555-08df4e8a2f03
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:32:31.2428 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V4eEj14Oi2ZocfJyrTE519AvCA1cYwFGfCvqTWGnjph82QoFhN+XbO+NnLcn1rGkktZSw1n1BzvxdTwNu5Q3hQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999157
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

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> These constants are defined for sibling modules, not the whole crate.
>
> No functional change.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

