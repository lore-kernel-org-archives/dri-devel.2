Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DE2606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ad3wdykM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8402410F64F;
	Tue, 29 Dec 2026 14:50:48 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010013.outbound.protection.outlook.com [52.101.229.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B26310E57B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:50:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y07Olzqt3miJFx6Fht3Ku0PhfTTIKRsySWc74IENOEkL3wiMa+weN/FQ27qMOQa0Q0em07gRpXNKT0xRz4vh4xhXKiHbMTC90tVBB8AblrRVkBeaL5YO3Z/k104kvJ/4+x2aJ5TY0BXLNutGMJcmRrNGxoNWQUBdpftmr8n3n3vBkfTj2GEyFuq9/QL8B5d60zKcH9hW0HFjmmH3qAXt3zwVsU+49a4KOuJAo6lvRO9g1pp6P7dZKklJz6e6l6vqFj0IN4k3CRNCGqWqjBa5cShaeVKPw1JphUY6F1zow8Zz41n8Smk3vMwLOCvrxt364enmd9Gqll9PUUhsByLhjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gFGNimwgt1MF1wQYhmE/FyOs9EqRDO2DmqZczRIGjCo=;
 b=vzsUG7f43DqaWHXneLei138FOE9stXjSGJzPbDJPzgil4pafu3tm0kmXrFslwRAU8yQPiH4XhdnF7o2Lw0+Ga4+oA8tvHkOlCf5Ne3Tkid0ndWwjALogjeGmyNiltdYYgjU8gMfF7FEpgqMtgQ4w3EVmzUz0uv3GQL/FfPeKzNkeeJTH2j5R0fkHSVdD9MTII58rKffexxOTlwmNshqu/A9CpcVdRpk/cVo6IOW56431g95esk0oFJlA8PnRCSpW4lsfU/+hi+MHUc+xMujLC5bR47qsOSj3C2aZDoA1jNO+zI3HrkRGm4vIY5h55yvfJbjU/9WUjgJXcgjFYucZGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gFGNimwgt1MF1wQYhmE/FyOs9EqRDO2DmqZczRIGjCo=;
 b=Ad3wdykMjUPEqJ9m5IJ1aJaWyAPS7HEyAw7Dj2s+Cy1feSvgHbwgHzUSMWd4dBtWpXJCcqv60zbSifl+n5J38NGmDy3u/AbF1ngwk+PF0J0n3PEPPOy7A5lkVH6PKqbChnUFKtCLfAJVAalsjrMrjjh7DZQdv9/zElmIHy3qaHs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16155.jpnprd01.prod.outlook.com
 (2603:1096:405:2e3::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 14:50:40 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 14:50:40 +0000
Date: Tue, 29 Dec 2026 15:50:31 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v12 08/13] drm: renesas: rz-du: Share the encoder of an
 output driven by several DUs
Message-ID: <azPIt8S6INCi5TQH@tom-desktop>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <f1df3d73975104d67650b8e052a9ec70c800e299.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-286067@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286067@kernel.org>
X-ClientProxiedBy: ZR0P278CA0087.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:22::20) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB16155:EE_
X-MS-Office365-Filtering-Correlation-Id: f2b2fa56-0798-48ac-5964-08df65bb1b67
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|52116014|376014|261223233116899003|18002099003|22082099003|38350700014|10067099003|261022105027099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: j/3h0wWZrQ6/Mlo+9aUbBKvay3yyNuRFlm/XA2KJyYd3TTTp7yKK8q5lSQdvBUjTdTJ2ji6KD4nySkvRBtpMpwFhxmsKm9bhg2HcAxQVWNmKe8GY5Oe87T5YhGYXevulYBeaFM0fAJ7W4oydVqboE4vN74qRFLvJDBGmvmHX0y7YCL5GDfUI63H6/vsF/ta6BrbEy0caheoqIKG3QWnv49DAVIQ1qT0wjB5L/k6DjciGRE5meADNkhbtOHbWdj4YYGs5Wk2BTMOXOmJkM343VT9jEzU2fAsbCnnMFD4D3E0T1kqkBiBs3Il/HeSL3PWv3ml6Vi58VbS75Fw9QYxAI51LUUYqaRi34MDhdPUOlwQ34zOECDXCgrmc0QClperPI5+JwB3nwXAoZe5MlsoJ3cBjL5+QG9UMqgP0b02RMGbvoBtDgkNFKQPsDEWCuHrFORso4/fWBmuKB4JD8zKt2xYfGhZ2g0mHJQmyMnVgwreHmkWetO+kRnLvn9GIxqPins/FZL3iT5OIvV7gGmYKmcYCnw3T5X41gewhdV+fLErc9rNGhwoG6zY6QYnR2/xQi18zWpBGjvo49Dty9P1vE3p2xxQvT9oBtNsIR6pGWZqLuuU7eZ+ezS5lbkuXTxXWxIgTj1beU8SUNjPsXnOyW4gCI7ldwGgZ8Pxupo0x86Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(261223233116899003)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?7auiQgMn5vC4f8ZkcdbgE86cW5LTt/0ffLxXTqI+JiGpEnbjMSxBRyGgc+?=
 =?iso-8859-1?Q?xYnKm3X48fWotkYGLo2AiIyfxyaOwbqpB71E4ptd3mQM81yRq6/18DPDhS?=
 =?iso-8859-1?Q?TUfnGTbvhxgF7mJwsYEPzPrA52pC2y3aUsPxgqQ4HvcmWkDHtcvA7b6+P8?=
 =?iso-8859-1?Q?85Lac/8seVQ/ewJl/tBST4s0K0p7pfg6V7EpKDelU3ANldVKHa2U856yTh?=
 =?iso-8859-1?Q?oaJ7mJDWVUwR+NLw56fsJLtB7MFhYSRRx7mhSvyzoJUqAAMm2AcrK6CTwR?=
 =?iso-8859-1?Q?F8b3283U+7BYvtZcwJ+mirZ9wpmeqjOj/Vhri1/PpXHLTzeim3olZAP9Be?=
 =?iso-8859-1?Q?e+zqZV75WtuY1HDr/jDqkfs/aojP/V4NljcWZ9GuFJkBrO5a5eDpdZfMlH?=
 =?iso-8859-1?Q?8xDnclPpDlPGGYm4RY+5gaGcdv3KI4EcrgNcU/qwXCbShpiKaFCqBrfaLL?=
 =?iso-8859-1?Q?kxmhYoVQI6ewzQ2KEVQq07TWno5UiJlnNQoEW1hQ35k/XCTSNrxkYdv3Rg?=
 =?iso-8859-1?Q?szEP5PyhwDlusRqnzg2Cked1uE/XgaypnzaTXr8Gg6YxZv81M5LTa2SvE+?=
 =?iso-8859-1?Q?N6E+JAahHzA0uApIGaADuT80J+i5uX3RksoHT7XwTP2O+4U4CBpb94ILZ2?=
 =?iso-8859-1?Q?De0+BqSyXKuIdWCMePlPi9Ec1PcnHcXOzkpMKL1ZW2L6kn0p321cEqzP4B?=
 =?iso-8859-1?Q?W1HTm4kjxiLHEdXSPnW4/WVKDKokYYw7yu6AckfGIhj0pzbfvM3bZzggq7?=
 =?iso-8859-1?Q?3AvhJbG5p8fW17x3IwHsunRTClz/4ba5WIN6eytePC/slO6zMB5Diqhiu4?=
 =?iso-8859-1?Q?EDH4Y6Cv3hDa9uP5paCFdHYwtGFHbXQMY3xXWwlPl47lPLEyrcyvt9w476?=
 =?iso-8859-1?Q?0UAOkqOwOCmdaE4Xlq4Y7lSBd8Cihln0wt/pS0XPZcOLeYzkbgJPKjGkzw?=
 =?iso-8859-1?Q?2bMKWWS54gpI/YFZf6aDPhsgl95m3RPw0jzYdhr5C7ivucYK9jbs1o6Mxy?=
 =?iso-8859-1?Q?a5BUj0PBLUR278/t5KCqkP8bVfJmCeqiB9PCj60VJYvlbpxiY+xvK0CQbi?=
 =?iso-8859-1?Q?G1yKCC5wiQ9Dp5U/tCjjrTzqcQisOSprY+9kBMMm9kiJ01C8toK4DaQh57?=
 =?iso-8859-1?Q?o0cxGw6moZwB5rbij168M4NHJPKYF6/2I+QICMX8zzgsFyNsTBrNGYR+Q8?=
 =?iso-8859-1?Q?r5JuEzj7NYMemlh+UT4fKnL7Q40Mug7BAzFPdU2ZgiJjKX1VMWt/YaDkDU?=
 =?iso-8859-1?Q?0kMIyEo8Z4I4UvcOoCjC3hqariIA8CgACD8VBUTYLeY2lR0vmPrKitA10v?=
 =?iso-8859-1?Q?60fYJT0pVtzV8W1yVaxHKCVXRgyCKfCqobWKgUWWed2GkaGPT8gQ63NXsu?=
 =?iso-8859-1?Q?EzmvB/7V39ZUYZjiu9M/tO2ntXi72tW1kzAsz6XFsE4tC7RfkC79pF8KaL?=
 =?iso-8859-1?Q?UhJsi7dZvn7Tb92TyrMFRBclNiq2QW9IpEhI/WqK2bVgHLiaN61hC9JCL7?=
 =?iso-8859-1?Q?wuKgZec/hIwCElnqMg3RANlglNTGy03HUGSuTCjyjvu34V9mcu8ZSVkSeP?=
 =?iso-8859-1?Q?4M3oJ04eYGC7l58tXm6WOSloGUbruTAuhNa4Rhd0btWKSA44bZKC2o78OE?=
 =?iso-8859-1?Q?awggVPm7Ocqy9Gccv+zc4JyRSOFcj3T8L+i+iGw+WmlVko7UZ79cXVVdPf?=
 =?iso-8859-1?Q?tfTvZyS1O6mEdudtnvqCljY3Z5DwvrfVzYL8CkgK5dijw/g1hDDyGdYaSn?=
 =?iso-8859-1?Q?cPBQ6Taa0y3GFH7YMXudsROECb78rF8oiJwvfqS/G++0c0Itxf4XuG313x?=
 =?iso-8859-1?Q?I8oVYKmNkiJ6jG3iuBsmPKbVQLT0ucM7ilGICmozhMm7cNmedEfg?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2b2fa56-0798-48ac-5964-08df65bb1b67
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:50:40.5519 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U8tkfRI5L1BrpnjMY1OcvtDjElREGiYenPpdLJCVdVQ0OPovryF1Gr1KH3K53/O8iAYbgneHUiwDFJhWHl2aHOPt7EP7ThT4Gt3qgiirUwMhEfxgxB5t2xbbgSBYIGTC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16155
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

On Wed, Dec 23, 2026 at 12:13:57PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/rz-du: rzg2l_du_encoder_init() reuses failed
>   connector-less encoder
> - [Medium] drm: rz-du: rzg2l_du_modeset_init_finish() sets all encoders
>   as clones
> --
> 
> commit f8183afb53595014a6b649848a2b91458619fc87
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Share the encoder of an output driven by several DUs
> 
> This commit allows multiple DU instances sharing a DRM device to reuse an
> encoder when they connect to the same drm_bridge, by ORing each DU's CRTC
> mask into encoder->possible_crtcs in rzg2l_du_encoder_init() and
> rzg2l_du_modeset_init_finish().
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> > index 9bbeea9403d2f..e147db784785a 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> > @@ -129,6 +129,20 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *rcdu,
> >  			return -EPROBE_DEFER;
> >  	}
> >  
> > +	/*
> > +	 * A bridge can only be attached to one encoder. If another DU instance
> > +	 * has already attached it, add this instance's CRTC to that encoder and
> > +	 * reuse its connector. bridge->dev and bridge->encoder are set by
> > +	 * drm_bridge_attach() and stay valid until the DRM device is released.
> > +	 */
> > +	if (bridge->dev == rcdu->ddev && bridge->encoder) {
> > +		const struct rzg2l_du_output_routing *route =
> > +			&rcdu->info->routes[output];
> > +
> > +		bridge->encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
> > +		return 0;
> > +	}
> 
> [Severity: Medium]
> Can this reuse an encoder that failed connector creation on an earlier DU?
> 
> If drm_bridge_connector_init() fails after drm_bridge_attach() succeeds on
> the first DU, rzg2l_du_encoder_init() returns the error without detaching
> the bridge, leaving bridge->dev and bridge->encoder populated with no
> connector attached.
> 
> Because rzg2l_du_encoders_init() skips non-EPROBE_DEFER errors, a second DU
> sharing that bridge hits this check, extends possible_crtcs on the
> connector-less encoder, and returns 0.  When that bridge is the second DU's
> only output, rzg2l_du_modeset_init_du() succeeds instead of returning -EINVAL.

Same.
Already discussed in v11 [1].

> 
> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > index ab99c17edf58c..ec2b7eb6d3c07 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > @@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
> >  		const struct rzg2l_du_output_routing *route =
> >  			&rcdu->info->routes[renc->output];
> >  
> > -		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
> > +		encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
> >  		encoder->possible_clones = (1 << num_encoders) - 1;
> 
> [Severity: Medium]
> Should possible_clones still mark every encoder as a clone once multiple
> DUs share a DRM device?
> 
> On a multi-DU SoC such as RZ/G3E, exclusive outputs on different DUs have
> disjoint possible_crtcs (LVDS0 on CRTC 0 and DPAD0 on CRTC 1) and cannot
> clone a CRTC together.  Setting possible_clones to (1 << num_encoders) - 1
> advertises those impossible pairings via DRM_IOCTL_MODE_GETENCODER.
> 
> Populating possible_crtcs for all encoders first and setting clone bits
> only for encoders that share at least one CRTC would keep the UAPI
> accurate.

Same [1].

[1] https://lore.kernel.org/all/ayVhT5dlW8V9F-aO@tom-desktop/

Kind regards,
Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com?part=8
