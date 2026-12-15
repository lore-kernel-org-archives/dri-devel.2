Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD0C606A334
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kVAgMOpm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACEF810ED18;
	Tue, 15 Dec 2026 07:07:27 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010033.outbound.protection.outlook.com [52.101.56.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8BBC10ED18
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:07:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nqdgnF4SxHyKJwluGwiQxx26njS3/xiVOCGpl4bA1QTOyUeOU4c5fic52cxUNv3MWhH9NQ8X3pexA4ztiRZOQvdbdJ4Xb5fJ99fRTcaVSyAF+wKLDSFCfEo6/QVTRiQntbRX5o2q+iGNW2LLPaejLBOlbTSiu/HKC18APp8Jbv3FyUhO2JdapZ5zg/fJQnhzSo1YIJlOXkbI8d04zZluZe08JfmYV3pZzFAcGQeUkajRHv6KM46I8oWiGvVu22tNDn/Zh1+VUsE0DlISa4JbZLaiBb0vjZOFmO+pOX1PF6YXvbhfw9XPfps/dyO7p/rHoRv+zh0p+mfRs1kja1JcPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nwiN6xBfz5nJcLoI6K/Lb0jBT8zlyYuzELBtuKOvNpE=;
 b=jCJk9GLKUfadYAJaI1C8K3ID9Kc3qcYIdBB3ojalPZWmAHZlap467hDFFopsg9p7JQFhLb2MbZ5JxNNPrppT2V7pSerxSzLfIZCaNQ80UwJw3k9BUC3x5WbEGESxVuz09EkggVCXLrbksJU/3z0HQfWsGF+o8+H80KUsVTyf//lncjLiuL+tQ2xgLbdKCeebbDV0XTdqwX9u1QW5Uazzw8wgJJSS35Ep5sfdds7+QEhzrVja/ekl5QzdKlWJb5oYxTmgLl1Amlot8BEtjcYjTvkPm9m5ZVWXHPHiiYin7iu5BGrscNwpwEPiIXJu0i5dBdoqxcSlrfhIR9qXrOZuSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nwiN6xBfz5nJcLoI6K/Lb0jBT8zlyYuzELBtuKOvNpE=;
 b=kVAgMOpmr52afv5k2dgEQSmg9fF8LVv3oc+G7cn8CPpc3BH4x+5/1hNtqHgRNZBkuAc3CFCimrEYgqC9rNKZsWd70IE0t8+BS+FJYzQR2Fl3nB2kS+aapxkBo1ILhCzRj9SlGySUz3QNYDnVcZOe+qbUmDL2OmxDXDOb+SwF1rRzGzni/I3qpbEuJxogOxRq4F2H2cYvbq+hwUpJxO5ic0b3Sr3ruLOdURde0mKNKo1H2xkmSoNB6FqX/1oMrU9AMZlcOQ9dfzlajL7APiS6EOUjo3UMj3DYVQRaT3K7FH/JqWNtR53KOJJ88mf3xZdB5zaGk6TJU8OZuN1vqnMC+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MN2PR12MB4045.namprd12.prod.outlook.com (2603:10b6:208:1d6::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 07:07:16 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:07:16 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: devicetree@vger.kernel.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org, Svyatoslav Ryhel <clamor95@gmail.com>
Subject: Re: [PATCH v10 12/12] drm/tegra: Add support for 8-bit CPU interface
Date: Tue, 15 Dec 2026 16:06:53 +0900
Message-ID: <JTudIdtzTyOk4HhHF1TJrg@nvidia.com>
In-Reply-To: <CAPVz0n19L5xrCVAwobLXanV=0O=PZqr5Zv6BZ9WLRAUa9-SraA@mail.gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <3VjPGxS3QR-g77Z1Fz7bbQ@nvidia.com>
 <CAPVz0n19L5xrCVAwobLXanV=0O=PZqr5Zv6BZ9WLRAUa9-SraA@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY4P286CA0009.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26d::17) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MN2PR12MB4045:EE_
X-MS-Office365-Filtering-Correlation-Id: bc84b22d-8243-42f3-a1fa-08df5a7a0ce7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261009221227099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261022115727099003|261022075727099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 6j5/8mzBWhMtRJFm760LyiM6DjvNt3IqErRhynGMqu6hP0k/a4PUrkXe7+8WZs953bpXXWQCDBxYLdNbxfHc0I/IVoC53+CsLU0PM3x63B2m0rSeHoPF9z7uFqmaKUDeEvFBv5+PRsBiodyPuWQF5dbcPhFKkqRPNF3uzzIPYJLLojAjNgYRGDzuI8xf7QuY9vJQNHFzQQYlwqEGE97evIaO9JCFoh72HkDD51Y1Ep/PQmtQ4iGlkZXt8AEfTZgy+dyNpLUkF50ALR98Eg78cMtO25iGMwZU9akmcypcDInloggO7vd4QyI20Z5e6HJn+eNs1SRtB5dqIheDUuel8yWDFX7a9t8PQd6cxyOqM9aJLwwJM7w/wOiDUDaES7FckWKwkDkt+mXtOM9ONLr/yr+BL52v3XoZWAhJ2ZyhwKzbFvB275Cj+1yvsxLeuSw0L4aHQ+k5U2oUSHBY1hpAcXQ/YzIMjRO1YqZIlqB45R1LV1Vi0xPGKhVblXgOu9ESPAqv3UBM5UTRc6BVC3Unz1etJYI8ZObrd42ADslIE3RBfleKAiU+V93gC4rH+d9RcEw1OeDCsmqAoyidV6jCsOU7EWdmivKdqfSdU/tVJolI9VvMEjVqd1dMf2jYMZF/lZiMtZpOTh4oW781LUr5ow1hbTxgmKVa0bAO3E/LH4I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261009221227099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261022115727099003)(261022075727099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UzY2ZHc2NnV2T25nc2NpQ2VmaGh1U2tEd0pTak9hVzN0Smp4K2lYaVljKzRl?=
 =?utf-8?B?Vm94SDRGaDM4QVhTTFNOeVBhMUxVSGZEc3poTnI4dkx2Mk01QnI1YmIrYm05?=
 =?utf-8?B?cHZjUVIrMkw5cGpBbEdkTkI3aUZxTXp6NmxYY2FRVE5RQUdETVZXd0J6TzVW?=
 =?utf-8?B?akV1VE1Mc1UyQnprZUhRa1N3TkkrTEtFTDN4ZGw2UHFyVGkzMDAxanU1Qmxu?=
 =?utf-8?B?N0xmNFZnS1lhWCtWdEtFbWp5RXNQODBNT0hCOWkrcEwveEQ4amlqY2VMdWd6?=
 =?utf-8?B?Q2o0Z2lRaWZNcjcySGZkVTZmMWprUGs1MHFlRmRCQ0lZeDJXWjZzcUlrSnc2?=
 =?utf-8?B?eHVSTlN0TXJrZDBxU0VlUExMQjVKbi8zaFA0eHVpUFExQnJDLzJpVktKNDBl?=
 =?utf-8?B?VytTSFVndGtPODdKTGtQdTMyWXdzdWE1emtwZldsd1l1bVZkRU52Ykpoc3J6?=
 =?utf-8?B?aTF6ZFNzWTVsMkFya1JlOVRmQkpBcFM4bUlTSmRjREZ0MkZ4ZndBY2tIQUdx?=
 =?utf-8?B?MEVncURKaWJCYnhSNjJqLy9sWEc5WFhXa0p2SWpleHM2ZXFtUHBkdWtiTHdV?=
 =?utf-8?B?RjQyeFNNOW5jOUV2NFpENUV6RjJGb215cG1UZ0FyaVczeDBpUnNVU0V5SlQ5?=
 =?utf-8?B?bnE3c3REUUxFeUk2bEZZV05Ta1d0aEtKNE1MajhHMGJyd3ZBSll1QldJV1ZJ?=
 =?utf-8?B?bzAzd24wUDBuRGhnTnB3QUFsWVpiYTQxcCtSYjJQNU5GTlpPOVp1ZTExNUcy?=
 =?utf-8?B?L0thbjUyRnlUUnBGYjhJaWxyT2xqSHJkdVppTHY1WTZzTGdvdzNVQjNtSCtQ?=
 =?utf-8?B?NHJ0MWpXV3Y2b2RFa25US3J4RmJxN1dJN09hSy9hQzhrdXE1b3plVllCeExU?=
 =?utf-8?B?dlJmcnN3cnNXVzFHVDJRcEdmQVBGOFZCL25LV1ZMZklVdkZwYU9OQ0MwenNV?=
 =?utf-8?B?V3BDckx6RUxzOXVYSGNwMzNIMVVPOHF0ZU5KS1Q4OUNBbUp6UXVEaXNhc0Zx?=
 =?utf-8?B?blJocEIwZjJ3SWdLM1BiZDl0SlRyb3YxZEhUYUc2TktkMmZ1TnNvOXV0WU9k?=
 =?utf-8?B?MnVIdXZQOXJMOEs0QlY5S1BYZWxjSEF6eStUT0N1YzQyZStwRHFmL1Z5dng4?=
 =?utf-8?B?MitvSW9RZTBYZm9aTUNRSDVXaXRDWjNBcnc5dW5pV3F3cCtoNEhqWFRHQVlB?=
 =?utf-8?B?QVkyN2lNTFZKMi90NFNWdjVjNDYveTRjMnlaU25xbWc0ZnVMaXZ4eGxVc0F2?=
 =?utf-8?B?eDVVWVVPUWVSV1lKK3QyamhaY0RGVjZwTzRqT0hqa0NWT0w4enFWTFZGYVRh?=
 =?utf-8?B?Zk5sS2RhM1BHb2ZPZElxanFOckRPaTRLc3B4ZGtyTnphVmNuYjZOL3VJRDVl?=
 =?utf-8?B?a2YzTlpoT3QvcTdwT1BOMDR5b2ZOOWZsZTQxS1ZSaWVTNkVDbU92MHh2ckZR?=
 =?utf-8?B?V3hLU3JyZkxvN1dsbVR5SlR6TkpIRVlEUno5eGxQWVh3bitYVlk1c2kwRWEv?=
 =?utf-8?B?TGRBYlJUOHB5dVUxQWtoZmpjc0lPZVI5cWlKRUNGalFwdVI2QXc2ZXFVQjZX?=
 =?utf-8?B?elJRdkVMSlhpdG90ZHpEaGNabTVWSTdJcUtoMnVGSTZDQVdydFFVV2RKQlBp?=
 =?utf-8?B?aVFtbFBvSE9yR1hodW54cENTTTRpMktiZjNTdDU0ckhzY0NyZXFmbmZnaVRW?=
 =?utf-8?B?dEZyelFXVFQxVU5YUUQxUFZNMUZ0ZlMvcG9UcXk2SDJJL0w2ODlBV2hYZWdZ?=
 =?utf-8?B?OG1teGZpdHVkUnp1WkEzNzRtQVdVbUhEdlkyMGxtdHlDbjN6L0g4d2wxT09n?=
 =?utf-8?B?b2EreE43bjdqbnJxYkxYYXZNVXIzd1M3Z2hnVjNtUTgwc3I2TEZ5OENCWUNj?=
 =?utf-8?B?MHVHVFhsYkJTaFVXZkZQUXkrOElnRVdrQzkwQU1KOXFCZmt5b0JFcFNKNU0z?=
 =?utf-8?B?UXoyMFlSeVJLclBhdDJkTFJJWm9ocXJLdjlWLzIrZytyUEZLVjRJZG5ZNU5t?=
 =?utf-8?B?RngrT2gyMVN1K0p2a1dLU0p6dThvRmxUSjZjc0YxSVF6Z2FvVVRUOWhMY1hN?=
 =?utf-8?B?c0J2NlR3Zm12TS9EUDJFZ1BVOEV6c0xac2V5U2pTQnN0ZnJMU09zTmp3L2lM?=
 =?utf-8?B?TVJzZGZvcG5oRG1NWjZPaVIrYjBKVzlPUVU2VjViOHkrTkVLV2N3Q24vMW1i?=
 =?utf-8?B?VUp0Tmh5bzFTUmtBRVBTRVRBcm16eC9TNG5YTm9weStZYUI1K2VpVkIzZ1JZ?=
 =?utf-8?B?ZURXK2hPNUdHZkFOU05tN0ZvUU42Z2w3WXg1TndKLzI3bTlBNFJqV1Mvd21v?=
 =?utf-8?B?OEcwQmFaaEtsMmdsRnVxcFhYeklmemF0VUJSMDU1aVJpb2J5WlE4cjIvVmhZ?=
 =?utf-8?Q?vD1lL+67hVS5cUmr+CxNCHF9+1JKKNgW+qb1Tw67lUOCY?=
X-MS-Exchange-AntiSpam-MessageData-1: 3voJUBu4Odo3cQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc84b22d-8243-42f3-a1fa-08df5a7a0ce7
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:07:16.1991 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NKEgPT+t57gUMxFkyYp5GtbdDFChA36OxJQeTUjC0r1ny28jRvmN85brD3ecW+UspW3iXzCNenkGhs4dUsGUuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4045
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 11, 2026 4:50=E2=80=AFPM Svyatoslav Ryhel wrote:
> =D0=BF=D1=82, 11 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09=
:31 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> > > The display controller in Tegra20/30 SoCs features an 8-bit SPI inter=
face
> > > that closely resembles the MIPI DBI Type B protocol and is referred t=
o as
> > > '8-bit CPU'. Each display controller provides two such interfaces, wh=
ich
> > > can be used to send MIPI DCS commands to initialize and control the p=
anel
> > > while image data is transmitted via 16/18/24-line RGB.
> > >
> > > The '8-bit CPU', although being the DC interface, is modeled using a
> > > bridge framework for flexibility and convenience. This implementation=
 does
> > > not change the existing codebase besides registering the bus.
> > >
> > > Suggested-by: Mikko Perttunen <mperttunen@nvidia.com> # DC command tr=
ansfer
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/gpu/drm/tegra/Kconfig  |   1 +
> > >  drivers/gpu/drm/tegra/Makefile |   1 +
> > >  drivers/gpu/drm/tegra/dbi.c    | 569 +++++++++++++++++++++++++++++++=
++
> > >  drivers/gpu/drm/tegra/dc.c     |   4 +
> > >  drivers/gpu/drm/tegra/dc.h     |   3 +
> > >  5 files changed, 578 insertions(+)
> > >  create mode 100644 drivers/gpu/drm/tegra/dbi.c
> > >
> > > diff --git a/drivers/gpu/drm/tegra/Kconfig b/drivers/gpu/drm/tegra/Kc=
onfig
> > > index 8a3b16aac5d68..6f57fd3985edc 100644
> > > --- a/drivers/gpu/drm/tegra/Kconfig
> > > +++ b/drivers/gpu/drm/tegra/Kconfig
> > > @@ -12,6 +12,7 @@ config DRM_TEGRA
> > >       select DRM_BRIDGE_CONNECTOR
> > >       select DRM_DISPLAY_DP_AUX_BUS
> > >       select DRM_KMS_HELPER
> > > +     select DRM_MIPI_DBI
> > >       select DRM_MIPI_DSI
> > >       select DRM_PANEL
> > >       select FB_DMAMEM_HELPERS if DRM_FBDEV_EMULATION
> > > diff --git a/drivers/gpu/drm/tegra/Makefile b/drivers/gpu/drm/tegra/M=
akefile
> > > index e399b40d64a1d..ae7fccb3d6421 100644
> > > --- a/drivers/gpu/drm/tegra/Makefile
> > > +++ b/drivers/gpu/drm/tegra/Makefile
> > > @@ -18,6 +18,7 @@ tegra-drm-y :=3D \
> > >       hdmi.o \
> > >       mipi-phy.o \
> > >       dsi.o \
> > > +     dbi.o \
> > >       sor.o \
> > >       dpaux.o \
> > >       gr2d.o \
> > > diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/dbi.=
c
> > > new file mode 100644
> > > index 0000000000000..0f13505cdf0d0
> > > --- /dev/null
> > > +++ b/drivers/gpu/drm/tegra/dbi.c
> > > @@ -0,0 +1,569 @@
> > > +// SPDX-License-Identifier: GPL-2.0
> > > +/*
> > > + * Nvidia Tegra20/30 MIPI-DBI Type B host driver
> > > + *
> > > + * Copyright (C) 2026 Svyatoslav Ryhel <clamor95@gmail.com>
> > > + */
> > > +
> > > +#include <linux/bitfield.h>
> > > +#include <linux/cleanup.h>
> > > +#include <linux/delay.h>
> > > +#include <linux/device.h>
> > > +#include <linux/err.h>
> > > +#include <linux/iopoll.h>
> > > +#include <linux/kernel.h>
> > > +#include <linux/media-bus-format.h>
> > > +#include <linux/module.h>
> > > +#include <linux/of.h>
> > > +#include <linux/of_platform.h>
> > > +#include <linux/property.h>
> > > +#include <linux/platform_device.h>
> > > +#include <linux/string.h>
> > > +
> > > +#include <drm/drm_atomic_helper.h>
> > > +#include <drm/drm_bridge.h>
> > > +#include <drm/drm_drv.h>
> > > +#include <drm/drm_mipi_dbi.h>
> > > +#include <drm/drm_mipi_dbi_bus.h>
> > > +#include <drm/drm_of.h>
> > > +
> > > +#include <video/mipi_display.h>
> > > +
> > > +#include "dc.h"
> > > +
> > > +enum tegra_dbi_dc_signal {
> > > +     TEGRA_DBI_COMMAND,
> > > +     TEGRA_DBI_DATA
> > > +};
> > > +
> > > +#define TEGRA_DBI_DATA_PINS_MAX                      8
> > > +#define TEGRA_DBI_DEFAULT_BUS_WIDTH          24
> > > +
> > > +static const u32 tegra_dbi_pin_regs[] =3D {
> > > +     DC_COM_PIN_OUTPUT_ENABLE(0),
> > > +     DC_COM_PIN_OUTPUT_ENABLE(1),
> > > +     DC_COM_PIN_OUTPUT_ENABLE(2),
> > > +     DC_COM_PIN_OUTPUT_ENABLE(3),
> > > +     DC_COM_PIN_OUTPUT_POLARITY(0),
> > > +     DC_COM_PIN_OUTPUT_POLARITY(1),
> > > +     DC_COM_PIN_OUTPUT_POLARITY(2),
> > > +     DC_COM_PIN_OUTPUT_POLARITY(3),
> > > +     DC_COM_PIN_OUTPUT_DATA(0),
> > > +     DC_COM_PIN_OUTPUT_DATA(1),
> > > +     DC_COM_PIN_OUTPUT_DATA(2),
> > > +     DC_COM_PIN_OUTPUT_DATA(3),
> > > +     DC_COM_PIN_OUTPUT_SELECT(0),
> > > +     DC_COM_PIN_OUTPUT_SELECT(1),
> > > +     DC_COM_PIN_OUTPUT_SELECT(2),
> > > +     DC_COM_PIN_OUTPUT_SELECT(3),
> > > +     DC_COM_PIN_OUTPUT_SELECT(4),
> > > +     DC_COM_PIN_OUTPUT_SELECT(5),
> > > +     DC_COM_PIN_OUTPUT_SELECT(6),
> > > +};
> > > +
> > > +struct tegra_dbi_priv {
> > > +     struct device *dev;
> > > +     struct tegra_dc *dc;
> > > +     struct device_node *dbi_np;
> > > +
> > > +     struct mipi_dbi dbi;
> > > +     struct mipi_dbi_host dbi_host;
> > > +
> > > +     struct drm_bridge bridge;
> > > +     struct drm_bridge *next_bridge;
> > > +
> > > +     const struct tegra_dbi_interface *interface;
> > > +     u32 com_pin_backup[ARRAY_SIZE(tegra_dbi_pin_regs)];
> > > +
> > > +     u32 base_color_size;
> > > +     u32 disp_data_alignment;
> > > +     bool active;
> > > +};
> > > +
> > > +struct tegra_dbi_interface {
> > > +     u32 dc_pin;
> > > +     u32 rw_pin;
> > > +     u32 cs_pin;
> > > +     u32 data_pins[TEGRA_DBI_DATA_PINS_MAX];
> > > +};
> > > +
> > > +static inline struct tegra_dbi_priv *mipi_dbi_to_tegra_dbi(struct mi=
pi_dbi *dbi)
> > > +{
> > > +     return container_of(dbi, struct tegra_dbi_priv, dbi);
> > > +}
> > > +
> > > +static inline struct tegra_dbi_priv *dbi_host_to_tegra_dbi(struct mi=
pi_dbi_host *host)
> > > +{
> > > +     return container_of(host, struct tegra_dbi_priv, dbi_host);
> > > +}
> > > +
> > > +static inline struct tegra_dbi_priv *bridge_to_tegra_dbi(struct drm_=
bridge *bridge)
> > > +{
> > > +     return container_of(bridge, struct tegra_dbi_priv, bridge);
> > > +}
> > > +
> > > +static void tegra_dbi_pin_configure(struct tegra_dc *dc, u32 pin)
> > > +{
> > > +     u32 reg_idx, value;
> > > +
> > > +     reg_idx =3D PIN_REGISTER_INDEX(pin);
> > > +
> > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_ENABLE(reg_idx))=
;
> > > +     value &=3D ~PIN_VALUE_BIT(pin);
> > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
> > > +
> > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_POLARITY(reg_idx=
));
> > > +     value &=3D ~PIN_VALUE_BIT(pin);
> > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_POLARITY(reg_idx))=
;
> > > +
> > > +     reg_idx =3D PIN_SELECT_REGISTER_INDEX(pin);
> > > +
> > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx))=
;
> > > +     value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(pin));
> > > +     value |=3D PIN_OUTPUT_SELECT_OUT(PIN_SELECT_SHIFT(pin));
> > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> > > +}
> > > +
> > > +static void tegra_dbi_pin_set(struct tegra_dc *dc, u32 pin, bool val=
ue)
> > > +{
> > > +     u32 val =3D PIN_UNMASK_BIT(pin);
> > > +     u32 pin_reg =3D PIN_REGISTER_INDEX(pin);
> > > +
> > > +     if (value)
> > > +             val |=3D PIN_VALUE_BIT(pin);
> > > +
> > > +     tegra_dc_writel(dc, val, DC_COM_PIN_OUTPUT_DATA(pin_reg));
> > > +}
> > > +
> > > +static void tegra_dbi_write(struct tegra_dbi_priv *priv,
> > > +                         enum tegra_dbi_dc_signal signal, u8 value)
> > > +{
> > > +     struct tegra_dc *dc =3D priv->dc;
> > > +     const struct tegra_dbi_interface *interface =3D priv->interface=
;
> > > +
> > > +     tegra_dbi_pin_set(dc, interface->dc_pin, signal);
> > > +
> > > +     tegra_dbi_pin_set(dc, interface->cs_pin, 0);
> > > +     tegra_dbi_pin_set(dc, interface->rw_pin, 0);
> > > +
> > > +     for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> > > +             tegra_dbi_pin_set(dc, interface->data_pins[i], field_ge=
t(BIT(i), value));
> > > +
> > > +     tegra_dbi_pin_set(dc, interface->cs_pin, 1);
> > > +     tegra_dbi_pin_set(dc, interface->rw_pin, 1);
> > > +}
> > > +
> > > +static int tegra_dbi_dbi_command(struct mipi_dbi *dbi, u8 *cmd, u8 *=
param, size_t num)
> > > +{
> > > +     struct tegra_dbi_priv *priv =3D mipi_dbi_to_tegra_dbi(dbi);
> > > +     u8 command =3D *cmd;
> > > +
> > > +     /* Blocks all commands when interface is not active */
> > > +     if (!priv->active)
> > > +             return -ENODEV;
> > > +
> > > +     tegra_dbi_write(priv, TEGRA_DBI_COMMAND, command);
> > > +
> > > +     for (int i =3D 0; i < num; i++)
> > > +             tegra_dbi_write(priv, TEGRA_DBI_DATA, param[i]);
> > > +
> > > +     return 0;
> > > +}
> > > +
> > > +static int tegra_dbi_host_attach(struct mipi_dbi_host *host, struct =
mipi_dbi_device *dbidev)
> > > +{
> > > +     struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> > > +     struct drm_bridge *bridge;
> > > +     struct device_node *ep;
> > > +     u32 bus_width =3D TEGRA_DBI_DEFAULT_BUS_WIDTH;
> > > +
> > > +     bridge =3D of_drm_get_bridge_by_endpoint(priv->bridge.of_node, =
1, -1);
> > > +     if (IS_ERR(bridge))
> > > +             return PTR_ERR(bridge);
> > > +
> > > +     bridge->type =3D DRM_MODE_CONNECTOR_DPI;
> > > +     priv->next_bridge =3D bridge;
> > > +
> > > +     /* get input ep (port0/endpoint0) */
> > > +     ep =3D of_graph_get_endpoint_by_regs(priv->bridge.of_node, 0, 0=
);
> > > +     if (ep) {
> > > +             of_property_read_u32(ep, "bus-width", &bus_width);
> > > +             of_node_put(ep);
> > > +     }
> >
> > Both panel drivers already report MEDIA_BUS_FMT_RGB888_1X24. We can
> > derive BASE_COLOR_SIZE_* from that in rgb.c. We can add
> > '.atomic_get_input_bus_fmts =3D
> > drm_atomic_helper_bridge_propagate_bus_fmt' in dbi.c to have the bus
> > format propagate.
> >
>=20
> I am not sure that using MEDIA_BUS_FMT_* is the right way. "bus-width"
> exists for a reason and it does not seem to be deprecated (unless I am
> missing smth) and fits here in more generic way since any format with
> 1x24 will fit but width 24.

Looking into it, I think both the media bus format and bus-width have=20
data that the other doesn't provide -- the first describes the panel's=20
input mode, the second describes the SoCs output mode; these are not=20
necessarily the same if e.g. some bits are wired to zero. Ok, we can use=20
"bus-width".

>=20
> > > +
> > > +     switch (bus_width) {
> > > +     case 16:
> > > +             priv->base_color_size =3D BASE_COLOR_SIZE_565;
> > > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> > > +             break;
> > > +     case 18:
> > > +             priv->base_color_size =3D BASE_COLOR_SIZE_666;
> > > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> > > +             break;
> > > +     case 24:
> > > +             priv->base_color_size =3D BASE_COLOR_SIZE_888;
> > > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_LSB;
> > > +             break;
> >
> > Regarding disp_data_alignment.. let's not pretend we're determining it
> > correctly if we aren't. AIUI both DBI panels use _LSB. Just hardcode th=
e
> > value as _LSB with a comment describing why.
> >
>=20
> Agreed.
>=20
> > > +     default:
> > > +             WARN(1, "%u bus width not supported\n", bus_width);
> > > +             return -EINVAL;
> > > +     }
> > > +
> > > +     return 0;
> > > +}
> > > +
> > > +static void tegra_dbi_host_detach(struct mipi_dbi_host *host, struct=
 mipi_dbi_device *dbidev)
> > > +{
> > > +     struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> > > +
> > > +     drm_bridge_clear_and_put(&priv->next_bridge);
> > > +}
> > > +
> > > +static const struct mipi_dbi_host_ops tegra_dbi_host_ops =3D {
> > > +     .attach =3D tegra_dbi_host_attach,
> > > +     .detach =3D tegra_dbi_host_detach,
> > > +};
> > > +
> > > +static int tegra_dbi_stop_dc(struct tegra_dbi_priv *priv)
> > > +{
> > > +     struct tegra_dc *dc =3D priv->dc;
> > > +     void __iomem *disp_cmd =3D dc->regs + (DC_CMD_DISPLAY_COMMAND <=
< 2);
> > > +     u32 value;
> > > +     int ret;
> > > +
> > > +     value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> > > +     value &=3D ~DISP_CTRL_MODE_MASK;
> > > +     tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> > > +
> > > +     /* Disable all options except cursor if enabled */
> > > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> > > +     value &=3D CURSOR_ENABLE;
> > > +     tegra_dc_writel(dc, value, DC_DISP_DISP_WIN_OPTIONS);
> > > +
> > > +     tegra_dc_commit(dc);
> > > +
> > > +     /* Ensure the DC is fully idle before reconfiguring pins */
> > > +     tegra_dc_writel(dc, READ_MUX, DC_CMD_STATE_ACCESS);
> > > +
> > > +     ret =3D readl_relaxed_poll_timeout(disp_cmd, value,
> > > +                                      !(value & DISP_CTRL_MODE_MASK)=
, 1000,
> > > +                                      100000);
> >
> > Please add tegra_dc_stop and tegra_dc_wait_idle to dc.h, then this code
> > can call those functions rather than open-coding the same logic.
> >
>=20
> Noted
>=20
> > > +
> > > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > > +     if (ret) {
> > > +             dev_err(priv->dev, "timeout waiting for DC to become id=
le\n");
> > > +             return ret;
> > > +     }
> > > +
> > > +     return 0;
> > > +}
> > > +
> > > +static void tegra_dbi_init_interface(struct tegra_dbi_priv *priv)
> > > +{
> > > +     const struct tegra_dbi_interface *interface =3D priv->interface=
;
> > > +     struct tegra_dc *dc =3D priv->dc;
> > > +
> > > +     tegra_dbi_pin_configure(dc, interface->dc_pin);
> > > +     tegra_dbi_pin_configure(dc, interface->rw_pin);
> > > +     tegra_dbi_pin_configure(dc, interface->cs_pin);
> > > +
> > > +     for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> > > +             tegra_dbi_pin_configure(dc, interface->data_pins[i]);
> > > +}
> > > +
> > > +static void tegra_dbi_atomic_enable(struct drm_bridge *bridge,
> > > +                                 struct drm_atomic_commit *state)
> > > +{
> > > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> > > +     struct drm_bridge *next_bridge =3D priv->next_bridge;
> > > +     struct tegra_dc *dc =3D priv->dc;
> > > +     u32 value, reg_idx;
> > > +     int ret;
> > > +
> > > +     ret =3D tegra_dbi_stop_dc(priv);
> > > +     if (ret)
> > > +             return;
> > > +
> > > +     tegra_dc_writel(dc, V_PULSE1_ENABLE, DC_DISP_DISP_SIGNAL_OPTION=
S0);
> > > +     tegra_dc_writel(dc, PULSE_POLARITY_LOW, DC_DISP_V_PULSE1_CONTRO=
L);
> > > +
> > > +     tegra_dc_writel(dc, PULSE_END(1), DC_DISP_V_PULSE1_POSITION_A);
> > > +     tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_B);
> > > +     tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_C);
> > > +
> > > +     value =3D 1 << FRAME_INIT_SEQ_CYCLES_SHIFT |
> > > +             DC_SIGNAL_VPULSE1 << INIT_SEQ_DC_SIGNAL_SHIFT |
> > > +             INIT_SEQUENCE_MODE_PLCD | SEND_INIT_SEQUENCE;
> > > +     tegra_dc_writel(dc, value, DC_DISP_INIT_SEQ_CONTROL);
> > > +
> > > +     /* Init cycle 1: WRITE_MEMORY_START, set LCD_PCLK and COMMAND *=
/
> > > +     tegra_dc_writel(dc, MIPI_DCS_WRITE_MEMORY_START, DC_DISP_SPI_IN=
IT_SEQ_DATA_A);
> > > +     tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_B);
> > > +     tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_C);
> > > +     tegra_dc_writel(dc, BIT(12) | BIT(14), DC_DISP_SPI_INIT_SEQ_DAT=
A_D);
> > > +
> > > +     /*
> > > +      * Set the LDC pin to V Pulse 1. The secondary interface may re=
quire
> > > +      * LVP0 to be set to function 6 (V Pulse 1), but this is not co=
nfirmed.
> > > +      * TODO: parameterize this if needed.
> > > +      */
> > > +     reg_idx =3D PIN_SELECT_REGISTER_INDEX(PIN_LDC);
> > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx))=
;
> > > +     value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(PIN_LDC));
> > > +     value |=3D PIN_OUTPUT_SELECT_F4(PIN_SELECT_SHIFT(PIN_LDC));
> > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> > > +
> > > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_INTERFACE_CONTROL);
> > > +     value &=3D ~BIT(8);
> > > +     value |=3D priv->disp_data_alignment;
> > > +     tegra_dc_writel(dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
> > > +
> > > +     value =3D SC1_H_QUALIFIER(SC_H_QUALIFIER_NONE) |
> > > +             SC0_V_QUALIFIER(SC_V_QUALIFIER_VACTIVE) |
> > > +             SC0_H_QUALIFIER(SC_H_QUALIFIER_HACTIVE);
> > > +     tegra_dc_writel(dc, value, DC_DISP_SHIFT_CLOCK_OPTIONS);
> > > +
> >
> > > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_COLOR_CONTROL);
> > > +     value &=3D ~BASE_COLOR_SIZE_MASK;
> > > +     value |=3D priv->base_color_size;
> > > +     tegra_dc_writel(dc, value, DC_DISP_DISP_COLOR_CONTROL);
> >
> > This looks like it's generic RGB configuration? It should be in rgb.c i=
f
> > it's not specific to DBI.
> >
>=20
> It may by and it may not be, hence I have placed configuration here to
> be sure that I do not cause regressions to rgb. I would insist this to
> be here for now, but I can add a comment if you like. Smth like "TODO:
> this may be a part of RGB, if needed move it there"

I checked and DISP_COLOR_CONTROL is only used if dithering is enabled=20
(it's disabled at reset and we never enable it), or alignment is set to=20
LSB. For bare RGB panels alignment is always set to MSB so I don't see a=20
possibility for regression.

The value we write here is the correct value to use if we want to enable=20
dithering in the future. Hence I think it would be good to program this=20
in the RGB path.

Once you hardcode to LSB alignment, there is no need to read bus-width=20
in dbi.c, so we won't be left with two places to read it.

As a simpler alternative, I would take changing rgb.c to always program=20
BASE_COLOR_SIZE to BASE_COLOR_SIZE_888, with an appropriate comment. As=20
mentioned, that only has an effect when alignment is set to LSB.

>=20
> > > +
> > > +     /*
> > > +      * Backup registers before unshadowing since actual register va=
lues
> > > +      * may differ and their state backed up now is the correct one.
> > > +      */
> > > +     for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > +             priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegra_db=
i_pin_regs[i]);
> > > +
> > > +     /* Unshadow to set up command and data pins */
> > > +     tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
> > > +
> > > +     tegra_dbi_init_interface(priv);
> > > +     priv->active =3D true;
> > > +
> > > +     /*
> > > +      * DBI requires that the next bridge be enabled here in order t=
o
> > > +      * send DCS commands, since the interface pins will subsequentl=
y be
> > > +      * reconfigured for video data.
> > > +      *
> > > +      * Using the prepare_prev_first flag in the panel will not work=
,
> > > +      * because the DBI bridge requires the panel to be enabled befo=
rehand
> > > +      * for proper configuration.
> > > +      */
> > > +     if (next_bridge && next_bridge->funcs && next_bridge->funcs->at=
omic_enable)
> > > +             next_bridge->funcs->atomic_enable(next_bridge, state);
> > > +
> > > +     tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
> > > +
> > > +     priv->active =3D false;
> > > +
> > > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > > +
> > > +     for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > +             tegra_dc_writel(dc, priv->com_pin_backup[i],
> > > +                             tegra_dbi_pin_regs[i]);
> > > +
> > > +     tegra_dc_commit(dc);
> > > +
> > > +     value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> > > +     value &=3D ~DISP_CTRL_MODE_MASK;
> > > +     value |=3D DISP_CTRL_MODE_C_DISPLAY;
> > > +     tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> > > +}
> > > +
> > > +static void tegra_dbi_atomic_disable(struct drm_bridge *bridge,
> > > +                                  struct drm_atomic_commit *state)
> > > +{
> > > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> > > +     struct drm_bridge *next_bridge =3D priv->next_bridge;
> > > +     struct tegra_dc *dc =3D priv->dc;
> > > +     int ret;
> > > +
> > > +     for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > +             priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegra_db=
i_pin_regs[i]);
> > > +
> > > +     ret =3D tegra_dbi_stop_dc(priv);
> > > +     if (ret)
> > > +             return;
> > > +
> > > +     tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
> > > +
> > > +     tegra_dbi_init_interface(priv);
> > > +     priv->active =3D true;
> > > +
> > > +     /*
> > > +      * DBI requires that the next bridge be disabled here in order =
to
> > > +      * send DCS commands, since the interface pins will subsequentl=
y be
> > > +      * reconfigured for video data and tegra_rgb_encoder_disable() =
will
> > > +      * be called before drm_panel_unprepare() runs in post_disable.
> > > +      */
> > > +     if (next_bridge && next_bridge->funcs && next_bridge->funcs->at=
omic_disable)
> > > +             next_bridge->funcs->atomic_disable(next_bridge, state);
> > > +
> > > +     priv->active =3D false;
> > > +
> > > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > > +
> > > +     for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > +             tegra_dc_writel(dc, priv->com_pin_backup[i],
> > > +                             tegra_dbi_pin_regs[i]);
> > > +
> > > +     tegra_dc_commit(dc);
> > > +}
> > > +
> > > +static int tegra_dbi_atomic_check(struct drm_bridge *bridge,
> > > +                               struct drm_bridge_state *bridge_state=
,
> > > +                               struct drm_crtc_state *crtc_state,
> > > +                               struct drm_connector_state *conn_stat=
e)
> > > +{
> > > +     struct drm_display_mode *adjusted_mode =3D &crtc_state->adjuste=
d_mode;
> > > +
> > > +     /* Set safe default bus flags if panel does not specify them */
> > > +     if (!bridge_state->input_bus_cfg.flags)
> > > +             bridge_state->input_bus_cfg.flags =3D bridge->timings->=
input_bus_flags;
> > > +
> > > +     /* Default to positive sync */
> > > +     if (!(adjusted_mode->flags &
> > > +           (DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_NHSYNC)))
> > > +             adjusted_mode->flags |=3D DRM_MODE_FLAG_PHSYNC;
> > > +
> > > +     if (!(adjusted_mode->flags &
> > > +           (DRM_MODE_FLAG_PVSYNC | DRM_MODE_FLAG_NVSYNC)))
> > > +             adjusted_mode->flags |=3D DRM_MODE_FLAG_PVSYNC;
> > > +
> > > +     return 0;
> > > +}
> > > +
> > > +static int tegra_dbi_attach(struct drm_bridge *bridge,
> > > +                         struct drm_encoder *encoder,
> > > +                         enum drm_bridge_attach_flags flags)
> > > +{
> > > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> > > +
> > > +     if (!priv->next_bridge)
> > > +             return -EPROBE_DEFER;
> > > +
> > > +     return drm_bridge_attach(bridge->encoder, priv->next_bridge, br=
idge,
> > > +                              flags);
> > > +}
> > > +
> > > +static enum drm_mode_status tegra_dbi_mode_valid(struct drm_bridge *=
bridge,
> > > +                                              const struct drm_displ=
ay_info *info,
> > > +                                              const struct drm_displ=
ay_mode *mode)
> > > +{
> > > +     if (mode->hdisplay > 800)
> > > +             return MODE_H_ILLEGAL;
> > > +
> > > +     if (mode->vdisplay > 800)
> > > +             return MODE_V_ILLEGAL;
> > > +
> > > +     return MODE_OK;
> > > +}
> > > +
> > > +static const struct drm_bridge_funcs tegra_dbi_funcs =3D {
> > > +     .attach =3D tegra_dbi_attach,
> > > +     .mode_valid =3D tegra_dbi_mode_valid,
> > > +
> > > +     .atomic_enable =3D tegra_dbi_atomic_enable,
> > > +     .atomic_disable =3D tegra_dbi_atomic_disable,
> > > +     .atomic_check =3D tegra_dbi_atomic_check,
> > > +
> > > +     .atomic_create_state =3D drm_atomic_helper_bridge_create_state,
> > > +     .atomic_duplicate_state =3D drm_atomic_helper_bridge_duplicate_=
state,
> > > +     .atomic_destroy_state =3D drm_atomic_helper_bridge_destroy_stat=
e,
> > > +};
> > > +
> > > +static const struct tegra_dbi_interface tegra_dbi_idx[] =3D {
> > > +     /* Nvidia Primary 8-bit CPU interface configuration */
> > > +     {
> > > +             .dc_pin =3D PIN_LDC,
> > > +             .rw_pin =3D PIN_LSC0,
> > > +             .cs_pin =3D PIN_LCSN,
> > > +             .data_pins =3D {
> > > +                     PIN_LD0, PIN_LD1, PIN_LD2, PIN_LD3,
> > > +                     PIN_LD4, PIN_LD5, PIN_LD6, PIN_LD7,
> > > +             },
> > > +     },
> > > +     /* Nvidia Secondary 8-bit CPU interface configuration */
> > > +     {
> > > +             .dc_pin =3D PIN_LVP0,
> > > +             .rw_pin =3D PIN_LSC1,
> > > +             .cs_pin =3D PIN_LM0,
> > > +             .data_pins =3D {
> > > +                     PIN_LHP1, PIN_LM1, PIN_LDI, PIN_LPP,
> > > +                     PIN_LPW0, PIN_LPW2, PIN_LVP1, PIN_LHP0,
> > > +             },
> > > +     },
> > > +};
> > > +
> > > +static const struct drm_bridge_timings default_tegra_dbi_timings =3D=
 {
> > > +     .input_bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> > > +                        DRM_BUS_FLAG_SYNC_SAMPLE_NEGEDGE |
> > > +                        DRM_BUS_FLAG_DE_HIGH,
> > > +};
> > > +
> > > +static void tegra_dbi_node_put(void *dbi_np)
> > > +{
> > > +     of_node_put(dbi_np);
> > > +}
> > > +
> > > +int tegra_dc_dbi_probe(struct tegra_dc *dc)
> > > +{
> > > +     struct device *dev =3D dc->dev;
> > > +     struct device_node *dbi_np __free(device_node) =3D
> > > +             of_get_available_child_by_name(dev_of_node(dev), "dbi")=
;
> > > +     struct mipi_dbi_device *dbidev;
> > > +     struct tegra_dbi_priv *priv;
> > > +     struct device_node *np;
> > > +     u32 interface =3D 0;
> > > +     int ret;
> > > +
> > > +     /* Missing node means that DBI is not used, continue DC probe *=
/
> > > +     if (!dbi_np)
> > > +             return 0;
> > > +
> > > +     of_property_read_u32(dbi_np, "nvidia,interface", &interface);
> > > +     if (interface !=3D 0 && interface !=3D 1)
> > > +             return dev_err_probe(dev, -EINVAL, "Wrong interface val=
ue: %d\n", interface);
> > > +
> > > +     priv =3D devm_drm_bridge_alloc(dev, struct tegra_dbi_priv, brid=
ge,
> > > +                                  &tegra_dbi_funcs);
> > > +     if (IS_ERR(priv))
> > > +             return PTR_ERR(priv);
> > > +
> > > +     priv->dc =3D dc;
> > > +     priv->dev =3D dev;
> > > +     priv->interface =3D &tegra_dbi_idx[interface];
> > > +     priv->dbi_np =3D of_node_get(dbi_np);
> > > +
> > > +     ret =3D devm_add_action_or_reset(dev, tegra_dbi_node_put, priv-=
>dbi_np);
> > > +     if (ret)
> > > +             return ret;
> > > +
> > > +     /* Initialize MIPI DBI interface */
> > > +     mutex_init(&priv->dbi.cmdlock);
> > > +     priv->dbi.command =3D tegra_dbi_dbi_command;
> > > +
> > > +     priv->dbi_host.dev =3D dev;
> > > +     priv->dbi_host.dbi =3D &priv->dbi;
> > > +     priv->dbi_host.ops =3D &tegra_dbi_host_ops;
> > > +
> > > +     priv->bridge.of_node =3D priv->dbi_np;
> > > +     priv->bridge.timings =3D &default_tegra_dbi_timings;
> > > +
> > > +     ret =3D devm_drm_bridge_add(dev, &priv->bridge);
> > > +     if (ret)
> > > +             return ret;
> > > +
> > > +     np =3D of_graph_get_remote_node(dbi_np, 1, -1);
> > > +     if (!np)
> > > +             return -EINVAL;
> > > +
> > > +     dbidev =3D devm_mipi_dbi_device_register(dev, &priv->dbi_host, =
np);
> > > +     of_node_put(np);
> > > +     if (IS_ERR(dbidev))
> > > +             return dev_err_probe(dev, PTR_ERR(dbidev),
> > > +                                  "Failed to register DBI device\n")=
;
> > > +
> > > +     return 0;
> > > +}
> > > diff --git a/drivers/gpu/drm/tegra/dc.c b/drivers/gpu/drm/tegra/dc.c
> > > index c9df14544ced0..b491aa00bd101 100644
> > > --- a/drivers/gpu/drm/tegra/dc.c
> > > +++ b/drivers/gpu/drm/tegra/dc.c
> > > @@ -3381,6 +3381,10 @@ static int tegra_dc_probe(struct platform_devi=
ce *pdev)
> > >               }
> > >       }
> > >
> > > +     err =3D tegra_dc_dbi_probe(dc);
> > > +     if (err)
> > > +             return dev_err_probe(&pdev->dev, err, "failed to probe =
DBI\n");
> > > +
> > >       err =3D tegra_dc_rgb_probe(dc);
> > >       if (err < 0 && err !=3D -ENODEV)
> > >               return dev_err_probe(&pdev->dev, err,
> > > diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
> > > index f6afa48e31b0b..8497ba845b601 100644
> > > --- a/drivers/gpu/drm/tegra/dc.h
> > > +++ b/drivers/gpu/drm/tegra/dc.h
> > > @@ -177,6 +177,9 @@ void tegra_dc_rgb_remove(struct tegra_dc *dc);
> > >  int tegra_dc_rgb_init(struct drm_device *drm, struct tegra_dc *dc);
> > >  int tegra_dc_rgb_exit(struct tegra_dc *dc);
> > >
> > > +/* from dbi.c */
> > > +int tegra_dc_dbi_probe(struct tegra_dc *dc);
> > > +
> > >  #define DC_CMD_GENERAL_INCR_SYNCPT           0x000
> > >  #define DC_CMD_GENERAL_INCR_SYNCPT_CNTRL     0x001
> > >  #define  SYNCPT_CNTRL_NO_STALL   (1 << 8)
> > > --
> > > 2.53.0
> > >
> > >
> >
> >
> >
> >




