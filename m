Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A38606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EzoLvGWm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE29810E188;
	Fri, 11 Dec 2026 05:53:56 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010005.outbound.protection.outlook.com [52.101.46.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB7AC10E2D5;
 Fri, 11 Dec 2026 05:53:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k4zdWygH8Xbd5KhFvAL9Y3+6zGFUwG63yQHScQ65WIXO5UeO0xoFLNI89pprh0vDnIIC6uGzutcrQJYfvn2UXtaxkl4wBJiS/NPI+GH63Vn1cMNmpsJbTga+UXmRnIzx5exNRzBzDld378dbMZg5uFUeTfrT0araP7k+i/uwLfqJxfD8aANQxkK+mfIAjm/+uISm5xudyxfUueD5ymjMg+TXitDMcMs2AGv358FfT5NAo46qgSZS33wrmSyYu/yF5hUP4uKFRKiXMI9RoBFBiHCAT0GBhFse5eXTD3aL9fOUukZOpHEuO8JVMi+A1+1hrHCZ/H6GAcFk00c4ffFfvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WHY4wwTZXzElkyJDWCv0DZacmJ/cSWyIT9VVftrO3Xw=;
 b=Fm4l+7aWfXaA/TQyM8cho6byYdZHsC1UkZIOdRz+gaIldoHi32GY4msADmp2ZwLrWMqaffWDalc/oJeFUADtOWCumXkv2G7ywaENwYY9BLmGTQ2OdNglgvfeyFtK6jzTMM/c74c8zRGsbhWel8Bs6N3PoAnnszHXKmyYesSan1V3wttG4sJCj2m/Z0o2c7U0z1ZcLNnYSF2/nP8KJ2aH5GWLE/q7OHsl6tgUx8A9v9rzumJq4Udn1+betD7OfFUOhqF/0K2diCLB7F4oZ207YV3YbUnpXqisxbAX2ttU93MfeEHnKza4W6rjgHivUf0IAWfWZSebdn672Nw2CXIFSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHY4wwTZXzElkyJDWCv0DZacmJ/cSWyIT9VVftrO3Xw=;
 b=EzoLvGWmtwfPAhacXJc9+SSuqapeDagwp7FgsMeupOlq4Ru5tDEfKJOosnXiEN09Vn1WWE2acY0AjF20jczgTqX8x61NBl1FmlDRbLWr//3vo/dwAPAMRPvvX70MlF5mM9++63wLDaZQtx2KSGJpm2C77rADf+iDvA4mEsu2G2d2LlFgYD4MAOI4h31oq2XDBNj2gKbB5fS+i8UNHu5U3sOcCXIGsqZBnj2JEKOJAXj9nfLr0kxodxYn5tHrjkUJhrCrAThBt7bkJQBjgLWu2kc16E3Wx8hJknwm0o7/tJZSecThFT/lgt+2okVOURpFxYT6hy4bxM714MIX9mdYog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by CH8PR12MB249853.namprd12.prod.outlook.com (2603:10b6:610:702::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 05:53:46 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:53:45 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: devicetree@vger.kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org, Dave Airlie <airlied@gmail.com>
Subject: Re: [PATCH v2 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
Date: Fri, 11 Dec 2026 14:53:35 +0900
Message-ID: <1U1eYbfLSGe_yTknxWab-g@nvidia.com>
In-Reply-To: <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
References: <20261016160700.3831336-1-sashal@kernel.org>
 <vaif4BJtRCizzGlGyucUTw@nvidia.com>
 <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY6P286CA0013.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::14) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|CH8PR12MB249853:EE_
X-MS-Office365-Filtering-Correlation-Id: 8253fc3b-f26e-4b9d-7b78-08df574b1e63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|7416014|10070799003|1800799024|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|261026140227099003|56012099006|261022105027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: gc1yxG3cy6fn6mW40Q1oSEYCmo3bkjm/ovTUNSHdZFSomjhVa30NluKEKG6/jF7qDEdgCEvgJq44KUoNMoEPDCbSncd9uK7HG8uRVsYOzLaMNnemdxxyMDJR7AwT20H6MJW42YjA7dPKcPzZ7jvbpblgbDatqrPAgnJiXSdujG1UyVQZS/szkoxuO4hZ7KMJWyHTvEvtxtag5cteXQVlOxOwo/1kR/PabqlDkXFYE29lvCsemYe7xM1niYnJxZLsYgDPVNdhg+XZXC/TdhR5IICtWCeOOQVef2Z0BeSp7/5tyX8m8N4ZND9i42bT9sKLVsJzZO/E4to7kS3/eCrF/M17joChl4K0l3XM5qte9Y+TfsZxVdwMNkHENwKEksrlxFf2l0ML9harvatReDWn7AaEafyjYxjrtyv3x7pe9UYsb27jbeVLnI3btGSlhjn2r0IDhaCh6/x9HC4dMTsigG2utmVILVk9nnD8gjnMnyJP5oTTySBL8q4ftQZ9MBy7qNyORGyX20e3vRcYtq2iyCwfhzq/YeuBHK8JYWU19V9e0LTZTz4lce1IsgSQxTM+tveLCq768jmZkPZGfuUjdA8Y6nxN57Xh6dRNLfLBPTft/DzZEsudTbc++7mDB6P3qnW+bopMjRv0b4prMi7qebZ8MhTkdvd7S4SQ/A1x3Kc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(7416014)(10070799003)(1800799024)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(261026140227099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dEtNTTRGcFRVY2hsaU8rMHpoRTRwT0RnU0N4N1Y0UjgzUHNHV2MrWWUvSisr?=
 =?utf-8?B?MzgrQ1QxNG9idFM3NmdBMEZiVGV0RHVkV0FSazNDdlFRK1VOeGRCbjJTQUFu?=
 =?utf-8?B?L0FGN1VObzFaZ2l1SE5ZRkFONE9Kajl4TUY2eVR5MHhnODlwYmFNT0ZwUHQr?=
 =?utf-8?B?QndNWlFFcHpucERPZWFwNUJDSklUN1lEVEVoQlJyNjFUUmNlSmIrbytEUk10?=
 =?utf-8?B?Yjc5OGMra09icUZwL3dEVUdGenVjQjA1am43M21vZHJBeUxwQzRDdURDQ0tR?=
 =?utf-8?B?UVg5ZjZrQ0J5SlhDZmJlRUtOTzJScWVrS082bFpjWU15aUY0TitQZnlqOXlP?=
 =?utf-8?B?RmxFQjZFWnd2bHJUVk8vTFplNnpHNFNrWVI5U1kyYVYzNFRmQWlhbEQ5bVpG?=
 =?utf-8?B?TVovT1Z1STVONnhWZ0tGcmNITjBhbmd1ZEd6OUhNdCszSkJYL1MxT0l4Sjdu?=
 =?utf-8?B?aGxmUThGZ1NtdjNjR1ZnaTRlSmhrdlJLNENTcVJ3ZlEvMGFuQnJOamw2dU5I?=
 =?utf-8?B?QmpJU0pZdWJwTG9hNjczM282V3RWSWZNMlNEQ2xCbHBPSHJWWDhvVTZ3eHlj?=
 =?utf-8?B?aWFqdTZ5YlB2YjczRDFJOFErbFBKQWpyZmRlMFR6djJZTlhkaURVTzUvdjRX?=
 =?utf-8?B?RWFPS255M01wc3A1OGNObjByWEJ5THc5RUxZcWJYOG84VFVKejIrNTcvMm9j?=
 =?utf-8?B?RC9BRGluNlNvSXRKaytVb1c3OStaamZGWk5GMTVQMjNIcEIrMXJvdkowVWN1?=
 =?utf-8?B?T09hQzE3Vk1HQSs2VWtjL0V1U2NaMUQ1MDliSUFRMC9BSyticzEzVDMyMmxL?=
 =?utf-8?B?aDF0NExMTVpuekEvbkhNZmI4SVluTHVZT2JQYVhQdE1pWlQ1VjZUZDZWamM2?=
 =?utf-8?B?aCtCZ2oyRHE1N3FTQzRHZlh3TW96N0Z5VHVmTzFycFR0c25RYzlqQm5GL3la?=
 =?utf-8?B?TVM3aDNnb0JKSDBkQ3hzSHRmK0hsczRwZEhvUWNVVjJSdkJvaGlaME1vN2dI?=
 =?utf-8?B?dTljOHgxaExsOTdMUXJVa2tEaDAvREc3U2tnZmRVRVl3RTZkVHBBMjJmMTlB?=
 =?utf-8?B?bTBNTFI5U2dVTXViMVVWc3hyZTk4VTVWc2dDeVpTejcybTEvMW54T1pnZUtN?=
 =?utf-8?B?RHRoc3FyUnhtMmJmRWRCZnNCVngvazlJU1F6VkcrdXd2eU5FWHEwS3J1SkJM?=
 =?utf-8?B?QUMwVnZ1NkFFQ1pmQWtyVGk3eDZObkd2VVpPSWo4L2VJVlZlSW4ybnB0eHh3?=
 =?utf-8?B?MjR4T1B6UFZhWlhOZitibmNkRHZEY2ErQ21wTWs5TnRJUzNzcUdnSEpFNUU1?=
 =?utf-8?B?MDVvQ3pxVmxoZHpXRUZWa2tIK0EybnFpdWZoTElxZ20wYnhQRmVIWFBiOHZZ?=
 =?utf-8?B?aHdGdSt0RmF6SWM1VVNLck5mMnhwd3pPQmw4c1JzNkZKRW8xVi8wdFdRL09p?=
 =?utf-8?B?MktjMU5BOE10UlpUakpUTGNMZFNtOEFHNkJHNE1xUUlOWERvRGQ1Vi9CaGRI?=
 =?utf-8?B?cUhsY21ZRWYyVXJhQTlIanh5azl2cVpNR0ZHdlMxMEVGUG5iaUpTZnkvZ3RP?=
 =?utf-8?B?eitQbEVBZUM2cDE3ei9kWGpFZ01qUVJZMmRDZEFTZERhMUtvWlJiV3ZZeDNq?=
 =?utf-8?B?eFptRlRON283N2ZmVTlSMUhnQzA5N2JPYXJ3S3lTdE1ub1JoRkYzUWRaUTFs?=
 =?utf-8?B?K1VCeU5XaDlkMExaVzE0MThGbitFQkErWTZUOHpCTk5mSHRGRHkyT2J5dkFD?=
 =?utf-8?B?Y000OTNmWThaRDRWcFJtYk9hUUtCalR5ZzdjYTRsdXU2eXR4eDRqYVBCU3BE?=
 =?utf-8?B?dlptem01TTZTdldWcVg3V0FBSTliTThMZmF6ZU90NXdKMjV2T3dRa3JhNkpQ?=
 =?utf-8?B?UldlYys4K1U4QTdxcnhtTm9kM1M3NTJFVUtXTkthUzhKRXFIZVhvSDdxemtn?=
 =?utf-8?B?eEhReG96N1h0bkZEd0NwSVpCc1VsaW9yNnFSOFhVUWR6MG0zV0RscXVobm9S?=
 =?utf-8?B?WTJXR0R6Zk9QWGFNOEU2cjh5WnczZk5JemZiVk1iT3o1enRva2JQZGpkakNt?=
 =?utf-8?B?R05Xck5KWDF5bXlvZnlPV05vWTBDRitJclgwWDg2ZlA2eGNuRFNmTFlmSy9k?=
 =?utf-8?B?aitFbmdxbzBETklsSzdHWFJHV0pvVGVWK0RLUmV1Q3dBRGlCSE4wemxvQzZ6?=
 =?utf-8?B?NG40czZCeVpNa1VhcjNNMTZEL0RrNVBQOWMxYWtUNXNhazVrRkRqNjFnZ0x1?=
 =?utf-8?B?NTlwWWE5VnZjUUdWWU9kald4MTlPWTZSVkRyUjZRZURpa2FHNU03RDhuNkw3?=
 =?utf-8?B?emdmRStVb242Q0RnN1ZKZnBUbWhreHdWcWR0MG1SVTRTdnprTGd5dmhDbzU5?=
 =?utf-8?Q?1JjemkdlF0qKPSO3CasPCpbviq7yAfNZKqOV9A8oIT3/7?=
X-MS-Exchange-AntiSpam-MessageData-1: cRebwI8Zw25FJg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8253fc3b-f26e-4b9d-7b78-08df574b1e63
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:53:45.7720 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fcDdzc5l9jGAO0nyREBg+pIIhhRNmi/FnQJuUyD0WAOmTtxv6zbck2721jTksW4l+GH47yehRpUxbV6NCO4woA==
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 11, 2026 1:45=E2=80=AFPM Dave Airlie wrote:
> On Thu, 26 Nov 2026 at 17:09, Mikko Perttunen <mperttunen@nvidia.com> wro=
te:
> >
> > On Saturday, October 17, 2026 1:06=E2=80=AFAM Sasha Levin wrote:
> > > Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> > > ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails t=
o
> > > bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipse=
t
> > > (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> > > 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads i=
n
> > > nvkm_device_ctor() stall until an asynchronous SError. How often depe=
nds
> > > on the board; one board fails on every boot.
> > >
> > > nouveau powers the GPU up with the fuse clock gated: since commit
> > > 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra f=
use
> > > driver only enables that clock around its own fuse reads. NVIDIA's
> > > downstream nvgpu driver enables the fuse clock along with the other G=
PU
> > > clocks whenever the GPU is powered. Do the same: take an optional "fu=
se"
> > > clock and keep it enabled from before the GPU rail is turned on until
> > > after it is turned off. The clock is optional so that device trees th=
at
> > > lack it keep working as before.
> > >
> > > Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> > > this patch, the GPU failed to come up in 27 of 109 boots; with it, in=
 11
> > > of 291, none of them with a garbage BOOT_0. On the board that failed =
on
> > > every boot, 38 of 40 boots now succeed. The remaining failures are
> > > mostly a register read that stalls until an SError; wherever the cons=
ole
> > > shows when, nouveau had already finished probing. Such stalls also oc=
cur
> > > without this patch and are a separate problem. The Jetson Nano, which
> > > shares the Tegra210 GPU node, still works (24 of 24 boots).
> > >
> > > Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> > > Assisted-by: LLM
> > > Signed-off-by: Sasha Levin <sashal@kernel.org>
>=20
> Since the later tegra enablement seems to depend on this, is there a
> plan to land it
>=20
> Acked-by: Dave Airlie <airlied@redhat.com> for the nouveau bit if needed.
>=20
> Dave.

Sorry, I told Sasha I'd respin this series but got carried away checking=20
what the exact HW requirement is for this clock.

In any case I think it would be fine to apply just this nouveau patch=20
separately. It's a conservative approach and shown to work.

In such case,

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Tested-by: Mikko Perttunen <mperttunen@nvidia.com> # GV11B

Mikko



