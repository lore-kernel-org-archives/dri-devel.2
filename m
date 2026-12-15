Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E51606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lUZIoKvv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE1D810E056;
	Tue, 15 Dec 2026 07:12:01 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012001.outbound.protection.outlook.com
 [40.107.200.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3EE510E056
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:11:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JqCBSVqCJBRZBSbAgqMqjxp7o2i0bJGevrejfyFrknDGQlIJh9zz3prBVmD/JqAhFXIggG7eqiAX5VnKlGMCCC8F+CZwkheshOI+sdki+6/zL3CLmhJYpUJN+x/IvY7A73b0Nsm0PRykYQ4jU8WcQERE9RYuGdv9jAizLxF3ZDrcq5wsSBrNF+d/uMyl4LNTc7Krhenguto1VdYk+A01b8gvrxMy0wp3Mt3olRI0N5jxIZeNcR4IozzMl67ba3gjjAvIOmfWmXRfOVfQ/U6HtJ0ppaGLQdq06e+NnIuVyd7eLwnrK3U0dtotJhD6D19eNkQq8YLV2wRZeb/LvfTUvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/5lSl3LxVMQNnYq0KGlWKr8o0ZXFuszHw/Fah/lanhw=;
 b=nsuGPHDid8mPoEknlgVFkgHHsp8FBFHwUQyf3YXlSc0Wrf1N4TMtEr4veuCT2lkjTeBhuf/Qtsos3IImHQ+CsxRv96VhLC69Q4if79kb8llFweSYRvW/OjaGp3SCboRbPdZIIp2cu6ZRXxE8uJFU8ZuDtrT4J6qOGcyiDRGhUZlUPh48jI73GzzToSUGY6mUvu5A8JHse4nQT7sBSJO2/Lf1FQ0pj4RpyRJVRX5n3DKpNlC6bUkOWnAWot2AkN6nkefRgA/7LXTq4ka6pYKNfQoR6IriOTA48GfNygM2CSEM+cIiXM3Q3g5L2o6HIbEXaJ09BYBLZOy+s9GNEEK99A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/5lSl3LxVMQNnYq0KGlWKr8o0ZXFuszHw/Fah/lanhw=;
 b=lUZIoKvvciT5D9zPfZ+qkBXU4T5RwXAxrINaL6zBBI0QFZ4U4BrdS+jZ+OB0pBCa0oVK62yv6AQ2ODHGk+rC6so42aG4LaFtrqzCz7B2bFXmz6zgbvxVw6Saz3pz3PZTvF1J18FXlq7i8U+vQA+Bh328292e477QCHcP9pvZNVZ/B0d/dorUdP0TN5NAdY3Q76i9gIjhu9QgujiY2IqX8ALe4uSbMJHcAiqnTqQ1sleFMtNgEbV8rRQfFj6QDvds75ue027o2ATYAYNTvVmuNJLdSzd4V/2H2wYGshNtkNt9wOAClWxH1mNnpk/WRViHcC/3ENFP0lmVHIx+ainZuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DS0PR12MB6655.namprd12.prod.outlook.com (2603:10b6:8:d0::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 07:11:49 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:11:49 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org, Svyatoslav Ryhel <clamor95@gmail.com>
Subject: Re: [PATCH v10 09/12] drm/tegra: Convert to use atomic versions of
 drm_encoder_helper_funcs
Date: Tue, 15 Dec 2026 16:11:44 +0900
Message-ID: <ldapbrUUSQ2k7FLAg9SjaQ@nvidia.com>
In-Reply-To: <C2A82BB0-B25A-4F81-B195-F981582C53DF@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
 <C2A82BB0-B25A-4F81-B195-F981582C53DF@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP301CA0089.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7b::11) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DS0PR12MB6655:EE_
X-MS-Office365-Filtering-Correlation-Id: e23fe6d7-ce20-44a4-99c7-08df5a7aaf64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|56012099006|11063799006|4143699003|10063799003|261009223027099003|6133799003|3023799007|921020|22082099003|18002099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: XH0rJiwolmtuHQ/6DvipMmkKk6RGQiUpS2KtSrOMBOGr+C0qbCceS2K4d282SQ8NZddXfWTi5XXRR9bdb/iCqtR5cOa8m304bnj6byotrUomuuhHPpWez9LLJyFpumvghlhJAo/v605HyOt8QGOyagUx7sREJKaq9kyyEMvx/oHG4OI48exSDUFy89bwyd1GB5CgvgyUpbx9yHD83Vv3QaapSSt1l1VOPZLUTybn4gKn/gJNyulpVpZYo2JBey0fDXs3jNUoNT1I3m4uZ4Sa94iXE1GTw1bG7RCiSMg/1pJEd13AMURH4fRy3qz1JDn12Gqh4Ilzb++av90hKusOGcLhHfHgwUvvebAnSRUh2J3Za1HfBZXcG72W08ZR2hj7xkvAMD45VC5liGJXVAQd7aDKaxiQ6wQuIX8lr0Abla1ORKfp8dpaO2C9+fWf7v67v3lZhTxHgfx9lkQAWpIHqXCwaMxUh528BY6KtN76uwTzbKrBuuvNUFj+nDzauSLQCxyCYDeb+G6UEYPeTALYM+37xd2ncZsFrTE/bHUGeP1luPOBKBIwy8/l+2GTXB+kp8zM0QPC+3k25CUeljACVs0euoO6gOcwHrKDJPWdzMiYt0ulKSmqh+GG8HAUtTQqXB4APXUcRvadnjYeAd6Z/wJusOlBrK0LWKu0Rp39jCIr7LD8fgF0UE1lvhEvkVrPCQattVjG2dVXMbYJhlpihw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(56012099006)(11063799006)(4143699003)(10063799003)(261009223027099003)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OHh2bEJwTGJ6dy9UUkducEFWQWxtT0JNNGdvdU5zNzUrTnJpSWNWbTJWQkxW?=
 =?utf-8?B?OW5wQTUzSWYzbjJmTXVZVmU0Z20vRW1LajlqbUxpbWRtMjhmTTZ3V3Y5U1lS?=
 =?utf-8?B?QWpZZXIrcDFtZXUwc0J1di9FYzRjd0oza3NEMy93clI5UWRINk1Wc2tVVGUz?=
 =?utf-8?B?aitib0ZEQzRwb3VDNlNLOGxHaGhjejdQWExEYjBzb2F6Q2swaEhXbGdWYlFt?=
 =?utf-8?B?ZE1QRjZpRU1NdHVjTnpvQW5DeDF5OVNJVGJpYWFOblNQUkx2TTZsamxYaytQ?=
 =?utf-8?B?SnFDZHRHYmhNVmZuZ2N2U3BDem1iMjNEbjk0eDhobytsNngwQ25abCtzMVo0?=
 =?utf-8?B?L0YzK3VWK2FZOWtkTVQwcjYxdzFJREJzU3RVckV0bnUxanBidkYzU2V3WXZv?=
 =?utf-8?B?RFVBbmRLeTBSdGpndnRCRzIxL0hweWYxNTVjUVVuV1I3TFBlNVZzRlQxdzdV?=
 =?utf-8?B?RTdCUjhKR2RDblFIUVBzcmVaWitjaWtDb2h5UFpyMUNSRWxXZHVJaWMvR1FE?=
 =?utf-8?B?MGZEeGk1R2hHeHNycUNvWVc4SDF2U0hZN01QQXdqVS9aUURCRkhmVFhoVzZF?=
 =?utf-8?B?K3VkOEdETXZSSytoS1FrbWpGWFRmQnVXL2EyUEV0SUJPM0todVB1aTFtZnM4?=
 =?utf-8?B?aThhYm5sYml3Vjg5dW1kNnJtZkZNR3EreUROTmxDbnlVa0xMc094b3BrS2FR?=
 =?utf-8?B?d1ltZFo5Vm1KQ1cxMENqTUJnWVFsZGRPcjJYcGVMNVp3VzM3S0E0bWtFVFBL?=
 =?utf-8?B?RUdvbUx3Z3ZHQ0ZlV3RoNGZSV3FyRlNNK0hOWE1xZDFaSzh2UVdyeHdTRHlz?=
 =?utf-8?B?QjMwVEZzOUJTTUhrYlRnUCtpcXk2aDkrSzBuQ3dmMVBXdGhuWVZGME5BS3Nk?=
 =?utf-8?B?WU9UVG1JVjUyZzE0eDZWdmt5UUdYR0FkOWppUlZ2L2swRldoZEFnd1VRbjNU?=
 =?utf-8?B?ZVlVQkV1S1R0cHp6Q1p4M0NIUkhOWWV4M0Z3ZWpMTkxJdUhMR1FPclJDWSty?=
 =?utf-8?B?MUhIOHBOeXlLZC85blBNcStrMEQ5RjVPN0hvVEpsTkE3bWZ1QnRBM0w2WE92?=
 =?utf-8?B?cWl4MUlSVmo4czNIWFRoQXg2ekwyMHVmVzJqb1NkQWhncWl3NGM0cWJsbDdV?=
 =?utf-8?B?eHlwMktwU0lJV1d6allleDlhaG9tcXJXeFRqQkFsTmRFUUgxMmtpU2U5M244?=
 =?utf-8?B?Z1dOenM3MUZZK0JIQ3VHcFcvRFR5bnZnOHZYZ0Rxend6S2xKN2FMNG83WFhp?=
 =?utf-8?B?c1dEcHVRc1RhOEVDSWFMQVhMWTRUZkdnRTkzZm9DM3Y0WW9YenBIYkxnMGdW?=
 =?utf-8?B?VUhXWklONVZsNyt4bEMrdi8vbzhtRG5SWnF6UGd1RFBSeEh5cE5PRmw0N0hX?=
 =?utf-8?B?b242TzUyRDN1NkxodVdvc0JjZVp0NWFHTUM1ejBGVmFFaEUwZmF5bDBPc2Nj?=
 =?utf-8?B?WnRGM1M0am10RzQyaWJJSlRLQ0lBQUZMQWl3K1ZsYnZ3Ui9nUmxTemhQZ2Vy?=
 =?utf-8?B?azU1NzZVaWkzK253RGNzMFppNWlFN2FaWXRMWXVaeFFwSHBZN0ExaG9jam5j?=
 =?utf-8?B?TEFFWDkyd01lMGZuenFpTkMzL2hMWllzWTZxbjVKUXdDNHJ2SjllaVEvYjVH?=
 =?utf-8?B?NDJaaVh2VTZmR1lJS0daMEJzQU1NQ3BKVURmVmNvdTdaYjRZWkV5VnpuUmgv?=
 =?utf-8?B?TStWZ3dWMHZldUwvd0Jsa2s3VXI3eHpKMjI0ajlqTHlMdkExV0c5NUY1aW1G?=
 =?utf-8?B?VnFZR0dGZW9oTFlmdVJvWkhKZHVwWUR4cFE3NmdtRjM4SXRZWHZtMUhmdzk5?=
 =?utf-8?B?V1p0ZWVBUHFMbFAvcUJjbm9IRTg3bUtQcitDTkdUVmkwUzdRUjdMNlQyNysy?=
 =?utf-8?B?NThDcDB3d1FUVFJkZ01HUkdDZXorNXZpSUZXa0pYczJsaC9VYm4zV0ozMlZO?=
 =?utf-8?B?RTYzYklSYVp3S2I0dHNGQTN6V1M3a3JhMmtxUWQ2QVRvejNUNDhXM0p6eWQv?=
 =?utf-8?B?WU9CT2pZSTNPckpZUWhUdEVlN0tQWjltdUh3dkgrTHhiQ2lQVlllRTZmdGFS?=
 =?utf-8?B?alBiWXpseEdCWVhUVENqWkR5blFRZnRqRVF2c2xmTStQNzBBWkcxK0FCODJS?=
 =?utf-8?B?M1kyVStLM2RPSVFiSUpmREhLQzc5b2c0ZDhYNDFqZkRBNS94Vlp2QmFnWWNp?=
 =?utf-8?B?UGVzRVF5VGkwNUZhZHBiS2Vmc0VQVjBXL0doQndyWjBlbERHR1VvWkZ4S3kw?=
 =?utf-8?B?b2JVNTRjVGZ2MmxJVU5CZkpqdTh2cS9Bd0lOaHlncXVmejFxdGcxeHl4R2Fa?=
 =?utf-8?B?ZkxHNW5wQ1RhMC83cmNwWU5ZcC9YelZLWTR5NkVBYXQ4QTN3emRoMTFZRFBT?=
 =?utf-8?Q?+S2IMvvk6CKNILx26C4rjGHqVWL+zAlajE0ohU0bRgQRo?=
X-MS-Exchange-AntiSpam-MessageData-1: WW5HXYtqpn+MzA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e23fe6d7-ce20-44a4-99c7-08df5a7aaf64
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:11:48.9751 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iJqr48atyOUBDH2+b2l+rBPnA7t9FfEiTgLk6UodjWglt75F8wQ2D2NkGoAKWdCixVR2vm7cLOpzuX5OE90h7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6655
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

On Friday, December 11, 2026 4:06=E2=80=AFPM Svyatoslav Ryhel wrote:
> 11 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80. 08:27:03 GMT=
+02:00, Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> >> Switch to using the atomic versions of the enable() and disable()
> >> operations.
> >>=20
> >> This is required for RGB to acquire the next bridge state via atomic s=
tate
> >> access, which is not possible with the non-atomic functions. DSI, HDMI=
,
> >> and SOR are also converted for consistency.
> >>=20
> >> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> >> ---
> >>  drivers/gpu/drm/tegra/dsi.c  | 55 +++++++++++++++++++++++---------
> >>  drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
> >>  drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++----
> >>  drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++---------=
-
> >>  4 files changed, 127 insertions(+), 44 deletions(-)
> >>=20
> >> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
> >> index 6d6adc485e51e..7189180307014 100644
> >> --- a/drivers/gpu/drm/tegra/dsi.c
> >> +++ b/drivers/gpu/drm/tegra/dsi.c
> >> @@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct teg=
ra_output *output)
> >>  	return container_of(output, struct tegra_dsi, output);
> >>  }
> >> =20
> >> -static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *=
dsi)
> >> +static struct tegra_dsi_state *
> >> +tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit *=
state)
> >>  {
> >> -	return to_dsi_state(dsi->output.connector.state);
> >> +	struct drm_connector_state *conn_state;
> >> +
> >> +	conn_state =3D drm_atomic_get_new_connector_state(state, &dsi->outpu=
t.connector);
> >> +	if (!conn_state)
> >> +		return NULL;
> >> +
> >> +	return to_dsi_state(conn_state);
> >>  }
> >
> >tegra_dsi_get_state can be removed, tegra_dsi_encoder_enable already has=
=20
> >conn_state so it can just call to_dsi_state(conn_state) to get the=20
> >struct tegra_dsi_state *.
> >
> >> =20
> >>  static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int=
 offset)
> >> @@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct teg=
ra_dsi *dsi)
> >>  }
> >> =20
> >>  static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int p=
ipe,
> >> -				const struct drm_display_mode *mode)
> >> +				const struct drm_display_mode *mode,
> >> +				struct drm_atomic_commit *comm_state)
> >
> >This can just take a struct tegra_dsi_state * instead of comm_state and=
=20
> >then converting it.
> >
> >>  {
> >>  	unsigned int hact, hsw, hbp, hfp, i, mul, div;
> >>  	struct tegra_dsi_state *state;
> >> @@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi *=
dsi, unsigned int pipe,
> >> =20
> >>  	/* XXX: pass in state into this function? */
> >
> >This comment can then be removed
> >
> >>  	if (dsi->master)
> >> -		state =3D tegra_dsi_get_state(dsi->master);
> >> +		state =3D tegra_dsi_get_state(dsi->master, comm_state);
> >>  	else
> >> -		state =3D tegra_dsi_get_state(dsi);
> >> +		state =3D tegra_dsi_get_state(dsi, comm_state);
> >
> >This code is currently explicitly fetching the master's DSI state if=20
> >we're configuring the slave (which happens recursively by this function=
=20
> >calling itself below). Therefore if we pass in the struct=20
> >tegra_dsi_state * directly to this function, we can just get rid of this=
=20
> >if-else and use the passed-in state.
> >
>=20
> Oh, you are right. Tbh this place was a bit obscure to me, thank you=20
> for clarification. However, if case this is the only place which=20
> should be adjusted and it does not cause functional regresions, may I=20
> submit it as a followup?

We missed the merge window (but I've had some discussion about merging=20
TegraDRM patches mid-cycle, hopefully we can do that), so I think=20
submitting a v11 won't slow anything down in this case.

>=20
> >> =20
> >>  	mul =3D state->mul;
> >>  	div =3D state->div;
> >> @@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi *=
dsi, unsigned int pipe,
> >>  	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
> >> =20
> >>  	if (dsi->slave) {
> >> -		tegra_dsi_configure(dsi->slave, pipe, mode);
> >> +		tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
> >> =20
> >>  		/*
> >>  		 * TODO: Support modes other than symmetrical left-right
> >> @@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi=
 *dsi)
> >>  		dev_err(dsi->dev, "failed to suspend: %d\n", err);
> >>  }
> >> =20
> >> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
> >> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
> >> +				      struct drm_atomic_commit *comm_state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_dsi *dsi =3D to_dsi(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_connector *connector;
> >> +	struct tegra_dc *dc;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connec=
tor);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +
> >>  	if (output->panel)
> >>  		drm_panel_disable(output->panel);
> >> =20
> >> @@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *d=
si)
> >>  	return 0;
> >>  }
> >> =20
> >> -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
> >> +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
> >> +				     struct drm_atomic_commit *comm_state)
> >>  {
> >> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mo=
de;
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_dsi *dsi =3D to_dsi(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_crtc_state *crtc_state;
> >> +	struct drm_connector *connector;
> >>  	struct tegra_dsi_state *state;
> >> +	struct drm_display_mode *mode;
> >> +	struct tegra_dc *dc;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connec=
tor);
> >> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state-=
>crtc);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +	mode =3D &crtc_state->adjusted_mode;
> >> +
> >>  	err =3D tegra_dsi_prepare(dsi);
> >>  	if (err < 0) {
> >>  		dev_err(dsi->dev, "failed to prepare: %d\n", err);
> >> @@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_en=
coder *encoder)
> >>  	if (value & DSI_POWER_CONTROL_ENABLE)
> >>  		tegra_dsi_disable(dsi);
> >> =20
> >> -	state =3D tegra_dsi_get_state(dsi);
> >> +	state =3D tegra_dsi_get_state(dsi, comm_state);
> >> =20
> >>  	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
> >> =20
> >> @@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_en=
coder *encoder)
> >>  	if (output->panel)
> >>  		drm_panel_prepare(output->panel);
> >> =20
> >> -	tegra_dsi_configure(dsi, dc->pipe, mode);
> >> +	tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
> >> =20
> >>  	/* enable display controller */
> >>  	value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> >> @@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_dsi_=
encoder_funcs =3D {
> >>  };
> >> =20
> >>  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper=
_funcs =3D {
> >> -	.disable =3D tegra_dsi_encoder_disable,
> >> -	.enable =3D tegra_dsi_encoder_enable,
> >> +	.atomic_disable =3D tegra_dsi_encoder_disable,
> >> +	.atomic_enable =3D tegra_dsi_encoder_enable,
> >>  	.atomic_check =3D tegra_dsi_encoder_atomic_check,
> >>  };
> >> =20
> >> diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi=
.c
> >> index e8c4347f09e69..51f387c7efabd 100644
> >> --- a/drivers/gpu/drm/tegra/hdmi.c
> >> +++ b/drivers/gpu/drm/tegra/hdmi.c
> >> @@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs =3D {
> >>  	.mode_valid =3D tegra_hdmi_connector_mode_valid,
> >>  };
> >> =20
> >> -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
> >> +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
> >> +				       struct drm_atomic_commit *comm_state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_connector *connector;
> >> +	struct tegra_dc *dc;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connec=
tor);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +
> >>  	tegra_hdmi_audio_lock(hdmi);
> >> =20
> >>  	/*
> >> @@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct =
drm_encoder *encoder)
> >>  		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
> >>  }
> >> =20
> >> -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
> >> +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
> >> +				      struct drm_atomic_commit *comm_state)
> >>  {
> >> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mo=
de;
> >>  	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_crtc_state *crtc_state;
> >>  	unsigned int pulse_start, div82;
> >> +	struct drm_connector *connector;
> >> +	struct drm_display_mode *mode;
> >> +	struct tegra_dc *dc;
> >>  	int retries =3D 1000;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connec=
tor);
> >> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state-=
>crtc);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +	mode =3D &crtc_state->adjusted_mode;
> >> +
> >>  	err =3D host1x_client_resume(&hdmi->client);
> >>  	if (err < 0) {
> >>  		dev_err(hdmi->dev, "failed to resume: %d\n", err);
> >> @@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encod=
er *encoder,
> >>  }
> >> =20
> >>  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helpe=
r_funcs =3D {
> >> -	.disable =3D tegra_hdmi_encoder_disable,
> >> -	.enable =3D tegra_hdmi_encoder_enable,
> >> +	.atomic_disable =3D tegra_hdmi_encoder_disable,
> >> +	.atomic_enable =3D tegra_hdmi_encoder_enable,
> >>  	.atomic_check =3D tegra_hdmi_encoder_atomic_check,
> >>  };
> >> =20
> >> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> >> index 227a178f761bd..d48d498068ac8 100644
> >> --- a/drivers/gpu/drm/tegra/rgb.c
> >> +++ b/drivers/gpu/drm/tegra/rgb.c
> >> @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
> >>  		tegra_dc_writel(dc, table[i].value, table[i].offset);
> >>  }
> >> =20
> >> -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
> >> +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
> >> +				      struct drm_atomic_commit *state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >>  	struct tegra_rgb *rgb =3D to_rgb(output);
> >> @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct drm_=
encoder *encoder)
> >>  	tegra_dc_commit(rgb->dc);
> >>  }
> >> =20
> >> -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
> >> +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
> >> +				     struct drm_atomic_commit *state)
> >>  {
> >> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mo=
de;
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >>  	struct tegra_rgb *rgb =3D to_rgb(output);
> >> -	u32 value;
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_crtc_state *crtc_state;
> >> +	struct drm_connector *connector;
> >> +	struct drm_display_mode *mode;
> >> +	u32 bus_flags, value;
> >> +
> >> +	/* Get mode flags */
> >> +	connector =3D drm_atomic_get_new_connector_for_encoder(state, encode=
r);
> >> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
> >> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc=
);
> >> +	mode =3D &crtc_state->adjusted_mode;
> >> =20
> >>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> >> =20
> >> @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_en=
coder_funcs =3D {
> >>  };
> >> =20
> >>  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper=
_funcs =3D {
> >> -	.disable =3D tegra_rgb_encoder_disable,
> >> -	.enable =3D tegra_rgb_encoder_enable,
> >> +	.atomic_disable =3D tegra_rgb_encoder_disable,
> >> +	.atomic_enable =3D tegra_rgb_encoder_enable,
> >>  	.atomic_check =3D tegra_rgb_encoder_atomic_check,
> >>  };
> >> =20
> >> diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
> >> index ebac9068b670f..8a4d5e30ea286 100644
> >> --- a/drivers/gpu/drm/tegra/sor.c
> >> +++ b/drivers/gpu/drm/tegra/sor.c
> >> @@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct t=
egra_sor *sor)
> >>  	}
> >>  }
> >> =20
> >> -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
> >> +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
> >> +				   struct drm_atomic_commit *comm_state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_sor *sor =3D to_sor(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_connector *connector;
> >> +	struct tegra_dc *dc;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connec=
tor);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +
> >>  	tegra_sor_audio_unprepare(sor);
> >>  	tegra_sor_hdmi_scdc_stop(sor);
> >> =20
> >> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_=
encoder *encoder)
> >>  	host1x_client_suspend(&sor->client);
> >>  }
> >> =20
> >> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
> >> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
> >> +				  struct drm_atomic_commit *comm_state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >>  	unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_sor_hdmi_settings *settings;
> >> +	struct drm_connector_state *conn_state;
> >>  	struct tegra_sor *sor =3D to_sor(output);
> >> +	struct drm_crtc_state *crtc_state;
> >> +	struct drm_connector *connector;
> >>  	struct tegra_sor_state *state;
> >>  	struct drm_display_mode *mode;
> >> +	struct tegra_dc *dc;
> >>  	unsigned long rate, pclk;
> >>  	unsigned int div, i;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> -	state =3D to_sor_state(output->connector.state);
> >> -	mode =3D &encoder->crtc->state->adjusted_mode;
> >> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connec=
tor);
> >> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state-=
>crtc);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +	state =3D to_sor_state(conn_state);
> >> +	mode =3D &crtc_state->adjusted_mode;
> >>  	pclk =3D mode->clock * 1000;
> >> =20
> >>  	err =3D host1x_client_resume(&sor->client);
> >> @@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_e=
ncoder *encoder)
> >>  }
> >> =20
> >>  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers =
=3D {
> >> -	.disable =3D tegra_sor_hdmi_disable,
> >> -	.enable =3D tegra_sor_hdmi_enable,
> >> +	.atomic_disable =3D tegra_sor_hdmi_disable,
> >> +	.atomic_enable =3D tegra_sor_hdmi_enable,
> >>  	.atomic_check =3D tegra_sor_encoder_atomic_check,
> >>  };
> >> =20
> >> -static void tegra_sor_dp_disable(struct drm_encoder *encoder)
> >> +static void tegra_sor_dp_disable(struct drm_encoder *encoder,
> >> +				 struct drm_atomic_commit *comm_state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_sor *sor =3D to_sor(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_connector *connector;
> >> +	struct tegra_dc *dc;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connec=
tor);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +
> >>  	if (output->panel)
> >>  		drm_panel_disable(output->panel);
> >> =20
> >> @@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_en=
coder *encoder)
> >>  	host1x_client_suspend(&sor->client);
> >>  }
> >> =20
> >> -static void tegra_sor_dp_enable(struct drm_encoder *encoder)
> >> +static void tegra_sor_dp_enable(struct drm_encoder *encoder,
> >> +				struct drm_atomic_commit *comm_state)
> >>  {
> >>  	struct tegra_output *output =3D encoder_to_output(encoder);
> >> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
> >>  	struct tegra_sor *sor =3D to_sor(output);
> >> +	struct drm_connector_state *conn_state;
> >> +	struct drm_crtc_state *crtc_state;
> >> +	struct drm_connector *connector;
> >>  	struct tegra_sor_config config;
> >>  	struct tegra_sor_state *state;
> >>  	struct drm_display_mode *mode;
> >>  	struct drm_display_info *info;
> >> +	struct tegra_dc *dc;
> >>  	unsigned int i;
> >>  	u32 value;
> >>  	int err;
> >> =20
> >> -	state =3D to_sor_state(output->connector.state);
> >> -	mode =3D &encoder->crtc->state->adjusted_mode;
> >> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, e=
ncoder);
> >> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connec=
tor);
> >> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state-=
>crtc);
> >> +	dc =3D to_tegra_dc(conn_state->crtc);
> >> +	state =3D to_sor_state(conn_state);
> >> +	mode =3D &crtc_state->adjusted_mode;
> >>  	info =3D &output->connector.display_info;
> >> =20
> >>  	err =3D host1x_client_resume(&sor->client);
> >> @@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encod=
er *encoder)
> >>  }
> >> =20
> >>  static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers =3D=
 {
> >> -	.disable =3D tegra_sor_dp_disable,
> >> -	.enable =3D tegra_sor_dp_enable,
> >> +	.atomic_disable =3D tegra_sor_dp_disable,
> >> +	.atomic_enable =3D tegra_sor_dp_enable,
> >>  	.atomic_check =3D tegra_sor_encoder_atomic_check,
> >>  };
> >> =20
> >> --=20
> >> 2.53.0
> >>=20
> >>=20
> >
> >
> >
> >
>=20




