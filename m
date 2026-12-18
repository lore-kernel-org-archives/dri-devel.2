Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D1D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fWKYqi5V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8373113894;
	Fri, 18 Dec 2026 16:38:59 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011052.outbound.protection.outlook.com [40.107.74.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84C37113894
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:38:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=osSOi9OH422A5ZI0umTh+T73uKz3NEm1kWP2SQU0oJiMaOtFT7oQA02nn+sYoLZP7qLjKUu24FPiZKRq1sQTLCGY/D5Cb/Jr22xWlQrxQVuToyo49mw6ENlOy9NDT2OjEKgV3doapNEfZRRnLgf5q92HAvDnZbIKOS+XgRJp9k0GgvMtTz/nF+28dP33RNIT3C20LzCvWL+58m6iDsOWiIS62UKvx6fHiRR2Gu7l9YCFZcSgeXTelD3Oyxkic/7ZbxvqvNWDISi0jabvcxoAuSGiBmLS2jMW8GIVTHXuCVqO1KSKLfCo2v+ghKb13zYpNjUI+Cm1P2A7ro70Z45aTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M12kTrWm7IbD5y0Wjnoa0PNlZxpfY8D0mn1iclo/how=;
 b=iKO+m4rE4iPx0dyQ2bzLcFouCytSlykN7Orc9GqLbXcjyzwNmmJtTJ2OxpqJ4J4Ui5de3bRtRLZu9BMubpcQpuCKKjCxepc9ayFHoQc45qdBCxGT3+CiZgurI0h6yqdyU/immxYgX1rw4UHdJlTuj+vzhYoHe46P+dCMVEOgfru8c9TyqjTHPQNImnrw6zojOy/wzqJnBvD9hWyPyxFfwP76n7s4aKsMgKdgMa9Bzcd8BaMo+gXmz4pRLP+EnN8XBz5YiDeEK3uVK6PqNJypBtEniY6G96rqZWwikNwFQxJYKBB6NVKvBB9S9IQ05Wwjh6W0gwcSXJHncCBVjhF+7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M12kTrWm7IbD5y0Wjnoa0PNlZxpfY8D0mn1iclo/how=;
 b=fWKYqi5Vd/two0LoAYuuyPao5Sqo3ZFIunz8Td0L545Fteh7uivakQAEaNkA4QQ4g8R8M8bIuPwx0AAg7cefbIrhYsqCrO15TZzoj/SEiBP94Uk8HOZjwTrLupv5zpcD7EEy4TFXO1QlvPSUxEHnVr83yFG+8ZCuPCbQQYYrDNM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYCPR01MB11070.jpnprd01.prod.outlook.com
 (2603:1096:400:3a7::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 16:38:48 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 16:38:48 +0000
Date: Fri, 18 Dec 2026 17:38:31 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v11 08/13] drm: renesas: rz-du: Share the encoder of an
 output driven by several DUs
Message-ID: <ayVhT5dlW8V9F-aO@tom-desktop>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <aea4e0a9e4672c7f123b3cf5c3b41fcff2333545.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-277505@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-277505@kernel.org>
X-ClientProxiedBy: ZR2P278CA0028.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:46::8) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYCPR01MB11070:EE_
X-MS-Office365-Filtering-Correlation-Id: ce103c54-44a9-4e9e-8d17-08df5d256410
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|52116014|56012099006|5023799004|11063799006|4143699003|6133799003|3023799007|261009223027099003|18002099003|22082099003|260925022911599003|260925021911599003|261022075727099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|38350700014|260925021311599003|10067099003;
X-Microsoft-Antispam-Message-Info: KCdlKBNMFFm+WbkD0dJV5hPzQ0m5V70DrexJWrTILR4jVjSpXsm4Wtqte2ZBvDrpzCmHvDJAD6Q803x8k4mEiTXcWpC4DrhpHo16T26EEcfx3ndjAYgpQCfJnEHUyEmIIBLv81/LH9M0OTHnxtDmDmlXbdMeXXOVy/G7+6zGpLfJeocF99yK3B6fkcdh80lHkkj9R3t34ZY+TSwYVDA5xbnoL8zsTyYh6bTu5cYwtvXZGvvWl1BvI9cg/2BmjDfjMaTgynlzoY0/f6SZx33MbaDDfNGf+0WiRgn6H68wg6B0x/5sHRkMzIQ07gFTMinsR8y6oYe7V4yMqKgHAbYXQfHXv+jv4TLWiwmBUQ9H2JYA5Evjt/amxdl1SLcbQcHBrZ+T3It7j8aqY8aQSOl5h0tI/xfQgZofjV4vtc/SC6t439EkF44VvX2oNvdQ8FW0DzrdSqDOxgVh8W1/ge07rJ52eIgoDqLlmTWzCMZoIc0zibfB/HLlBNXbIygCqifdpn61KNAlZ+CMGr0eX6s7XKqcHxU0EOS8x18Q1dTpWNLHw+s2bZ2xkWJcoZ2hVCCsIuF+O4gH09ZJ07zLuQNK7CzPxJ7ievyowJgDln1namjE3nc2TGkPMttSexBJ/1uHNGSdt4swOYMRrtqX260qGKHEZblSyKP0xEh4lzOMaQ4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(56012099006)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(261022075727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(38350700014)(260925021311599003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?DX1Fk+3cHPtQO5k6tG6c3cnWdGzLLjGY7++WiqtG3bcS1VTJqE+qMdaXrS?=
 =?iso-8859-1?Q?PnXqG8CTJDtdhcIAX16pLfbFUaNqOgS4SSRoSFK6108CdpDrXsOLw6NW9Q?=
 =?iso-8859-1?Q?4I4OelGKC/SYu7eSDDMvES3lUmCAA24/QOwY2Kn1bsuV84CClo1vfHLB9/?=
 =?iso-8859-1?Q?AE1sBRxr7m0fpNuCZ3Rz0Q6IeSw06ZIAJJf5ghJbrqB1+jTLwBJyluXC56?=
 =?iso-8859-1?Q?/Ugx/qC+BuKriZf+Dy2ULMgLWSmBLm9jjK6GlyZ+exu1X2YWM8yUcuC4tR?=
 =?iso-8859-1?Q?PMcAH71ZyY/BASWQhOhLa8mjP+pryzY9or/Xo42HQDzY1fEKI4jPHUqVNn?=
 =?iso-8859-1?Q?wupCdCeDU+cJWI2IVumsaYiY+2Lspy7J0cKkykEhT3jRkOXRijq1RbZL1a?=
 =?iso-8859-1?Q?JFuHXPt40J2srp4vWu6oqjzcQIecdp/bvHpvPjZuBRrYWs8SLS/VmIJHWH?=
 =?iso-8859-1?Q?oe3XdGJIPMweIwcyl0n4cJ7yaRsEcB1yp75oZP4vwfEMVkX1Hl6j9UeBAT?=
 =?iso-8859-1?Q?SLtvIvKS16ycdxVQtR3siUR4dLLwRRKeEtCPxkEL7AVN2YmEYTiGqmtzdd?=
 =?iso-8859-1?Q?7IaRdPXoqBCj501+LptVHzYqdAWXnuHwm1uVkbuYTdfJ/fXl1/vG5hKWdR?=
 =?iso-8859-1?Q?ASP/uQCxofwL1stRdfsf6JsaUpAib8ZCEwm/qth9e9gRBQGJy5UI88SZ9V?=
 =?iso-8859-1?Q?Xf2/56Dd/NimIkorZx9hd0jESppiCb2aVod0Q20tTZJ0GweMfCpmF7kruZ?=
 =?iso-8859-1?Q?tVS9TEcpR/D2chyFibr9AxAkcfFYzCCWggJD0EggV4bqBYUO7OvaecA9uV?=
 =?iso-8859-1?Q?6FZuggEfGSdVjNBpg/Z/4iaEPR9b8kNg3DTXRSWhMdWJekfHnmzl1ICouF?=
 =?iso-8859-1?Q?PiB++UbCPSP1i2ApFVMp6xcp4elLXQ++iWEV0bJhkeDWn5OlU+9iKzLEnO?=
 =?iso-8859-1?Q?vAFbCX6ZqJ9wYRWjVMDeY6LfR6xwLwYhT9pQYGOMGH11E0JkezBWWGILZ9?=
 =?iso-8859-1?Q?z1IvZ7CHV1kSGuYgdDfmZ+wGZZ9TdJCIanDIFFAOmDl3rIs8dkxzZjswd3?=
 =?iso-8859-1?Q?ooNm7lvohVNDACO2XrFaK4M0k/NZ/0wtdOgEtrBANOh1Dn0+JhJtp5/2uD?=
 =?iso-8859-1?Q?DzGCDbhm6OIWQjm2bbBhtb1Bvxt3tZIC7wloFzg0Vy1W3dFFsTyFOr5GqW?=
 =?iso-8859-1?Q?o7F5+XsWWEGkCUEba7uh7Hg8yg6HPL7lsw6Tb1LFNk+Ykvg72R9kqwyfc9?=
 =?iso-8859-1?Q?Owc17pi2uRGSkt9qt1Bi3mH3HSbOKx54iNOc8BNsRYoiqjoAkEgpmDSoFI?=
 =?iso-8859-1?Q?eNNdiIqq5sGXN3e14Cd++MGo3MQU6CPw7xWzitwutBxe09scUEI2q18pcj?=
 =?iso-8859-1?Q?AAolOWqDC+QEsJMs9z+jMVvMA1512/RH9wnjFclsGmlEOxoEu/C1o1l7nl?=
 =?iso-8859-1?Q?w4xCqOe3riYHPIG/a5vUUwDZ096MI26XOW0+/qxh+8voQ0IVX6O1P+ZDOw?=
 =?iso-8859-1?Q?gpXenR+0kk1xlLe14645WOD4jztFEdqwdKtYxjvjFtlWv75fBJqhPtin4G?=
 =?iso-8859-1?Q?33qf9hF4uSZhrawphOCp1RJL7RJDs7tePhhXQuLF/WaxVcp51tX+fK6JD2?=
 =?iso-8859-1?Q?BZlahQbrS+liEHZYhvwvbppzHax1I2Fe1tNnT2QMbCwrDqPNh3ppS/JIj7?=
 =?iso-8859-1?Q?CCBWoYiDrdIevwchCiy6ZZw3372zOZ3Ov1tliMIrESkq7SluBF8EX1u/4H?=
 =?iso-8859-1?Q?BU4LHmx8OC+4yQaGR/4H8x5nWTJkxGwfnUwuhE5J1+3szY3GJoZ1qwIQXv?=
 =?iso-8859-1?Q?Yc4Sc18FIdr71d0gUVP8YkQyZwPUn/AE2J3Mdnkl435lyieOqdBj?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce103c54-44a9-4e9e-8d17-08df5d256410
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:38:48.6542 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xT3dP0RtPZ/xqrl44b5SICCYPL0o5Wgo1RSz8/XhY3Q6d+okxEffQu/uUqIJCn1hKv5mcqwXxpNoYpAn4rlult+LIDSfA7vyC9QI9BKz30+ZOyoUKBJuxTA3vkP0crGY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11070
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

On Fri, Dec 18, 2026 at 11:49:02AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/rz-du: rzg2l_du_encoder_init() reuses failed
>   connector-less encoder
> - [Medium] drm: rz-du: rzg2l_du_modeset_init_finish() sets all encoders
>   as clones
> --
> 
> commit bae6f9f0ee84db09c02985f4d6d722232c3ff7d6
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Share the encoder of an output driven by several DUs
> 
> This commit allows multiple DU instances sharing a DRM device to share an
> encoder when they connect to the same drm_bridge, adding the second
> instance's CRTC to possible_crtcs instead of trying to attach the bridge
> again.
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
> Can this reuse an encoder whose connector creation failed on the first DU
> instance?

This is the same pre-existing orphaned encoder discussed on patch 01/13,
not introduced by this patch. The failure is still reported by the
dev_err() in rzg2l_du_encoder_init().

> 
> If drm_bridge_connector_init() fails after drm_bridge_attach() succeeds on
> the first DU, bridge->dev and bridge->encoder remain set and
> rzg2l_du_encoders_init() skips non-EPROBE_DEFER errors.
> 
> The second DU then matches this check, extends possible_crtcs on the
> connector-less encoder, and returns 0.  That increments num_encoders and
> can let rzg2l_du_modeset_init_du() succeed instead of failing with -EINVAL
> when the shared output is the second DU's only enabled output.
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
> Does setting encoder->possible_clones to all encoders still hold once a
> DRM device has multiple DU instances?

Same as on patch 07/13: at this point of the series rcdu->index is
always 0, so all encoders share the same CRTC.

Plan is to address this comments in patch 11/13, 
please check there my comments.-

Kind regards,
Tommaso

> 
> On multi-DU SoCs such as RZ/G3E, exclusive outputs on different DUs have
> disjoint possible_crtcs masks and cannot clone a CRTC together.
> DRM_IOCTL_MODE_GETENCODER exposes possible_clones to userspace, so this
> advertises impossible clone pairings against the drm_encoder contract.
> 
> Populating possible_crtcs for all encoders first and only setting clone
> bits for encoders that share a CRTC (or leaving possible_clones as 0 if
> cloning is not supported) would keep the UAPI accurate.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com?part=8
