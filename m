Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D450D606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FkmOiCPu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C5F010E1CF;
	Tue,  1 Dec 2026 05:58:00 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011047.outbound.protection.outlook.com [52.101.52.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6529B10E1CF;
 Tue,  1 Dec 2026 05:57:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hl/0DwM9n95vdtUAVbewrYMXyLf60mS0JV3Aiy4BbQlKyhv1y5d5yA2sDntAI86vq6+GiU5EeP2D/OnYtDRcnm8YKmeNVQcE8dbaJcsm2CQOSI7+Gx2bMHBzr12ziRScIqx4VljsVaXLypb0AE+eSrlRSQDCKc+7qZ+jk0zJqOPoYQwwhr0LeUi3dLs+Cp1/e2Nh1PHsWOE/eWzB0GxrJjO3V2BrrJeU8LG6ieysu8UjNQPkW9kOXxzQJNoHtz2M5oxtjegMzlwDx3qlDKQ24GXH5yg41NSxeWVLtB1k8wSqEBWJV2LljPbyTKEsAxuVLrzFsJLvtWhfwiZxzoNz1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uycg1pcJuOoifb2O2twVCA4414v07QTY734LwMFjSFs=;
 b=Lbdv+GM1GuxCY1XVn4Aw7PBk7VTYlMRSqu+A/jqekJbVI3cQEQ4gQymeGhWVaJ9KaFRNCJZWNbqHKakW0lRovkvcOn4Jnfr22P0Icq6hAddkXNIj8VvX+J81P1IDdKDbSR0Xuvu8eKosWftefgiOXhoHZ+3s/X5MxFauknPx1VxSzs9rBG8t7/kxNOQx/RIpHA1NIACdS4fKohSlpMSb/BXlmXNaOx4NA2NK2pDk4wM1CQafGIjIKdQ+6sv1pqQpcNVpgghYDLdw9d588/+XAJ/8th6GR4Rt97irJYt1TOGFOE/tDZX0vyNeqEDroAbpZVZlHklCnXAY7EsoWeCQfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uycg1pcJuOoifb2O2twVCA4414v07QTY734LwMFjSFs=;
 b=FkmOiCPuaoM5BVnkdzFDz8Z/R3v+09SRye7Ql/mMurlR/oBpLDUUR7UlcIPUkCnjZcAzMOPFb1vuJ6ykhU/GbMPtBe//dh0xr1SPSoHwNP4MX6J/+dwbuy1GqxpkZAFf1kSav46T7E/USysMuYXrSVTYCyBXcyX8EI5wj41LEKtB0rmLR1S/ZHD9LdIIZiFNt8I95pa5+nuhv4T2LVYfcjwjBcCwnI4VLkwZhXCzNTalBV73AacY3gnjIxO3UAh0ayHg1en2mTN2eIhv+peC6uaYo+gzodi+DNuR1Olw1K73k6slxJh2nODKPVmooGOdaLNsjopti9doLrqzlpzJrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB6996.namprd12.prod.outlook.com (2603:10b6:806:24f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 05:57:46 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 05:57:46 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 14:57:41 +0900
Message-Id: <DN95YQRHJFK0.3QYIGIHNEHKKN@nvidia.com>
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
Subject: Re: [PATCH v5 01/35] gpu: nova-core: populate VF information in
 GSP_INIT
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124135937.18583-1-alkumar@nvidia.com>
 <20261124135937.18583-2-alkumar@nvidia.com>
In-Reply-To: <20261124135937.18583-2-alkumar@nvidia.com>
X-ClientProxiedBy: TYCP286CA0173.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::16) To IA1PR12MB6411.namprd12.prod.outlook.com
 (2603:10b6:208:388::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB6996:EE_
X-MS-Office365-Filtering-Correlation-Id: 3421bb94-202e-4099-7275-08df4f70051e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|1800799024|366016|376014|7416014|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|261102123227099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 5IuZpQTm7/lMjP5+Mugxusha7eX1BMShFZSu+F2PsAqLzHTvVxdxre8FCwhVFC+Jjf7DxJBeXZ8yBrQE64EJ6cSmXhD+qfvWM572+LUvCe4DxhwVaC+SOP9BNQfH6FtY8oGUuy6hTa65ww7jcX1w0YauqH4JejI5ymtMhb9jg4vCKVJ1tMLlFZS6RaJyenpSxEfa9dDhTTapAelr01uZ5nbiMNjl+JG416AOQXSpWE/YzcYgyPRz4LeaELnlpGGUUCcME/dAlBGFhy8YRTlK60pi0oIxWz/r2leI0UktcxhYX6FCZ9KEdW3PZa1gKbl0AyZa4mA/4QS7XGBXDAEWj7cLqyvwtg6WCufu5xq9WkejRVq+BoO6ZW01Tj3CODOp/qCS3K3slZ249iaMTmlBp6J7ZmsH/Q39jSpL05Rbfylu7Nc/Fncp6eERsD8z0k01bpdvMmCQFP9ddykyLLbPfetULiZE4/02qw78gM1mTq7CCp2kpO/Hez4kjskz0aGHhxg3fSghRw1/WrEb7XeEQfWlBcSSjxOiM2AHamZpH0bwsNfhu4FcJiIIb25/1KAPuf9FhDn/oL06KcvTWUE1R3HebNYKGac9dO/urHugDSQJtnAUkINjLNYyOpgqbPVDNlR5e4sgvVxFL2B+Yt2g/x2d5WZvoUYmE4WyPBpBlG8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TER3RHlZLzFjQytxVEZMeXRXUU1SVmVVNCswR3l0TkpLUWdpaXMvUnlQRDM4?=
 =?utf-8?B?dnVVY0E4eGtCTzg3NUNaYWp2azJIWjJBVWVCSTM5YjBETS84MXg4Z291SVlB?=
 =?utf-8?B?eXRnK1Z1cXVqcU0vZEhsQ2RuZlhkdWdOZk16ZlZabUJNWmt3VVNRdWVrRG4z?=
 =?utf-8?B?eVFJTytYaE92RU02dUp3Sm9Gd1ZobGJ5MXdGQkRUR2t0eGNFMUsyRm0zTjZ6?=
 =?utf-8?B?b0xzajJWaDZ0VFBMVCs5UkVsOHYzT0d2OUN4QU5ranA2OUZMbHhpNlNua0Rq?=
 =?utf-8?B?bHdJUTRJc2hxVjdUQktDUDVCa1MvcnIrV09pYTlxVjRZaC9xakhvUW9tSk01?=
 =?utf-8?B?NHduUlVtWmJmM09adm0wVGt0eFJZMVRlVkJYYjROWnF4Tm9XUlk0b2xLTFhm?=
 =?utf-8?B?bWNXRlRJUFdTUC9JVU0yVk93dW5EQ015WDl2ZnZlc0NQS0wrc2huWjZmaWRD?=
 =?utf-8?B?dzdTSjRwVDFIRjBWalVXcU1SNWNkc3B5OFNEYU9LVjlRSXZqVmxLWDB6UjQ0?=
 =?utf-8?B?THlFejhZdEg3SnBWRnlGWEZBMThETzFVbXg2Nzg2L1pydEQ2eEx6dWJwaE9w?=
 =?utf-8?B?QThOQmM0WlRrRkhoMFBiRkhKemswMjlEWlhxOE05ZUsyY0tnNnZsczRiSVp0?=
 =?utf-8?B?QWJEYXJLcndyMmtzRlRZZVR3SnpCMk16QlNZY3pCRVlxbCtuVDEvcEU4algx?=
 =?utf-8?B?S2c5MUN1VkVHU05namhtY2YyQklrdmpwZTZ0MDRueVdZL09NM3A2L2ZCekxt?=
 =?utf-8?B?aU1hcGdYTnVpMUpQa0s4dEtSWDVUeWVJaEFzMkhQb29VNWpLcjBJTkpwejlY?=
 =?utf-8?B?Z0VaeXlpTU1xVGxmT2E4M00xYVpzYVFFZTAxVXh4UGI2T3c0WGRNaytnN1ZF?=
 =?utf-8?B?MUcwcFVXb3IwcXh3UjF3RFpoZWJVQ2dQRmVUeHFleXRvdzZNbkQvU2JaUm5k?=
 =?utf-8?B?d25oY3ArVzhuTndxaWVaMHU4ekhWL0h0N0h3V0VuTlRoaGVuNUo1NWV1amJL?=
 =?utf-8?B?UGpzbHNWa1FnQjNRTjRhU0swU0Q2VmduZEJOWlh3SzcvVXlRNTVuMTI4cmZw?=
 =?utf-8?B?K0s3WUNRYjFkcmxoSERmNW1ZSS9YSU1lQTFaSmtjQVFQNCtjSnZuWDhxSS9N?=
 =?utf-8?B?ZnBTT0lrZ3VlN0NpbXlOOXFQd2lGayttd3JXMjhzMGxVK0V5SEd3alFlbUlC?=
 =?utf-8?B?QUZTU1RBREY0ZEkwNFJVeDdIS2Ivb3pxVitCNTBQL05tUHgwSlBWUlZuNXVK?=
 =?utf-8?B?dU9BSm9RRW9MRXlZdURweW11NStYZjYyZmsraUhVa1VtMEtGbjgwSjJXYk1W?=
 =?utf-8?B?dkN5MFcwVWRwT1ZKM3FoUG0wK1FNblptRFFZWmlhM0VGY1UzYTBnOC83SUJv?=
 =?utf-8?B?NGlNMUt2UDd1U0tWRk5oZTZDbDZ4VFRhakhPMDh0QVVNUFcrVWdCTUkzUDdi?=
 =?utf-8?B?d0s1UHRiR1EyWmMzK3J4S3NPOUFvdTNDUjlEaTBiY1hvcE5iemtETW52QmZm?=
 =?utf-8?B?L3VhWUU0Q3k5TUJtb2VoZzBTWEZmK01kejBnQWlNeVpnY2xEKzlxVlhuOU5K?=
 =?utf-8?B?c2lGYTJYZkUzcmlLdnVLY2owdU9jNzBLSTFQRUxBcGRzL2pFOHV5US9pK1Bm?=
 =?utf-8?B?STRmVEZXTG5hanRCNDk0UUhkMUdja2hrTGNFdGlCdmprdHhFVTVyK0I0eE5H?=
 =?utf-8?B?bFZpNnFaRWVhaXhkS1JkeW5OOUFWT0xLbEp5QWUrQjY2OS85akIrQlFHTlpG?=
 =?utf-8?B?Qk5WYkszd1pBaklkbm80ckFKaUV2TDlwTmFpSXVZQWJEYUozZGZEYzhSWS9o?=
 =?utf-8?B?dFh5RUFJcndTV2w0SUl2UzZtY2ZDUmp1WTZ1eE9OdWcrN09WaUpjdVVKRlJk?=
 =?utf-8?B?OHlVT2R0SVphNTU3N1JoaWxIZlZhNnk2dzBVSHZsVTNnT1JtNWxHcGhyMEZI?=
 =?utf-8?B?Lyt3Z1RnYzZMb1NRcVR0ek1kMGkrUHlDaHgrTEJteUtpV1lWWE05czVLcGNn?=
 =?utf-8?B?MFZuemFHcTZLeTBadkJWbU5hdVhsRjRwWHcwZmJvWnUwbWV3SDVLWTM5OGVE?=
 =?utf-8?B?d05nbE90d3JuSXRYUGNmV3VyQm05S0w1R3hNYkdINVpuUC84SmxXUElOeWFF?=
 =?utf-8?B?VWtKSWliRlZYenExeFNic3BEditNTllhMEZVMzhFMkw2Ly9yU21GQkdiMUIr?=
 =?utf-8?B?QmtEc2ppN3RNWEVZbGZsTkN5MlllK1hkVVV4TE9ZTFc3N0tKOHRYcnIreHRD?=
 =?utf-8?B?TllIcm1wMkNSOUNhNVpWcm1zRU8vLzNuQkNEK3lyVHh2QTRIVSthY1VnVVh6?=
 =?utf-8?B?TjBTakxYdkF4TjBGNksrM051MVBNSDJwdEJmOGNZNTBITVYwZXFadExvMWd5?=
 =?utf-8?Q?Cn3rtqHM0l0eBMcOPSL2P7dZVQU8Fz9P7QDsKpLdIGC3K?=
X-MS-Exchange-AntiSpam-MessageData-1: rHgeSW2C1z+o/Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3421bb94-202e-4099-7275-08df4f70051e
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6411.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:57:46.1179 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q56n+20BE/2b1lXepedHZZ7B/Gymk7miOI4X++hBF4ElXX6EWnRhGyZ0NsdmPaBvfB4xEMA//l0Nqwvfm8S+3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6996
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 24, 2026 at 10:58 PM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> GSP firmware requires the VF BAR layout to route interrupts and doorbell
> events to individual virtual functions.
>
> When vGPU mode is enabled, read the VF topology from the typed PCI SR-IOV
> extended capability and populate the existing NVKV VF information schema
> in GSP_INIT.
>
> Link: https://lore.kernel.org/nova-gpu/20260730181404.776028-2-zhiw@nvidi=
a.com/
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs | 34 +++++++++++++++++++++++-
>  1 file changed, 33 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 3c9fa459af88..4cc4b086c1d7 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -245,6 +245,38 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
>  ];
> =20
>  impl GspInitRequest {
> +    fn build_vf_info(
> +        dev: &pci::Device<device::Bound>,
> +        vgpu_state: VgpuState,
> +    ) -> Result<Option<VfInfo>> {
> +        let total_vfs =3D match vgpu_state {
> +            VgpuState::Disabled =3D> return Ok(None),
> +            VgpuState::Enabled { total_vfs } =3D> total_vfs,
> +        };
> +
> +        let sriov =3D dev
> +            .config_space_extended()?
> +            .find_ext_capability::<pci::ExtSriovRegs>()?
> +            .ok_or(ENODEV)?;
> +
> +        let mut vf_bars =3D sriov.vf_bars()?;
> +        let bar0 =3D vf_bars.next().ok_or(EINVAL)?;
> +        let bar1 =3D vf_bars.next().ok_or(EINVAL)?;
> +        let bar2 =3D vf_bars.next().ok_or(EINVAL)?;
> +        let flags =3D u64::from(bar0.is_64bit)
> +            | (u64::from(bar1.is_64bit) << 1)
> +            | (u64::from(bar2.is_64bit) << 2);

What about making VfInfo::flags into a bitfield, instead of manually
shifting here?
