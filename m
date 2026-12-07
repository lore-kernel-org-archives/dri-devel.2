Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D3B606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qdeut2KY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E265C10F051;
	Mon,  7 Dec 2026 08:31:33 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011024.outbound.protection.outlook.com [52.101.52.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9F9310F051;
 Mon,  7 Dec 2026 08:31:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=he4KoKcESVO+tbGoWis7WjfG0j6zQk9H1a7ipGL+n8Gx16a+fRog45R4EbfemtVD6tFJx3h2TvOK23nt6ZH9WHCTVFa715IlzWnBkv9Hf6VkVP2WrA5nGZcjVzxGMvVYg6uvlBQIaus5VrQDytkKSFfnxODo1xGyAf9htjDbUhvJcCZQPZ61MtOr/ClWqnlB/457I9V56WHOZsFPaL5flRHu6Oxy97g3X+7fAdRB8/2LIqWFg7zHaDSPySvW6K7QalbJKl9WtM9UjbtFtz5W7xYGZy8yLdxAjeIhEkX6lUddYKTrBag77104V3RRRVhefl9MG6+9/wv6ECw7kqey2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RXSQaSzW6+SAkW6epLoK8JOJq0sHjyYYDsiXk47dvCE=;
 b=uiGTIvYPpSytUOeA2HHiK4+92XI+NUdfa6PEFHDAu4Hryby6bBSAqhDgkxyPEMUCyjBDQa7guozQBhvSlYwBwSNAhX7C/7GejSpN++eeYUgPWtnIpod4mWIdbclprU1axcAfbLdyMHl16nWfL66UntDBRZS6WhKGI5uc6Leiy2WaqX/87H900jed7mC9VD/nNJy9YcX/r0HRBvtFWo3mfFmoqRglr4JkmIDlGF3Um2RwJEM2gM68K39HQfngxOU9GTagrlyudLPGiXSEY3IlYuy+aNXF+TYxcjD6e7JHKiy8t331XFGtmS9eX8gra3bmNUxd5BTUtsjEtydgeSQVLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RXSQaSzW6+SAkW6epLoK8JOJq0sHjyYYDsiXk47dvCE=;
 b=Qdeut2KYkDT+YyaWZ2BHeLOlgC9JXSKwUSLQBzIyeMsdcNs7pkV4KBSETm2imApLTW2FVBoLGX63mIgxCDICiWhUKq5zUvKqgPlCskKg46uUJxgnQiL341pYreF76MKcrlVr6HJ3Opmu0Cncl3Z4rKnw0DjHFFBcOvS1jCe9uAWHDLPdCIWRAmzvIr9xHlI94kxnbu+FsfpTGbi/s10aqLAfMVCteNLWC0os/7cuxewVRW7UTmRKu+nD6jmn27m8SOjsCI0ng6y/3ToeGFHGXCmJChQl1jDEN0WkpdH7/VQz9Q6pcpKyRVpJ6lEKmjyar+Wd5JdrhmL8Kbhl5gp6yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MN2PR12MB4374.namprd12.prod.outlook.com (2603:10b6:208:266::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:31:24 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:31:24 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: linux-tegra@vger.kernel.org
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Thierry Reding <treding@nvidia.com>, Dave Airlie <airlied@gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
Date: Mon, 07 Dec 2026 17:31:20 +0900
Message-ID: <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
In-Reply-To: <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
 <CAPM=9tyN6OmP5j=bG+Jev=0oBMxzWv3TV0cRK8KozdPvKcxeYw@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP286CA0172.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::10) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MN2PR12MB4374:EE_
X-MS-Office365-Filtering-Correlation-Id: 50d0aceb-9097-41de-ecb8-08df543c7a2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|23010399003|376014|1800799024|10070799003|11063799006|4143699003|6133799003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bgSsM4tP2A7e/Ks4WAjxT4A4qjqLK0++s51OAoW9XUTrtjO3SX6jzi8/AkEwfKUAjK0HD/q65z6X/Pnv2tagCTJ+P87NeJf5VYUggjlLbmMiJjqF9X3dlLZII6Ln75WTbl7gsU7dlNV5ddBoBjxhiN2eLKvPSJU2jMNFyK67sprM8NJHAwtbVIU/R8jhcqvfmD5rH1FCmjJCUEbyVnXsS/HjaLBl1iHtqlZaSfqS/fClaGtM2xoQZi3fMi2T8kmhhQRj+Fs0RHcDH02ZXZzxXp85tgcH8UkWigaGqNR9tPuuM9qYXk4Cm6fBBLPIIiX7L6FvAD9jbplQxZoY8zurXUd2wIbTMub1RL8tq1tqwMg3kqt7RJooOGv7fgwlx72PZdt+p2hvTuI2Jd7yfazj1SQOhSmw5Uuz+8DWTfedjuD4HzHFS8ruiibJRTjm+4Bfc54B3j4Psvty0+MB3KMJ2NdKvTPsO2F7xIYZXSpwv9UWqjlpDFPYc93bY5AfrSNDtrXS177etTojjwc7npRkMyViTV25J7E3BUxK6dYaUkaCJaEizJ8gV878WPRyVY7kOvUDCitrwdmwu7JW1F3XyBvP62aXx3E2kvobCMZWc/K9CR1kll6gBVq7HqquFf48uVr+aW0ObJCz9/MlXRktgJUmR8wCLh8dF8RFlVFdKQg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(10070799003)(11063799006)(4143699003)(6133799003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aXdtd2RvTmhtZko4Y01vaVNDK1FNRVYraVV0VVR1SUs0UVpvaEZ2U1hseVM4?=
 =?utf-8?B?RmY3bHAwbXUvbGs0dHordUowTmZ6UjJicDlVR0YvVUVZUVhHMjlETlZBcjZQ?=
 =?utf-8?B?Lzd3OWoraVZFZ0NjbXR0d25iOWxON2NmZVdVMTR6SWJNeUxhOXNEdFE5OG1a?=
 =?utf-8?B?aE41UFBVN0NDVkdvcitYNzYrbmUyYzBWejN2eDM4R2J2di91QkpoWHRZTDU0?=
 =?utf-8?B?bDlyRnNlU3IvM0p5Uy85bmtOaWZKYjZvenhhSFJzQzB2ZEtUUDUxdHltclZU?=
 =?utf-8?B?dExvWFpER2dNWXVDanpkamtUZ1Z4UmV2cmZJU0RqSFJSSlB0QnI2UjNhMFNl?=
 =?utf-8?B?aWhIK3lyelpGS0NzbUVoZHJCL1duVGJrNUZ2WkF2akFRbnVZVGoveWVvazlj?=
 =?utf-8?B?YTdMTWsxbUxLU2pDeXhLamVvZWt1bnRBY2hQU0tFejdHKzQyQ3BJY0JmWXhY?=
 =?utf-8?B?MVN6ZkptYlVtWmVzaUZnSzU4S0JmaW5xZGxjUGFGK3Q1eTY4VnhaTHFFQWkr?=
 =?utf-8?B?bUQ2NWN2QXBBZEN4S0w0c3dTbUZMblZJSENkRWdBQlNhRTRtTXVKYy9OdS9S?=
 =?utf-8?B?VXMrSUIvbnJBU1dES3dEUnBFVGlqUW9XckdGZ3BXU2xqdUs3dG8wWmU0ZkpZ?=
 =?utf-8?B?UEF4UFJIQzZtRHM2WGRHd2xvY054YlNSNGRDT0hLN0wwK3lad0hoOC82Q1ha?=
 =?utf-8?B?OVB1QnVERHNOUHBBVmVBcFpRbDBaRExjRlE2TDlKL0gxYVpKV2NETzlPTU14?=
 =?utf-8?B?b25mTVhHK3FQeVo3WFNxMXpKc05wYnUzbm1mMHR6T0VseTNGRmtRWUJvMEVm?=
 =?utf-8?B?b25hSk1XSHZZdXlObjA2RjJLNGc4ZVdmdWdhRHV5YU44S2QzaHhRek5tOXYy?=
 =?utf-8?B?dWNiNXlpZzFHNDVIeVdVNVU1WWVTR2gwYUtMdkJrRERvN2ozejhyM1pYcm9r?=
 =?utf-8?B?bUNtOEdLNi9sY0t5aTFac0tuSFpQUjcxSmJmUmVBMnlybmhsSzZDcVdUU2p6?=
 =?utf-8?B?YkF5TjVWM3dZMS9uZGpkRllSZFpPRTFHeUZTYTdwRFZhZ1JKQ3VqUkdZQlYr?=
 =?utf-8?B?cXZNbDdITi9QckZLOEFrdVNnWHpVZzZxbjBOalJ6UjRDTUpoajJud0daVUQx?=
 =?utf-8?B?a1laUEZKQi9acmtxNGpEVEJZNWRJYnZSVFlKQUZycGFSQWlEa1YxeERpcS8y?=
 =?utf-8?B?ZGRGK3dWV24yQURUNm42dlprMEdxQ2xLRHI0ZUVtRTU5M3RscEd4eVZoajVi?=
 =?utf-8?B?Z0R5NnIwZkJFRm1oYkhkU0RJNGJkcHF3bVE0bExoLyt2S2lnS0VtS2QrbjR3?=
 =?utf-8?B?UzRLTzRHekthY1pXZkF5S1I3UFdoODkyMFZoS3l1TWcyWVlEbTBLbWpZK1hy?=
 =?utf-8?B?cjdmVTRFVkRkckx4VTN6a3hVWFBET1d2cy9xYTlCaFdDeVR1aHNpMWdRbTF0?=
 =?utf-8?B?OFQvTkpNRXhaempSNWJmUTkxb1RQdW5SUFN5TnhaZmgwbVBtNWR2dGNMWmsz?=
 =?utf-8?B?eUsvZHNUZ0Z4QW1MREdkSnZTanNHL1BXUk5ZZTVHc2p5UjdRVDFIK2R4Z09G?=
 =?utf-8?B?YVg1cC8xMmIzc2Y2R2lFc2dqNFBxWDEzR1JMbG1aN3VUMU11ME1UV3oxRlZV?=
 =?utf-8?B?R1BCNkgvdVdhQ0FoZXRzWThWKzZvTEV6UXlFSEhtRnI4aHlFeEJPQnl4VkFi?=
 =?utf-8?B?ZE5nL2JvOEdXYW1IUHRIbGxwS3duTzR0UHdhalZEenNySXd4eUFWbW1oazd4?=
 =?utf-8?B?dHdkbjBMdHJmNHhndTBXb0haeXltQUJQb0dFek9WWnVOUjFPRWtmbzFsWmJY?=
 =?utf-8?B?RFl5aEJNZ3JCSVlFOUVlcWpiS0hIK2w3YXZhZVZBSnRrZzFrYW1HWFNmcmxS?=
 =?utf-8?B?aC9ySmlTUGFFcjJCWGtmaWIvbHpXMTlFc0J3d3grdnhXakxRdmMrS3ZUck1W?=
 =?utf-8?B?cEdxajBSQ2t0VG9MSDdiWUk2b1hnVUdPK2RKM290R2gwNkhFUFVodHF2Ylpm?=
 =?utf-8?B?VXh4MlhvYTlubmtteHZ3UGRHWWx6Tm9LUGt2WTFqWDRWWTlnYWFDamliaVkz?=
 =?utf-8?B?WmUrVmhwejJ1d3N5L1VNSkQvWFFleFJGQ3lsRXVtTEd1RHV1TEtUcStUeFhp?=
 =?utf-8?B?YitUZ0dSem1ORlRBL3JXS3JWd1piT1JtUDRreGEwUGt1aWI2ZzZPT1FQZ0Ur?=
 =?utf-8?B?ejFQTlBlYTA4cktXdTNVRjlRTWFDZ2hpd3dhN3RRalJNUk9CK0RESjlVelBQ?=
 =?utf-8?B?UkxWWHA3cWFMYjBEQ0dvby9QN084d25tN0E5RE5GaDdsWktjRE4yUUVIYTV0?=
 =?utf-8?B?Z1BXd2lqUnJlZXpJOFhQbERweWpYQjhOa2VTNENMNXd6L1Q1dDRKUWJZcElv?=
 =?utf-8?Q?hkuodKGV9ycTn0aRX07K5tsg15Xjskvbw6m7y6CN5+Q8C?=
X-MS-Exchange-AntiSpam-MessageData-1: Jul/4Ehb72Snmg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50d0aceb-9097-41de-ecb8-08df543c7a2b
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:31:24.0056 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K7J+8TCbyutxe1IaGFUNzuaR+dT1IxHB3nO4Iec7k4gCIFZfwSGaU0oB+qRiTmEpgHSxE/jm71yGmKAaruICzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4374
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

On Monday, December 7, 2026 2:25=E2=80=AFPM Dave Airlie wrote:
> On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> wrot=
e:
> > This series adds support for the GV11B GPU on the Tegra194 SoC.
> >
> > - Patches 1-2 fix GV100 fault decoding.
> > - Patches 3-5 address programming of non-VRAM aperture IDs.
> > - Patches 6-10 update CPU coherency setup and allow use of coherent
> >   memory for USERD.
> > - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> > - Patch 14 adds the GV11B chipset and MMU configuration and lets the
> >   Tegra suspend and resume callbacks skip devfreq on GV11B.
> > - Patches 15-17 boot the ACR loader and PMU firmware, and have the
> >   FECS/GPCCS/GR setup.
> > - Patches 18-19 complete the Tegra platform configuration for GV11B.
>=20
> I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next.
> I already had 9 in a local tree for spark,
>=20
> I think 1 just needs some fixes from Sashiko for turing if needed?

I don't expect it to break anything for Turing -- looking at official=20
headers the engine IDs don't have the high bit set unlike what Sashiko=20
suggests.

OTOH, it's also not really for this series. I'm planning to send other=20
fixes later so I can add the missing Turing path changes to the patch=20
and respin later.

The same applies to the other Sashiko findings; they shouldn't break any=20
existing platform and I think they are better addressed with separate=20
fix patches rather than changing the patches in this series.

Thanks!
Mikko

>=20
> I'll try and get to the rest tomorrow, I've done some of this stuff=20
> for Spark as well, so I'm trying to see where it overlaps.
>=20
> Dave.
>=20




