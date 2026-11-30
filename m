Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D64606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p/WkoQl2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C5AA10E6CC;
	Mon, 30 Nov 2026 03:00:41 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011036.outbound.protection.outlook.com
 [40.93.194.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B69D10E6CC
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:00:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ugJqy8sw6IHi2cSu8q7tKUleLIX9qSqX8pso3dNdLxA5JRL0yw4gpxX2/8DjAODBilKkIlrtpgcNuSRMpgie8e4OJWcVCs142vJAIVwKyIH4U0+NhQLS0015h2BtyV3ebae/8T0W0yqsuglsDHjQfmgh8cZoMJov5ZJa5Vnh35cGOD1Go5MEiyOC/3U/ltXeBva4xBsVpEQxhleO9vPmSIDlLBX9xKm998dI4T3Ucar4DAJG9/UY5F16L6NFgJm/C8jb5pGmn0JZwHd2QqHh+rHtwyHKke6bUFkkKwK4URY+M8OZgllmWCJvxLkK0uBUegnKQtW0moGdYqRU1CAhUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5EtSkY/1QZ4SBVh0CogwSAaMEAQ5g7pDfieSUrEwb9s=;
 b=fCGy6JyQ4IiJxIBIR46FJEzsZmQKYb1qQNkb/yZdcmNmeTc+/z/oPnfOW701yQ2spoJF3wa0aQ23jDWotUMjrIFc2Gm3wieBuokmtFoJjScSQvaMHPAaiJI8iwbJrF3XBIUnjI1BfhTFdDTv/r94pH6LnYNcwmSou/kFmW35xEULR3q0SPgj3g4HE8PgBQdkTcMMYjDy5/zObDoeZJPd3Nlgg8Krh8NH8y31qJts/TXhShaTrUMwC5xBKs8C4ltbEEQdnrdOC8sG/kPa8TQURp1g3kziQYjo2pTeJ0i8Hln66ZX/dRi9XKTEFN7obD0oHhLb1biVjkcjnAZ9WH44AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5EtSkY/1QZ4SBVh0CogwSAaMEAQ5g7pDfieSUrEwb9s=;
 b=p/WkoQl20CimDb9sU0sIDdfwl6ozdckTCSiGQ/gecPzgZL2nfH2FIbbec6MSk8jUsaqSct3McameirZ1Qc7TsNFrws5mv7Ae2gLfuW5DVUmuopQGUBQd7RY/rFNumqoAe/jYZV7Ov/Non6nI+ozUoc0/WMpBM2IGfejQrrsZRohCG5blIXZ6zu4oCyYfqme+SIf9yaaqB7E26IX1IyTSZC8VHa+AXU1y6PTZypAerRd2v9DX/d6g+mQlkGwx1NCdFaRadfZMLNvckHvsEEBeM8bvsZWvTyWrxmPCkhToTZ3kpIBxLwcQSZxbXHCClbOaXd16z5SMTe5qTW0H832Avg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DS6PR12MB176549.namprd12.prod.outlook.com (2603:10b6:8:468::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:00:29 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:00:29 +0000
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
Subject: Re: [PATCH v8 09/12] drm/tegra: Convert to use atomic versions of
 drm_encoder_helper_funcs
Date: Mon, 30 Nov 2026 12:00:26 +0900
Message-ID: <7MvGXNT0TAGXvBavVSuwWQ@nvidia.com>
In-Reply-To: <CAPVz0n1Q85nGx3Aa1Vc8sxsX7cVdMqzk_G5R+5XMaMrLotQC-w@mail.gmail.com>
References: <20261122081820.53199-1-clamor95@gmail.com>
 <CAPVz0n1ZoMfPWKXSbLENDh9f8qxZbdbnvLxbiLxo8fZS-u5Etw@mail.gmail.com>
 <CAPVz0n1Q85nGx3Aa1Vc8sxsX7cVdMqzk_G5R+5XMaMrLotQC-w@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP286CA0011.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:26c::17) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DS6PR12MB176549:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f2ac785-9430-4753-57e6-08df4e8e174c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10063799003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: jVhm+HAuTxAsl/hnV6Mmdjqvbk9Kl72H10zBN8+AzslGLdn40iJJc1kE9hrS+tIFpr9/lJsEmd99sjU86aLIBV6OpBRUg8euAvitvM1IXFeF6+3HejvGh4heca47bu1gkIgfxk1eVW8/6WCTRz2Psy5V387XVwmIF3r4sQ27neJgnwnJmVnrceIeTVYHWQCRz+j8pBF1xSXwTdm+UhyQMfXFVDxUfkIpG5yMz4IiEOUxaLBveonRVV1qyXZcDr25lE33cB9oymDZ7zkkVsSR0XlQvCUKZNUPgyJ3uyOSzruBSPwRKnUhHOWrvK6PFv1Md+JzKf/9pGXLg+hjUnd4rJAPE7ZycA/M929ddqE3kct+ip2siNTdu1dfHSE2rVTx/HaBOcZbdLuZRNKFIjcn6btqxpBLHdG5OZXLbtbsQty3naoTxhAqYxibiHIywtUN+pr7BgTPr9mPWC2m9z9rqWPWRXUO0G/WY6aq0qq4Hn/jF4ffLzj8MG/ZTADXuI2WsSofTfcnYJXTCzybScExBIhImS+ID0CEU1J56ef/dpuzmYjSLQuJyqX8oDNOWS/1HLNQDPczP5yl8EgjZ4hHRmg+8SUK92f35B8Y1/xqOEKnFZ90TK90QYcOm2pi3BvQjZMRfU0dY0eRMnVUkMLs/YWhA18XyzRglrJiRUj2DRc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10063799003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZGpkRUJpUFFXQUpNblZ0My9vWFZmTk1LcWhSS040NmFubUZFN2dSZXpmYm5U?=
 =?utf-8?B?TlVIeDgwY0praHRXamYxMFNhY3NkbXcvdWxDV1I3azNoR3ExbnMvY05Bc2hz?=
 =?utf-8?B?RUxqUkd5QVgxOTZwNy9yaUNvY0NGc0xRY3hXT005cDZvOGxLeEw2dTF4d0xo?=
 =?utf-8?B?YkFWdTU0amgrYk9WdG8wV1gyR0dVRjFuVmltTU44djRyeEtHQm5aOW90MUQv?=
 =?utf-8?B?S3Q3VHl6ZHg2MXd4S1dFRXdVaVYwTVpKb1pQM1g1ZXU2VUt4SVdsTUhrNldn?=
 =?utf-8?B?QU16ODhQdG40SFFhSXVrYkJsUTFzYUp1ZUUrWkpjZngyNCtHMk9mNnd0YkUr?=
 =?utf-8?B?QjI4eUlUVUtTM2dQZERvMFBjYmxiTTBNeDhGNyt2a1NJL2k2UmNydG1vRGJh?=
 =?utf-8?B?eGJxV0tXM0FnaDRyMkVJd0pjQ3drZUpwK0lTY2MxRXZpdzJ0YXlrTzNZSm5K?=
 =?utf-8?B?SjZHSE4zcW94RXRvU2FybW5RZHRNQnJ2S3JVVHkvaldzVTFSTVNMY0ZsOE04?=
 =?utf-8?B?ekVkbFMybzNPbTRncU1uRnZmTTcvOXhjSnA4bnBjZE5mTXJNRGs3a2U2NkZn?=
 =?utf-8?B?SFpOdjFnaGxYNGYzdWQvS0hkZkRqZmhpUXNEaHRjUWhWVW0zR2l1YUhXVXps?=
 =?utf-8?B?WUovNGlwdHB0TGVaa2tyR0RZeTBUSVVzV2dDWXNkUEp4clZHRHRUTjR6NmIv?=
 =?utf-8?B?YkxWUHJkUkE5aXU1RkFlYkdJUWplWEFCcUJZS1ZCMVZ3VndlUURTOE16R0ND?=
 =?utf-8?B?dUZzcnpXSnVpUVhTa2V3Mk9RZGl4cVA4eUtlKzJ1em84U1RDbVNOV0dXOXRH?=
 =?utf-8?B?cnRlK3RaSm1PR0dXdVZ0T3dCdWNTL3EyYjhuVFBRUDZSemNOUm5iVnc4bFNi?=
 =?utf-8?B?aFJrV3NmZzdiZElXWStOZEE2ZnhZdnVwekhENHU2ZVpVdzduQW5PQ2ZzZDli?=
 =?utf-8?B?cUMvZDJveFBQRzViOUw1RVd4bFJGT0VqMmhUaC9WTXJSSkVyN2MwbS8wQllG?=
 =?utf-8?B?WjVyWmYxMVpGSGJYc1RtbUxsQW0vUUJrN2psWkVkaEplcXAwNW1iMm5CQW1x?=
 =?utf-8?B?SkJ2UTJLeXJlczZCdDBXY1JiYjBjT0RFcjRuWks5N1NWUHEzNWJLNnRpS2Rx?=
 =?utf-8?B?Z2FQOFVyVlBpRUhrWFE0V2pRMG5IcW16ZEtTUEZUMHUyN29iNExoeXByTWkz?=
 =?utf-8?B?V0toWDZ1VHU1ZDNnTG02bXVYY2orZGdhREN1T2Q2UnB0V0VLZHNZdldwd0Ri?=
 =?utf-8?B?dlV6SUhmUTBMdU5FSmloNlFBQXp0ME5IQzRJVW90RHJqUStLZTA3UG1NUlJ0?=
 =?utf-8?B?VExaSDVZREVzdDl3VHhiUnB2Y21mSzhQK084NXM0MXVzd3c1QlVXKzRDb25j?=
 =?utf-8?B?UGRNQTc3V2hFRDlpTHBKVGl3QUlZQ3dELzFHK0hxSlRiSFBXQ0o4RFl3OHNH?=
 =?utf-8?B?UVJFeVpZMEhqVFVFc21qT05yN05SOThSQlY1Ky9NSVJLd2F4UmIweG5lUWtF?=
 =?utf-8?B?OGoydmt6eWREY1hvU3J5YzByR2d3eWhVS3dDb1lIZElYY1o1dExxVllmMWlH?=
 =?utf-8?B?aGpSSkxkcXQxSGg4ZXgzOHNJYlYvZm5WcjRRWUJaZDJ6QmtNcEpOdnNab2NY?=
 =?utf-8?B?UzRqdEJ2dGVEM29sK1RKTlJiZTlDTXFKNDVRZ3ZEeTI3OWZxUUUxRHZsT2pB?=
 =?utf-8?B?VXpudjlwdjRuSUVEVHNqdm1EWVVjWjBiUmZSREdsRW5tOHlud3pMajk4RUw0?=
 =?utf-8?B?cGttUHFGSGI4cVNiTVBtYU5TOS9LeVpOZUFUZTNTdVQ1dmpTcHhWbnhtNENo?=
 =?utf-8?B?eDlkZlJGblZUVXhCMWZoM0phdEZrMDdTTzlmVlJaUTN6RE9CTWhRSFN1TExB?=
 =?utf-8?B?SzRWSE03aWIyUzVRNmNkMW5RY1hiQVNFQ3VtUHRPZ3VKMnpTR0VxUFAvbTYx?=
 =?utf-8?B?WUZ5UFJQczhYbCtHeVFIZVRZOFc2blpuRXp6T2g0QnpaVitBTVVITGluZ2FJ?=
 =?utf-8?B?WnY4UCtrYjEzMUZDNS9oQWJkN1IrN3pTWEhRckhSN1NOWDRRTjFVRGlLc0Jv?=
 =?utf-8?B?blBxVklDVUlSamovZFlneU9kVnNQRWx0d1dMT255a2xwUHBMNUxBKy90dHhL?=
 =?utf-8?B?NHZtWHpxT2NXdE1YeXVRaVlYeEpabldUaEpyRkJJYXd1S1lKZ3BxMXpPSDdS?=
 =?utf-8?B?L0lWR0hRODd5bEluSllOWWdyMnVwUlYrTVdJWXBJaFFDQTZQZTZEWnBYR0Mr?=
 =?utf-8?B?Vmt3R2lnMjZzLzREbk9rQmxGc3kyeWxSSG92ZTR3WTRKWU1xUnlJWU8yWTJF?=
 =?utf-8?B?UkNteW53SmlTSE9EVVJCbXJ4NFVwMmtsOHhac0RVVE4xVzBody9SM0NxRlEy?=
 =?utf-8?Q?CdcuoVzgEt0672VaJL0XY9Kf6RJMGt5pyZQUN8poeTO6/?=
X-MS-Exchange-AntiSpam-MessageData-1: OrbdU3qhPIfbJA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f2ac785-9430-4753-57e6-08df4e8e174c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:00:29.4306 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1XykYtK/A2TnBeDv3Ws9WxeSEP4yf3scOhmF1oTamUx8Jgt3G6yskIjS3xoJZIt29n+XjrvJLH235HYTrmpiTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB176549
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

On Friday, November 27, 2026 10:47=E2=80=AFPM Svyatoslav Ryhel wrote:
> =D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 11=
:17 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > =D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
07:24 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Sunday, November 22, 2026 5:18=E2=80=AFPM Svyatoslav Ryhel wrote:
> > > > Switch to using the atomic versions of the enable() and disable()
> > > > operations.
> > > >
> > > > This is required for acquiring the next bridge state without causin=
g
> > > > crashes, in order to properly set up the encoder.
> > >
> > > This is a bit vague. I'd make an explicit reference to RGB needing
> > > access to the bridge state, which is not possible with the non-atomic
> > > functions, and then explaining that DSI / HDMI / SOR are converted fo=
r
> > > consistency.
> > >
> >
> > Noted
> >
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  drivers/gpu/drm/tegra/dsi.c  | 20 +++++++++++++++-----
> > > >  drivers/gpu/drm/tegra/hdmi.c | 20 +++++++++++++++-----
> > > >  drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++++++++++------
> > > >  drivers/gpu/drm/tegra/sor.c  | 18 +++++++++++++-----
> > > >  4 files changed, 60 insertions(+), 21 deletions(-)
> > > >
> > > > diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/ds=
i.c
> > > > index 6d6adc485e51e..cd61070072beb 100644
> > > > --- a/drivers/gpu/drm/tegra/dsi.c
> > > > +++ b/drivers/gpu/drm/tegra/dsi.c
> > > > @@ -855,7 +855,8 @@ static void tegra_dsi_unprepare(struct tegra_ds=
i *dsi)
> > > >               dev_err(dsi->dev, "failed to suspend: %d\n", err);
> > > >  }
> > > >
> > > > -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
> > > > +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
> > > > +                                   struct drm_atomic_commit *comm_=
state)
> > > >  {
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > > > @@ -919,16 +920,25 @@ static int tegra_dsi_prepare(struct tegra_dsi=
 *dsi)
> > > >       return 0;
> > > >  }
> > > >
> > > > -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
> > > > +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
> > > > +                                  struct drm_atomic_commit *comm_s=
tate)
> > > >  {
> > > > -     struct drm_display_mode *mode =3D &encoder->crtc->state->adju=
sted_mode;
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > > > +     struct drm_connector_state *conn_state;
> > > >       struct tegra_dsi *dsi =3D to_dsi(output);
> > > > +     struct drm_crtc_state *crtc_state;
> > > > +     struct drm_connector *connector;
> > > >       struct tegra_dsi_state *state;
> > > > +     struct drm_display_mode *mode;
> > > >       u32 value;
> > > >       int err;
> > > >
> > > > +     connector =3D drm_atomic_get_new_connector_for_encoder(comm_s=
tate, encoder);
> > > > +     conn_state =3D drm_atomic_get_new_connector_state(comm_state,=
 connector);
> > > > +     crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn=
_state->crtc);
> > > > +     mode =3D &crtc_state->adjusted_mode;
> > > > +
> > > >       err =3D tegra_dsi_prepare(dsi);
> > > >       if (err < 0) {
> > > >               dev_err(dsi->dev, "failed to prepare: %d\n", err);
> > >
> > > The function also uses encoder->crtc and tegra_dsi_get_state. Should
> > > these be changed to conn_state->crtc and to_dsi_state(conn_state)?
> > >
> > > Similarly for HDMI / SOR.
> > >
> >
> > I must have missed that. Good catch
> >
>=20
> encoder->crtc into conn_state->crtc is pretty straight forward, but
> tegra_dsi_get_state() is more obscure to me, how should I approach it?

tegra_dsi_get_state() just calls to_dsi_state() which converts a struct=20
drm_connector_state * into a struct tegra_dsi_state *; we have a struct=20
drm_connector_state * from calling drm_atomic_get_new_connector_state(),=20
so I think we can just call to_dsi_state() on that.

We should also pass the struct tegra_dsi_state * into dsi_configure() so=20
it doesn't need to call tegra_dsi_get_state() either.

>=20
> > > > @@ -1059,8 +1069,8 @@ static const struct drm_encoder_funcs tegra_d=
si_encoder_funcs =3D {
> > > >  };
> > > >
> > > >  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_hel=
per_funcs =3D {
> > > > -     .disable =3D tegra_dsi_encoder_disable,
> > > > -     .enable =3D tegra_dsi_encoder_enable,
> > > > +     .atomic_disable =3D tegra_dsi_encoder_disable,
> > > > +     .atomic_enable =3D tegra_dsi_encoder_enable,
> > > >       .atomic_check =3D tegra_dsi_encoder_atomic_check,
> > > >  };
> > > >
> > > > diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/h=
dmi.c
> > > > index e8c4347f09e69..a78279810dd82 100644
> > > > --- a/drivers/gpu/drm/tegra/hdmi.c
> > > > +++ b/drivers/gpu/drm/tegra/hdmi.c
> > > > @@ -1166,7 +1166,8 @@ tegra_hdmi_connector_helper_funcs =3D {
> > > >       .mode_valid =3D tegra_hdmi_connector_mode_valid,
> > > >  };
> > > >
> > > > -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder=
)
> > > > +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder=
,
> > > > +                                    struct drm_atomic_commit *comm=
_state)
> > > >  {
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > > > @@ -1209,18 +1210,27 @@ static void tegra_hdmi_encoder_disable(stru=
ct drm_encoder *encoder)
> > > >               dev_err(hdmi->dev, "failed to suspend: %d\n", err);
> > > >  }
> > > >
> > > > -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
> > > > +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
> > > > +                                   struct drm_atomic_commit *comm_=
state)
> > > >  {
> > > > -     struct drm_display_mode *mode =3D &encoder->crtc->state->adju=
sted_mode;
> > > >       unsigned int h_sync_width, h_front_porch, h_back_porch, i, re=
key;
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > > >       struct tegra_hdmi *hdmi =3D to_hdmi(output);
> > > > +     struct drm_connector_state *conn_state;
> > > > +     struct drm_crtc_state *crtc_state;
> > > >       unsigned int pulse_start, div82;
> > > > +     struct drm_connector *connector;
> > > > +     struct drm_display_mode *mode;
> > > >       int retries =3D 1000;
> > > >       u32 value;
> > > >       int err;
> > > >
> > > > +     connector =3D drm_atomic_get_new_connector_for_encoder(comm_s=
tate, encoder);
> > > > +     conn_state =3D drm_atomic_get_new_connector_state(comm_state,=
 connector);
> > > > +     crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn=
_state->crtc);
> > > > +     mode =3D &crtc_state->adjusted_mode;
> > > > +
> > > >       err =3D host1x_client_resume(&hdmi->client);
> > > >       if (err < 0) {
> > > >               dev_err(hdmi->dev, "failed to resume: %d\n", err);
> > > > @@ -1460,8 +1470,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_en=
coder *encoder,
> > > >  }
> > > >
> > > >  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_he=
lper_funcs =3D {
> > > > -     .disable =3D tegra_hdmi_encoder_disable,
> > > > -     .enable =3D tegra_hdmi_encoder_enable,
> > > > +     .atomic_disable =3D tegra_hdmi_encoder_disable,
> > > > +     .atomic_enable =3D tegra_hdmi_encoder_enable,
> > > >       .atomic_check =3D tegra_hdmi_encoder_atomic_check,
> > > >  };
> > > >
> > > > diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rg=
b.c
> > > > index 227a178f761bd..d48d498068ac8 100644
> > > > --- a/drivers/gpu/drm/tegra/rgb.c
> > > > +++ b/drivers/gpu/drm/tegra/rgb.c
> > > > @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *=
dc,
> > > >               tegra_dc_writel(dc, table[i].value, table[i].offset);
> > > >  }
> > > >
> > > > -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
> > > > +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
> > > > +                                   struct drm_atomic_commit *state=
)
> > > >  {
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_rgb *rgb =3D to_rgb(output);
> > > > @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct d=
rm_encoder *encoder)
> > > >       tegra_dc_commit(rgb->dc);
> > > >  }
> > > >
> > > > -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
> > > > +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
> > > > +                                  struct drm_atomic_commit *state)
> > > >  {
> > > > -     struct drm_display_mode *mode =3D &encoder->crtc->state->adju=
sted_mode;
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_rgb *rgb =3D to_rgb(output);
> > > > -     u32 value;
> > > > +     struct drm_connector_state *conn_state;
> > > > +     struct drm_crtc_state *crtc_state;
> > > > +     struct drm_connector *connector;
> > > > +     struct drm_display_mode *mode;
> > > > +     u32 bus_flags, value;
> > > > +
> > > > +     /* Get mode flags */
> > > > +     connector =3D drm_atomic_get_new_connector_for_encoder(state,=
 encoder);
> > > > +     conn_state =3D drm_atomic_get_new_connector_state(state, conn=
ector);
> > > > +     crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_stat=
e->crtc);
> > > > +     mode =3D &crtc_state->adjusted_mode;
> > > >
> > > >       tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enabl=
e));
> > > >
> > > > @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb=
_encoder_funcs =3D {
> > > >  };
> > > >
> > > >  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_hel=
per_funcs =3D {
> > > > -     .disable =3D tegra_rgb_encoder_disable,
> > > > -     .enable =3D tegra_rgb_encoder_enable,
> > > > +     .atomic_disable =3D tegra_rgb_encoder_disable,
> > > > +     .atomic_enable =3D tegra_rgb_encoder_enable,
> > > >       .atomic_check =3D tegra_rgb_encoder_atomic_check,
> > > >  };
> > > >
> > > > diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/so=
r.c
> > > > index ebac9068b670f..45a9ea94c4355 100644
> > > > --- a/drivers/gpu/drm/tegra/sor.c
> > > > +++ b/drivers/gpu/drm/tegra/sor.c
> > > > @@ -2203,7 +2203,8 @@ static void tegra_sor_hdmi_scdc_start(struct =
tegra_sor *sor)
> > > >       }
> > > >  }
> > > >
> > > > -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
> > > > +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
> > > > +                                struct drm_atomic_commit *comm_sta=
te)
> > > >  {
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > > > @@ -2244,13 +2245,17 @@ static void tegra_sor_hdmi_disable(struct d=
rm_encoder *encoder)
> > > >       host1x_client_suspend(&sor->client);
> > > >  }
> > > >
> > > > -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
> > > > +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
> > > > +                               struct drm_atomic_commit *comm_stat=
e)
> > > >  {
> > > >       struct tegra_output *output =3D encoder_to_output(encoder);
> > > >       unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
> > > >       struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> > > >       struct tegra_sor_hdmi_settings *settings;
> > > > +     struct drm_connector_state *conn_state;
> > > >       struct tegra_sor *sor =3D to_sor(output);
> > > > +     struct drm_crtc_state *crtc_state;
> > > > +     struct drm_connector *connector;
> > > >       struct tegra_sor_state *state;
> > > >       struct drm_display_mode *mode;
> > > >       unsigned long rate, pclk;
> > > > @@ -2259,7 +2264,10 @@ static void tegra_sor_hdmi_enable(struct drm=
_encoder *encoder)
> > > >       int err;
> > > >
> > > >       state =3D to_sor_state(output->connector.state);
> > > > -     mode =3D &encoder->crtc->state->adjusted_mode;
> > > > +     connector =3D drm_atomic_get_new_connector_for_encoder(comm_s=
tate, encoder);
> > > > +     conn_state =3D drm_atomic_get_new_connector_state(comm_state,=
 connector);
> > > > +     crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn=
_state->crtc);
> > > > +     mode =3D &crtc_state->adjusted_mode;
> > > >       pclk =3D mode->clock * 1000;
> > > >
> > > >       err =3D host1x_client_resume(&sor->client);
> > > > @@ -2657,8 +2665,8 @@ static void tegra_sor_hdmi_enable(struct drm_=
encoder *encoder)
> > > >  }
> > > >
> > > >  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helper=
s =3D {
> > > > -     .disable =3D tegra_sor_hdmi_disable,
> > > > -     .enable =3D tegra_sor_hdmi_enable,
> > > > +     .atomic_disable =3D tegra_sor_hdmi_disable,
> > > > +     .atomic_enable =3D tegra_sor_hdmi_enable,
> > > >       .atomic_check =3D tegra_sor_encoder_atomic_check,
> > > >  };
> > > >
> > > > --
> > > > 2.53.0
> > > >
> > > >
> > >
> > >
> > >
> > >




