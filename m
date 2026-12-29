Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03670606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=qlmLIiRw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DF3510F691;
	Tue, 29 Dec 2026 14:55:45 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010038.outbound.protection.outlook.com [52.101.228.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2539910F69E
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:55:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=asFKnkyrSmiZxki7DZj33HiWcQK+7ZLLr7k4GhBFaG7mJ14ksOT0KXaBMK9z61S5jNiSVynXsKtNF4YgLiZnFp2Wk0wSH/T22iFQrZ5WzjZCYP/ObF2qu3uaBpnqGONsmlZkD9GlZzq0pFpoI+27PaS82u+DOScibPaptAgHr70MGfdwgQ/J7DD/Zwf5R6HOciOi9Xc7JR8H9zo5E7t5CG7Hs67uWqyw3HQRT/gpCeUIvb5XEZRDyeaYPvs/SxKdqZ2ZdcqmQ0q8B96DLKre3+50wQqp4MkBEC9+SyB2E6s2vhvYogrBNZqnubl3HuaoiXrF+Ky4FqAuiE/qceO9vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NBX5FVh32W03A32nEsqdGAc7822adSZ1revpevxjOzY=;
 b=X7hXaz2cKv10ip2FUKK/FWakrNTBGs4onnASV+AKlZrRkJkVruTPtPeQoOjDbR2VNlHD0FEte1SU73SpDMOPykETHW3FBMF1qWjixacxi2B40tdjlZtk9nflIO5dJFn1N1YP7Z7O0vCxo21uH9O9no8poUpKgRZp8BJV2crx9KhU9pb2JPkhxCqel5PGPV4+u3bgI2ncQ96CGR+j+g5J5KDp0cfO8EcJjyTEfR7VdUySvA9MH83CqOXA7Ees4cH+zn8hxinbySlFi2+791blzpaNjR4aFv9wzO9fMpCIjF5Es8BCEiLFM1UOpoFzHVq33AV4k35XwJEV77GrQyW+Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NBX5FVh32W03A32nEsqdGAc7822adSZ1revpevxjOzY=;
 b=qlmLIiRwJOCCC8+2FJl7LJt7W3mt4wXkSu8N2+VqKbnPv9KOUCzzUZXrq0B7hmkkuu5I/jCReH2cz3JVqr+IBE84vZVhlkDhNQEcAQokOeDt6tWHdE8BV8E4mBo71DrVhtqAzVypJjToNeIk5ir+rhsG9srwNa7ulFDEK/ulN1E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS7PR01MB18577.jpnprd01.prod.outlook.com
 (2603:1096:604:4bd::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 14:55:35 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 14:55:35 +0000
Date: Tue, 29 Dec 2026 15:55:19 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v12 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU
 support
Message-ID: <azPJ13S4nuImZWdA@tom-desktop>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <1e50569492fea8ad46b81952219329549e2355c8.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-286071@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286071@kernel.org>
X-ClientProxiedBy: ZR0P278CA0208.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:6a::20) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS7PR01MB18577:EE_
X-MS-Office365-Filtering-Correlation-Id: acba5572-39b4-41b5-a478-08df65bbcadc
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|52116014|376014|1800799024|5023799004|11063799006|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|261021123027099003|261021121427099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261028144727099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: mrfrK67/UTPA8f37UHWAjG3LAvuqIiCmTb1HWWAK106dRIRiGW16vI99a/tRl6Y8zDdnvQHhmXw8fZHQTIleSdVjF3os17j9zUcqTxGRYX2RB9Yaj1T9FUi2Zw35vILV/cj0rjOtq1ZDCOXNwGwMiSNyC9+uPwaA7x+2trXmxPGy6YqD08Zr4YmB7bdHlICm7sTd6b/jsZzXB6IS6pAJmTuPKGLt/sVBnKogvPl8f/dY7P9ND5n0fG82m184w1oNHojjyfVhrFLxKtt/4DjKxTpClkRYfjZRTrZizol+IajaeZ+GnYKk+KIE5JAX4IM2qBFljZaifaxTAVrfF9+ItPdaoD1YKuen0yie/0tXF+0+YI5hXw4JSVYEPb9qEee2svFDum04hACSUGA++DcCX1912TEtqkvViiaXdcZrOuO6lGPeyUM1z4quwmEd/Q/mKHx6K5aZeX8baKLRRPiCzw3cAxHc+MhtC7DFK4esEhSLB4VQNOA8nrNCF1SKGMesiNaaFvjQ3ac2UZO5qwCoVxTZyEUrH9CER6ZwN3rMlUtwOC9UfNP0bXWJiSOfSogH0mrYX+Xukcg2/2EI09QyP0DwG9db6Hmhku0xcy6/5zW+9ffJBifbCtWQAatMMoKrDMsnVUBrsDXCaBCMLV+s9fmV0JtB2Q3K3W0D/YgtPdw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(52116014)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?5lhqPNQy4F5yYLfafSbOHj1wafAXvd61Nmow6qHw7vNO9NlJZx5ecbmMxH?=
 =?iso-8859-1?Q?k1p4z0oOLFCGKPVEfDcBuWNjqpMKO/GexWQRciGfOwRZzpsGjaeaAgN96m?=
 =?iso-8859-1?Q?fwL1jf4o1JPnaGvifxp3kCY5ABCzJyMWwYcuNiPAdAybxScUdQS4n0pxZE?=
 =?iso-8859-1?Q?xjX6FFgsyVvO3KcGHkBkKUmaj6EGw+PWviSTv1LQdyUxgs3j4Pl73U9Y1+?=
 =?iso-8859-1?Q?NC0L14ABcjfddeiqr5OUieYBNWIg+8UH8daqJsRZ+P/WX7UD2cbbF4Z37J?=
 =?iso-8859-1?Q?yF0kVmLZG4vxn8A9Dz5o+oWiIaIXlVPe4osnD6qlbupq/FgzbHTCkl2Qa7?=
 =?iso-8859-1?Q?TjqVBchk6tMhFkiBiXSFz/jHabARiym8NIrS2x7rrY3tp3zgPj+SPsoNnZ?=
 =?iso-8859-1?Q?mxPuc6dd+WosCd6suWyAjA4qopxImdRjYSWzDiix1YuqdrLW/Dhp4FrKq5?=
 =?iso-8859-1?Q?6fevIuMt97IJl57SycU6a+Qw6cOIXwXD7+wjCCjBOkg7f1iW7OTtttmAS6?=
 =?iso-8859-1?Q?64dUSqhE82ok3KGFtwAGEosMg5YbVDYaywhUpPPpUmMK0aQz2TeHTNgKph?=
 =?iso-8859-1?Q?ZWpIuitNVMEAIryZTkrSTcAHx+KPXTTMAGyTkH70p6CSPpNFzi6Y4WtgIP?=
 =?iso-8859-1?Q?YJP67dwDbkXIM/gbgh9+dEPjVFe3AFCWgqttkyHjEw/3iw6EA97L+qFB21?=
 =?iso-8859-1?Q?ZTYGEZ5P7EWE/5Bz4BhoS6Hp19FdoWsbrUqWXzdfLP5Fu8yAeeefqCH4Zv?=
 =?iso-8859-1?Q?PyMnhtzQUwIjhoswWIZT75636Okh1rItYPNWjIsJP9dn46hIPQf3/dN7Qk?=
 =?iso-8859-1?Q?QEwWIw2pXvyK1CwBLvDrCfofKagNv5/eBw8YkhBdUe+mFJCbJ/SGYrCF9y?=
 =?iso-8859-1?Q?EPRNvAzVVHGatVycPi3XHCR0cEpOO/YxzbnoMrsuixMMc5UgMpFydt1kQ5?=
 =?iso-8859-1?Q?IwmqHvY7Z50jxqw1z0nfHyk0PMYk7mS+lLIBjoagH8nM9HO+R9nfgS7nax?=
 =?iso-8859-1?Q?SLXrAr2uS1XfdSs0huZI0oPoXBJDr8+GZcQZWNmYg+bHDHV6dLJSA3kWo5?=
 =?iso-8859-1?Q?M1AWQVv4UGN+h63hJfbM63nNuYrDAEsxdXG+hsK5DRjBIoj4xXvvIZsijy?=
 =?iso-8859-1?Q?6fIT+vudCFUHmJ/UvXY2X6zFOLncqcdxTlowFeOam0UQW7jkaztDaagUv1?=
 =?iso-8859-1?Q?DHEzQzersIYdSmeC3yDFGW5dqLqrBjkdhC7q9lZE2gyU/Mctwf8lQAqect?=
 =?iso-8859-1?Q?6NzwWPjzxWyqqqIAGiwot/G00kLd98Ew2dNnqBe5d1wDF/eea4BCCnsRpq?=
 =?iso-8859-1?Q?f3Lp0lhZywMyHFGqXnEVo12S4Wby0jSyOxhLNtNxMUNo6wCMtsH80ptPRD?=
 =?iso-8859-1?Q?On8FI1t344rhRXsQIxYOAWv3ROSx9t/jyPSCCCC/0bS1rUGbgK+9p8g9cx?=
 =?iso-8859-1?Q?EhF4k3y53v2GsLNulsD7ezAe1+AI5f0Ae7kbQEoj9ChhUplonbQOSkfie3?=
 =?iso-8859-1?Q?YdR2BeX5L4IbPYcaWiM1rp3/DJ0m2UbguCaDdFnEW0cFI73qgvev0be9WG?=
 =?iso-8859-1?Q?Ebb+1Z94dtHOlSm3pcon/tz3xswun/bmHS1ykL67c+iTJPQEid1wTvqYd0?=
 =?iso-8859-1?Q?8OWNUDkh9UjCVcMEPscjThxmmcvts0UiYHOz6SLCMxNcX6ycXhzZZVxNDV?=
 =?iso-8859-1?Q?U0xbrbbhtDryFrpHIWehZUOuMZVd3b/U2a6zSHJkrOin5kEQQ8JFTlCa6D?=
 =?iso-8859-1?Q?dEvZbf6pyMqR6vf7bL2JMw4qvWDTEM/z3vLH/S7O67kdGO9MHt1TkNuOXh?=
 =?iso-8859-1?Q?lfwn3Kyqgkan1qZkmdZeHDjhU7bHu74NI5Gf+Fr4ZP8PowfwZEMP?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acba5572-39b4-41b5-a478-08df65bbcadc
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:55:34.9411 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LqTyb0EDT2PRZ9ibFjg8+H1ITZH3/g5tgAwcvTlgBFXHRX8TKIzdSig6W3gbGFCHy6MhZxNrwf6vwSv4ibzMuyAO+jiyjSAdNgOTItv3ciukZxkm0gjnYNryDXFExhz5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB18577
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


On Wed, Dec 23, 2026 at 12:17:25PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/renesas/rz-du: overly permissive possible_clones on
>   RZ/G3E encoders
> - [Medium] drm/renesas/rz-du: UAF race between component DU1 unbind and
>   DU0 shutdown
> --
> 
> commit 476e01995dc227bcab8928910e6dd9e8a4af9254
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU support
> 
> This commit adds RZ/G3E (R9A09G047) Display Unit device info using
> RZG2L_DU_FEATURE_COMPONENT to expose both DU instances through one DRM
> device, adds the LVDS1 output, and requests the 4/7 LVDS duty cycle for
> LVDS1 in rzg2l_du_encoder_atomic_mode_set().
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
> [Severity: Medium]
> Can enabling RZG2L_DU_FEATURE_COMPONENT cause a use-after-free of ddev and
> DU1's devres resources if DU1 is unbound via sysfs while DU0 is shutting
> down?
> 
> device_shutdown() holds device_lock(parent) and device_lock(DU0), while
> sysfs unbind of platform device DU1 holds only device_lock(DU1) and
> component_mutex.  rzg2l_du_shutdown() reads platform_get_drvdata(pdev)
> without taking a reference on ddev or synchronizing with rzg2l_du_drm_fini():
> 
> CPU0                                CPU1
> device_shutdown()
>   device_lock(parent)
>   device_lock(DU0)
>   rzg2l_du_shutdown(DU0)
>     ddev = platform_get_drvdata()
>                                     device_lock(DU1)
>                                     rzg2l_du_remove(DU1)
>                                       component_del(DU1, ...)
>                                         take_down_aggregate_device()
>                                           rzg2l_du_drm_fini(DU0, true)
>                                             component_unbind_all(...)
>                                               devres_release_group(DU1, ...)
>                                             dev_set_drvdata(DU0, NULL)
>                                           devres_release_group(DU0, adev)
>                                             drm_dev_put(ddev)
>     drm_atomic_helper_shutdown(ddev)  <-- use-after-free
> 
> When no DRM file descriptor is open, devres_release_group(DU0, adev) runs
> devm_drm_dev_init_release() and frees ddev, while component_unbind_all()
> unmaps DU1's MMIO and releases its clocks and reset control before CPU0
> runs drm_atomic_helper_shutdown(ddev).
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
> Does rzg2l_du_modeset_init_finish() leave encoder->possible_clones too
> permissive for RZ/G3E?
> 
> drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c:rzg2l_du_modeset_init_finish() {
> 	...
> 	list_for_each_entry(encoder, &dev->mode_config.encoder_list, head) {
> 		...
> 		encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
> 		encoder->possible_clones = (1 << num_encoders) - 1;
> 	}
> 
> Because all bits are set in possible_clones, drm_atomic_check_valid_clones()
> accepts a cloned atomic modeset combining LVDS0 or LVDS1 with DSI0 or DPAD0
> on one CRTC.  Each RZ/G3E DU has a single video clock parent mux whose
> parent rzv2h_cpg_plldsi_smux_set_duty_cycle() switches based on the duty
> cycle, so the second encoder's atomic_mode_set() overwrites the clock mux
> parent needed by the first.
> 
> In addition, on RZ/G3E DU0 drives DSI0, LVDS0, and LVDS1 while DU1 drives
> DSI0, DPAD0, and LVDS1, so LVDS0 and DPAD0 have disjoint possible_crtcs yet
> are advertised to userspace as mutually cloneable.
> 
> Should rzg2l_du_modeset_init_finish() restrict possible_clones to encoders
> that share a CRTC and a compatible clock mux configuration?

Both comments were already discussed in v11, please see [1] and [2].

[1] https://lore.kernel.org/all/ayWDKUIMb4mTE_GS@tom-desktop/
[2] https://lore.kernel.org/all/ayV72A5RisPGVxFF@tom-desktop/

Thanks, Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com?part=12
