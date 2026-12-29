Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3EC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Rjs5kZVP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11FEB10E561;
	Tue, 29 Dec 2026 14:45:35 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010012.outbound.protection.outlook.com [52.101.228.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BED010E561
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:45:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z3oktZryWcTRgkJOyYZvOcl/TWA7mvOpETgdUm/FFDQbHefFATpRvYQiVmNTD2V91IN6TUA9TCBMJqpUHH75nUl+Jytu07kQuXRJA51jDMhCgCpLLKP2IrqVBi3EIRJlcaAlUijfsQATL7ku+EFwuounWvPFstpTixyULFlrGLjmrVVOeEXAiRnzdzQ4JDOdMP+D0wT42aTntyHE+o2w3nNb86kVESgyByQAbmtJiu9EjzYVHDblCsqQMjWTDRSfT0O0MIc21vo55NkK5nmxYS6ZwfEgWpmtXT4tBFwAnI1qDZWlyJX3xIgH26DEj2GWKMYbuyYmrds1u8ZBqkT8Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Y4Lghd/QG+2JeP5GVgVEehR9MsGoj6Ah3JQBV5nBQc=;
 b=McL4uVej95NM+KZpgzpHfl5+HtCKswJgYCSBqWmBWRnHLsvBFH44wab1HPhaTr0SJwA5JSaBm5UgA0NIRujLnUxgXfrndB+b4OvfHhFw9ptwpVsfiHhWojM14U4HmnJ3gPJEHMzXABFg0vvKkUIXcDPKPt58l8r+jPjqeTYfstEVlC7tiKompkGEQyuFyTXt7e54Q9qz2INTt6Q8O844Yg4unipW9YM5j5JzLlZwELYuzpXNiDdtO4kdsArsom10YA4zyYr0P2s9I2lmhveYVGlvE9KYtfvoWuda5KkLwlas6t4HrbaQO+arHYKzw570kGlXIcr1rDybpVlfsRwLvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Y4Lghd/QG+2JeP5GVgVEehR9MsGoj6Ah3JQBV5nBQc=;
 b=Rjs5kZVPUhiKuVzhkqWa8k1jYweUnUxGUnDPkSXqy7kjR6QPaZRLxamI/ewACMte2SKSr57B20/FoOeM27A4uzVlJMZ2yuzo6F++1puzWRdR3wn/4296z/YdgjeZOYILty60279xKgi9VNE8JcNfHxJOVaoG827bwYd7fnVDKNo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16155.jpnprd01.prod.outlook.com
 (2603:1096:405:2e3::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 14:45:23 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 14:45:23 +0000
Date: Tue, 29 Dec 2026 15:45:13 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v12 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
Message-ID: <azPHeTmZPPT7MMJm@tom-desktop>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <9f80389217d5b644a27fe27a11190220c06e4d9d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-286066@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286066@kernel.org>
X-ClientProxiedBy: LO4P123CA0316.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB16155:EE_
X-MS-Office365-Filtering-Correlation-Id: 06c799ee-8357-452d-8ba6-08df65ba5e36
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|52116014|376014|261223233116899003|18002099003|22082099003|38350700014|10067099003|261022105027099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: cTIhIJo842BJdT6crYjQxlDRuRWRGYS0PuPoydlZ7S0C4oVC17Kh+pppPqqCqHZGHy5g0vV72Y/pn4k94TqYhUFbiF2A3TlMiEVAwByi0d9YUIjh8rWYmMnGAxmnFM10157LCcMGRA/mr5P43ChRmvwPZvQvWeHxhKm49qjRh6I1V3lRs7VN72IwCrBc3zci5KqeTPTQeZgIxNJt5Mqac5d0QGF4RqCPDGVzWZUZdoVYwIzPrx0aClXWoBSsDuqJKDazgCun2N2g5qiLJbquGRHEGWWYRw7YGBeR6LdDBo0PgEltILXSPx3MnEIfiGD0GgQ29RAq8s5Pl5qPXm8DG7rTLReVIt34dcqjjyqZgfxxwuFBk9zVYiVk8bgQ3oSfFVwRl9ZAOb59rNRt+DsKyowFv2Ciu2zrcXiiptiNujKp7qfNESlXY9/TrPMlD/7YKzEXDMQAPpInQY+aCLXERpl9FU4vMd9/I09hW25S/FLTynS+VNxUQoY4I5R1yFgVaIFgyhK6SSft5noit5WNjeSfCWnHcZl7BKWSQ1fHKfHc4+KRt770TzF/Yg6TXKz8ia7DKNc7+UOHYyym60VI3sDaSALaMLEexMxyEwbUyXA8rLIKAgZaOAffdMLD+WBPHA+5HQ1ngSDFml+XWIJs8e9vPEKxs9b4sEuNQXabvcY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(261223233116899003)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?FcEoYdJdhM2FZqKqFp0+XbI4Nz3VCLYnbY1ENxONEf8XJQ6p2+xJGwvLaD?=
 =?iso-8859-1?Q?80l6BidexnuJ23qjtXBuVXU4UvZz6DgGQh608q4FKiQjAJ5HCi0ML9ptas?=
 =?iso-8859-1?Q?Pdgp2GShVP3uVX/l8+LpoLTYw0w4Yc1m1ern+jAh+N6uFbsFGdOn05N9cO?=
 =?iso-8859-1?Q?Z4rIuiY7KbOLaF2Z1WYcKtJAqwhqc+gdZW0wqiQdsdq1jkmQTohE3qUj6r?=
 =?iso-8859-1?Q?LV4dOlZ5up5C4s5XGClDe2I24fy+QhKfbIuvqplswKxTooE9vnSc0CqaDl?=
 =?iso-8859-1?Q?JIOWkT6MIWr0YrKiwXd907797xypLC2sRnsGscLKNzAspCU4G08YfKfRWD?=
 =?iso-8859-1?Q?4wq9Efm8tkmk3q8EO73kQ9lJLhJW8w8X/PTMwPoTdFIrd8v9++ufZgGgeX?=
 =?iso-8859-1?Q?WFEA8nnthmzGVAqxpg19WX0Jxy6ZyOVrVNq/OUxbmbc2NhyhlBVH3mOJmL?=
 =?iso-8859-1?Q?NSMk37lLt4Ot9DOW0duoCI2A4ao/owb5Z2fkRnKrDJ/4bnwpAOPhBVMTvw?=
 =?iso-8859-1?Q?c1ZaLYU9i5GaEai5NRQxYnbp3dlV2GPvMc9VJg+Hb4nnYnzj21y4kkIsyo?=
 =?iso-8859-1?Q?2vw1bp6g+6kp8RPFSnpnIsJAazw3Mr9/5lDAF4/inMUbHezhBUZObqdHBh?=
 =?iso-8859-1?Q?pPfC+lVpLUfJ3L5/oXXwpi2OLaOYiX7OSjWRiqLYJjbCErjtNKtZJP61Fm?=
 =?iso-8859-1?Q?DzZ34QZXIyPDkNXPY5r3BFO2a53MC+CRyKcTjBvItW1+RIxvIejx5duY9B?=
 =?iso-8859-1?Q?S4dIaXQsZ1xKj986xlzaIoo+ppGQAJPbUCF+mPoXGdCu2bR+y0p5WgUXMt?=
 =?iso-8859-1?Q?WbM3gxie368fw75/WAlcFznKbdWw/y3MzSw6ri0X1xI4ujHrkPUJJ4iHGr?=
 =?iso-8859-1?Q?47BKefbbW7PFU4IUN57GimIweqk3SULEsEiYzJz2F8AgkU/2xFap1UT0g9?=
 =?iso-8859-1?Q?lUiNPwKvzJ4zT4fSIkEI+hn72Xi8gtw05BbTjbqos+9DB0nAs2swdYCDj7?=
 =?iso-8859-1?Q?yxeWGxomejZPCYtvx1DDWT4uiDcPvCoeot2oGrsq9Mzc5E6dMmSH9cavU6?=
 =?iso-8859-1?Q?u9DkAxv8WcTJTs1vbLU21/FOy7Uv5u47f8rkJ7Oi4AsW4MZvxliXSWNWmM?=
 =?iso-8859-1?Q?j15f8O0qRZV67eaIJ456mZ4ZXlAhS8QFexKy7BVIxBFYZ/Hxw4RR0pGSe0?=
 =?iso-8859-1?Q?LLzfapRSlpOoLWqwkahJkDt86QzeEHfz1qeBaxUxIZpvjea/BbpQEBZFmL?=
 =?iso-8859-1?Q?COvJE7FTqGG8ZOZkCwwlzbFZTv7qnEigZg4obaoq8UqtfLuPq86OymBMBI?=
 =?iso-8859-1?Q?17dopdbJS0vw8t2q2F6Hf5D1tP+IChjzqCaR7Z++iXo3JCLCpOORDj7TMN?=
 =?iso-8859-1?Q?ifeKgNNj/SubAYsLOpxY/tmpliCBIvmblceIpMhZgzSNtDheIvKpkWG0Hn?=
 =?iso-8859-1?Q?rtPtwaYKC8Xbuu2eI18r4FlhdC+nwPx4aZd+RfvJvEaUVGM/359dD75nvc?=
 =?iso-8859-1?Q?5B1/MqQIrh7TA8xV1/1AmpCxNMBUezABwAyrN6/8Fj61LyJLPK1M5rLMml?=
 =?iso-8859-1?Q?URkTIowEpjzOoI7p8OXyrjXAEX5TRgY+RnxiBoPnnfuW1r+hSYWgjHj8fU?=
 =?iso-8859-1?Q?MXAKFPlk/c13/sbProw7adW+gkVlwNsztqNlikumCefS5jMG6uTGaETET0?=
 =?iso-8859-1?Q?ksShHa7e8nUL3I8KV4WrGtxu8miJqR3dEE3bIOwPuqpyEZimiEBMXB573I?=
 =?iso-8859-1?Q?dwDX20Vn8W1mZsWbYsd7tI1dHfkjpAhb9UN3pC7G66J4OoJlAgR1D4dOGy?=
 =?iso-8859-1?Q?+v57IyP7/xVr0wTPoYJppYKZy6EvmOIjSiMuw2BdC8RrUYSki/eF?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06c799ee-8357-452d-8ba6-08df65ba5e36
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:45:23.1728 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v6IvZCax3Juz9IwkYVOUji4EUAOSEd4qLyKnMeTVX8ZA4qlVQaFVu2yTrA9nNfS91ugaeOlf1T5sQgrd1g70yNtYW3PRf3bdOLxZ/YrqjO9q2imww4GKMuiuxgAAFRkF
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


On Wed, Dec 23, 2026 at 12:13:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/renesas: rz-du: possible_clones masks missing
>   failed-encoder cleanup
> --
> 
> commit 00686d0a266ddfb2587a1829750801e93ca182a4
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Count all registered encoders for the possible clones
> 
> This commit changes rzg2l_du_modeset_init() to compute the possible_clones
> mask from dev->mode_config.num_encoder rather than the encoder count
> returned by rzg2l_du_encoders_init().
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > index 07171f2f3052f..7d2a8b2cd739e 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > @@ -455,7 +455,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
> >  		return -EINVAL;
> >  	}
> >  
> > -	num_encoders = ret;
> > +	num_encoders = dev->mode_config.num_encoder;
> >  
> >  	/*
> >  	 * Set the possible CRTCs and possible clones. There's always at least
> 
> [Severity: Medium]
> Does using dev->mode_config.num_encoder mask missing cleanup of failed
> encoders in rzg2l_du_encoder_init()?
> 
> When drm_bridge_attach() or drm_bridge_connector_init() fails with a
> non-EPROBE_DEFER error, rzg2l_du_encoders_init() skips the output while
> the encoder allocated by drmm_encoder_alloc() stays on
> dev->mode_config.encoder_list.
> 
> Widening possible_clones silences drm_mode_config_validate(), but leaves
> that orphaned connector-less encoder exposed to userspace and advertised
> as cloneable with working encoders.  If drm_bridge_connector_init() was
> what failed, the attached bridge chain also stays pinned until release.
> 
> Because drmm_encoder_alloc_release() warns if drm_encoder_cleanup() has
> already run, would it be better to use an unwindable registration in
> rzg2l_du_encoder_init() and call drm_encoder_cleanup() on error instead?

Already discussed in v11, please see [1].

[1] https://lore.kernel.org/all/ayVCW69Qtx101P28@tom-desktop/

Kind regards,
Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com?part=1
