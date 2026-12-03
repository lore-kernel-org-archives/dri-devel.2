Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510F6606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NoWrwUH1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2CE511279B;
	Thu,  3 Dec 2026 10:40:36 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012049.outbound.protection.outlook.com [52.101.43.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B90D5112797
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:40:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rKvYAx530PPqv2IyaGX/QmZVQdx5lQPoflszx8EbCmZljV7TlLBXx3L094Na28qdId8b1SIEZTK9VAI2UjF8fLHXYOICAgKW7S+FrnGl1uCG/c4snsUHx4jY75UrCx5waSWctZO3/uzY9+cMb39mqHlTAlgFHN6WfseZ6jwFGTGAPKQy9Lygh8LTnGZjQ+1mDULTb3rZY2iXh2q/ccZTYqrTOrwosxUQ+l79QWdD5WEALNSKrmRFRQ9BuE2OmDbbp4me8yQAya8jKkIlLjnGZ3fQrM3uvX8f7/AFWyhkHUVrnZq2nkQSknEIXCnPYFDGl3xkgNmI+i73DaPpdzWKNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=10sPyNgkqOKDtt4CC6eqYtCvKRE7uJ0GOpTFn0ZDmo0=;
 b=tmggIYlZJ1IfxdMORix18bPpiRpZFvFM7VwYfOXcsBvQteOlRZYeb1dZN54vYRRzhCnRp6qBwPxhoE80MXawWi0U2yldUkpA7WSFsUfTTK8jJrUO8MD4ZraJEo+XL3+g5Mf5b2r2thMP9V+8Fiy8C9xlh0zvgSKE14BvWZDH4V+eimlp+MvTDC5yYilI6pF3smU2wxpKBIdnwM0ZlmL0JqCyW2Cy0kbcezJm2OUN9zP63qps69ku8UipNlzaQVtJEfZGzhNbw+93Ilhw2XXSGWhOUmqJaq2SShXgug0m9+vCf5mb+EZfADbu3Ia18+q9V0z6m0vRzvcgOw17944yOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=10sPyNgkqOKDtt4CC6eqYtCvKRE7uJ0GOpTFn0ZDmo0=;
 b=NoWrwUH17vETukz1RAQ0K3VXXrGA3ZYYoagLFHFr9PIQYU76Zem3BLsGJtZoPbRV42xsUYEnOwC7C+e5tyJktPA2l8td49Csm/rqY5q6MEGvAF7/up1iDOC/dIMrZwfLm9K8dNPUJ6JWaemTRQXpTi4WAWe6Qu3YW+fdXWO2+61Zedsrte0U78+T2eiKao1u78V7HYwpR5Bpey/HpDN+PRwMHrmcpV2N+jVjd6aQ1bSKYGPrWOfNp65oo5OfYaA914z/ZLIFt+rKDuExQelLcmeACSJgBsnoJw4h9+uVasSB6SKR0tjK1UfJ8oK1a81wk27/2j2vWmVgqm3GZs9v3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by PH8PR12MB6748.namprd12.prod.outlook.com (2603:10b6:510:1c4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:40:22 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:40:22 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 19:40:19 +0900
Message-Id: <DNB1889O4FCZ.1TDBJUFVDXABY@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 5/7] gpu: nova-core: gsp: add the r000
 load-and-execute HS binary handler
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
 <20261202-falcon-v2-5-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-5-33ed73a20796@nvidia.com>
X-ClientProxiedBy: TYCPR01CA0155.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::17) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|PH8PR12MB6748:EE_
X-MS-Office365-Filtering-Correlation-Id: e64e416e-7bb2-46a3-1beb-08df5129d52a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|10070799003|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: se5wnBc2DuUhj38SKuxfAO/yIh7gxX+8pcRkKYPoEkJXFU4o0vyNydsfMcqrf6iKdumH/Hmj+7DXBS9mDv2wqvcQCNeKkatin4/vqwNuAzOQ9z6Gv+IqI3EAma0ltZPbgQdOkg/VzV8nY43EJMrtm8owhuhOYnuSCYSSVLiKxXLjO/dgYgZBVKNQMcN/7Bni2jjqPGFPD8g5jE4phFdEYyoRbUJ/lgPshHFuDm6m+e7PN+ROCNPTi3b1syFOXoLqRBFIUT5i0EJjk6TI0KjMDlXA5Q47xSMPOs5UqvO/VljxLyOgyuPQd3i7naY0VHQX7fw+sHlhB7dFi1vN7/goJVwgbTynm93pAFkcd7cVTNd2xKlzTXd5P9sGTccUSvJP1l/NtertjIvEKy5EV1Sf28Uatc+2iv/DG01dKgmBdlrrYhnpot5r4BhcPqE9VINeW9UX9UVKXEgPLwGlcQ3dUSzqYq7/IXzJCpsmZrGozzH+BK2OKg6jdrnjSfG5cVFaKmKtfKrw8aQWo24ujvMiqp9VoZCspDXI2CCM7HzsVbVaf3n38+VB318VrFoKIMASh3T7kEJG71NT6NfoLkMs8S3e0Xsmb1zILFcfgMEko54WshsJytMdwxeyWqXcCK8Lk5DqZjNDTFgN1XEWUOG1K1Oe8V0Xc3t1v+qw257uAU8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MlJVekNqdE5mTjJrblAvZnAyL3VNVndiTDJiNXNDU2hsbmlXWjdRWElVYlMx?=
 =?utf-8?B?a29UdFk1NDYwc2tBVjNmSm04UTc4aUM2Z2NsOFNiSE82bjJQd0FaOXluQlp5?=
 =?utf-8?B?SFVvbjZYaFNtNmhjRG05b1U2bEhPUDZjeDZabHBpdm15YWwwOVFZbHROa1hx?=
 =?utf-8?B?KzFDbE5mdFJTTmhEWTNtZ0lnaEsvVzg0NTNXakRDUXlybFRBZVBEc2lXQi9m?=
 =?utf-8?B?blYyeTVVU3ZhVzErTzFSNGhIWlltK0lZMDdpcTRJaGMwRG5PbkdPbnhzbHFu?=
 =?utf-8?B?WXBtNDhwN2dxRFoyMjZrRHVBejdSUUlNSS94U0dEVklyTGlwcU90UU5WUmw4?=
 =?utf-8?B?ZXB1SldCOFFsSm9UNGlmTnRWdi9VOGpWR041a2VSZmo4WFRNYkU2K3BoeDE3?=
 =?utf-8?B?TTlxRW42WGxKQTF0WkkvdUNoRmo0U2dFZFp4RHMxWEdORlFrcld0RFZBbW9i?=
 =?utf-8?B?QWRBMTRQQmZGRktoNXE1UmE4bXlzZ2JZdE11NHdEeEk2aDBROVk0ek53R05k?=
 =?utf-8?B?NzdicDZ4VCtDdDZmcFVhek9aTXNxRDZRL0JDK2VVZnQwS2ZRTWJiR2YxWkZM?=
 =?utf-8?B?QXhTYmFtc2o4aFhZeGhGYTJIbWQrWXVvVnJhOEFTdWxsSG1TTnZhVTU4ait3?=
 =?utf-8?B?MkpjVEZVU0lrQ1REbXYreXl2SS9sNnJpMDRVc0JHTkNVc1E3RHR1ZmoxWVkv?=
 =?utf-8?B?TUg0ZGZzQmZmZEE2TTQ1bHJMbU9vUXR1OTZWRHVNT21QcG1wVGdOUUVFV2s5?=
 =?utf-8?B?WjFrM2d6aFR3TncwZDVZdzBHampUenNGOTZiVzBvUkhVSDM2aG5wYXo5UkQ1?=
 =?utf-8?B?UG1Rc3BvdE5vSTBlR1lqWUlEa1MrU0MvQU9vV0pkSXM4Nm9kYjd5YW5UWEdT?=
 =?utf-8?B?dit4eFV3aElhdjZMNDB1MDBxaTM1OU14akJCMEtxQVF5RmU1NUp0ZTZFaldo?=
 =?utf-8?B?L2w4a0prRXUybi9WQ0prazZ5MWUwRVdBZHltWEpubnIyWXdOK21yTi83OFRt?=
 =?utf-8?B?eEJPV3o3ZUpxbjIwd1hKNk1iQmlXSmtsWUhpaFR0ckxycWJOTmRXNEdrMGNt?=
 =?utf-8?B?Wnp5S2RpazhBdUpOK1pqZDBOZTFOYkpQdmVzOFlJRGZiMGxQQ2pRc0dSeFVQ?=
 =?utf-8?B?MXZHRE9GNmpTN1dMcEZRRmQwWHNlTFZNOFIyZHUvMytJK24weEp6VzJ3Wnor?=
 =?utf-8?B?MkdKMjVOa0NoWDQrbzl6ZHV6cEpvWWhlZXluOHZDMXR1Vis1TFg5dXlRVnhQ?=
 =?utf-8?B?Znh1bEhPK3NvMWh3ajRSV0xqTlBpYzR1TEl1blBzM3N6NTZPWFZrRmZtUE4z?=
 =?utf-8?B?VEltd3NmUUVjR0JNSVhFMktFTmF0cjRudEJKZjlydGtISFlGNlNDUHJtdEtJ?=
 =?utf-8?B?ai8rRHpwVU1lRlRCSDl5WVNkNENxUlFJcVFVYXBreGw4NjczVFlwc1BLVmhj?=
 =?utf-8?B?WEtwVy9pY01CT3FuUDZFZDA1eFdFWEhyMVRScjVieWRMVy9IMm5oS1RjZjdP?=
 =?utf-8?B?R1VwU0pFQkdlU0ZIQmtNYytiNkd3ZXFSVGMzR0xkYXJ0Z2tvUy9vcGRoTEdq?=
 =?utf-8?B?bEFBNlR3U1Z0SnpxOGNUckVveEtlbmlmOHB5Q0FUSGxtU1ZJSDFLSVVYZzYw?=
 =?utf-8?B?N2kwR0lzeHBtRzlNUTNDdDRRVU5vWldKTmlnMXI3eFhmV2VnRURjQzI0TnN4?=
 =?utf-8?B?V3RNZEo1TWVxUis2UHI3RTB1RzRnV2h6cnhDYW0vd1ZXZHRHL1o1dkRyY3Z1?=
 =?utf-8?B?NEJpeGRJSElsRkIxNExIMnNMbis3YTdTbU1EdVRVMGdsV2FOclU4aHp6QUt2?=
 =?utf-8?B?ZVhlTGgrK0tzc1grVnhyYitZRXIrSEJPWXA3d2NZdTNIK1hpRmZHRmhiYldU?=
 =?utf-8?B?WTRCRzkvTW1LVVlzYTFaaTRpdURLeDg0WnJDcnRnL3dFRTNYYmpiYVY5OUU5?=
 =?utf-8?B?Y1FLVzNjVERCcEFjeGVoeEx1MWNTcm0xWHNBNjZJa05yNGJXN1FsYkVLdnZF?=
 =?utf-8?B?NllQOGIzbis2NHMzZW0zdUZGMStYTVBBOUN3V0UzMHo4NTA4NUMwa1M0cTZs?=
 =?utf-8?B?Vno2ZDNRb1FvZEYzZzVFRFVRV1lTZ0VLSU4zNHRkV0dLY29CVVRlOU1RMTdP?=
 =?utf-8?B?dEFRNG5lUmpKanppL1gyeFlEN0dYVCtBSUpIeVZNR3B3TTVSakdrSHltazZS?=
 =?utf-8?B?MlhFSlJiR3RUalJxbDBDSHpqSm5PTjFWckVmM2lhUUdGaXhiSnhIeXVObFNk?=
 =?utf-8?B?OTNzZSt4ZUwvYUxIaFpKSVdpZE5mOFZtRDMrMC91N21Pdnd0UzlMdExENjFF?=
 =?utf-8?B?ZVoycURTVEVuU2lPTU1yMXZXNFNlT01TdzhMUFg5RGwySXlZb1Uyai9hNkdr?=
 =?utf-8?Q?0fK5Kxe4Mcf/8F0dD72m/PwhPT+45uuNCiLRHXHf+4qvz?=
X-MS-Exchange-AntiSpam-MessageData-1: FzAgJfNrXr4mLA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e64e416e-7bb2-46a3-1beb-08df5129d52a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:40:22.5233 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L4GDsGgP8p2kfFfzTwvCO1aTjn4Ub0yqV/sUwexeU4vs4t7qs8jKenhyC3XnavFTB8obYMpxZW1XIv3xDUUP8A==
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
> The GSP falcon is a microcontroller with two cores, a falcon core and a
> RISC-V core, and only one of the two is active at a time. GSP-RM runs on
> the RISC-V core.
>
> On GA102 and later, the r000 GSP-RM requires a Heavy-Secured (HS) binary
> to run on the falcon core during boot. GSP-RM is suspended while the
> binary runs.
>
> The driver runs the binary on behalf of GSP-RM, in the following steps:
>
> 1. GSP-RM places the binary in the framebuffer.
> 2. GSP-RM raises a load-and-execute event.
> 3. GSP-RM suspends the RISC-V core.
> 4. The driver waits until the RISC-V core is suspended.
> 5. The driver resets the GSP falcon, which selects the falcon core.
> 6. The driver loads the binary from the framebuffer into the GSP falcon.
> 7. The driver starts the binary and waits for the falcon core to halt.
> 8. The driver resumes GSP-RM on the RISC-V core.
>
> Nova-core has no handler for the load-and-execute event.
>
> Add the handler, which performs steps 4 through 8.
>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: boot HS binary with `Falcon::boot()`, keeping `dma_wr()` priv=
ate]
> [ecourtney: zerocopy derives for `HsBinaryParams`, no `unsafe impl`]
> [ecourtney: move MAILBOX0 check and resume to `handle_load_exec_event()`]
> [ecourtney: module doc's FBIF sentence moved here from the bootloader pat=
ch]
> [ecourtney: move some methods to be impls of `GspBootContext`]
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

(dropping my Co-developed-by as I'm not sure I actually contributed much
to this one)
