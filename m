Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4EE606A690
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UJEL0V3u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F09D410EE04;
	Wed, 16 Dec 2026 02:15:04 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011013.outbound.protection.outlook.com [52.101.52.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEB0710EE04
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:14:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQ87/nnh8h2H2+3krmfE9diVThb38/rRuyLF9qapVw+D1P7CYRYa0ZyZ6KcSkwxr0j6zxZGDGPLRgjnKzRRxmgvJI/50epJpbwfkGEEUTYcKL18l/2j81KIdCbMUcAg74WeDmQOhgBCgGLy46wn1qUSSQA0SPFKXiRpd3Gr2S4AxCYjuZ8N7/U8w6qjvAhxmlRNWKWKL6TIMuJrAEa87ib6cJUnBrdKakOoCdmx874mrdSYOglveZpQxmN9OaL9w4HySpI/SRNBrv+Cj3zvBAxsBK5IrQUlwFYCKLFH7wXi3crg8eIe/0NwMlNqoPiRuOPHuDQUrYEK20utaab41HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=18CauxvkQCgKcihM6KjNr5yODPc7Sh+6Kb1SCm4aFRU=;
 b=qDXCP3Q3VhgoxjS84wQsas09iJ0whNM8mRALr3AJjsEO9dvf9Ko5y/eUaECtz2eBTow9e3VrEjZryPoFi8c1wEeNski0OlkQdw8eLxZt5JMMhnqNX4Vm8vlz13L8exnAI/n2GjlbIaqxuQupSvXbc8z6PlAIb1SHhomZJQ5OxAarap3U4YChILFVHTCrUhc2klct+uRrZ8dcfJxUXPXtHjaAXAosgTmqToUMrZ//2i7BEcnnwXPj0WG4OOMTGdEryz0eckoS3r1QciPoxWhCz8Z9OJ9EujZcIF6iJDKwqkieXSVviATNAXc9ud1Mlnyx5Een+pWFN4AaG9SWk5tN+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=18CauxvkQCgKcihM6KjNr5yODPc7Sh+6Kb1SCm4aFRU=;
 b=UJEL0V3u7nzOkNc9OUFNBG5e70Yqu/lSeoPLeMktmVba1v1a82kr1B1Lk8daNkhu/WP/TWFNtxb1vqV2CV9u4+4VdY8jnJOVcyMbwzsME8Q79C0pz6vBgU4Vmmlu/DftNoixXIKuOu0WAm3m8yE2qZJIQpzU2HNnz46ik/v2JUukvJVvqNjeidBLlFYHSu7RMoEAnUrspK14vwlcPzH1+6Jp8OuT7qUe1wip6aVJ+m5+0WsLN4tceRkZm7g9LJKrWTy8AgGiagMINd+UhlTA9iUP8Tjn5Pb+KEeuzJG6KfUispku201nSTwupBcEZ+To7EaUbUah9GVoWy9+W+3yGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM6PR12MB4236.namprd12.prod.outlook.com (2603:10b6:5:212::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 02:14:52 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:14:51 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: devicetree@vger.kernel.org
Cc: devicetree@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 Svyatoslav Ryhel <clamor95@gmail.com>
Subject: Re: [PATCH v10 12/12] drm/tegra: Add support for 8-bit CPU interface
Date: Wed, 16 Dec 2026 11:14:46 +0900
Message-ID: <NagZVQC5R1isdJ-6vueJVg@nvidia.com>
In-Reply-To: <CAPVz0n25n=iamW9at5d69MEPqV61AbMjDP8uhxSbsyjpbD7uFQ@mail.gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <JTudIdtzTyOk4HhHF1TJrg@nvidia.com>
 <CAPVz0n25n=iamW9at5d69MEPqV61AbMjDP8uhxSbsyjpbD7uFQ@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY4P301CA0086.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37a::7) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM6PR12MB4236:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e57b99d-09b6-4230-7389-08df5b1a5dd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261022115727099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: AU6a2NPiuBpv6PfKEpQYwBThTc4zuLTQiyTXUTcot4OtP+V49YVm4gQI7qPIQqay9DzuyKpRuh091S08hpsq6F0vX1g52rRRJ7FNbqC0gqvC2P6l/08qTSs+64OKBoS4OzFrtBUPRvnb+paR8/Q1MN1KRjS+lswZnr1syYs7VsAnVuf2cKS1rTXrDbb36rzdHQrZ6KLW8jOKRvQlKbPDOROouEAhn1Gr2WhLOZAu0SkQ09pa571uE7u2xKMrLTHqyNwf/SnUL2M8Eoy6leCR2evteuH1tJvg3R/SLHo5d8gaQr7G7lQLEgDTqZqfNHfXPEMcgEXDQ4X1XlbCOqDaVYxDnjaFLRO61G2mHU5wEl1itJtAtNDuyKnlTI3ZGTDqBmc0g89QewhdR5AltZdCFe3mFzNh7THp1dB8kM4qsqExr0G2+AsKlsM5KpIhhnuOOv5QjL82H/1IHSOKvksavs9+eavojUUUuRVj4fOtGWBu9QHWVfbRGaqkhSRDIqUBGyunCCIq3sLZzeHF10yJtliK9QBu9b/B4LPwaRZ35BrBDmwWV9hfxGJMFF5YKnurUq6de+xiaAuCrW9E/QcE/UtVcqHwP4OrzIdOgU+0BAxhHBtfnNpa537oCmzgqXdxy5+xjc6xOmXu9U7Z8py7RcZA4InNo/Z/yyi85J8iisI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dTRnbDhBS3JUcWpKVW90Y1pJY2dRb0VDdjBVL0UzdUVsenQrRXJ1VXUwT212?=
 =?utf-8?B?VXNad1lKMHZVQTU4bmk4Nm1rTFJ5QnVsN1NqTlhwM1Q5NWpQTStpZGlHYXMx?=
 =?utf-8?B?VmNjcEh2ZVlNK2p5QUt6Zk5JbFN3aE1LNGlXRWY2cW4vVjV0aDhxWlRENXJl?=
 =?utf-8?B?bU5KYzRzaXhqbGJXTmxZRWlzZHc4TWFyNjRickpkTWNZVy9rTHBJQVZLVUhK?=
 =?utf-8?B?Q3FsenJheVBGQjJweG95bXpVcGNTMVlzWkFvanBtZ1dsa3FLRWVsSVVOR0xL?=
 =?utf-8?B?Mm8xWm9kRWM3d2VIMnBwZW16eXFETXJIVkVlRWUwUForalpEU2pHQThjZE14?=
 =?utf-8?B?eVpTeVBxQnc0SnJERGlMVllGRmNhakNzZXRKOEtVRXBreGs5Z1NBV1Q0Nklp?=
 =?utf-8?B?K3ZGa1pWTnNwcDhYWE1ia0VYZmh2Sks4UHhPQklIT3dhcm5EUW96N0JkNzdi?=
 =?utf-8?B?TVVRRUZmTnJ6bnNTeXBWZDFDWG1ZMzFjbDU5cXRKb015Q05FaENHTUJjSDds?=
 =?utf-8?B?MEQ0VTk5Y2RxSVQ1RUdCTkVKU0JhazdJTnp1Z1A4dWtPcC93NzZyY1pjU250?=
 =?utf-8?B?L3M5akg1Q00wOVlMSzJ4eVFCV3EvZ25tNWVDb1R0d1RSVy92aTRwU01JTkZq?=
 =?utf-8?B?eHIweFFoaXhSWnpNYldMb1VKRDdwK0k3T3NVWjFmeHlUd053dzNqVCs5ZEQw?=
 =?utf-8?B?US9UcWN1NFNaMklZN0N1U011K3c1NVNDeHRjVjEzVEEwdDd3YTEycE5qejlI?=
 =?utf-8?B?TDlRd1hIeDNlN21uTTRvdmZWMXRCMmZIMCtTTEtYL2todFY4TzJsUkdFUDJt?=
 =?utf-8?B?TVBLNEVLZUlGblhyRDJMOStPM01abGV0b2pEMXJGRHYzWG5FSFMrNzB4a3lH?=
 =?utf-8?B?ZlRnT2QxRERXcDNBWHNoa05uekR4YUxNQ2xDZlRZRy9KcldzalJGZHQ5MU5m?=
 =?utf-8?B?Ny9IUm4wU3QyUENTdWJpMHNOV3Vka2JoOFR5WTMrajcxLzlkZUtEeVpka0VE?=
 =?utf-8?B?Ty8vS0o5VEdmbXJXcThnbmRsRHlPN1JZanEvVjh0T09nZXJPcHNNMTdNMWRO?=
 =?utf-8?B?WnNSYll5SnVHU1EvM09EaWJSNmtGeEhtYkJyU0xWci9ZL2xKYTczWnpnYzAr?=
 =?utf-8?B?azNFdHNxOFhreThWSmFGV3dHL1ZZREdQczljMW0wbXhXRGJsTDBQNVBWUDNH?=
 =?utf-8?B?Q21lbE5icC9NZ2t2Vm12SU1qbExOaVY2dVpjUmR6N3VkVVhPSUtBdWR4OVcr?=
 =?utf-8?B?Zk1iYS8veTd3YXBXZ3lBS2ZMN2ZMamMvN3R6SDhRK1BsT1U5cTg1YmFUL28z?=
 =?utf-8?B?dmpsVGtXMWlRSVRNWXJPRlI4eWZZR1NXRmtQQkROc01NUi9EUEw5L0liallM?=
 =?utf-8?B?dkoveUMybEZMak84VStIZlJLWGxic0d5aWJHRGtpTUoxU3BKdEIrSU1XeE53?=
 =?utf-8?B?eVpJMFFVazRqL09HTlZwTUcvUEthQkFtb0I4MCt3NnR3eE1ac0xOQnlxY2pi?=
 =?utf-8?B?d2ZlMlV1ZWF3R0F0RjAvRFRXVmxvMU1WVkJvOUIwUXpuZjNpM3Z2NXEwQitX?=
 =?utf-8?B?alFjZUFDNkpUTDdEaDNnMGJqMDZJVWhkUmdJQlRQUk1Ed0hFaGY0MkJPU2lP?=
 =?utf-8?B?ZnRlRE9WbENSTlNWdW9BRkJna0NTQkZzQTlFVWh1RWFBTzcyODluNVl0Wjd4?=
 =?utf-8?B?aDVVamh5Vzk5ZHA2Zllmb25rTE0xcGM4eHBveHpFWjVoUHExSGtqZWo4bmFV?=
 =?utf-8?B?TmFyazJEQ0xDWVZ2NldVMS9EU3JRTmFqZW9MS0UyMnh2d1dBenJ0aEtqYWx5?=
 =?utf-8?B?SnVCNjZyVzdBc2dQbmwxbUhGRFB4Zlc0SWdDY2VnWHFNY0ZUZlZqNlFLU2pX?=
 =?utf-8?B?RDFwSGJHVVJHZ21LQ1FWM0p5Sk9aTkVqRGVXNmhHM2xRWWdQQW5HU3NEY3cw?=
 =?utf-8?B?YXVQeHd0UEQrcSs2cm91UGo4c0FvUFRGelA4UnVhTHQwdi9UNUJ3TXBHYzF6?=
 =?utf-8?B?QXMwd1ptOEVkcHRoNVRhRDYzTHZsV1V2U1BORGhkdWkwKzluc1AvVHc3bUI0?=
 =?utf-8?B?YXllVWtmUGNuWlc4aWFuaHpTb2FITkRQUWVyL2k2WXR0SmpMWnFMbGgzZHps?=
 =?utf-8?B?UG5ocnJxYWZ6K1pNNy9IM0NMSC9IVXR3N2k3MEZPc2xtUHZVMHJSUVlLTmYr?=
 =?utf-8?B?VEdORmRsQzA2MTQ0ZUR3MWJqVzVDUGwyR0FqOEhJZ25WeU9CUUpRcjBGcWdD?=
 =?utf-8?B?OThWOTZ2eGdmVTAwS3pmeXNMUFhxRHk0cEwxODdLcklOUFRnRnVaNEZZdkJH?=
 =?utf-8?B?REdIMFpXZmk0aVMvWjRGTFg2V1Bqck1qTHZ6YnpsZVc4ZjhlQVNyeWJsNUc3?=
 =?utf-8?Q?wwcEmf4Nys5b30F1XMlllwjgDb3bXITYEl2ldeBIUGSZX?=
X-MS-Exchange-AntiSpam-MessageData-1: KUBzw4So796Xhg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e57b99d-09b6-4230-7389-08df5b1a5dd4
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:14:51.5341 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VPPh6h35Z22l6Z42hgheNcsQcboG6/v17AnfwdW51KCWSEH4OTzfKaYxp1HcKJQjmu+TPGsYKE83PYNK1JIYwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4236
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 15, 2026 4:20=E2=80=AFPM Svyatoslav Ryhel wrote:
> =D0=B2=D1=82, 15 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09=
:07 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Friday, December 11, 2026 4:50=E2=80=AFPM Svyatoslav Ryhel wrote:
> > > =D0=BF=D1=82, 11 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=
=BE 09:31 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > > >
> > > > On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote=
:
> > > > > The display controller in Tegra20/30 SoCs features an 8-bit SPI i=
nterface
> > > > > that closely resembles the MIPI DBI Type B protocol and is referr=
ed to as
> > > > > '8-bit CPU'. Each display controller provides two such interfaces=
, which
> > > > > can be used to send MIPI DCS commands to initialize and control t=
he panel
> > > > > while image data is transmitted via 16/18/24-line RGB.
> > > > >
> > > > > The '8-bit CPU', although being the DC interface, is modeled usin=
g a
> > > > > bridge framework for flexibility and convenience. This implementa=
tion does
> > > > > not change the existing codebase besides registering the bus.
> > > > >
> > > > > Suggested-by: Mikko Perttunen <mperttunen@nvidia.com> # DC comman=
d transfer
> > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > ---
> > > > >  drivers/gpu/drm/tegra/Kconfig  |   1 +
> > > > >  drivers/gpu/drm/tegra/Makefile |   1 +
> > > > >  drivers/gpu/drm/tegra/dbi.c    | 569 +++++++++++++++++++++++++++=
++++++
> > > > >  drivers/gpu/drm/tegra/dc.c     |   4 +
> > > > >  drivers/gpu/drm/tegra/dc.h     |   3 +
> > > > >  5 files changed, 578 insertions(+)
> > > > >  create mode 100644 drivers/gpu/drm/tegra/dbi.c
> > > > >
> > > > > diff --git a/drivers/gpu/drm/tegra/Kconfig b/drivers/gpu/drm/tegr=
a/Kconfig
> > > > > index 8a3b16aac5d68..6f57fd3985edc 100644
> > > > > --- a/drivers/gpu/drm/tegra/Kconfig
> > > > > +++ b/drivers/gpu/drm/tegra/Kconfig
> > > > > @@ -12,6 +12,7 @@ config DRM_TEGRA
> > > > >       select DRM_BRIDGE_CONNECTOR
> > > > >       select DRM_DISPLAY_DP_AUX_BUS
> > > > >       select DRM_KMS_HELPER
> > > > > +     select DRM_MIPI_DBI
> > > > >       select DRM_MIPI_DSI
> > > > >       select DRM_PANEL
> > > > >       select FB_DMAMEM_HELPERS if DRM_FBDEV_EMULATION
> > > > > diff --git a/drivers/gpu/drm/tegra/Makefile b/drivers/gpu/drm/teg=
ra/Makefile
> > > > > index e399b40d64a1d..ae7fccb3d6421 100644
> > > > > --- a/drivers/gpu/drm/tegra/Makefile
> > > > > +++ b/drivers/gpu/drm/tegra/Makefile
> > > > > @@ -18,6 +18,7 @@ tegra-drm-y :=3D \
> > > > >       hdmi.o \
> > > > >       mipi-phy.o \
> > > > >       dsi.o \
> > > > > +     dbi.o \
> > > > >       sor.o \
> > > > >       dpaux.o \
> > > > >       gr2d.o \
> > > > > diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/=
dbi.c
> > > > > new file mode 100644
> > > > > index 0000000000000..0f13505cdf0d0
> > > > > --- /dev/null
> > > > > +++ b/drivers/gpu/drm/tegra/dbi.c
> > > > > @@ -0,0 +1,569 @@
> > > > > +// SPDX-License-Identifier: GPL-2.0
> > > > > +/*
> > > > > + * Nvidia Tegra20/30 MIPI-DBI Type B host driver
> > > > > + *
> > > > > + * Copyright (C) 2026 Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > + */
> > > > > +
> > > > > +#include <linux/bitfield.h>
> > > > > +#include <linux/cleanup.h>
> > > > > +#include <linux/delay.h>
> > > > > +#include <linux/device.h>
> > > > > +#include <linux/err.h>
> > > > > +#include <linux/iopoll.h>
> > > > > +#include <linux/kernel.h>
> > > > > +#include <linux/media-bus-format.h>
> > > > > +#include <linux/module.h>
> > > > > +#include <linux/of.h>
> > > > > +#include <linux/of_platform.h>
> > > > > +#include <linux/property.h>
> > > > > +#include <linux/platform_device.h>
> > > > > +#include <linux/string.h>
> > > > > +
> > > > > +#include <drm/drm_atomic_helper.h>
> > > > > +#include <drm/drm_bridge.h>
> > > > > +#include <drm/drm_drv.h>
> > > > > +#include <drm/drm_mipi_dbi.h>
> > > > > +#include <drm/drm_mipi_dbi_bus.h>
> > > > > +#include <drm/drm_of.h>
> > > > > +
> > > > > +#include <video/mipi_display.h>
> > > > > +
> > > > > +#include "dc.h"
> > > > > +
> > > > > +enum tegra_dbi_dc_signal {
> > > > > +     TEGRA_DBI_COMMAND,
> > > > > +     TEGRA_DBI_DATA
> > > > > +};
> > > > > +
> > > > > +#define TEGRA_DBI_DATA_PINS_MAX                      8
> > > > > +#define TEGRA_DBI_DEFAULT_BUS_WIDTH          24
> > > > > +
> > > > > +static const u32 tegra_dbi_pin_regs[] =3D {
> > > > > +     DC_COM_PIN_OUTPUT_ENABLE(0),
> > > > > +     DC_COM_PIN_OUTPUT_ENABLE(1),
> > > > > +     DC_COM_PIN_OUTPUT_ENABLE(2),
> > > > > +     DC_COM_PIN_OUTPUT_ENABLE(3),
> > > > > +     DC_COM_PIN_OUTPUT_POLARITY(0),
> > > > > +     DC_COM_PIN_OUTPUT_POLARITY(1),
> > > > > +     DC_COM_PIN_OUTPUT_POLARITY(2),
> > > > > +     DC_COM_PIN_OUTPUT_POLARITY(3),
> > > > > +     DC_COM_PIN_OUTPUT_DATA(0),
> > > > > +     DC_COM_PIN_OUTPUT_DATA(1),
> > > > > +     DC_COM_PIN_OUTPUT_DATA(2),
> > > > > +     DC_COM_PIN_OUTPUT_DATA(3),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(0),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(1),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(2),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(3),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(4),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(5),
> > > > > +     DC_COM_PIN_OUTPUT_SELECT(6),
> > > > > +};
> > > > > +
> > > > > +struct tegra_dbi_priv {
> > > > > +     struct device *dev;
> > > > > +     struct tegra_dc *dc;
> > > > > +     struct device_node *dbi_np;
> > > > > +
> > > > > +     struct mipi_dbi dbi;
> > > > > +     struct mipi_dbi_host dbi_host;
> > > > > +
> > > > > +     struct drm_bridge bridge;
> > > > > +     struct drm_bridge *next_bridge;
> > > > > +
> > > > > +     const struct tegra_dbi_interface *interface;
> > > > > +     u32 com_pin_backup[ARRAY_SIZE(tegra_dbi_pin_regs)];
> > > > > +
> > > > > +     u32 base_color_size;
> > > > > +     u32 disp_data_alignment;
> > > > > +     bool active;
> > > > > +};
> > > > > +
> > > > > +struct tegra_dbi_interface {
> > > > > +     u32 dc_pin;
> > > > > +     u32 rw_pin;
> > > > > +     u32 cs_pin;
> > > > > +     u32 data_pins[TEGRA_DBI_DATA_PINS_MAX];
> > > > > +};
> > > > > +
> > > > > +static inline struct tegra_dbi_priv *mipi_dbi_to_tegra_dbi(struc=
t mipi_dbi *dbi)
> > > > > +{
> > > > > +     return container_of(dbi, struct tegra_dbi_priv, dbi);
> > > > > +}
> > > > > +
> > > > > +static inline struct tegra_dbi_priv *dbi_host_to_tegra_dbi(struc=
t mipi_dbi_host *host)
> > > > > +{
> > > > > +     return container_of(host, struct tegra_dbi_priv, dbi_host);
> > > > > +}
> > > > > +
> > > > > +static inline struct tegra_dbi_priv *bridge_to_tegra_dbi(struct =
drm_bridge *bridge)
> > > > > +{
> > > > > +     return container_of(bridge, struct tegra_dbi_priv, bridge);
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_pin_configure(struct tegra_dc *dc, u32 pin=
)
> > > > > +{
> > > > > +     u32 reg_idx, value;
> > > > > +
> > > > > +     reg_idx =3D PIN_REGISTER_INDEX(pin);
> > > > > +
> > > > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_ENABLE(reg_i=
dx));
> > > > > +     value &=3D ~PIN_VALUE_BIT(pin);
> > > > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_ENABLE(reg_idx=
));
> > > > > +
> > > > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_POLARITY(reg=
_idx));
> > > > > +     value &=3D ~PIN_VALUE_BIT(pin);
> > > > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_POLARITY(reg_i=
dx));
> > > > > +
> > > > > +     reg_idx =3D PIN_SELECT_REGISTER_INDEX(pin);
> > > > > +
> > > > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_i=
dx));
> > > > > +     value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(pin));
> > > > > +     value |=3D PIN_OUTPUT_SELECT_OUT(PIN_SELECT_SHIFT(pin));
> > > > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx=
));
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_pin_set(struct tegra_dc *dc, u32 pin, bool=
 value)
> > > > > +{
> > > > > +     u32 val =3D PIN_UNMASK_BIT(pin);
> > > > > +     u32 pin_reg =3D PIN_REGISTER_INDEX(pin);
> > > > > +
> > > > > +     if (value)
> > > > > +             val |=3D PIN_VALUE_BIT(pin);
> > > > > +
> > > > > +     tegra_dc_writel(dc, val, DC_COM_PIN_OUTPUT_DATA(pin_reg));
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_write(struct tegra_dbi_priv *priv,
> > > > > +                         enum tegra_dbi_dc_signal signal, u8 val=
ue)
> > > > > +{
> > > > > +     struct tegra_dc *dc =3D priv->dc;
> > > > > +     const struct tegra_dbi_interface *interface =3D priv->inter=
face;
> > > > > +
> > > > > +     tegra_dbi_pin_set(dc, interface->dc_pin, signal);
> > > > > +
> > > > > +     tegra_dbi_pin_set(dc, interface->cs_pin, 0);
> > > > > +     tegra_dbi_pin_set(dc, interface->rw_pin, 0);
> > > > > +
> > > > > +     for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> > > > > +             tegra_dbi_pin_set(dc, interface->data_pins[i], fiel=
d_get(BIT(i), value));
> > > > > +
> > > > > +     tegra_dbi_pin_set(dc, interface->cs_pin, 1);
> > > > > +     tegra_dbi_pin_set(dc, interface->rw_pin, 1);
> > > > > +}
> > > > > +
> > > > > +static int tegra_dbi_dbi_command(struct mipi_dbi *dbi, u8 *cmd, =
u8 *param, size_t num)
> > > > > +{
> > > > > +     struct tegra_dbi_priv *priv =3D mipi_dbi_to_tegra_dbi(dbi);
> > > > > +     u8 command =3D *cmd;
> > > > > +
> > > > > +     /* Blocks all commands when interface is not active */
> > > > > +     if (!priv->active)
> > > > > +             return -ENODEV;
> > > > > +
> > > > > +     tegra_dbi_write(priv, TEGRA_DBI_COMMAND, command);
> > > > > +
> > > > > +     for (int i =3D 0; i < num; i++)
> > > > > +             tegra_dbi_write(priv, TEGRA_DBI_DATA, param[i]);
> > > > > +
> > > > > +     return 0;
> > > > > +}
> > > > > +
> > > > > +static int tegra_dbi_host_attach(struct mipi_dbi_host *host, str=
uct mipi_dbi_device *dbidev)
> > > > > +{
> > > > > +     struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host)=
;
> > > > > +     struct drm_bridge *bridge;
> > > > > +     struct device_node *ep;
> > > > > +     u32 bus_width =3D TEGRA_DBI_DEFAULT_BUS_WIDTH;
> > > > > +
> > > > > +     bridge =3D of_drm_get_bridge_by_endpoint(priv->bridge.of_no=
de, 1, -1);
> > > > > +     if (IS_ERR(bridge))
> > > > > +             return PTR_ERR(bridge);
> > > > > +
> > > > > +     bridge->type =3D DRM_MODE_CONNECTOR_DPI;
> > > > > +     priv->next_bridge =3D bridge;
> > > > > +
> > > > > +     /* get input ep (port0/endpoint0) */
> > > > > +     ep =3D of_graph_get_endpoint_by_regs(priv->bridge.of_node, =
0, 0);
> > > > > +     if (ep) {
> > > > > +             of_property_read_u32(ep, "bus-width", &bus_width);
> > > > > +             of_node_put(ep);
> > > > > +     }
> > > >
> > > > Both panel drivers already report MEDIA_BUS_FMT_RGB888_1X24. We can
> > > > derive BASE_COLOR_SIZE_* from that in rgb.c. We can add
> > > > '.atomic_get_input_bus_fmts =3D
> > > > drm_atomic_helper_bridge_propagate_bus_fmt' in dbi.c to have the bu=
s
> > > > format propagate.
> > > >
> > >
> > > I am not sure that using MEDIA_BUS_FMT_* is the right way. "bus-width=
"
> > > exists for a reason and it does not seem to be deprecated (unless I a=
m
> > > missing smth) and fits here in more generic way since any format with
> > > 1x24 will fit but width 24.
> >
> > Looking into it, I think both the media bus format and bus-width have
> > data that the other doesn't provide -- the first describes the panel's
> > input mode, the second describes the SoCs output mode; these are not
> > necessarily the same if e.g. some bits are wired to zero. Ok, we can us=
e
> > "bus-width".
> >
> > >
> > > > > +
> > > > > +     switch (bus_width) {
> > > > > +     case 16:
> > > > > +             priv->base_color_size =3D BASE_COLOR_SIZE_565;
> > > > > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> > > > > +             break;
> > > > > +     case 18:
> > > > > +             priv->base_color_size =3D BASE_COLOR_SIZE_666;
> > > > > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> > > > > +             break;
> > > > > +     case 24:
> > > > > +             priv->base_color_size =3D BASE_COLOR_SIZE_888;
> > > > > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_LSB;
> > > > > +             break;
> > > >
> > > > Regarding disp_data_alignment.. let's not pretend we're determining=
 it
> > > > correctly if we aren't. AIUI both DBI panels use _LSB. Just hardcod=
e the
> > > > value as _LSB with a comment describing why.
> > > >
> > >
> > > Agreed.
> > >
> > > > > +     default:
> > > > > +             WARN(1, "%u bus width not supported\n", bus_width);
> > > > > +             return -EINVAL;
> > > > > +     }
> > > > > +
> > > > > +     return 0;
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_host_detach(struct mipi_dbi_host *host, st=
ruct mipi_dbi_device *dbidev)
> > > > > +{
> > > > > +     struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host)=
;
> > > > > +
> > > > > +     drm_bridge_clear_and_put(&priv->next_bridge);
> > > > > +}
> > > > > +
> > > > > +static const struct mipi_dbi_host_ops tegra_dbi_host_ops =3D {
> > > > > +     .attach =3D tegra_dbi_host_attach,
> > > > > +     .detach =3D tegra_dbi_host_detach,
> > > > > +};
> > > > > +
> > > > > +static int tegra_dbi_stop_dc(struct tegra_dbi_priv *priv)
> > > > > +{
> > > > > +     struct tegra_dc *dc =3D priv->dc;
> > > > > +     void __iomem *disp_cmd =3D dc->regs + (DC_CMD_DISPLAY_COMMA=
ND << 2);
> > > > > +     u32 value;
> > > > > +     int ret;
> > > > > +
> > > > > +     value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> > > > > +     value &=3D ~DISP_CTRL_MODE_MASK;
> > > > > +     tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> > > > > +
> > > > > +     /* Disable all options except cursor if enabled */
> > > > > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> > > > > +     value &=3D CURSOR_ENABLE;
> > > > > +     tegra_dc_writel(dc, value, DC_DISP_DISP_WIN_OPTIONS);
> > > > > +
> > > > > +     tegra_dc_commit(dc);
> > > > > +
> > > > > +     /* Ensure the DC is fully idle before reconfiguring pins */
> > > > > +     tegra_dc_writel(dc, READ_MUX, DC_CMD_STATE_ACCESS);
> > > > > +
> > > > > +     ret =3D readl_relaxed_poll_timeout(disp_cmd, value,
> > > > > +                                      !(value & DISP_CTRL_MODE_M=
ASK), 1000,
> > > > > +                                      100000);
> > > >
> > > > Please add tegra_dc_stop and tegra_dc_wait_idle to dc.h, then this =
code
> > > > can call those functions rather than open-coding the same logic.
> > > >
> > >
> > > Noted
> > >
> > > > > +
> > > > > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > > > > +     if (ret) {
> > > > > +             dev_err(priv->dev, "timeout waiting for DC to becom=
e idle\n");
> > > > > +             return ret;
> > > > > +     }
> > > > > +
> > > > > +     return 0;
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_init_interface(struct tegra_dbi_priv *priv=
)
> > > > > +{
> > > > > +     const struct tegra_dbi_interface *interface =3D priv->inter=
face;
> > > > > +     struct tegra_dc *dc =3D priv->dc;
> > > > > +
> > > > > +     tegra_dbi_pin_configure(dc, interface->dc_pin);
> > > > > +     tegra_dbi_pin_configure(dc, interface->rw_pin);
> > > > > +     tegra_dbi_pin_configure(dc, interface->cs_pin);
> > > > > +
> > > > > +     for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> > > > > +             tegra_dbi_pin_configure(dc, interface->data_pins[i]=
);
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_atomic_enable(struct drm_bridge *bridge,
> > > > > +                                 struct drm_atomic_commit *state=
)
> > > > > +{
> > > > > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge)=
;
> > > > > +     struct drm_bridge *next_bridge =3D priv->next_bridge;
> > > > > +     struct tegra_dc *dc =3D priv->dc;
> > > > > +     u32 value, reg_idx;
> > > > > +     int ret;
> > > > > +
> > > > > +     ret =3D tegra_dbi_stop_dc(priv);
> > > > > +     if (ret)
> > > > > +             return;
> > > > > +
> > > > > +     tegra_dc_writel(dc, V_PULSE1_ENABLE, DC_DISP_DISP_SIGNAL_OP=
TIONS0);
> > > > > +     tegra_dc_writel(dc, PULSE_POLARITY_LOW, DC_DISP_V_PULSE1_CO=
NTROL);
> > > > > +
> > > > > +     tegra_dc_writel(dc, PULSE_END(1), DC_DISP_V_PULSE1_POSITION=
_A);
> > > > > +     tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_B);
> > > > > +     tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_C);
> > > > > +
> > > > > +     value =3D 1 << FRAME_INIT_SEQ_CYCLES_SHIFT |
> > > > > +             DC_SIGNAL_VPULSE1 << INIT_SEQ_DC_SIGNAL_SHIFT |
> > > > > +             INIT_SEQUENCE_MODE_PLCD | SEND_INIT_SEQUENCE;
> > > > > +     tegra_dc_writel(dc, value, DC_DISP_INIT_SEQ_CONTROL);
> > > > > +
> > > > > +     /* Init cycle 1: WRITE_MEMORY_START, set LCD_PCLK and COMMA=
ND */
> > > > > +     tegra_dc_writel(dc, MIPI_DCS_WRITE_MEMORY_START, DC_DISP_SP=
I_INIT_SEQ_DATA_A);
> > > > > +     tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_B);
> > > > > +     tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_C);
> > > > > +     tegra_dc_writel(dc, BIT(12) | BIT(14), DC_DISP_SPI_INIT_SEQ=
_DATA_D);
> > > > > +
> > > > > +     /*
> > > > > +      * Set the LDC pin to V Pulse 1. The secondary interface ma=
y require
> > > > > +      * LVP0 to be set to function 6 (V Pulse 1), but this is no=
t confirmed.
> > > > > +      * TODO: parameterize this if needed.
> > > > > +      */
> > > > > +     reg_idx =3D PIN_SELECT_REGISTER_INDEX(PIN_LDC);
> > > > > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_i=
dx));
> > > > > +     value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(PIN_LDC=
));
> > > > > +     value |=3D PIN_OUTPUT_SELECT_F4(PIN_SELECT_SHIFT(PIN_LDC));
> > > > > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx=
));
> > > > > +
> > > > > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_INTERFACE_CONTROL=
);
> > > > > +     value &=3D ~BIT(8);
> > > > > +     value |=3D priv->disp_data_alignment;
> > > > > +     tegra_dc_writel(dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
> > > > > +
> > > > > +     value =3D SC1_H_QUALIFIER(SC_H_QUALIFIER_NONE) |
> > > > > +             SC0_V_QUALIFIER(SC_V_QUALIFIER_VACTIVE) |
> > > > > +             SC0_H_QUALIFIER(SC_H_QUALIFIER_HACTIVE);
> > > > > +     tegra_dc_writel(dc, value, DC_DISP_SHIFT_CLOCK_OPTIONS);
> > > > > +
> > > >
> > > > > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_COLOR_CONTROL);
> > > > > +     value &=3D ~BASE_COLOR_SIZE_MASK;
> > > > > +     value |=3D priv->base_color_size;
> > > > > +     tegra_dc_writel(dc, value, DC_DISP_DISP_COLOR_CONTROL);
> > > >
> > > > This looks like it's generic RGB configuration? It should be in rgb=
.c if
> > > > it's not specific to DBI.
> > > >
> > >
> > > It may by and it may not be, hence I have placed configuration here t=
o
> > > be sure that I do not cause regressions to rgb. I would insist this t=
o
> > > be here for now, but I can add a comment if you like. Smth like "TODO=
:
> > > this may be a part of RGB, if needed move it there"
> >
> > I checked and DISP_COLOR_CONTROL is only used if dithering is enabled
> > (it's disabled at reset and we never enable it), or alignment is set to
> > LSB. For bare RGB panels alignment is always set to MSB so I don't see =
a
> > possibility for regression.
> >
> > The value we write here is the correct value to use if we want to enabl=
e
> > dithering in the future. Hence I think it would be good to program this
> > in the RGB path.
> >
> > Once you hardcode to LSB alignment, there is no need to read bus-width
> > in dbi.c, so we won't be left with two places to read it.
> >
> > As a simpler alternative, I would take changing rgb.c to always program
> > BASE_COLOR_SIZE to BASE_COLOR_SIZE_888, with an appropriate comment. As
> > mentioned, that only has an effect when alignment is set to LSB.
> >
>=20
> The 'bus-width' prop should be in rgb port node then. Port is not
> documented for rgb in schema FWICW but it is used in the device
> trees[1]. I can document it and move DISP_COLOR_CONTROL config into
> "drm/tegra: rgb: Parameterize configuration based on bus flags"
> commit. Would that be acceptable?

That sounds fine to me, although having a separate commit might be=20
cleaner since it's not from bus flags but DT.

>=20
>=20
> [1]https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tr=
ee/arch/arm/boot/dts/nvidia/tegra30-asus-lvds-display.dtsi?h=3Dnext-2026121=
4#n16
>=20
>=20
> > >
> > > > > +
> > > > > +     /*
> > > > > +      * Backup registers before unshadowing since actual registe=
r values
> > > > > +      * may differ and their state backed up now is the correct =
one.
> > > > > +      */
> > > > > +     for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > > > +             priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegr=
a_dbi_pin_regs[i]);
> > > > > +
> > > > > +     /* Unshadow to set up command and data pins */
> > > > > +     tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCE=
SS);
> > > > > +
> > > > > +     tegra_dbi_init_interface(priv);
> > > > > +     priv->active =3D true;
> > > > > +
> > > > > +     /*
> > > > > +      * DBI requires that the next bridge be enabled here in ord=
er to
> > > > > +      * send DCS commands, since the interface pins will subsequ=
ently be
> > > > > +      * reconfigured for video data.
> > > > > +      *
> > > > > +      * Using the prepare_prev_first flag in the panel will not =
work,
> > > > > +      * because the DBI bridge requires the panel to be enabled =
beforehand
> > > > > +      * for proper configuration.
> > > > > +      */
> > > > > +     if (next_bridge && next_bridge->funcs && next_bridge->funcs=
->atomic_enable)
> > > > > +             next_bridge->funcs->atomic_enable(next_bridge, stat=
e);
> > > > > +
> > > > > +     tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
> > > > > +
> > > > > +     priv->active =3D false;
> > > > > +
> > > > > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > > > > +
> > > > > +     for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > > > +             tegra_dc_writel(dc, priv->com_pin_backup[i],
> > > > > +                             tegra_dbi_pin_regs[i]);
> > > > > +
> > > > > +     tegra_dc_commit(dc);
> > > > > +
> > > > > +     value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> > > > > +     value &=3D ~DISP_CTRL_MODE_MASK;
> > > > > +     value |=3D DISP_CTRL_MODE_C_DISPLAY;
> > > > > +     tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> > > > > +}
> > > > > +
> > > > > +static void tegra_dbi_atomic_disable(struct drm_bridge *bridge,
> > > > > +                                  struct drm_atomic_commit *stat=
e)
> > > > > +{
> > > > > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge)=
;
> > > > > +     struct drm_bridge *next_bridge =3D priv->next_bridge;
> > > > > +     struct tegra_dc *dc =3D priv->dc;
> > > > > +     int ret;
> > > > > +
> > > > > +     for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > > > +             priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegr=
a_dbi_pin_regs[i]);
> > > > > +
> > > > > +     ret =3D tegra_dbi_stop_dc(priv);
> > > > > +     if (ret)
> > > > > +             return;
> > > > > +
> > > > > +     tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCE=
SS);
> > > > > +
> > > > > +     tegra_dbi_init_interface(priv);
> > > > > +     priv->active =3D true;
> > > > > +
> > > > > +     /*
> > > > > +      * DBI requires that the next bridge be disabled here in or=
der to
> > > > > +      * send DCS commands, since the interface pins will subsequ=
ently be
> > > > > +      * reconfigured for video data and tegra_rgb_encoder_disabl=
e() will
> > > > > +      * be called before drm_panel_unprepare() runs in post_disa=
ble.
> > > > > +      */
> > > > > +     if (next_bridge && next_bridge->funcs && next_bridge->funcs=
->atomic_disable)
> > > > > +             next_bridge->funcs->atomic_disable(next_bridge, sta=
te);
> > > > > +
> > > > > +     priv->active =3D false;
> > > > > +
> > > > > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > > > > +
> > > > > +     for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > > > > +             tegra_dc_writel(dc, priv->com_pin_backup[i],
> > > > > +                             tegra_dbi_pin_regs[i]);
> > > > > +
> > > > > +     tegra_dc_commit(dc);
> > > > > +}
> > > > > +
> > > > > +static int tegra_dbi_atomic_check(struct drm_bridge *bridge,
> > > > > +                               struct drm_bridge_state *bridge_s=
tate,
> > > > > +                               struct drm_crtc_state *crtc_state=
,
> > > > > +                               struct drm_connector_state *conn_=
state)
> > > > > +{
> > > > > +     struct drm_display_mode *adjusted_mode =3D &crtc_state->adj=
usted_mode;
> > > > > +
> > > > > +     /* Set safe default bus flags if panel does not specify the=
m */
> > > > > +     if (!bridge_state->input_bus_cfg.flags)
> > > > > +             bridge_state->input_bus_cfg.flags =3D bridge->timin=
gs->input_bus_flags;
> > > > > +
> > > > > +     /* Default to positive sync */
> > > > > +     if (!(adjusted_mode->flags &
> > > > > +           (DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_NHSYNC)))
> > > > > +             adjusted_mode->flags |=3D DRM_MODE_FLAG_PHSYNC;
> > > > > +
> > > > > +     if (!(adjusted_mode->flags &
> > > > > +           (DRM_MODE_FLAG_PVSYNC | DRM_MODE_FLAG_NVSYNC)))
> > > > > +             adjusted_mode->flags |=3D DRM_MODE_FLAG_PVSYNC;
> > > > > +
> > > > > +     return 0;
> > > > > +}
> > > > > +
> > > > > +static int tegra_dbi_attach(struct drm_bridge *bridge,
> > > > > +                         struct drm_encoder *encoder,
> > > > > +                         enum drm_bridge_attach_flags flags)
> > > > > +{
> > > > > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge)=
;
> > > > > +
> > > > > +     if (!priv->next_bridge)
> > > > > +             return -EPROBE_DEFER;
> > > > > +
> > > > > +     return drm_bridge_attach(bridge->encoder, priv->next_bridge=
, bridge,
> > > > > +                              flags);
> > > > > +}
> > > > > +
> > > > > +static enum drm_mode_status tegra_dbi_mode_valid(struct drm_brid=
ge *bridge,
> > > > > +                                              const struct drm_d=
isplay_info *info,
> > > > > +                                              const struct drm_d=
isplay_mode *mode)
> > > > > +{
> > > > > +     if (mode->hdisplay > 800)
> > > > > +             return MODE_H_ILLEGAL;
> > > > > +
> > > > > +     if (mode->vdisplay > 800)
> > > > > +             return MODE_V_ILLEGAL;
> > > > > +
> > > > > +     return MODE_OK;
> > > > > +}
> > > > > +
> > > > > +static const struct drm_bridge_funcs tegra_dbi_funcs =3D {
> > > > > +     .attach =3D tegra_dbi_attach,
> > > > > +     .mode_valid =3D tegra_dbi_mode_valid,
> > > > > +
> > > > > +     .atomic_enable =3D tegra_dbi_atomic_enable,
> > > > > +     .atomic_disable =3D tegra_dbi_atomic_disable,
> > > > > +     .atomic_check =3D tegra_dbi_atomic_check,
> > > > > +
> > > > > +     .atomic_create_state =3D drm_atomic_helper_bridge_create_st=
ate,
> > > > > +     .atomic_duplicate_state =3D drm_atomic_helper_bridge_duplic=
ate_state,
> > > > > +     .atomic_destroy_state =3D drm_atomic_helper_bridge_destroy_=
state,
> > > > > +};
> > > > > +
> > > > > +static const struct tegra_dbi_interface tegra_dbi_idx[] =3D {
> > > > > +     /* Nvidia Primary 8-bit CPU interface configuration */
> > > > > +     {
> > > > > +             .dc_pin =3D PIN_LDC,
> > > > > +             .rw_pin =3D PIN_LSC0,
> > > > > +             .cs_pin =3D PIN_LCSN,
> > > > > +             .data_pins =3D {
> > > > > +                     PIN_LD0, PIN_LD1, PIN_LD2, PIN_LD3,
> > > > > +                     PIN_LD4, PIN_LD5, PIN_LD6, PIN_LD7,
> > > > > +             },
> > > > > +     },
> > > > > +     /* Nvidia Secondary 8-bit CPU interface configuration */
> > > > > +     {
> > > > > +             .dc_pin =3D PIN_LVP0,
> > > > > +             .rw_pin =3D PIN_LSC1,
> > > > > +             .cs_pin =3D PIN_LM0,
> > > > > +             .data_pins =3D {
> > > > > +                     PIN_LHP1, PIN_LM1, PIN_LDI, PIN_LPP,
> > > > > +                     PIN_LPW0, PIN_LPW2, PIN_LVP1, PIN_LHP0,
> > > > > +             },
> > > > > +     },
> > > > > +};
> > > > > +
> > > > > +static const struct drm_bridge_timings default_tegra_dbi_timings=
 =3D {
> > > > > +     .input_bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> > > > > +                        DRM_BUS_FLAG_SYNC_SAMPLE_NEGEDGE |
> > > > > +                        DRM_BUS_FLAG_DE_HIGH,
> > > > > +};
> > > > > +
> > > > > +static void tegra_dbi_node_put(void *dbi_np)
> > > > > +{
> > > > > +     of_node_put(dbi_np);
> > > > > +}
> > > > > +
> > > > > +int tegra_dc_dbi_probe(struct tegra_dc *dc)
> > > > > +{
> > > > > +     struct device *dev =3D dc->dev;
> > > > > +     struct device_node *dbi_np __free(device_node) =3D
> > > > > +             of_get_available_child_by_name(dev_of_node(dev), "d=
bi");
> > > > > +     struct mipi_dbi_device *dbidev;
> > > > > +     struct tegra_dbi_priv *priv;
> > > > > +     struct device_node *np;
> > > > > +     u32 interface =3D 0;
> > > > > +     int ret;
> > > > > +
> > > > > +     /* Missing node means that DBI is not used, continue DC pro=
be */
> > > > > +     if (!dbi_np)
> > > > > +             return 0;
> > > > > +
> > > > > +     of_property_read_u32(dbi_np, "nvidia,interface", &interface=
);
> > > > > +     if (interface !=3D 0 && interface !=3D 1)
> > > > > +             return dev_err_probe(dev, -EINVAL, "Wrong interface=
 value: %d\n", interface);
> > > > > +
> > > > > +     priv =3D devm_drm_bridge_alloc(dev, struct tegra_dbi_priv, =
bridge,
> > > > > +                                  &tegra_dbi_funcs);
> > > > > +     if (IS_ERR(priv))
> > > > > +             return PTR_ERR(priv);
> > > > > +
> > > > > +     priv->dc =3D dc;
> > > > > +     priv->dev =3D dev;
> > > > > +     priv->interface =3D &tegra_dbi_idx[interface];
> > > > > +     priv->dbi_np =3D of_node_get(dbi_np);
> > > > > +
> > > > > +     ret =3D devm_add_action_or_reset(dev, tegra_dbi_node_put, p=
riv->dbi_np);
> > > > > +     if (ret)
> > > > > +             return ret;
> > > > > +
> > > > > +     /* Initialize MIPI DBI interface */
> > > > > +     mutex_init(&priv->dbi.cmdlock);
> > > > > +     priv->dbi.command =3D tegra_dbi_dbi_command;
> > > > > +
> > > > > +     priv->dbi_host.dev =3D dev;
> > > > > +     priv->dbi_host.dbi =3D &priv->dbi;
> > > > > +     priv->dbi_host.ops =3D &tegra_dbi_host_ops;
> > > > > +
> > > > > +     priv->bridge.of_node =3D priv->dbi_np;
> > > > > +     priv->bridge.timings =3D &default_tegra_dbi_timings;
> > > > > +
> > > > > +     ret =3D devm_drm_bridge_add(dev, &priv->bridge);
> > > > > +     if (ret)
> > > > > +             return ret;
> > > > > +
> > > > > +     np =3D of_graph_get_remote_node(dbi_np, 1, -1);
> > > > > +     if (!np)
> > > > > +             return -EINVAL;
> > > > > +
> > > > > +     dbidev =3D devm_mipi_dbi_device_register(dev, &priv->dbi_ho=
st, np);
> > > > > +     of_node_put(np);
> > > > > +     if (IS_ERR(dbidev))
> > > > > +             return dev_err_probe(dev, PTR_ERR(dbidev),
> > > > > +                                  "Failed to register DBI device=
\n");
> > > > > +
> > > > > +     return 0;
> > > > > +}
> > > > > diff --git a/drivers/gpu/drm/tegra/dc.c b/drivers/gpu/drm/tegra/d=
c.c
> > > > > index c9df14544ced0..b491aa00bd101 100644
> > > > > --- a/drivers/gpu/drm/tegra/dc.c
> > > > > +++ b/drivers/gpu/drm/tegra/dc.c
> > > > > @@ -3381,6 +3381,10 @@ static int tegra_dc_probe(struct platform_=
device *pdev)
> > > > >               }
> > > > >       }
> > > > >
> > > > > +     err =3D tegra_dc_dbi_probe(dc);
> > > > > +     if (err)
> > > > > +             return dev_err_probe(&pdev->dev, err, "failed to pr=
obe DBI\n");
> > > > > +
> > > > >       err =3D tegra_dc_rgb_probe(dc);
> > > > >       if (err < 0 && err !=3D -ENODEV)
> > > > >               return dev_err_probe(&pdev->dev, err,
> > > > > diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/d=
c.h
> > > > > index f6afa48e31b0b..8497ba845b601 100644
> > > > > --- a/drivers/gpu/drm/tegra/dc.h
> > > > > +++ b/drivers/gpu/drm/tegra/dc.h
> > > > > @@ -177,6 +177,9 @@ void tegra_dc_rgb_remove(struct tegra_dc *dc)=
;
> > > > >  int tegra_dc_rgb_init(struct drm_device *drm, struct tegra_dc *d=
c);
> > > > >  int tegra_dc_rgb_exit(struct tegra_dc *dc);
> > > > >
> > > > > +/* from dbi.c */
> > > > > +int tegra_dc_dbi_probe(struct tegra_dc *dc);
> > > > > +
> > > > >  #define DC_CMD_GENERAL_INCR_SYNCPT           0x000
> > > > >  #define DC_CMD_GENERAL_INCR_SYNCPT_CNTRL     0x001
> > > > >  #define  SYNCPT_CNTRL_NO_STALL   (1 << 8)
> > > > > --
> > > > > 2.53.0
> > > > >
> > > > >
> > > >
> > > >
> > > >
> > > >
> >
> >
> >
> >




