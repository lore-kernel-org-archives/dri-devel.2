Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49895606A329
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sVwWwsI+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9026010E429;
	Mon, 30 Nov 2026 02:50:09 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012049.outbound.protection.outlook.com
 [40.93.195.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AD2710E429
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:50:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnJGhq7XlzCrLpuu+TkVRZdXG+TQLUvqO/a4bxHg8a51durSbou6pXoCBLZ5immezt63lDEE7AnyXOk6i5qMwrMMBqU/ECJWG7w29Yro7SMlBl+ZIOPEcVvFSOgTPcOrtMltYNVdagb4Ou8C/cUaMt3JnyTWViTKuNHTKo/sPytsaOB3O2Vir/eAHsu+sSS8RHYFO7lvo5r1i/g29NXLB2sCt1Tvhjh6CW5l1Ggx7vvBDjJSxGBZVdN68Ifw2uR0/m0F8sbV5/UApK7D8Y0vzf7g7I+K2pm+1cFOexVUdgpZeD7u3DYu/P/Ur/l6Y0t8ER2x9LuHIRiM5jqw4tagrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1OcegBGgzMhyJHTOampE+sdhov0VIJOKfHBVYIjyRl0=;
 b=NcTzHS9PZKKsiERHBtX/2UxEUHegU8oklOAyySdKzXS7SJzcZpWLqn5pjYcQrWICl4lJXjtfwlxAbP8cYpsCPPBJutMNvOqL6/zUoo2UgPo3xD/KC6VmEUg4k5uSpH4nO5h0kn5rk8s7BsiJsdg+9sZ3NdpDiaX5bjYi79wZwBpdKVOHcOfCWgkPPgYEyTwryNRqNCnWTSt66NCI93rqaOl9BNCcqfbiWKW3PJB/tRRVp1YQoWEfs81TqLOpdGNbFAawpyrz0yl9Na1sYaMqTovnhws63fsxxmJTFO7qvq0+x+p88wTDkM9y6r+SscPB3caf3FxETCNaYD12S27q7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1OcegBGgzMhyJHTOampE+sdhov0VIJOKfHBVYIjyRl0=;
 b=sVwWwsI+8SQe3Q6zTFgGkuFa8fjhRXgwbRLQ5SX78NBXZLKptcSKhhVvyf5phf2d8YQsZEDkWm2/fq90Q0VXM0N+JkEL/76nrv0diWoT/Tq4ayyeBbAFEv5OIWwkF7T2PkFeCZdMM9yfmXy0Gn/42EpXYUO2m6cM0zEIeK2XgucQYmS+lisbHXvgSyxX8RNBEV5zr7oBPUjShuonpxjq1ZK+G62jPXHVtwCA5tdhoGcUm1kaaAgK8K+bF4kRwg0Z7vbOO4ubkp8WI13T+ZRGpFO61f4FJhJleTiMUjdE6J0MuNF//GDsegKQd/n4fVhYHJh/7VEQGezVjN9C2hNzjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MN0PR12MB5762.namprd12.prod.outlook.com (2603:10b6:208:375::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 02:49:55 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:49:55 +0000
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
Subject: Re: [PATCH v8 10/12] drm/tegra: rgb: Parameterize configuration based
 on bus flags
Date: Mon, 30 Nov 2026 11:49:52 +0900
Message-ID: <svX-C4n9Q4q1h2CWE2nggA@nvidia.com>
In-Reply-To: <CAPVz0n2S=LVqgXdQsFX-A3q92YNpEu-S_NWm5Sf1uYJexEEkhQ@mail.gmail.com>
References: <20261122081820.53199-1-clamor95@gmail.com>
 <kaWzD58LSXePk8E_XcD28g@nvidia.com>
 <CAPVz0n2S=LVqgXdQsFX-A3q92YNpEu-S_NWm5Sf1uYJexEEkhQ@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP286CA0233.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7::19) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MN0PR12MB5762:EE_
X-MS-Office365-Filtering-Correlation-Id: e856cfbc-65ae-4385-359f-08df4e8c9d66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|1800799024|7416014|376014|366016|6133799003|22082099003|18002099003|4143699003|56012099006|11063799006|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: sOvVXeQZzI1/FYBFhDpv/ZSh6Ds2u+0NXXyMyJtlQtVaY7Mtc7GilONaeqCCokSewzvnX+EjHhLJTn3LrIyhzaNRGc+EXirG2APdEskNjdAKhZYv1WIxqJ3WW0b9aIwT4YguTIOXoeOj0bw5+W43yxOjSLy5Fq2H07ns/ZF49kBQYDEfc+5IE0C4osdpExMLEU1SJBxmbh0qYmmvnaiPJPimwNTQrlMIZOdy6oq/bfYe4GWqaHdsxK8GcanpYaYbchl91Yge9eoJ9Lh6swiH38IEhN8DGiTUbVnDIiB3izbZ8etq+meGUS9ODPd3h2nNFwkjtP3L0628N5jN4oYdrTpqDmA7w5j2xUrz72IliMgoBVA0weO13QjW5QObRIurWIXtSuRtHWr5zBHWY8MXjidXVeP1KQWiRGg4kWPmj6Y/+RT1mgaZ4jXrMkos08C60YHsMaXTTmiltOuRuHZN99FWo7g07UHbmmzvvQDBUg6zZikUKqALzQzjGmUAmoqhYGMcb7cbgGfkBuo1x0a3Dt3ozvvWN8zzFlugKn+NdsVyLGvmQK6oIGCoJm4YUIM6jKtq+qIp89ocJzydjeSQRuUD2O5dWVj2QwDFi/v79sme4BQYgBJbZB4nhbAN42mcVQqXGEc5E9iUoJx2nmIi8XUp7nauYoO8ypuhNBJQBFE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(1800799024)(7416014)(376014)(366016)(6133799003)(22082099003)(18002099003)(4143699003)(56012099006)(11063799006)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RXY3bnBBWWptZTZ0eXVxTVYzMURtSmZQemo1cEc3dk94RW5YVGZOSFEvZkRY?=
 =?utf-8?B?aDVHQlR4YjNwa0hldnNXaHgxM0hCaUxFSHlpTHdVV1Bsb05zamFEMGY4Q0ZK?=
 =?utf-8?B?T1lvbDFOOXd0ZWVrWlJ0RWN4NDkwUGxaektzZ1dMRWMxR2VoRElsWUszRG1M?=
 =?utf-8?B?YVQzQWMyaW5aY056ODZIQjJsN1FjMDNidkI3TGdmeGtOemNlVmZrc2w4elAr?=
 =?utf-8?B?TS9TdjN2Y2FIY2RQMG92ajNaSlo5bmVTOThuVmcxenpTYnJuRm02Q1pqWmoy?=
 =?utf-8?B?QnRMdmlFbHREQm5KNnVEbUJlMFZ4MmdYdXNSV3Q1VVZVZmU5R3p2c2FzTm0w?=
 =?utf-8?B?QmtxaVUvcHJQOUVsREFOUm45MDZyTFo4RVMzWTBkYlFOOFRBNkdWa0dZSTRR?=
 =?utf-8?B?VzJaLzl0cHh0eEdLY0xMRTRSVjBzc2lycml0aVdzKzBXWE5RbGN1RlQ4SGRu?=
 =?utf-8?B?YjM2L0JnS0wvYWw5cjhBOWpyQXN3MkVZVFh1bU80MGNjWkRkK05OdzBHNnVl?=
 =?utf-8?B?VFBpYWRsY3hEUldESHdLaThZdXJyT2gwVGNWaEJqZVlDaXZKWURIYmN3c01X?=
 =?utf-8?B?UEF0RXljRmFDMFRaSWdLMEQ4aEoyVEJBbmtGWW5CaVViMmhZbW9ZRVNDM1FY?=
 =?utf-8?B?S2RMcHJlYUN2MVp3Zm1vU0lOZWlIZlpldnI2LzZZQUxJaG5TZ0ZMbWZwS2NU?=
 =?utf-8?B?TlNDbW9sdG45cWFjU0hkUHhVZHM4NFBtblJaVnB4ZDNOKzZWd1Jpb1hETHN2?=
 =?utf-8?B?dUMxVk1COHlSTjQyeURqNGZzWXFuYWE0MzZCaWpobVl4TUVXc3N1UmxrdDRG?=
 =?utf-8?B?NXJXWlFWcVJGU3liTjV4TFVQZDNnUjJEdS9HWXJFL0tsVGk0by82NlBzaTMz?=
 =?utf-8?B?ZXpPQjQrWThrcGFhdXZNUVp0WFVuZDNRcFJtdGFWRUFOdHoydUg0RXhZSHIv?=
 =?utf-8?B?TXpPdlFNcWt5aDdzVm1ueVJWRDVBZ240QVd2L1gvWFI5bGZ4R0dWTXowajRE?=
 =?utf-8?B?V0NBMUVQYUJ3cW1IYlhQd3VuMzNnSlIyemppckRtSno2czd0UGZUQXM1bzY1?=
 =?utf-8?B?OXVGU29TQWFwR2RIcndUdDRFNW9aN1FQelhuUnYrdDBjeFdxQ00yZngxeHdB?=
 =?utf-8?B?MnF6WmFRT2pTeFpvNHIranBycGFaQmlKUDNBR1gxdkhqd1VZTkpFcUFjbStF?=
 =?utf-8?B?QkJoZEI4NTlJSFVMcUxDaXRpd3lxU2xlYWVBTnJncm5OWGxEUGd2UTcxWllp?=
 =?utf-8?B?MWFOOUl2UThQSnZmSE9tQjlQRVlwcCtqMVBURFloajZUREJjVnlOU0ZJMC9v?=
 =?utf-8?B?MHdwRFJWVDNGUEZlekV3OWs0WERxOWNKeC9INkpTbmo4bkpJd3FwUDlkYVBa?=
 =?utf-8?B?WHFCUUVEZXlvY3BJSFRYdFVuZk9jYVR0ZmVRb0RGYnV6QWhxdlRqS3ErMEJn?=
 =?utf-8?B?YjM4RW5lc1E3ZmMwWlZyakx3dmtnR3FPbVJvV3dZNjB0RHFyV2d5cVdhQndo?=
 =?utf-8?B?cHlFWENIMEYySUNkVk9EN3pxY1Z6MEg1QitTNjR5TlhkN0tKZW5CbVJtNWlS?=
 =?utf-8?B?VnEvb2FEOWFlOHVHbjB3cHgrUEpSbzk2M3BOYVVZWWU5bjhMdlRuTzhWNmto?=
 =?utf-8?B?UHJMdkc0YWd3aUFXMU4yeU9JUnNCZ1BMUE9reEVkaUpiWlVPdnNSZi82eVM2?=
 =?utf-8?B?MnpaTHRDVVRHLzNWY3FBMGpOQTZHVVRTdXJVanoxQm1KMFYyT2YvT3Z6Vk8y?=
 =?utf-8?B?WWEwNDluM295R3F3dUxleXNyY2k3NVNGS20xZEtldzJuTDdzUGgrQUIvZGlm?=
 =?utf-8?B?QVB1eDhDbk1hb2tkcUhxUnBlTnozL0Q5d1lLWGZvd0hIdStoYU5CK3lBR28r?=
 =?utf-8?B?SHlKSVB1ZUw1SWluRHp6TUF1NElmQ3RiSGZLRUdQbkt3OStWV0dSekRyUkFr?=
 =?utf-8?B?T1l4MmFPUjhNOHE1ZmZ3Z3pOb0ZZZ1pVeEFjanVyZkl6YlBIZFVJNzdMak1F?=
 =?utf-8?B?RkpqMEUrOTQ0aFlMTTdmaDFXOEI3ak5nRXVXWEorYlhzWjBGY1RHZm1UU0xT?=
 =?utf-8?B?VFhtaUFudVN5dXlBMWY4b3prK1VVaDJycGdudWwzcjlhc2JqaDlKZDZVOUpj?=
 =?utf-8?B?bTR6ZnJEbHcvQ01LZzdDNkJaWEl6aStCU3k4cDhtNFViYlg4TlRKQUY5cSsz?=
 =?utf-8?B?WjhvOVlDdXp5WEZpdDhyaGlVU2gyMFdEU1g4NFBnZzRBRERkZEh4eGZHS2kw?=
 =?utf-8?B?OXZRYkpsZTJjYVFuY0d0OXZXdStkQ1NYc2xWR3FQVkQ0ajJBcVhabFZTTC96?=
 =?utf-8?B?Znk4cEFIKzcvNG1tbU9RVDdoRUNva0o5SGZRTEcreWJPc01kSkdNYzJlMTFz?=
 =?utf-8?Q?7VVzdfhDN8udMVbIDhjutjvjx4fMHNz3zk6K1D4cQGHtT?=
X-MS-Exchange-AntiSpam-MessageData-1: PvT7GF6eY5wVLQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e856cfbc-65ae-4385-359f-08df4e8c9d66
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:49:55.5548 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bi60e87WMjfOumGVmNihIiiXtRHiGW2D8V58W3r81mFk9vhqLsLaL2WSx2zFKNtnqaLrHbuZaNTUE6hQTZSyoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5762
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

On Saturday, November 28, 2026 4:55=E2=80=AFPM Svyatoslav Ryhel wrote:
> =D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 14=
:26 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Friday, November 27, 2026 6:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> > > =D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 11:21 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > > >
> > > > =D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 08:22 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
> > > > >
> > > > > On Sunday, November 22, 2026 5:18=E2=80=AFPM Svyatoslav Ryhel wro=
te:
> > > > > > Parameterize configuration based on bus flags passed from the b=
ridge or
> > > > > > panel. The list of supported flags includes now pixel clock pol=
arity,
> > > > > > display enable (DE) polarity, and data alignment.
> > > > > >
> > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > ---
> > > ...
> > > > > > +     /* configure DATA order and alignment */
> > > > > > +     value =3D DISP_DATA_FORMAT_DF1P1C | DISP_ORDER_RED_BLUE;
> > > > > > +
> > > > > > +     if (bus_flags & DRM_BUS_FLAG_DATA_LSB_TO_MSB)
> > > > > > +             value |=3D DISP_ALIGNMENT_LSB;
> > > > > > +     else
> > > > > > +             value &=3D ~DISP_ALIGNMENT_LSB;
> > > > >
> > > > > DRM_BUS_FLAG_DATA_LSB_TO_MSB does not seem the correct thing to c=
heck
> > > > > here. According to the TRM, DISP_ALIGNMENT doesn't swap between L=
SB/MSB
> > > > > bit ordering in a classical way, instead:
> > > > >
> > > > >   // DISP_DATA_ALIGNMENT =3D 0 (MSB)
> > > > >   LD[23:0] =3D {R[1:0], G[1:0], B[1:0],
> > > > >               R[7:2], G[7:2], B[7:2]};
> > > > >
> > > > >   // DISP_DATA_ALIGNMENT =3D 1 (LSB)
> > > > >   LD[23:0] =3D {R[7:0], G[7:0], B[7:0]};
> > > > >
> > > > > I suppose MSB is more natural for 18-bit panels and LSB for 24-bi=
t
> > > > > panels depending on the layout. So the correct value depends on h=
ow the
> > > > > panel is wired to the SoC on the board. Hence, I think we should
> > > > > describe this with a new property in device tree under rgb/dbi or
> > > > > endpoint node. Something like 'nvidia,rgb888-wiring' for LSB? And
> > > > > document that this means the above kind of wiring - not all RGB88=
8
> > > > > panels use it.
> > > > >
> > > >
> > > > Ugh, why is this so confusing...
> > > >
> > >
> > > Using 'nvidia,rgb888-wiring' may be confusing since as you mentioned
> > > not all RGB888 panels use it. I can add 'nvidia,data-alignment' to rg=
b
> > > properties and set 0 to msb (default) and 1 to lsb, or directly set
> > > boolean `nvidia,data-alignment-lsb`. Let me know which is preferred.
> >
> > data-alignment is a very ambiguous name if one isn't deeply familiar
> > with the hardware, hence I was thinking something a bit clearer would b=
e
> > better.
> >
> > I agree nvidia,rgb888-wiring isn't the best either, but I'm not sure
> > what would be the best choice here, off-hand.
> >
>=20
> 'nvidia,disp-data-alignment' to match exact field name it refers to?
> 'nvidia,rgb888-wiring' is too ambiguous as well.

How about nvidia,contiguous-rgb-pins? Or, we could go with an=20
nvidia,rgb-pin-layout enum property with values "r8g8b8" and=20
"r2g2b2r6g6b6".

>=20
> > >
> > > > > > +
> > > > > >       tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CO=
NTROL);
> > > > > >
> > > > > >       tegra_dc_commit(rgb->dc);
> > > > > > --
> > > > > > 2.53.0
> > > > > >
> >
> >
> >
> >




