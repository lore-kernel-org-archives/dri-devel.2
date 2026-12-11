Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3422606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FFrM/Cq+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 811FD10E0D3;
	Fri, 11 Dec 2026 05:56:42 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011042.outbound.protection.outlook.com [52.101.57.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C181B10E0D3;
 Fri, 11 Dec 2026 05:56:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SSvaxiYVmUHSJBS4FQYno8a9vIRPtFtimjvsNOCyYVcu4NG0JbLmiqcGKTp/i8AaIFVCQXWF3lKuLEyHjRBqBHKp4WI+WhSzrN4LhqOxl7tVrqZ0stagAwB4B8mV5pp4QXdpzc8/MayzvUT3nTsu2SPVw69atQdP+GfjWbmetJIyUQaOAKBytHPx1A1UmjGpwXRKQ9MNQZwGuAHCg2GscJ0AVSjKTuwNsDNWLB8U1dVZgcDtA8SaNAMBe/E59TMmfW//hQSnmLdsRxRaRqDTb9NzDLiqGczLjlQKN8GRLuNOJQz9+MGCq7vIxWV+TsOkOEidi+MnQH8vAi0BafqxOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=59UpXcbgXW7HkjUOOMQm9IBf3kBzvj03xWlWz6/sDLc=;
 b=Xw6hhS5wD4ldn9fi/o2EJ0gyIuMaHeQawoUqZbPW3tp3hSgvPVax8GapC8yQlA4v/GVvnnmj7NQDdEle9XWpGsS1p01bu97k8XYpOht9B0daWE7Rk7gcfdLNbgHzOfYZjMnWEr59KBOHk2IrFcMDX+UbXMw+3csO0rww62euY4GHvc3bpBJSrrZce5L2w1JwFQ8x02f7cxglBVZqmwZH7M9kIYzWj0CEf2xXSwZ8LmaIj7InltidNNPCdl/Yqoub/Xabe+L2wvWtjJjJdeo/f00yUvDEMZ7lNV4GLpwEZptTa2TCla+QjdehtZaEDpBnWG0OwjFkyMopRm/P6MK2hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=59UpXcbgXW7HkjUOOMQm9IBf3kBzvj03xWlWz6/sDLc=;
 b=FFrM/Cq+i+v3NsKpJnXaPb71nH0/78ra9xpe6OYFEGUBe12gjlofSHnEfRlJkQYMRuQjOnzEHa7rRIGDaMDDLEwSxpD8G+6xV/dF+QJETuy/o+Fvo7CYX7Igsfy41Ez0TSMvZ+U/j11UGcFi7jI4poLomeXaLOuxPhQmE59k4gkoq6gT6u9SjKc+7MOV+wDIp26Qdae2kCd0u6Hk+VWQ3+d5/eVxaHtCadFUW5RmpYQMl87ODp9Mo5yshpwjtC+nRx6Yl1dXr8lRvp7hgVUHJdqCPfShK1RCuLzavkJtVH14AzTaT1eo+jaxz7SyOZ+2RxOBxRfzEmKQ896c8y8ADg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by CH8PR12MB249853.namprd12.prod.outlook.com (2603:10b6:610:702::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 05:56:31 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:56:31 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: linux-tegra@vger.kernel.org
Cc: linux-tegra@vger.kernel.org, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, Thierry Reding <treding@nvidia.com>,
 Dave Airlie <airlied@gmail.com>
Subject: Re: [PATCH 00/19] drm/nouveau: Enable the GV11B GPU on Tegra194
Date: Fri, 11 Dec 2026 14:56:28 +0900
Message-ID: <X4T6aD0TSwyz2hfxmH_asw@nvidia.com>
In-Reply-To: <CAPM=9twf95G-OdLutU78nfJNd7y=z4MM1toGXHzNWaK_UEPjXA@mail.gmail.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
 <pId5Ep6SRVyZFHputFkh0g@nvidia.com>
 <CAPM=9twf95G-OdLutU78nfJNd7y=z4MM1toGXHzNWaK_UEPjXA@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY6P286CA0012.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::19) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|CH8PR12MB249853:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e4baa13-94b3-45d3-6e0d-08df574b8130
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|7416014|10070799003|1800799024|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|261026140227099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 5bzc+rD84Hscc/NY01jqHmjUAyM04H2CwVOoH5rdIJTHQc5GUetQqcTdXCn5oWK5hbRn7GK7mmR4uhCYIRIfZPhP/zgM3mDGb+vTs3A9H6Vzux6Fps3yV1Qi5Z8KtP0biyO7FmJzz5MSZysbZ9dkdDW9GrZiHjT9xjJj22/rcLUocooPGQPJNU+MvESn74byX7oNKcVCPD9FTU87EPldZlx+KOCFanKG1Prgns0fhwZwLezLgkfuaK0TzZVg54AZDQjR4aTHPn/E0a/on7dgyBBJxk01PlO1yYOzp3ttz9xVtzHHtUZGpv0U+0ZxBz9ZwrZws+plcp6XrpTWJtwMkKpkxRGav+b2pkTZlqMzW3vJ5nnyy8w+cFiYLurv5nHFGCeTWAI2sNvQE8YbPILyXfcAODkrjMXnGZPt5W8DtzI82uTeeFXoq2UCTqCv8ZTQW8iUqVFB/Mi3og0hb/JNoev8ANpVVql80RzNh1esj44fhdWDZAxB0/SfXL6BpOlRwJukHkwYks25s4H0laxNhdBTx7KpZPTu6zUCXZWuMYPk5sE0j559iykBWuyFQhkQsblHUmaBa5QULg1xtEMKJSydiXwkKUw+UazV/zsz8cJIp7NgVqbB68A2fyJ6A62Qz0kyA6hHiANWgBmmSUUr9CS/sgE+WPyPZewWIyvvZkc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(7416014)(10070799003)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261026140227099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0hGZXBhdHlyVmVtWFBIOGExMTlmMFMweHFPNllsTTVCMDk0KzR4aWlQaUxY?=
 =?utf-8?B?R1lNWFllb2Q2Wktzc3JNOTFLVThHbWo0elJTMlg4M3JvaVhHU1VPdG9HOWsy?=
 =?utf-8?B?bm14SFM0QnJ4VXJTMWc3eVpGYjYrUEprMDVxblNoay9IT2pXbXlvUExKeE1s?=
 =?utf-8?B?cjdnT0s4b29jSG5Va0hJYzNncGV0dElDUm9wc2lDY0hDSG1tdjBKYTBlbzhX?=
 =?utf-8?B?S00zSCtyOHAzQlR3bXhGNzRMRVMzQTIyS045UzRPT1FxOVhCWEhwdmkrWlR2?=
 =?utf-8?B?Z2gyV1NXcE1xbTNDZmZocGVxaGpiOHVrVk0wbUl2WDdVWis5N2JoT3VGTVNz?=
 =?utf-8?B?clkyRlROWUlIR3A2VFNTb2pIQ1FEbUdNY0NOVWd0OUs0WXRzTnVWRnR6OVVP?=
 =?utf-8?B?S0V1VnJsVHNHeE1aNGhRRjZJZjdUYW1oc01Fdm1LQUQzTTRiU2YwTUMvSUpZ?=
 =?utf-8?B?WStUSGdRZGh2M1QvYTRRck1xTHhBNVJjUDFLMXhkQmFHTVAvTWdnTWNJaEQ4?=
 =?utf-8?B?SE9LZHJBV2N5Z3JzS09zeG44bXlTbFZLUS9DUzY3OWlWc0lvandMZno4UTlO?=
 =?utf-8?B?Z3Q3SlBSRUgyS2NqOEo3NkFYdjZJVExaTjZVZDViSmpQekxYZmdoKzF1SENp?=
 =?utf-8?B?cU0yeS93Sm9YWCt1QUc0UmxhNXpocXg1eWRTcEhqRmtNT1crZWtsdnhCNk0z?=
 =?utf-8?B?QzcvUFBJZDMyZ1puOUduRlhTUHpQa1Q4NTMxY3BCS3RqQWlkdVN5eGZEQS80?=
 =?utf-8?B?aUlkRzdlWTlacUhqekp3cFowUnA5NHNKdllGS0FOamhTTzJ0d1oydUNVSFJv?=
 =?utf-8?B?MTBab2NzbENkSjBKQ1RSWGF0a3hFTkFSdUtqeEtPZGdEWUx1elo5U2F3d0s1?=
 =?utf-8?B?YWYyd3g0aGlneUt6cVdkc2hnN0MvTHlBYTZIejk3dkhRaVBHWDlXWmhDaEIz?=
 =?utf-8?B?eUJYTHVBbHVRNUl5QVVYdnBydEU3VUJacnd2L01kWGEweExUNndxQzFZa2xC?=
 =?utf-8?B?UzZiUjBkaEJQcHFpdXE3Uk14dEtIaWxBNEk5ZkExem11SWpZb3hKZUdTVkZT?=
 =?utf-8?B?T05lZk5sU2l2NGNVZG43Mi9FZi94SmJUN2FHQVJyTTlyaHZsa09PZUJwRDNR?=
 =?utf-8?B?ZVcyY005VjdzNW9sU0txVm1pS1hleC9MR0I3d3RuVklENGU3UlcwS0dYS3pY?=
 =?utf-8?B?SVF3djhadWN2ZTlWZzF0MVh3MW94Q20yaEw5UmducDZraEMxdmVGTjBWd1R2?=
 =?utf-8?B?L1pGL0hWK0kyc0QzdFVCYWVOdlo2dEJIUmdKYkMrUXVRMm82RDJGSUYwNDdB?=
 =?utf-8?B?S2RHS3lVWUlIODJyM2ZvTE9WWDJRWGNIYWZDN0l4QkdrZU96V1V3bllvU2k5?=
 =?utf-8?B?enlWZkcvOW5PNEhzR3I3L3lQOEkvaUt4VnhpY0hNUSs4YkozT014RjYrWklY?=
 =?utf-8?B?NWh5bENCdjdVcVVNREdld1pVYTBQSjg0Zy9DemFrSVdaY0dvL1N0anNPTmJU?=
 =?utf-8?B?Vy9PS2IrUU5pWGpuYjFaTFR2OFJROHdnbGRKTkFGWFBQdEhHOHdhRjJsTWZp?=
 =?utf-8?B?Zmg0NC9HWWgzZ3FkUUwzVDVUVXJXUHNLSXp1eEF4UVVMeHNsdEc5NHR3L3Nk?=
 =?utf-8?B?SGFsc0VjZFRLTHNpU290YjM3TjRIQTFhSnlFSTVqRFB4d1d6R1FzUGxnTnpx?=
 =?utf-8?B?Zld0ZTVEQklEZWFrL1RrUi9BcENJN0xoSDFwd2YvZU9hajlobFBiVEk0MUY3?=
 =?utf-8?B?MWVza1pqa1R4UlhKLytFVTdJRnhhQnI4N0FzQ0libiszMXF5L1pDVVF5QWlw?=
 =?utf-8?B?cS9taXpSZDRlNXZxWTNHSHc4Z2FPSldWVElaWGc2cWszWTB0RytlWmRyNS85?=
 =?utf-8?B?b252eFdOc2Q0YndlMlJZWkNCTU80cDdCTThBaFZMUmc1T2xPMFBFODJZNTd4?=
 =?utf-8?B?ZHpZRysrcDQxTUw5VjlSWTRDU3crdHpKTDAzNnZOUS9ZczFvVEl3SWZRQW5n?=
 =?utf-8?B?VVA5dTJuMVU3S0ZlM2N6bjZvMTE3QXlRMkU4S3ViQnhhRk44NEhoSERPNUFP?=
 =?utf-8?B?SmNuZUpPdzQwNWR0dWV3QzdFNjk1T29meVZKM2tyaGx3d2dMU0Izb2F1L0h2?=
 =?utf-8?B?V3Q2bGhaS0FkTHRNdHFsWkRWK3ZyUVkzQ25QVlFCdWtQVmpJYzlQU0wvSE8y?=
 =?utf-8?B?eVEvUnpnME9CbFY5RDU3QjVPU01lUmZyTlBaL1ZnZ0k1WERZa2hBVDFkdE1W?=
 =?utf-8?B?b1FiaFBEMjZmUHNvM1gwZFRMYVpKNlhVMEFsWHlQRXJRUXpPMXNBemxrN3hI?=
 =?utf-8?B?UDdCdzNwblIvYmN6RTJaNjRXR3RCQjg4WjM2QnVBTHM3VnV6Vm1oRW1YSzBh?=
 =?utf-8?Q?2b6StX1iO/01F+9/EtMKOGvEVtdffjjg3Wel+IpwnMXXl?=
X-MS-Exchange-AntiSpam-MessageData-1: xkJb4KCzzgfyFw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e4baa13-94b3-45d3-6e0d-08df574b8130
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:56:31.3798 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9+OYMoNL8JFse6RumHDDmDNcPVi6Nm0ZfIP5Mxfrv12qPH5BpH6zdYzinHthbrk6fkJbSsW0J18VB6LAvDqovA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB249853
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

On Friday, December 11, 2026 2:16=E2=80=AFPM Dave Airlie wrote:
> On Mon, 7 Dec 2026 at 18:31, Mikko Perttunen <mperttunen@nvidia.com> wrot=
e:
> >
> > On Monday, December 7, 2026 2:25=E2=80=AFPM Dave Airlie wrote:
> > > On Wed, 2 Dec 2026 at 15:26, Mikko Perttunen <mperttunen@nvidia.com> =
wrote:
> > > > This series adds support for the GV11B GPU on the Tegra194 SoC.
> > > >
> > > > - Patches 1-2 fix GV100 fault decoding.
> > > > - Patches 3-5 address programming of non-VRAM aperture IDs.
> > > > - Patches 6-10 update CPU coherency setup and allow use of coherent
> > > >   memory for USERD.
> > > > - Patches 11-13 are related to GV11B having no CPU-visible BAR2.
> > > > - Patch 14 adds the GV11B chipset and MMU configuration and lets th=
e
> > > >   Tegra suspend and resume callbacks skip devfreq on GV11B.
> > > > - Patches 15-17 boot the ACR loader and PMU firmware, and have the
> > > >   FECS/GPCCS/GR setup.
> > > > - Patches 18-19 complete the Tegra platform configuration for GV11B=
.
> > >
> > > I started reviewing this, I've pushed 2, 3,4,5 and 9 to drm-misc-next=
.
> > > I already had 9 in a local tree for spark,
> > >
> > > I think 1 just needs some fixes from Sashiko for turing if needed?
> >
> > I don't expect it to break anything for Turing -- looking at official
> > headers the engine IDs don't have the high bit set unlike what Sashiko
> > suggests.
> >
> > OTOH, it's also not really for this series. I'm planning to send other
> > fixes later so I can add the missing Turing path changes to the patch
> > and respin later.
> >
> > The same applies to the other Sashiko findings; they shouldn't break an=
y
> > existing platform and I think they are better addressed with separate
> > fix patches rather than changing the patches in this series.
>=20
> Okay I've pushed every patch in this series to the 7.6 -next queue
> except the last one and the precursor from Sascha,
>=20
> If we can work out the plan to land that, then we can push the enable
> one, if you feel we can push the enable one with the clock fix, I'm
> also okay to do it.
>=20
> Dave.

I think it would be fine to pick up Sasha's fix; if you can do that then=20
I think the enable patch can be applied as well. Replied to Sasha's=20
submission as well.

Thanks
Mikko



