Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84F0606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=quLIJ2YC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20FD110E2F0;
	Fri, 18 Dec 2026 19:02:23 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011051.outbound.protection.outlook.com [52.101.125.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2BAD10E2F0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:02:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a9lZSeBIsRIcZ+4JPci7M7kPhb1cdE+k1TeRnFa3Im8uNFM6NZT0WUUs3R2JTq07X+Wu/tFotZ+CK5kUO+4sWAMNEfEd3eYl5vRPx7HvPlG0ncRXPIM3R4EDraXh2rzHe+Jafe/AGOJFnweA3KATIG5TzB3CrCC3SFSvYrIWttAdj8Eq3FTOz4oN9JPM4eLEpmo0ph0hYAZvEUJ38d2x5RIb8gaez9PE5g8jWEBwNR3KEOR+Grf1TgQgUlxDopwKvXTqSCwWkpQ9YlMnHpK91PJ/fLw01QQ5aMRPSAsOm9Z6EMprfPC6KlnLgjokNToGkk+YuTFU3kGQkX14LnMfhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqplFcvtDph0ENhcOPtq+ZurnngNYGEBWvHy13QuEEA=;
 b=nKmROjpaISa29EFdLYl2RbKSr6+eO2f/LJl9dJ9ZC/1Ck/5Wk0Ie33ptfwm8dyAkfJYD3YYq10jd6LKtDSVQMNM9yqVBWHEiRHpPVt8xRmn+mUHOIl1kyFSXQU9ESUFaH0P18/fZXrx2Jd4237rhYZHT0cGxIrVyVvSqzjE+P4/XRDtB1ZyySY8dmsnZfoLz7wWe+E5Q0c/77k8CBYQaM/UW36jdtDbB9LFK0PiFTyGkGsC1U6dYldAp1cAVw6HhknzpKL0rKCKDJO8MtI0cto6ZdN2sx5VAU6jpmVC52j72cGWZUqKCOSc519QjB7fvmfA8qzX3c0bnli0jHS/+rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sqplFcvtDph0ENhcOPtq+ZurnngNYGEBWvHy13QuEEA=;
 b=quLIJ2YCkYsMgCG9KXLJICJOaLz/3xf3QGvkRzsu0UaYO5zFVVSrxnRmopfJAbbL01SIXD9MxqSuwnmEqWn/+ASWSTFOCclF5gD3ctwcRsUw0nMs5WCkTEoJXhEKX/VViO5vfi+cx+7jlN/SQdoa5phS8MMV7losrJNfo1Cni7E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY1PR01MB10673.jpnprd01.prod.outlook.com
 (2603:1096:400:325::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 19:02:12 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:02:12 +0000
Date: Fri, 18 Dec 2026 20:02:01 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v11 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU
 support
Message-ID: <ayWDKUIMb4mTE_GS@tom-desktop>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <6a92828d491a41055f5f8a1ca049a2c8ff8041f9.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-277510@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-277510@kernel.org>
X-ClientProxiedBy: ZR2P278CA0008.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:50::11) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY1PR01MB10673:EE_
X-MS-Office365-Filtering-Correlation-Id: dc94774b-f6c9-4ddd-cd08-08df5d396c18
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|23010399003|1800799024|366016|261102123227099003|261028144727099003|261009223027099003|261026121527099003|261026140227099003|10067099003|3023799007|261021123027099003|261021121427099003|261022105027099003|261022075727099003|260925022911599003|260925021311599003|260925021911599003|5023799004|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|38350700014;
X-Microsoft-Antispam-Message-Info: pQW3S8tyFdHytPEZZ9bgfEtmCRJzPnzGn+jWRi8xgKO+sxvdjvFLTSXbTlw3CwK8hOvLNCQVCWueZmspec/ol9caMwD9kFEBLRP6kzKsy/57v3eKxTy6O6b5LT3RwsDKA6mn3WZ0tSe6B5k450YySZ7/wFc9EyOHU9RjSU7x7v9FojXna/Zd/uKFnWzaB94j96+klhFZoLJ3g2ZB+9yh/ZIby+FM1iz/NK28oGYMgovHS9jdLfkxfA2seRBApJ+sE8yT5Ua8FkFk1o5kto4ftdAYMq7FGP5+Fggw0h2LzvFHyAWJQ+20N0onHjGGrWrY+cAwbLGpJDXATvJg6dsnh8qRAvDfMgjUgT293VJAUTV48eiYSAEWfPJ8V7oJgARjjGy4bNirZCQghi8ZJNvEclD9WVyNdq1jFQ70Umz/Nx3Q9zNf6q4Wf4ux+4ORibpSwkHKbsc67LjU71Xo7pZRL2l+iMYhcd8XtAiT+pGN1Lj6f4yXW+yTxWtG7599gPFEkrwPTqXWK+yJzg6Ld9c+o3Y9/RnyZa4n//M1UTSU4Pl/aOfgwoOJi3/Z3pCeWqHS47rNvgay6TsXAz3jTjboPdSWconytQ33eQA5eqGpDMR7DNjHaYZWecw66y6M8hiA4FoFTmxqsyuhkoNdfZjV9uQLhLWKS4ZWSXmi7fKf8ks=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(52116014)(23010399003)(1800799024)(366016)(261102123227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261026140227099003)(10067099003)(3023799007)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(260925022911599003)(260925021311599003)(260925021911599003)(5023799004)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(38350700014);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?iPzwyM3FJwYVIwVo1ndWJdDJJyRz4vpVhHFk2UlGxQABSdbN5Wjvup3hx3?=
 =?iso-8859-1?Q?IdgejOabJSAPGoyLO4BJLYpT/R2akgp+OS8FDLsSwSyBOPh3opiSXpmcvy?=
 =?iso-8859-1?Q?DOtSe2bJeZ/CuTwtaaw1gegdYkMszGM7/HgIX9v/bdmcnEs7MJEqlhw5si?=
 =?iso-8859-1?Q?qmH0CkTu6/wywkD5uqCg3+LrJJ5WXgSMCp4l2H4yD+nRKlfk8hMTmpEnri?=
 =?iso-8859-1?Q?5D23VYH7A7Z/yZyvwhaPDFxYWJNfepGD29zYcKSJAcbVeoAhT0iRb/vd5j?=
 =?iso-8859-1?Q?joJtxgz06WjkuSip2bQUCTf+30RGP6pmd0cXiMHGXpJe6ycQNMjfpwxiLo?=
 =?iso-8859-1?Q?Fif4g8MMCn29XZjt/UZs4bugrJ2VU2WIh4+Z2BvtUtcoCjh1uHoIpd48sf?=
 =?iso-8859-1?Q?U6LfmNSQazr/l6a/VVWMhT6IDISGBn2OF5XoFC/jI/CSOE+3z868fJYx4m?=
 =?iso-8859-1?Q?eX1hNeR+kiaAISJOWCR0oIftugtA3lXw8F02R1NwzbeDkv7sbMCqW5T9qj?=
 =?iso-8859-1?Q?Bgrr7rscWqGcvoe2fe/RiLBdm6zuKhAIETYPpVhrHrLEIZZelfPvgF2OXN?=
 =?iso-8859-1?Q?7eZlKHgQp5drywRyr0JmLKseo4VnBkNNLvU3W+fO9yqXbxyoOA/FNWxZb3?=
 =?iso-8859-1?Q?oMg+woS6FCoKrNPfwJpA4Z2jypGW/DtWKpBrKhMLcrxYgGoyB08ojH0thc?=
 =?iso-8859-1?Q?F84yupjJ7B05Jhy+nqsdtrplUy9YZjpHtv6K0j9NkvJ8tpw1EAuD9QOPIJ?=
 =?iso-8859-1?Q?a6LZv2N3FSnNj6wcGyKTn/ficWJWU2CB+wWeEYrR+oNgffMxwCDdMUiRtx?=
 =?iso-8859-1?Q?HfCv4rPE5Kj3yIaPj8VLePdMBYzEh0Lqtpy0Aupm43GWUN2uP02vfrijlY?=
 =?iso-8859-1?Q?WigIxEMkTecz97dyeQVY1tv8dCNgwiXOjJYfKh2iXedWJbJKhM2vrHU1qv?=
 =?iso-8859-1?Q?T7XpyUdjD7Cf6vWNmd6ny0t0dSmeyrJIrHgJtbaZzYvvkQqvkWlkXnFfYj?=
 =?iso-8859-1?Q?q2/0PrjUJ5ht15WdJMIebWpyGaWbP35f3AUcs+Lt98ngRCbRo+wKCzJy/A?=
 =?iso-8859-1?Q?BoAxYOC2xZ4ilTsf6JjJsqCcjcx2DtIo7jSzOZVByxPrq3UM+wflRtM1sy?=
 =?iso-8859-1?Q?k7SZ2Ne/P0jvBGtUffFROUxYSsJ2tt+zSw4ymojY55k6EcUzY8J2DWLSh7?=
 =?iso-8859-1?Q?gUAtE+Lb0SVoLz9uFabB59+hhwJKF9WDlCKWrZ8CwHhEX90ImYmZqfNWmQ?=
 =?iso-8859-1?Q?Zwjkwr1hZE4ab5eDwPw8WOrng6T273PHXlfbRFrD9Z8qVt3BRiR4Hg9o7v?=
 =?iso-8859-1?Q?O4elojg7oBo8YKTGOBr0PFQqJKlzU54x6jrkNbhYchQ/ULNbIYo0ZwW6Ab?=
 =?iso-8859-1?Q?SLmlYZR5bDrx7Urfi+gXhtNm9FbwimXp+U9HdZNX98/KUvAj2yLpjnASpT?=
 =?iso-8859-1?Q?807vk89jzW/wWDHspl+Jex27I8Ujyvyn35GKh4MlkpMLGZmFlba+G2zaV/?=
 =?iso-8859-1?Q?JO8huaDxNQf0WzaRsMHMIxnX5zRsN8pRTGqt7xr3oaT/JLRoSe9hNefS82?=
 =?iso-8859-1?Q?8fMkEd2lNhfZFSzVoMsgcpZpXvJi5wbVslknj07MEGL1Ems6Glk3xXatrg?=
 =?iso-8859-1?Q?5NHLrAq7gyxwLk2YpTN1wQ8Kd9e4nkxYJZuD5du3Rq1oNrytaysiFqytNK?=
 =?iso-8859-1?Q?2dGGDbLEmDLO8ccSFN5hjFveK6acBf6ZJMJa9hNg7S+EFa3gPfQzjMOGvk?=
 =?iso-8859-1?Q?/fpf4Fi/cW0I7N8x8NSQAaO3HyfX7bv9r+bNx07GtvA8WvQSXI+b7P7FVy?=
 =?iso-8859-1?Q?Dl69Fl73PfQqB2NC0GzR+a1EbHY4nii34FpHv+w4ophBZuwZdZ4j?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc94774b-f6c9-4ddd-cd08-08df5d396c18
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:02:12.0916 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KxUmWt8KGXk9+6lQLk/DRmjlB7g176Eoj40Vo5IxLslcpFo9NYmettpIEib+k+79DQimNv/noA9/FBrRBG7gge0yfOWhAQfDWHvaAxcHwRS/YrstsG9cD2ILcbs2t8sB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1PR01MB10673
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:49:56AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/renesas/rz-du: wrong VSP device link consumer breaks RZ/G3E
>   PM ordering
> - [Medium] drm/renesas/rz-du: overly permissive possible_clones on
>   RZ/G3E encoders
> - [Medium] drm/renesas/rz-du: UAF race between component unbind and
>   master shutdown
> --
> 
> commit 521f80b1542ea378055b641fef0e4c656b5f1a44
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU support
> 
> This commit adds RZ/G3E (R9A09G047) DU support using the component
> framework to expose both DU instances under a single DRM device, and
> extends the LVDS duty cycle configuration to cover LVDS1.
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > index 68f30aaf2f35a..6b3fb2833d031 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > @@ -79,6 +79,31 @@ static const struct rzg2l_du_device_info rzg2l_du_r9a08g046_info = {
> >  	.mode_clock_max = 87000,
> >  };
> >  
> > +static const struct rzg2l_du_device_info rzg2l_du_r9a09g047_info = {
> > +	.channels_mask = BIT(0),
> > +	.routes = {
> > +		[RZG2L_DU_OUTPUT_DSI0] = {
> > +			.possible_outputs = BIT(0),
> > +			.port = 0,
> > +		},
> > +		[RZG2L_DU_OUTPUT_DPAD0] = {
> > +			.possible_outputs = BIT(0),
> > +			.port = 1,
> > +		},
> > +		[RZG2L_DU_OUTPUT_LVDS0] = {
> > +			.possible_outputs = BIT(0),
> > +			.port = 2,
> > +		},
> > +		[RZG2L_DU_OUTPUT_LVDS1] = {
> > +			.possible_outputs = BIT(0),
> > +			.port = 3,
> > +		},
> > +	},
> > +	.features = RZG2L_DU_FEATURE_COMPONENT,
> > +	.mode_clock_min = 5400,
> > +	.mode_clock_max = 87000,
> > +};
> 
> [Severity: High]
> Does enabling RZG2L_DU_FEATURE_COMPONENT leave master DU0 unordered
> relative to VSP1 during suspend, resume, and shutdown?

Same comment on patch 11/13, I'll fix this in v12 by creating the vsp
device links from rcdu->ddev->dev instead of rcdu->dev.

-vsp->link = device_link_add(rcdu->dev, vsp->vsp, DL_FLAG_STATELESS);
+vsp->link = device_link_add(rcdu->ddev->dev, vsp->vsp, DL_FLAG_STATELESS);

> 
> rzg2l_du_drm_init() only sets drvdata on master DU0, so DU1's
> rzg2l_du_pm_suspend(), rzg2l_du_pm_resume(), and rzg2l_du_shutdown()
> callbacks pass NULL and return as no-ops while DU0 tears down and
> resumes both CRTC0/VSP0 and CRTC1/VSP1.  However, rzg2l_du_vsp_init()
> links the per-instance device rather than the master DRM device:
> 
> drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c:rzg2l_du_vsp_init() {
> 	...
> 	vsp->link = device_link_add(rcdu->dev, vsp->vsp, DL_FLAG_STATELESS);
> 	...
> }
> 
> Since the component framework does not create PM device links, DU0 is
> unordered relative to VSP1.  Because vsp1_pm_suspend() and
> vsp1_pm_resume() force-suspend and force-resume VSP1, DU0 can tear down
> CRTC1 against an already-suspended VSP1 or call vsp1_du_enable() before
> VSP1 resumes, breaking CRTC1 output on resume.  Linking rcdu->ddev->dev
> instead of rcdu->dev would order master DU0 against VSP1.
> 
> [Severity: Medium]
> Can unbinding component DU1 race with rzg2l_du_shutdown() on master DU0
> and cause a use-after-free of ddev?

Same comment on patch 11/13 please check my comments there.

> 
> device_shutdown() holds device_lock(parent) and device_lock(DU0), while
> a sysfs unbind of DU1 only takes device_lock(DU1) and component_mutex:
> 
> CPU0                              CPU1
> device_shutdown(DU0)              unbind_store(DU1)
>   device_lock(DU0)                  device_lock(DU1)
>   rzg2l_du_shutdown(DU0)            rzg2l_du_remove(DU1)
>     ddev = platform_get_drvdata()     component_del(DU1)
>                                         take_down_aggregate_device()
>                                           rzg2l_du_drm_fini(DU0, true)
>                                             component_unbind_all()
>                                             dev_set_drvdata(DU0, NULL)
>                                           devres_release_group(DU0)
>                                             drm_dev_put(ddev)
>     drm_atomic_helper_shutdown(ddev)  <-- use-after-free
> 
> Because rzg2l_du_shutdown() reads drvdata without taking a reference on
> ddev or synchronizing with component unbind, DU1's devres resources and
> ddev can be freed while drm_atomic_helper_shutdown() is still using
> them.
> 
> Separately, rzg2l_du_drm_init() calls drm_dev_register() before
> dev_set_drvdata(dev, ddev) (and without holding device_lock(DU0) when
> triggered from DU1's component_add()).

This is safe: rzg2l_du_drm_init() always runs from a DU probe, and
system suspend/shutdown wait for in-flight probes.

drivers/gpu/drm/sun4i/sun4i_drv.c is doin the same setting drvdata after
dmr_dev_register().

[1] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/sun4i/sun4i_drv.c#L118


> 
> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> > index e147db784785a..320b1634e15c7 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> > @@ -81,7 +81,8 @@ static void rzg2l_du_encoder_atomic_mode_set(struct drm_encoder *encoder,
> >  	 * - LVDS path has DUTY H/L=4/3, 4/7 duty cycle.
> >  	 * - DSI/RGB path has symmetric 50% duty cycle.
> >  	 */
> > -	if (renc->output == RZG2L_DU_OUTPUT_LVDS0)
> > +	if (renc->output == RZG2L_DU_OUTPUT_LVDS0 ||
> > +	    renc->output == RZG2L_DU_OUTPUT_LVDS1)
> >  		clk_set_duty_cycle(clk_parent, 4, 7);
> >  	else
> >  		clk_set_duty_cycle(clk_parent, 1, 2);
> 
> [Severity: Medium]
> Does rzg2l_du_modeset_init_finish() set possible_clones too broadly for
> RZ/G3E?
> 
> It sets encoder->possible_clones = (1 << num_encoders) - 1 for every
> encoder.  On RZ/G3E, LVDS0 (DU0) and DPAD0 (DU1) have disjoint
> possible_crtcs yet are advertised to userspace as mutually cloneable.
> 
> In addition, each DU shares a single dclk parent mux, so cloning LVDS0
> or LVDS1 with DSI0 or DPAD0 on the same CRTC passes
> drm_atomic_check_valid_clones(), and the second encoder's
> clk_set_duty_cycle() overwrites the clock mux parent needed by the
> first.


RZ/G3E LVDS ip is not supported yet.
This patch only extends the already existing logic to LVDS1.

Thanks, Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com?part=12
